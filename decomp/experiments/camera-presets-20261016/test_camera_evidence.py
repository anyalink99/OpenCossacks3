"""Reject corrupted managed-type evidence before binding a record descriptor."""
import struct
import unittest
from unittest.mock import patch

from build import managed_record_layout,p


class CameraEvidenceTests(unittest.TestCase):
    def layout(self,changes=None,missing=None):
        raw=bytearray(256)
        def pointer(offset,value):struct.pack_into('<I',raw,offset,0x406000+value)
        pointer(0,16)
        raw[16:19]=bytes([14,1,ord('T')])
        struct.pack_into('<II',raw,19,120,2)
        pointer(27,64);struct.pack_into('<I',raw,31,108)
        pointer(35,64);struct.pack_into('<I',raw,39,112)
        pointer(64,80);raw[80]=10
        for offset,value in (changes or {}).items():raw[offset:offset+len(value)]=value
        relocs={0x406000+x:3 for x in (0,27,35,64) if x!=missing}
        def read(_,va,size):
            offset=va-0x406000
            if not 0<=offset<=len(raw)-size:raise ValueError('Outside backed fixture')
            return bytes(raw[offset:offset+size])
        with patch('address_link.relocation_types',return_value=relocs),patch.object(p,'image_bytes',side_effect=read):
            return managed_record_layout(object(),0x406000)

    def test_type_pointer_chain_requires_all_relocations(self):
        for missing in (0,27,35,64):
            with self.subTest(missing=missing),self.assertRaises(AssertionError):self.layout(missing=missing)

    def test_wrong_kind_count_and_out_of_bounds_field_are_rejected(self):
        for changes in ({16:b'\x0a'},{80:b'\x0e'},{23:struct.pack('<I',100)},{31:struct.pack('<I',120)}):
            with self.subTest(changes=changes),self.assertRaises(AssertionError):self.layout(changes)

    def test_changed_size_offset_and_missing_field_cannot_match_native_layout(self):
        expected={'size':120,'managed_fields':[{'offset':108,'kind':'AnsiString'},{'offset':112,'kind':'AnsiString'}]}
        self.assertEqual(self.layout(),expected)
        for changes in ({19:struct.pack('<I',124)},{31:struct.pack('<I',104)},{23:struct.pack('<I',1)}):
            with self.subTest(changes=changes):self.assertNotEqual(self.layout(changes),expected)


if __name__=='__main__':unittest.main()
