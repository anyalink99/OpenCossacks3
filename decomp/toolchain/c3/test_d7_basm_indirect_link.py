"""d7-basm-indirect-v1: asm jump tables and computed jumps/calls that leave the routine, exact and nothing else.

Run from decomp/toolchain/c3:  python -m unittest test_d7_basm_indirect_link
Positive cases are the real native bodies (System InvokeImplGetter, _CallDynaInst, _RaiseExcept, _LStrCatN, _WStrCatN,
ComObj.DispCallByID, FastMove SmallForwardMove/SmallBackwardMove), proved against a copy relocated to another address
the way a compiled probe image places them; negative cases change one byte, one binding or one cell, or use a construct
outside the rule.
"""
import hashlib
from pathlib import Path
import struct
from types import SimpleNamespace as NS
import unittest

from address_link import LinkFailure, load_pe, image_bytes, relocation_types, sha
import d7_basm_bounds
import d7_basm_indirect_link as B

ROOT = Path(__file__).resolve().parents[3]
EXE = ROOT / 'decomp/game-g/cossacks.exe'
FINALLY = 0x404D1C
# va: (size, tables [(offset, count)], opaque jmp offsets, padding [[offset, length]])
TARGETS = {
    0x4045F8: (44, [], [23, 25], []),                 # InvokeImplGetter: jmp [ecx], jmp ecx
    0x40477C: (21, [], [13], []),                     # _CallDynaInst: jmp esi
    0x404D54: (39, [], [33], []),                     # _RaiseExcept: jmp [RaiseExceptionProc]
    0x405780: (137, [], [135], []),                   # _LStrCatN: jmp eax
    0x405E58: (71, [], [69], []),                     # _WStrCatN: jmp eax
    0x607218: (220, [(49, 17)], [], []),              # DispCallByID: JMP @ResultTable.Pointer[EAX*4]
    0x413AB4: (401, [(8, 37)], [], [[7, 1], [211, 1], [267, 1], [341, 3]]),        # SmallForwardMove
    0x413C48: (395, [(8, 37)], [], [[7, 1], [209, 3], [265, 3], [282, 2], [339, 1]]),  # SmallBackwardMove
}


class FakePE:
    """A relocatable image with one code section (0x401000..0x801000) and one data section (0x8F0000..0x910000)."""
    def __init__(self, blobs, relocs):
        self.OPTIONAL_HEADER = NS(ImageBase=0x400000)
        self.sections = [NS(VirtualAddress=0x1000, Misc_VirtualSize=0x400000, SizeOfRawData=0x400000,
                            Characteristics=0x60000020),
                         NS(VirtualAddress=0x4F0000, Misc_VirtualSize=0x20000, SizeOfRawData=0x20000,
                            Characteristics=0xC0000040)]
        self.DIRECTORY_ENTRY_BASERELOC = [NS(entries=[NS(rva=r - 0x400000, type=3) for r in sorted(relocs)])]
        self.blobs = blobs

    def get_section_by_rva(self, rva):
        return next((s for s in self.sections if s.VirtualAddress <= rva < s.VirtualAddress + s.Misc_VirtualSize),
                    None)

    def get_data(self, rva, size):
        va = rva + 0x400000
        for at, data in self.blobs.items():
            if at <= va < at + len(data):
                return data[va - at:va - at + size]
        return b''


_NATIVE = None


def native():
    global _NATIVE
    if _NATIVE is None:
        _NATIVE = load_pe(EXE.read_bytes())
    return _NATIVE


def body(va):
    n = native()
    code, shape, ins, fields = B.bounded(n, va, va + TARGETS[va][0], [FINALLY])
    relocs = sorted(r for r in relocation_types(n) if va <= r < va + len(code))
    return code, shape, fields, relocs


