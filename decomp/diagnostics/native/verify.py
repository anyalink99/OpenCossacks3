"""Host-only tests of native transport replay and real PE patch instructions."""
import copy
import json
from pathlib import Path
import struct
import sys
import tempfile
import unittest
import zlib

sys.path.insert(0,str(Path(__file__).resolve().parents[3]))
from decomp.diagnostics.native import build, decode
from decomp.diagnostics.contracts import wire
from decomp.diagnostics.resolve.resolver import resolve
import capstone
import pefile


def fixture():
    rows=[]
    def emit(kind,w=(),blobs=None,**regs):
        registers=dict.fromkeys(('edi','esi','ebp','saved_esp','ebx','edx','ecx','eax','flags'),0)
        registers['saved_esp']=0x1f00; registers.update(regs)
        data={} if blobs is None else dict(blobs)
        if w: data[2]=struct.pack('<'+'I'*len(w),*w)
        row=dict(kind=kind,thread=1,sequence=len(rows)+1,site=0x400000,partial=0,regs=registers,blobs=data)
        rows.append(row)
        return row
    file=b'first;\r\ncrash_here;\r\n'
    pieces=[b'',b'\r\n',b'//#include<',b'scripts/test.script',b'>',b'\r\n',file]
    merged=b''.join(pieces); prefix=len(merged)-len(file)
    emit(10,(0x400,7),dict(zip(range(10,17),pieces)))
    emit(1,(0x2000,0x500),{1:merged},saved_esp=0x1ffc)
    emit(13,(0x600,0x700),{1:merged})
    emit(2,(0x600,0x800,prefix+len(b'first;\r\n')+1,99,99,0),{1:b'crash_here'})
    emit(3,(0x800,0,0x900,1,0x1e00),{1:bytes(57)})
    emit(4,(0xa00,0,0x800,0))
    emit(3,(0xa00,0,0xb00,1,0x900),{1:bytes(57)})
    emit(5,(0xa00,0,0,0x10000000,4096,0))
    emit(6,(0xa00,0,2,0x10000000,4096,1))
    emit(7,(0xa00,1,2,0x10000000,4096,1),{1:b'\x8b\x00'})
    emit(8,(0xc00,0,0,0x10000000,4096))
    emit(9,(0xc00,0x10000000,4096))
    return rows


def pack_record(row):
    data=b''.join(struct.pack('<II',k,len(v))+v for k,v in row['blobs'].items())
    head=decode.HEADER.pack(0x314a3343,decode.HEADER.size+len(data)+4,row['kind'],row['thread'],row['sequence'],row['site'],row['partial'],*row['regs'].values())
    return head+data+struct.pack('<I',zlib.crc32(head+data))


def fault_bytes(seq=13,pc=0x10000000):
    raw=bytearray(72+16*decode.FAULT_SIZE)
    struct.pack_into('<10I',raw,0,0x31463343,1,decode.FAULT_SIZE,16,1,0,0,0x400000,0x600000,1251)
    raw[40:72]=bytes.fromhex('11'*32)
    struct.pack_into('<IIQ4I',raw,72,1,1,seq,0xc0000005,0,pc,2)
    struct.pack_into('<15I',raw,72+32,*([0]*15))
    struct.pack_into('<4I',raw,72+92,716,0x20000000,0,0)
    struct.pack_into('<I',raw,72+108,0x10007)
    struct.pack_into('<I',raw,72+108+184,pc)
    struct.pack_into('<I',raw,72+108+196,0x20000000)
    return raw


