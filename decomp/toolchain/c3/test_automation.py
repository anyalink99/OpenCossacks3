"""Regression gates for batch generators, CPU plans and grown PE bodies."""
from pathlib import Path
import struct
import unittest

from address_link import LinkFailure, load_pe, sha
from behavior_batch import graph_fixture, primitive_safe
from out_of_line import append_code_section, check_entry, place_leaf
from primitive_recovery import generate_source, recognize
from test_address_link import FakePE
from test_fixed_image import fixture


class PrimitiveTests(unittest.TestCase):
    def test_packed_record_getter_preserves_exact_field_offset(self):
        value=recognize(bytes.fromhex('8b8034120000c3'),0x401000,FakePE())
        self.assertEqual(value['kind'],'field_get')
        self.assertEqual(value['field']['offset'],0x1234)
        source=generate_source([{'name':'sub_00401000','va':0x401000,'template':value}])['C3NativePrimitives.pas']
        self.assertIn('packed record',source)
        self.assertIn('array[0..4659] of Byte',source)
        self.assertNotIn('Cardinal(A)',source)

    def test_unrecognized_body_is_not_truncated_at_ret(self):
        self.assertIsNone(recognize(bytes.fromhex('31c040c3'),0x401000,FakePE()))
        self.assertIsNone(recognize(bytes.fromhex('c390'),0x401000,FakePE()))
        self.assertIsNone(recognize(bytes.fromhex('c20400'),0x401000,FakePE()))

    def test_generator_rejects_absolute_image_reference(self):
        self.assertIsNone(recognize(bytes.fromhex('b800504000c3'),0x401000,FakePE()))

    def test_pointer_chain_is_real_pascal_not_embedded_assembly(self):
        template=recognize(bytes.fromhex('8b40048b400cc3'),0x401000,FakePE())
        self.assertEqual(template['kind'],'field_chain')
        self.assertEqual(len(template['fields']),2)
        self.assertIn('Pointer(PC3Field32_0004(A)^.Value)',template['body'])
        source=generate_source([{'name':'sub_00401000','va':0x401000,'template':template}])['C3NativePrimitives.pas']
        self.assertNotIn('asm',source)

    def test_constant_field_assignments_preserve_widths_and_order(self):
        template=recognize(bytes.fromhex('c6401500c6401401c3'),0x401000,FakePE())
        self.assertEqual(template['kind'],'constant_field_set')
        self.assertEqual([f['offset'] for f in template['fields']],[21,20])
        self.assertIn('Value := $1;',template['body'])

    def test_indexed_or_partial_pointer_chain_is_not_synthesized(self):
        for code in ('8b40048b0490c3','8a40048b400cc3'):
            self.assertIsNone(recognize(bytes.fromhex(code),0x401000,FakePE()))

    def test_worker_rejects_partial_register_corrupting_owned_pointer(self):
        for code in ('88d08b00c3','6689d08b00c3'):
            with self.assertRaisesRegex(LinkFailure,'memory_base_not_owned'):
                primitive_safe(bytes.fromhex(code),0x401000,FakePE(),True)

    def test_worker_tracks_pointer_copy_and_constant_offset(self):
        self.assertEqual(primitive_safe(bytes.fromhex('89c283c2108b02c3'),0x401000,FakePE(),True),20)

    def test_pointer_chain_requires_explicit_owned_fixture(self):
        code=bytes.fromhex('8b40048b400cc3')
        template=recognize(code,0x401000,FakePE())
        fixups,size=graph_fixture(template)
        self.assertEqual(fixups,{4:16})
        self.assertEqual(size,32)
        self.assertEqual(primitive_safe(code,0x401000,FakePE(),True,fixups),32)
        with self.assertRaisesRegex(LinkFailure,'memory_base_not_owned'):
            primitive_safe(code,0x401000,FakePE(),True)

    def test_worker_rejects_unowned_and_negative_memory(self):
        for code in ('8b02c3','8b40fcc3','558becc3','e800000000c3'):
            with self.assertRaises(LinkFailure):
                primitive_safe(bytes.fromhex(code),0x401000,FakePE(),True)


class OutOfLineTests(unittest.TestCase):
    def setUp(self):
        self.code=bytes.fromhex('b801000000c3')
        # The shared fixture appends a one-byte sentinel beyond .text. For
        # this test the overlay is intentionally removed; its rejection has
        # a separate negative fixture below.
        self.data=fixture(self.code)[:1024]
        self.index={'ranges':{'4198400':{'chunks':[{'start':0x401000,'end':0x401006}]}}}
        self.row={'va':0x401000,'size':6,'file_offset':512,'baseline_sha256':sha(self.code)}

    def test_new_rx_section_keeps_old_sections_and_entry_point(self):
        result,section=append_code_section(self.data,self.code)
        old,new=load_pe(self.data),load_pe(bytes(result))
        self.assertEqual(new.OPTIONAL_HEADER.AddressOfEntryPoint,old.OPTIONAL_HEADER.AddressOfEntryPoint)
        self.assertEqual(new.sections[0].get_data(),old.sections[0].get_data())
        self.assertEqual(section['va'],0x402000)
        self.assertEqual(new.sections[-1].Characteristics,0x60000020)
        self.assertEqual(new.get_data(0x2000,len(self.code)),self.code)

    def test_occupied_header_and_overlay_fail_closed(self):
        damaged=bytearray(self.data)
        damaged[0x1a0]=1  # second section header slot
        for data in (bytes(damaged),self.data+b'overlay'):
            with self.assertRaises(ValueError):
                append_code_section(data,self.code)

    def test_entry_thunk_targets_full_grown_body(self):
        grown=bytes.fromhex('b801000000b902000000c3')
        result,proof=place_leaf(self.data,self.index,self.row,grown,False)
        self.assertEqual(result[512],0xe9)
        target=0x401005+struct.unpack_from('<i',result,513)[0]
        self.assertEqual(target,proof['section']['va'])
        self.assertEqual(result[517],0x90)
        self.assertEqual(load_pe(result).get_data(target-0x400000,len(grown)),grown)
        self.assertFalse(proof['entry_checks']['unknown_indirect_entries_proven_absent'])

    def test_short_entry_and_known_interior_branch_rejected(self):
        with self.assertRaisesRegex(LinkFailure,'entry_slot_shorter'):
            check_entry(load_pe(self.data),self.index,0x401000,4)
        data=bytearray(self.data)
        data[528:534]=b'\xe9'+struct.pack('<i',0x401002-0x401015)+b'\xc3'
        index={'ranges':{**self.index['ranges'],'4198416':{'chunks':[{'start':0x401010,'end':0x401016}]}}}
        with self.assertRaisesRegex(LinkFailure,'known_branch_enters_body_interior'):
            check_entry(load_pe(bytes(data)),index,0x401000,6)

    def test_original_slot_must_be_hash_pinned(self):
        row={**self.row,'baseline_sha256':'wrong'}
        with self.assertRaisesRegex(ValueError,'Baseline entry bytes changed'):
            place_leaf(self.data,self.index,row,self.code,False)


if __name__=='__main__':
    unittest.main()