def relocated(va, at, external=lambda t: t + 0x1000):
    """The native body placed at `at` as a compiler would emit it: internal targets moved with the body, relative
    branches re-encoded, external absolute/relative targets sent to `external(target)` (bound back by the caller)."""
    code, shape, fields, relocs = body(va)
    out = bytearray(code)
    bindings = {}
    for f in fields:
        inside = va <= f.target < va + len(code)
        target = at + f.target - va if inside else external(f.target)
        if not inside:
            bindings[target] = f.target
        if f.relative:
            end = f.offset + f.width
            value = target - (at + end)
            out[f.offset:end] = value.to_bytes(f.width, 'little', signed=True)
        else:
            out[f.offset:f.offset + 4] = struct.pack('<I', target)
    return bytes(out), FakePE({at: bytes(out)}, [at + r - va for r in relocs]), bindings


def receipt(code, at, pe, raw, va, n, bindings):
    patches, cshape, _ = B.prove(code, at, pe, raw, va, n, bindings, finally_handlers=[FINALLY])
    return dict(schema=1, cfg_profile=B.PROFILE, compiled_va=at, native_va=va, size=len(code), compiled_sha256=sha(code),
                native_sha256=sha(raw), compiled_finally_handlers=[], compiled_case_shape=cshape, patches=patches)


class PinnedSources(unittest.TestCase):
    def test_pins(self):
        self.assertEqual(hashlib.sha256(B.SOURCE.read_bytes()).hexdigest(), B.SOURCE_SHA256)
        self.assertEqual(hashlib.sha256(B.BASM_FILE.read_bytes()).hexdigest(), B.BASM_SHA256)
        self.assertEqual(Path(d7_basm_bounds.__file__).resolve(), B.BASM_FILE)
        self.assertEqual(B.PROFILE, 'd7-basm-indirect-v1')
        self.assertTrue(d7_basm_bounds.BASM <= B.OPCODES)


