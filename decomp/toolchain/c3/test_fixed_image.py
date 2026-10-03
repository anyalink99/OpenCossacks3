"""Real-assembler tests of mixed builds using an entirely synthetic PE fixture."""
import contextlib
import io
import json
from pathlib import Path
import struct
import tempfile
import unittest
from unittest.mock import patch

import capstone

from fixed_image import (build_project, coverage, decode_index, digest,
                         export_project, inside, nasm_path, nasm_text, publish_project)


def fixture(code):
    data = bytearray(1024)
    data[:2] = b'MZ'
    struct.pack_into('<I', data, 0x3c, 0x80)
    data[0x80:0x84] = b'PE\0\0'
    struct.pack_into('<HHIIIHH', data, 0x84, 0x14c, 1, 0, 0, 0, 224, 0x102)
    optional = 0x98
    struct.pack_into('<H', data, optional, 0x10b)
    for offset, value in [(4,512),(16,0x1000),(20,0x1000),(28,0x400000),
                          (32,0x1000),(36,512),(56,0x2000),(60,512),
                          (72,0x100000),(76,0x1000),(80,0x100000),(84,0x1000),(92,16)]:
        struct.pack_into('<I', data, optional + offset, value)
    struct.pack_into('<H', data, optional + 68, 3)
    section = optional + 224
    struct.pack_into('<8sIIIIIIHHI', data, section, b'.text\0\0\0', 512, 0x1000,
                     512, 512, 0, 0, 0, 0, 0x60000020)
    data[512:512+len(code)] = code
    # Bytes deliberately outside indexed ranges must remain opaque, not code.
    data[900:920] = b'NOT_RECOVERED_DATA!!!'
    return bytes(data)