class NativeDiagnostics(unittest.TestCase):
    def replay(self,rows):
        r=decode.Replay('session','11'*32)
        for row in rows:r.consume(row)
        return r

    def test_real_transport_to_file_line(self):
        with tempfile.TemporaryDirectory() as name:
            root=Path(name)
            (root/'journal.bin').write_bytes(b''.join(map(pack_record,fixture())))
            (root/'faults.bin').write_bytes(fault_bytes())
            reports,summary=decode.convert(root,expected_build='11'*32)
        self.assertEqual(1,summary['generations'])
        frame=reports[0]['resolution']['frames'][0]
        self.assertEqual('symbol-only',frame['outcome'])
        self.assertIn('anchor',frame['reason'])
        self.assertEqual('scripts/test.script',frame['source']['path'])
        self.assertEqual(2,frame['source']['line'])
        self.assertIn('crash_here',frame['source']['excerpt'])
        self.assertNotEqual('exact',frame['outcome'])
        self.assertEqual('partial',reports[0]['event']['capture_status'])

    def test_retirement_and_address_reuse(self):
        rows=fixture(); r=self.replay(rows)
        snapshot=r.registry.snapshot(13)
        r.consume(dict(rows[-2],sequence=14,blobs={2:struct.pack('<5I',0xc00,0x10000000,4096,0,0)}))
        self.assertEqual(1,len(r.registry.snapshot(13)['generations']))
        self.assertEqual([],r.registry.snapshot(14)['generations'])
        self.assertIsNone(snapshot['generations'][0]['retired_seq'])

    def test_generated_flatten_command_has_no_source(self):
        rows=fixture(); rows[5]['blobs'][2]=struct.pack('<4I',0xa00,0,0,0)
        r=self.replay(rows)
        self.assertIsNone(next(iter(r.generations.values()))['spans'][0]['location_id'])

    def test_partial_observer_disables_generation(self):
        rows=fixture(); rows[4]['partial']=1
        r=self.replay(rows); self.assertTrue(r.partial);self.assertEqual({},r.generations)

    def test_tokenizer_input_mismatch_never_maps(self):
        rows=fixture();rows[2]['blobs'][1]=b'different'
        self.assertEqual({},self.replay(rows).generations)

    def test_position_uses_absolute_bytes_not_native_line(self):
        r=self.replay(fixture());s=next(iter(r.sources.values()))
        self.assertEqual(8,s['locations'][0]['source_start'])

    def test_encoder_noncontiguous_positions_rejected(self):
        rows=fixture();rows[7]['blobs'][2]=struct.pack('<6I',0xa00,0,1,0x10000000,4096,0)
        with self.assertRaises(wire.ContractError):self.replay(rows)

    def test_corrupt_journal_and_partial_tail(self):
        raw=pack_record(fixture()[0])
        with tempfile.TemporaryDirectory() as name:
            path=Path(name)/'journal.bin'
            path.write_bytes(raw+b'partial')
            rows,warnings=decode.read_records(path);self.assertEqual(1,len(rows));self.assertTrue(warnings)
            bad=bytearray(raw);bad[-5]^=1;path.write_bytes(bad)
            with self.assertRaises(wire.ContractError):decode.read_records(path)

    def test_fault_context_and_build_mismatch_rejected(self):
        with tempfile.TemporaryDirectory() as name:
            root=Path(name);raw=fault_bytes();path=root/'faults.bin';path.write_bytes(raw)
            (root/'journal.bin').write_bytes(b'')
            with self.assertRaises(wire.ContractError):decode.convert(root,expected_build='22'*32)
            struct.pack_into('<I',raw,72+108,0);path.write_bytes(raw)
            with self.assertRaises(wire.ContractError):decode.read_faults(path)

    def test_real_pe_and_patch_sites(self):
        original=(build.ROOT/'decomp/game/cossacks.exe').read_bytes()
        self.assertEqual(build.BASELINE,build.sha(original))
        pe=pefile.PE(data=original);rows=build.sites(pe)
        self.assertEqual(41,sum(bool(r['size']) for r in rows))
        patched,report=build.patch_image(original)
        out=pefile.PE(data=patched)
        self.assertEqual(1,out.FILE_HEADER.Characteristics&1)
        self.assertEqual(0,out.OPTIONAL_HEADER.DllCharacteristics&0x40)
        decoder=capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_32)
        start=0x400000+report['section_rva']
        ins=list(decoder.disasm(bytes.fromhex(report['entry_stub']),start))
        jump=next(i for i in ins if i.mnemonic=='je')
        self.assertEqual(next(i.address for i in ins if i.mnemonic=='fxrstor'),int(jump.op_str,16))
        self.assertEqual(0x400000+report['original_entry'],int(ins[-1].op_str,16))

    def test_recovered_pascal_line_and_hook_exclusion(self):
        from decomp.diagnostics.native.pascal_map import annotate
        packet=json.loads((Path(__file__).parent/'pascal-lines.json').read_bytes())
        self.assertEqual(26,len(packet['functions']))
        self.assertEqual(122,sum(len(f['spans']) for f in packet['functions']))
        image=pefile.PE(str(build.ROOT/'decomp/game/cossacks.exe'))
        checkpoint=dict(baseline_sha256=build.BASELINE,diagnostic_sha256='11'*32,sites=build.sites(image))
        def report(pc):return dict(build_sha256='11'*32,frames=[dict(pc=pc,pc_kind='fault',method='context',module_id='game')])
        result=annotate(report(0x52e3e4),packet,checkpoint)
        source=result['frames'][0]['recovered_pascal']
        self.assertTrue(source['path'].endswith('DsCodegen.pas'))
        self.assertEqual('compiler-line',source['precision'])
        self.assertNotIn('recovered_pascal',annotate(report(0x52e322),packet,checkpoint)['frames'][0])
        self.assertNotIn('recovered_pascal',annotate(report(0xdeadbeef),packet,checkpoint)['frames'][0])
        with self.assertRaises(AssertionError):annotate(report(0x52e3e4),packet,dict(checkpoint,diagnostic_sha256='22'*32))

    def test_fault_ring_incomplete_slot_ignored(self):
        with tempfile.TemporaryDirectory() as name:
            path=Path(name)/'faults.bin';raw=fault_bytes();struct.pack_into('<I',raw,72,0xffffffff);path.write_bytes(raw)
            self.assertEqual([],decode.read_faults(path)[1])

    def test_no_steam_entry_preserves_native_game_code(self):
        original=(build.ROOT/'decomp/game/cossacks.exe').read_bytes()
        patched,report=build.patch_image(original,no_steam=True)
        self.assertTrue(report['steam_startup_disabled'])
        self.assertEqual(0x4f1a08,report['resume_entry'])
        md=capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_32)
        rows=list(md.disasm(bytes.fromhex(report['entry_stub']),0x400000+report['section_rva']))
        self.assertEqual('0x8f1a08',rows[-1].op_str)
        old,new=pefile.PE(data=original),pefile.PE(data=patched)
        self.assertEqual(old.sections[0].get_data(),new.sections[0].get_data())
        self.assertFalse(any(b'steam' in d.dll.lower() for d in new.DIRECTORY_ENTRY_IMPORT))


if __name__=='__main__':unittest.main(verbosity=2)