class RealTargets(unittest.TestCase):
    def test_native_shapes(self):
        for va, (size, tables, opaque, padding) in TARGETS.items():
            with self.subTest(va=hex(va)):
                code, shape, fields, _ = body(va)
                self.assertEqual(len(code), size)
                self.assertEqual(shape['profile'], B.PROFILE)
                self.assertEqual([(t['offset'], t['count']) for t in shape['tables']], tables)
                self.assertEqual(shape['opaque'], opaque)
                self.assertEqual(shape['padding'], padding)
                starts = {o for o, _ in shape['instructions']}
                for t in shape['tables']:  # unguarded asm tables: exact native extent, every cell a walked target
                    self.assertIsNone(t['guard'])
                    self.assertTrue(set(t['targets']) <= starts)

    def test_relocated_copy_proves_and_replays(self):
        n = native()
        for va in TARGETS:
            with self.subTest(va=hex(va)):
                raw = image_bytes(n, va, TARGETS[va][0])
                at = 0x700000 + (va & 0xffff) // 4 * 4
                code, pe, bindings = relocated(va, at)
                proof = receipt(code, at, pe, raw, va, n, bindings)
                self.assertEqual(B.replay(code, at, pe, va, proof), raw)
                kinds = {p['evidence'] for p in proof['patches']}
                self.assertTrue(kinds <= {'same_internal_instruction', 'pinned_symbol_binding'})
                cells = [p for p in proof['patches'] if p['kind'] == 'd7_case_target']
                self.assertEqual(len(cells), sum(c for _, c in TARGETS[va][1]))
                self.assertTrue(all(p['evidence'] == 'same_internal_instruction' for p in cells))

    def test_one_changed_non_address_byte(self):
        n = native()
        va = 0x607218
        raw = image_bytes(n, va, 220)
        code, pe, bindings = relocated(va, 0x707218)
        changed = bytearray(code)
        changed[0xD8] ^= 0x04  # add esp, 0x10 -> 0x14
        pe = FakePE({0x707218: bytes(changed)}, [0x707218 + r - va for r in body(va)[3]])
        with self.assertRaisesRegex(LinkFailure, 'non_address_bytes_differ'):
            B.prove(bytes(changed), 0x707218, pe, raw, va, n, bindings, finally_handlers=[FINALLY])

    def test_one_changed_table_cell(self):
        n = native()
        va = 0x607218
        raw = image_bytes(n, va, 220)
        code, pe, bindings = relocated(va, 0x707218)
        changed = bytearray(code)
        cell = 49 + 4 * 2                               # @ResSmallint -> @ResString's first instruction
        changed[cell:cell + 4] = struct.pack('<I', 0x707218 + 0x87)
        pe = FakePE({0x707218: bytes(changed)}, [0x707218 + r - va for r in body(va)[3]])
        with self.assertRaisesRegex(LinkFailure, 'case_layout_differs'):
            B.prove(bytes(changed), 0x707218, pe, raw, va, n, bindings, finally_handlers=[FINALLY])

    def test_wrong_binding(self):
        n = native()
        for va in (0x404D54, 0x607218, 0x4045F8):       # jmp [abs] cell, external calls, tail jmp
            with self.subTest(va=hex(va)):
                raw = image_bytes(n, va, TARGETS[va][0])
                code, pe, bindings = relocated(va, 0x700000 + (va & 0xffff) // 4 * 4)
                wrong = {k: v + 4 for k, v in bindings.items()}
                with self.assertRaisesRegex(LinkFailure, 'unresolved_address_identity'):
                    B.prove(code, 0x700000 + (va & 0xffff) // 4 * 4, pe, raw, va, n, wrong, finally_handlers=[FINALLY])

    def test_replay_refuses_changed_compiled_body(self):
        n = native()
        va = 0x413AB4
        raw = image_bytes(n, va, 401)
        code, pe, bindings = relocated(va, 0x713AB4)
        proof = receipt(code, 0x713AB4, pe, raw, va, n, bindings)
        changed = bytearray(code)
        changed[7] = 0xCC                               # the alignment nop
        with self.assertRaisesRegex(LinkFailure, 'compiled_body_changed'):
            B.replay(bytes(changed), 0x713AB4, pe, va, proof)

    def test_constructs_outside_the_rule_stay_refused(self):
        n = native()
        # SysUtils.FormatBuf: JE CvtInt / CvtInt64 (conditional jump into another routine) beside the asm table
        with self.assertRaisesRegex(LinkFailure, 'case_external_condition'):
            B.bounded(n, 0x40D9E8, 0x40DD5E, [FINALLY])
        # SSE2 byte scan: unreachable `xor eax, eax; ret` right after a dispatch (dead code, not alignment)
        with self.assertRaisesRegex(LinkFailure, 'case_unowned_gap'):
            B.bounded(n, 0x4152A3, 0x415440, [FINALLY])
        # an ordinary body without any indirect transfer belongs to the ordinary profiles
        with self.assertRaisesRegex(LinkFailure, 'basm_indirect_required'):
            B.bounded(n, 0x413E00, 0x413E2B, [FINALLY])


A = 0x401000


def walk(code, relocs=(), upper=None, extra=None):
    blobs = {A: code}
    blobs.update(extra or {})
    pe = FakePE(blobs, [A + r for r in relocs])
    return B.bounded(pe, A, upper or A + len(code), [])


def table_body(cells, pad=b'\x90', tail=b'\xc3\x40\xc3'):
    """jmp [ecx*4+T]; <pad>; T: dd cells...; L0: ret; L1: inc eax; L2: ret."""
    t = 7 + len(pad)
    code = b'\xff\x24\x8d' + struct.pack('<I', A + t) + pad
    code += b''.join(struct.pack('<I', A + c) for c in cells) + tail
    return code, [3] + [t + 4 * k for k in range(len(cells))]


class Synthetic(unittest.TestCase):
    def test_table_with_alignment_nop(self):
        cells = [7 + 1 + 12, 7 + 1 + 12 + 1, 7 + 1 + 12 + 2]
        code, relocs = table_body(cells)
        got, shape, _, fields = walk(code, relocs)
        self.assertEqual(got, code)
        self.assertEqual([(t['offset'], t['count'], t['targets']) for t in shape['tables']], [(8, 3, [20, 21, 22])])
        self.assertEqual(shape['padding'], [[7, 1]])
        self.assertEqual([f.offset for f in fields if f.kind == 'd7_case_target'], [8, 12, 16])

    def test_guarded_table_keeps_the_guard_count(self):
        # cmp ecx, 1; ja L2; jmp [ecx*4+T]; T: dd L0, L1; L0: ret; L1: inc eax; L2: ret
        code = bytes.fromhex('83f901') + b'\x77\x11' + b'\xff\x24\x8d' + struct.pack('<I', A + 12)
        code += struct.pack('<II', A + 20, A + 21) + b'\xc3\x40\xc3'
        _, shape, _, _ = walk(code, [8, 12, 16])
        self.assertEqual([(t['offset'], t['count'], t['guard']) for t in shape['tables']], [(12, 2, 3)])

    def test_table_near_misses(self):
        good = [20, 21, 22]
        cases = {
            'cell outside the body': (good[:2] + [0x400], None, 'case_cell_outside_body'),
            'four padding bytes': (good, b'\x90' * 4, 'case_unowned_gap'),
            'padding not a nop': (good, b'\xcc', 'case_unowned_gap'),
        }
        for name, (cells, pad, error) in cases.items():
            with self.subTest(name):
                p = pad if pad is not None else b'\x90'
                shift = len(p) - 1
                code, relocs = table_body([c + shift if c < 0x400 and c >= 20 else c for c in cells], p)
                with self.assertRaisesRegex(LinkFailure, error):
                    walk(code, relocs)
        code, relocs = table_body(good[:2] + [8])
        with self.assertRaises(LinkFailure):                                    # a cell into the table itself
            walk(code, relocs)
        code, relocs = table_body(good)
        with self.assertRaisesRegex(LinkFailure, 'case_unowned_gap'):          # last cell lost its relocation
            walk(code, relocs[:-1])
        with self.assertRaises(LinkFailure):                                    # dispatch base not relocated
            walk(code, relocs[1:])

    def test_opaque_forms(self):
        for hexcode, opaque in (('ffe0', [0]),                      # jmp eax
                                ('ff21', [0]),                      # jmp [ecx]
                                ('ff6008', [0]),                    # jmp [eax+8]
                                ('85c07402ffe6c3', [4]),            # test; je; jmp esi; ret
                                ('ff5008ffe0', [3])):               # call [eax+8]; jmp eax
            with self.subTest(code=hexcode):
                _, shape, _, _ = walk(bytes.fromhex(hexcode))
                self.assertEqual(shape['opaque'], opaque)
        # jmp [abs] and call [abs] through a relocated cell outside the body (bound by the proof)
        code = b'\xff\x15' + struct.pack('<I', 0x8F0010) + b'\xff\x25' + struct.pack('<I', 0x8F0014)
        _, shape, _, fields = walk(code, [2, 8])
        self.assertEqual(shape['opaque'], [6])
        self.assertEqual([(f.offset, f.kind, f.target) for f in fields],
                         [(2, 'image_memory', 0x8F0010), (8, 'image_memory', 0x8F0014)])

    def test_opaque_near_misses(self):
        cases = (
            (b'\xff\x25' + struct.pack('<I', 0x8F0014), [], 'basm_indirect_unrelocated_absolute'),
            (b'\xff\x25' + struct.pack('<I', A), [2], 'case_dispatch_encoding'),                 # jmp [abs] into the body
            (b'\xff\x15' + struct.pack('<I', A) + b'\xc3', [2], 'basm_indirect_call_into_body'),
            (b'\xb8' + struct.pack('<I', A + 5) + b'\xff\xe0', [1], 'basm_internal_address_operand'),
            (b'\x74\x02\xff\xe0' + b'\x0f\x84' + struct.pack('<i', 0x1000), [], 'case_external_condition'),
            (b'\x64\xff\x20', [], 'case_unregistered_segment'),                                  # jmp fs:[eax]
            (b'\x40\xc3', [], 'basm_indirect_required'),
            (b'\x74\x03\xff\xe0\x90\xc3', [], 'case_unowned_gap'),                              # no padding without a table
        )
        for code, relocs, error in cases:
            with self.subTest(code=code.hex()), self.assertRaisesRegex(LinkFailure, error):
                walk(code, relocs)

    def test_unguarded_extent_is_stable(self):
        # a cell that targets the table itself would turn table bytes into code: refused
        code, relocs = table_body([20, 12, 22])
        with self.assertRaises(LinkFailure):
            walk(code, relocs)


if __name__ == '__main__':
    unittest.main()
