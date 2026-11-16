"""Independent proof-gate regressions: addresses are not arbitrary byte masks."""
from types import SimpleNamespace as NS
import struct
import unittest

from address_link import (LinkFailure, address_fields, closed_cfg, decode,
                          prove_body, replay_link, sha)


class FakePE:
    def __init__(self, relocs=(), constants=None):
        self.OPTIONAL_HEADER = NS(ImageBase=0x400000)
        self.sections = [NS(VirtualAddress=0x1000, Misc_VirtualSize=0x5000,
                            SizeOfRawData=0x5000, Characteristics=0x60000020),
                         NS(VirtualAddress=0x6000, Misc_VirtualSize=0x1000,
                            SizeOfRawData=0x1000, Characteristics=0xc0000040)]
        self.DIRECTORY_ENTRY_BASERELOC = [NS(entries=[NS(rva=r-0x400000, type=3) for r in relocs])]
        self.constants = constants or {}

    def get_section_by_rva(self, rva):
        return next((s for s in self.sections if s.VirtualAddress <= rva <
                     s.VirtualAddress + s.Misc_VirtualSize), None)

    def get_data(self, rva, size):
        return self.constants.get(rva+0x400000, b'')[:size]


def call(start, target):
    return b'\xe8' + struct.pack('<i', target - (start+5)) + b'\xc3'