class FixedImageTests(unittest.TestCase):
    def setUp(self):
        self.temp = tempfile.TemporaryDirectory()
        self.addCleanup(self.temp.cleanup)
        self.root = Path(self.temp.name)
        try:
            self.nasm = nasm_path()
        except RuntimeError as error:
            self.skipTest(str(error))
        self.code = bytes.fromhex('558becb8010000005dc3')
        self.original = fixture(self.code)
        self.binary = self.root / 'reference.exe'
        self.binary.write_bytes(self.original)
        self.index = self.root / 'index.json'
        self.index.write_text(json.dumps({'snapshot': {'sha256': digest(self.original)},
             'ranges': {'One': {'chunks': [{'start':0x401000,'end':0x401000+len(self.code)}]}}}), encoding='utf-8')
        self.project = self.root / 'mixed'

    def export(self):
        with contextlib.redirect_stdout(io.StringIO()):
            return export_project(self.binary, self.index, self.project, self.nasm,
                                  workers=1, expected=digest(self.original))

    def build(self, **kwargs):
        with contextlib.redirect_stdout(io.StringIO()):
            return build_project(self.project, self.nasm, workers=1, **kwargs)

    def test_whole_pe_roundtrip_without_reference(self):
        manifest = self.export()
        self.assertEqual(manifest['coverage']['nasm_reassembled_bytes'], len(self.code))
        self.assertEqual((self.project/'opaque.bin').read_bytes()[512:512+len(self.code)], bytes(len(self.code)))
        self.binary.unlink()
        self.index.unlink()
        (self.project/'build/00_00401000.bin').unlink()
        report = self.build()
        self.assertTrue(report['whole_file_byte_exact'])
        self.assertEqual(Path(report['output']).read_bytes(), self.original)
        self.assertFalse(report['runtime_tested'])

    def test_source_changes_are_opt_in_and_really_change_exe(self):
        self.export()
        source = self.project/'asm/00_00401000.asm'
        source.write_text(source.read_text().replace('mov eax, strict dword 1',
                                                    'mov eax, strict dword 2'), encoding='utf-8')
        with self.assertRaisesRegex(ValueError, 'source changed'):
            self.build()
        report = self.build(allow_changes=True)
        self.assertFalse(report['whole_file_byte_exact'])
        self.assertEqual(Path(report['output']).read_bytes()[516:520], b'\x02\0\0\0')

    def test_modified_opaque_bytes_are_rejected_even_for_source_edits(self):
        self.export()
        data = bytearray((self.project/'opaque.bin').read_bytes())
        data[900] ^= 1
        (self.project/'opaque.bin').write_bytes(data)
        with self.assertRaisesRegex(ValueError, 'Opaque material'):
            self.build(allow_changes=True)

    def test_index_and_binary_hashes_are_required(self):
        with self.assertRaisesRegex(ValueError, 'Input EXE hash'):
            export_project(self.binary, self.index, self.project, self.nasm)
        value = json.loads(self.index.read_text())
        value['snapshot']['sha256'] = '0'*64
        self.index.write_text(json.dumps(value))
        with self.assertRaisesRegex(ValueError, 'another EXE'):
            self.export()

    def test_reexport_does_not_overwrite_source_edits(self):
        self.export()
        with self.assertRaisesRegex(ValueError, 'not empty'):
            self.export()

    def test_chunk_overlap_is_rejected_before_assembly(self):
        self.export()
        path = self.project/'project.json'
        value = json.loads(path.read_text())
        value['chunks'].append(dict(value['chunks'][0]))
        path.write_text(json.dumps(value))
        with self.assertRaisesRegex(ValueError, 'overlap'):
            self.build()

    def test_path_escape_is_rejected(self):
        with self.assertRaisesRegex(ValueError, 'escapes'):
            inside(self.project, '../reference.exe')

    def test_build_cannot_overwrite_reference(self):
        self.export()
        with self.assertRaisesRegex(ValueError, 'reference EXE'):
            self.build(output=self.binary)
        self.assertEqual(self.binary.read_bytes(), self.original)

    def test_build_never_reads_reference_or_native_index(self):
        self.export()
        normal = Path.read_bytes
        def guard(path):
            if path.resolve() in (self.binary.resolve(),self.index.resolve()):
                raise AssertionError('A build must not read the reference or index')
            return normal(path)
        with patch.object(Path,'read_bytes',guard):
            self.assertTrue(self.build()['whole_file_byte_exact'])

    def test_fixed_slot_overflow_is_rejected_for_intentional_edits(self):
        self.export()
        source = self.project/'asm/00_00401000.asm'
        source.write_text(source.read_text().replace('push ebp', 'push strict dword 1'),encoding='utf-8')
        with self.assertRaisesRegex(RuntimeError, 'TIMES value'):
            self.build(allow_changes=True)

    def test_private_snapshot_rebuilds_from_copied_sources_and_bundled_nasm(self):
        self.export()
        self.build()
        destination = self.root/'snapshot'
        with contextlib.redirect_stdout(io.StringIO()):
            publish_project(self.project,destination,self.nasm)
            report = build_project(destination,destination/'tools/nasm.exe',workers=1)
        self.assertEqual(Path(report['output']).read_bytes(),self.original)
        with self.assertRaisesRegex(ValueError,'not empty'):
            publish_project(self.project,destination,self.nasm)

    def test_modified_build_cannot_be_published_as_baseline(self):
        self.export()
        self.build()
        report_path = self.project/'build/report.json'
        report = json.loads(report_path.read_text())
        report['whole_file_byte_exact'] = False
        report_path.write_text(json.dumps(report))
        with self.assertRaisesRegex(ValueError,'verified, unmodified'):
            publish_project(self.project,self.root/'snapshot',self.nasm)

    def test_coverage_never_calls_unknown_executable_bytes_source(self):
        result = coverage([{'raw_size':100,'executable':True}],
                          [{'reassembled_bytes':20,'opaque_instruction_bytes':5,
                            'reassembled_instructions':7}], 140)
        self.assertEqual(result['unindexed_executable_section_bytes'], 75)
        self.assertEqual(result['other_pe_bytes'],40)
        self.assertNotIn('percent_complete', result)

    def test_nasm_translates_fpu_seh_and_short_branches_without_c_emulation(self):
        md = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)
        md.detail = True
        cases = [('d9c9','fxch st1'), ('d92d24208f00','fldcw word [dword 0x8f2024]'),
                 ('64a100000000','mov eax, dword fs:[dword 0]'), ('75fe','jne short 0x401000')]
        for code, expected in cases:
            with self.subTest(code=code):
                self.assertEqual(nasm_text(next(md.disasm(bytes.fromhex(code),0x401000))), expected)


if __name__ == '__main__':
    unittest.main()
