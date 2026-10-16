"""Recovery-only FPU/dispatch and strict finally proof, including corrupt evidence."""
import struct
import unittest

from address_link import LinkFailure, prove_body
from graph_link import bounded_body
from test_address_link import FakePE


def finally_fixture(start=0x401000,runtime=0x403000):
    handler,continuation=start+31,start+38
    code=bytes.fromhex('558bec33c05568')+struct.pack('<I',handler)+bytes.fromhex('64ff30648920')
    code+=bytes.fromhex('33c05a595964891068')+struct.pack('<I',continuation)+b'\xc3'
    code+=b'\xe9'+struct.pack('<i',runtime-(handler+5))+bytes.fromhex('ebf85dc3')
    return code,FakePE([start+7,start+26],{start:code})


class ComplexRecoveryTests(unittest.TestCase):
    def test_integer_movsd_only_and_managed_local_finally_epilogues(self):
        code=bytes.fromhex('a5a5c3');pe=FakePE(constants={0x401000:code})
        self.assertEqual(bounded_body(pe,0x401000,0x401003,profile='recovery')[0],code)
        for raw in ('f20f1000c3','64a5c3'):
            code=bytes.fromhex(raw);pe=FakePE(constants={0x401000:code})
            with self.assertRaises(LinkFailure):
                bounded_body(pe,0x401000,0x401000+len(code),profile='recovery')
        original,_=finally_fixture()
        for suffix in ('8be55dc20400','8b45f45f5e5b8be55dc3'):
            code=original[:-2]+bytes.fromhex(suffix)
            pe=FakePE([0x401007,0x40101a],{0x401000:code})
            self.assertEqual(bounded_body(pe,0x401000,0x401000+len(code),profile='recovery',finally_handlers=[0x403000])[0],code)
        code=original[:-2]+bytes.fromhex('8be5415dc3')
        pe=FakePE([0x401007,0x40101a],{0x401000:code})
        with self.assertRaises(LinkFailure):
            bounded_body(pe,0x401000,0x401000+len(code),profile='recovery',finally_handlers=[0x403000])

    def test_x87_and_dynamic_calls_are_recovery_only(self):
        for raw in ('d900d808c3','d9e8d9fcc3','d9e8dfe09ec3','ffd0c3','8b10ff5214c3'):
            code=bytes.fromhex(raw);pe=FakePE(constants={0x401000:code})
            with self.subTest(raw=raw):
                got,_=bounded_body(pe,0x401000,0x401000+len(code),profile='recovery')
                self.assertEqual(got,code)
                self.assertEqual(prove_body(got,0x401000,pe,code,0x402000,FakePE(),{}),[])
                with self.assertRaises(LinkFailure):
                    bounded_body(pe,0x401000,0x401000+len(code))

    def test_fpu_width_opcode_rounding_and_virtual_slot_are_not_address_masks(self):
        for a,b in [('d900c3','dd00c3'),('d9e8d9fcc3','d9e8d9fac3'),('8b10ff5214c3','8b10ff5218c3'),('ffd0c3','ffd2c3')]:
            with self.subTest(a=a,b=b),self.assertRaises(LinkFailure):
                prove_body(bytes.fromhex(a),0x401000,FakePE(),bytes.fromhex(b),0x402000,FakePE(),{})

    def test_readonly_fpu_constants_require_equal_contents(self):
        a=bytes.fromhex('d905')+struct.pack('<I',0x403100)+b'\xc3'
        b=bytes.fromhex('d905')+struct.pack('<I',0x404100)+b'\xc3'
        ap=FakePE([0x401002],{0x401000:a,0x403100:struct.pack('<f',2.5)})
        bp=FakePE([0x402002],{0x404100:struct.pack('<f',2.5)})
        self.assertEqual(bounded_body(ap,0x401000,0x401007,profile='recovery')[0],a)
        proof=prove_body(a,0x401000,ap,b,0x402000,bp,{})
        self.assertTrue(proof[0]['evidence'].startswith('readonly_literal_'))
        bp.constants[0x404100]=struct.pack('<f',3.5)
        with self.assertRaisesRegex(LinkFailure,'unresolved_address_identity'):
            prove_body(a,0x401000,ap,b,0x402000,bp,{})

    def test_opaque_branches_absolute_dispatch_and_saved_fpu_environment_stay_blocked(self):
        for raw in ('ffe0','ff1500314000c3','d930c3','b800304000c3'):
            code=bytes.fromhex(raw);pe=FakePE(constants={0x401000:code})
            with self.subTest(raw=raw),self.assertRaises(LinkFailure):
                bounded_body(pe,0x401000,0x401000+len(code),profile='recovery')

    def test_finally_reaches_handler_cleanup_and_normal_continuation(self):
        a,ap=finally_fixture();b,bp=finally_fixture(0x402000,0x404000)
        got,fields=bounded_body(ap,0x401000,0x401028,profile='recovery',finally_handlers=[0x403000])
        self.assertEqual(got,a)
        proof=prove_body(a,0x401000,ap,b,0x402000,bp,{0x403000:0x404000},finally_handlers=[0x404000])
        self.assertEqual(sum(p['evidence']=='same_internal_instruction' for p in proof),3)
        self.assertEqual(sum(p['evidence']=='pinned_symbol_binding' for p in proof),1)
        with self.assertRaises(LinkFailure):
            bounded_body(ap,0x401000,0x401028)
        with self.assertRaises(LinkFailure):
            prove_body(a,0x401000,ap,b,0x402000,bp,{},finally_handlers=[0x404000])

    def test_finally_rejects_unpinned_runtime_missing_relocations_and_cut_bounds(self):
        code,pe=finally_fixture()
        for handlers in ([],[0x403001]):
            with self.subTest(handlers=handlers),self.assertRaises(LinkFailure):
                bounded_body(pe,0x401000,0x401028,profile='recovery',finally_handlers=handlers)
        for relocs in ([],[0x401007],[0x40101a]):
            broken=FakePE(relocs,{0x401000:code})
            with self.subTest(relocs=relocs),self.assertRaises(LinkFailure):
                bounded_body(broken,0x401000,0x401028,profile='recovery',finally_handlers=[0x403000])
        for end in (0x40101f,0x401027):
            with self.subTest(end=end),self.assertRaises(LinkFailure):
                bounded_body(pe,0x401000,end,profile='recovery',finally_handlers=[0x403000])

    def test_finally_rejects_changed_registration_segment_or_cleanup(self):
        code,_=finally_fixture()
        for offset,value in ((11,0x65),(37,0xf9),(24,0x18)):
            changed=bytearray(code);changed[offset]=value
            pe=FakePE([0x401007,0x40101a],{0x401000:bytes(changed)})
            with self.subTest(offset=offset),self.assertRaises(LinkFailure):
                bounded_body(pe,0x401000,0x401028,profile='recovery',finally_handlers=[0x403000])


if __name__=='__main__':unittest.main()