class AddressLinkTests(unittest.TestCase):
    def test_call_needs_a_binding_not_just_a_mask(self):
        a, b = call(0x401000,0x403000), call(0x402000,0x404000)
        with self.assertRaisesRegex(LinkFailure,'unresolved_address_identity'):
            prove_body(a,0x401000,FakePE(),b,0x402000,FakePE(),{})
        patches = prove_body(a,0x401000,FakePE(),b,0x402000,FakePE(),{0x403000:0x404000})
        self.assertEqual(patches[0]['native_target'],0x404000)

    def test_wrong_binding_cannot_hide_in_normalized_bytes(self):
        with self.assertRaisesRegex(LinkFailure,'unresolved_address_identity'):
            prove_body(call(0x401000,0x403000),0x401000,FakePE(),
                       call(0x402000,0x404000),0x402000,FakePE(),{0x403000:0x405000})

    def test_scalar_and_register_differences_are_not_relocated(self):
        for other in ('b802000000c3','bb01000000c3'):
            with self.assertRaisesRegex(LinkFailure,'non_address_bytes_differ'):
                prove_body(bytes.fromhex('b801000000c3'),0x401000,FakePE(),
                           bytes.fromhex(other),0x402000,FakePE(),{})

    def test_internal_branch_to_same_instruction_is_proven(self):
        code=bytes.fromhex('31c085c0740240c3c3')
        patches=prove_body(code,0x401000,FakePE(),code,0x402000,FakePE(),{})
        self.assertEqual(patches[0]['evidence'],'same_internal_instruction')

    def test_image_address_requires_pe_relocation(self):
        with self.assertRaisesRegex(LinkFailure,'without_relocation'):
            prove_body(bytes.fromhex('a100604000c3'),0x401000,FakePE(),
                       bytes.fromhex('a108604000c3'),0x402000,FakePE(),{0x406000:0x406008})

    def test_global_interior_requires_declared_typed_span(self):
        a,b=bytes.fromhex('a102604000c3'),bytes.fromhex('a112604000c3')
        left,right=FakePE([0x401001]),FakePE([0x402001])
        with self.assertRaisesRegex(LinkFailure,'unresolved_address_identity'):
            prove_body(a,0x401000,left,b,0x402000,right,{0x406000:0x406010})
        patches=prove_body(a,0x401000,left,b,0x402000,right,{0x406000:0x406010},
                           [{'rebuilt':0x406000,'native':0x406010,'size':8}])
        self.assertEqual(patches[0]['evidence'],'typed_symbol_span_8')
        with self.assertRaisesRegex(LinkFailure,'unresolved_address_identity'):
            prove_body(a,0x401000,left,b,0x402000,right,{0x406000:0x406010},
                       [{'rebuilt':0x406000,'native':0x406010,'size':4}])

    def test_equal_writable_values_do_not_prove_storage_identity(self):
        a,b=bytes.fromhex('a100604000c3'),bytes.fromhex('a108604000c3')
        with self.assertRaisesRegex(LinkFailure,'unresolved_address_identity'):
            prove_body(a,0x401000,FakePE([0x401001],{0x406000:b'\0'*4}),
                       b,0x402000,FakePE([0x402001],{0x406008:b'\0'*4}),{})

    def test_span_checks_full_write_width_and_readonly_values_cannot_prove_writes(self):
        a,b=bytes.fromhex('a302604000c3'),bytes.fromhex('a312604000c3')
        with self.assertRaisesRegex(LinkFailure,'unresolved_address_identity'):
            prove_body(a,0x401000,FakePE([0x401001]),b,0x402000,FakePE([0x402001]),{},
                [{'rebuilt':0x406000,'native':0x406010,'size':4}])
        a,b=bytes.fromhex('a300504000c3'),bytes.fromhex('a310504000c3')
        with self.assertRaisesRegex(LinkFailure,'unresolved_address_identity'):
            prove_body(a,0x401000,FakePE([0x401001],{0x405000:b'\x42'*4}),
                b,0x402000,FakePE([0x402001],{0x405010:b'\x42'*4}),{})

    def test_readonly_scalar_literal_can_be_bound_by_its_full_read_width(self):
        a,b=bytes.fromhex('a100504000c3'),bytes.fromhex('a110504000c3')
        patches=prove_body(a,0x401000,FakePE([0x401001],{0x405000:b'\x42'*4}),
                           b,0x402000,FakePE([0x402001],{0x405010:b'\x42'*4}),{})
        self.assertTrue(patches[0]['evidence'].startswith('readonly_literal_'))

    def test_dead_suffix_and_branch_into_instruction_rejected(self):
        for code in (bytes.fromhex('c390'),bytes.fromhex('ebff')):
            with self.assertRaises(LinkFailure):
                prove_body(code,0x401000,FakePE(),code,0x402000,FakePE(),{})

    def test_exception_continuation_requires_identified_finally_and_relocated_entry(self):
        # Entry pushes handler VA, RET transfers normally to an internal return
        # address, EH runtime uses a short backward cleanup JMP after its thunk.
        start=0x401000
        code=b'\x68'+struct.pack('<I',start+10)+b'\x68'+struct.pack('<I',start+17)
        code+=b'\xe9'+struct.pack('<i',0x403000-(start+15))+b'\xeb\x00\xc3'
        pe=FakePE([start+1,start+6])
        rows=decode(code,start)
        fields=address_fields(rows,start,pe)
        with self.assertRaises(LinkFailure):
            closed_cfg(rows,start,fields)
        # Positive finally fixture tested separately below: this forward JMP is
        # intentionally invalid even when the runtime name matches.
        with self.assertRaises(LinkFailure):
            closed_cfg(rows,start,fields,[0x403000])

    def test_replay_proof_allows_scalar_edit_but_never_new_call_destination(self):
        a=bytes.fromhex('b801000000')+call(0x401005,0x403000)
        b=bytes.fromhex('b801000000')+call(0x402005,0x404000)
        patches=prove_body(a,0x401000,FakePE(),b,0x402000,FakePE(),{0x403000:0x404000})
        proof={'compiled_sha256':sha(a),'compiled_va':0x401000,'native_va':0x402000,'size':len(a),
               'native_sha256':sha(b),'instruction_sizes':[i.size for i in decode(a,0x401000)],
               'patches':patches}
        self.assertEqual(replay_link(a,0x401000,FakePE(),0x402000,proof),b)
        with self.assertRaisesRegex(LinkFailure,'native_body_placement_changed'):
            replay_link(a,0x401000,FakePE(),0x402001,proof)
        changed=a[:1]+b'\x02'+a[2:]
        with self.assertRaisesRegex(LinkFailure,'compiled_body_changed'):
            replay_link(changed,0x401000,FakePE(),0x402000,proof)
        self.assertEqual(replay_link(changed,0x401000,FakePE(),0x402000,proof,True)[1],2)
        redirected=a[:5]+call(0x401005,0x403010)
        with self.assertRaisesRegex(LinkFailure,'edited_address_operands_changed'):
            replay_link(redirected,0x401000,FakePE(),0x402000,proof,True)

    def test_positive_delphi_finally_entry_and_backward_continuation(self):
        start=0x401000
        # Normal entry reaches cleanup/RET. A relocated pointer independently
        # roots the EH thunk; HandleFinally's trailing backward JMP rejoins it.
        code=b'\x68'+struct.pack('<I',start+7)+b'\x58\xc3'
        code+=b'\xe9'+struct.pack('<i',0x403000-(start+12))+b'\xeb\xf7'
        pe=FakePE([start+1])
        rows=decode(code,start)
        fields=address_fields(rows,start,pe)
        closed_cfg(rows,start,fields,[0x403000])
        with self.assertRaisesRegex(LinkFailure,'unreachable_body_bytes'):
            closed_cfg(rows,start,fields,[])

    def test_positive_delphi_near_finally_requires_backward_continuation(self):
        start=0x401000
        prefix=b'\x68'+struct.pack('<I',start+7)+b'\x58\xc3'
        thunk=b'\xe9'+struct.pack('<i',0x403000-(start+12))
        near=b'\xe9'+struct.pack('<i',(start+5)-(start+17))
        pe=FakePE([start+1])
        code=prefix+thunk+near
        rows=decode(code,start);fields=address_fields(rows,start,pe)
        closed_cfg(rows,start,fields,[0x403000])
        with self.assertRaisesRegex(LinkFailure,'unreachable_body_bytes'):
            closed_cfg(rows,start,fields,[])
        forward=b'\xe9'+struct.pack('<i',(start+12)-(start+17))
        # The continuation must jump strictly before the handler thunk.
        code=prefix+thunk+forward
        rows=decode(code,start);fields=address_fields(rows,start,pe)
        with self.assertRaisesRegex(LinkFailure,'unreachable_body_bytes'):
            closed_cfg(rows,start,fields,[0x403000])


if __name__=='__main__':
    unittest.main()
