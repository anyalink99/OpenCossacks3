"""Producer boundary tests for short Pascal records, including one-byte AnsiStrings."""
from pathlib import Path
import sys
import unittest
ROOT=Path(__file__).resolve().parents[3]
sys.path[:0]=[str(ROOT/'decomp/toolchain/c3'),str(ROOT/'decomp/experiments/fixed-map-bindings-127')]
from mixed_data_image import emit_source_strings, validate_string_ownership

class StringFields(unittest.TestCase):
    def setUp(self):
        self.data=bytes(16)
        self.field=dict(type='ShortString',text='A',offset=4,size=2)
    def emit(self,fields,ranges=((2,9),)):
        return emit_source_strings(dict(source_strings=fields),self.data,ranges)
    def test_registered_span_only(self):
        expected=self.data[:4]+b'\x01A'+self.data[6:]
        self.assertEqual(self.emit([self.field]),expected)
        self.assertEqual(self.emit([]),self.data)
        for changed in [dict(size=3),dict(offset=-1),dict(offset=15),dict(type='Bytes')]:
            with self.assertRaises(ValueError):self.emit([{**self.field,**changed}])
        with self.assertRaises(ValueError):self.emit([self.field,self.field])
        with self.assertRaises(ValueError):self.emit([self.field],[(4,5),(6,7)])
    def test_string_cannot_replace_installed_code(self):
        c=dict(file_offset=100,source_strings=[self.field])
        manifest=dict(chunks=[c],pascal_layers=[dict(functions=[dict(file_offset=104,size=4)])])
        with self.assertRaises(ValueError):validate_string_ownership(manifest)
        c['file_offset']=98
        validate_string_ownership(manifest)
    def test_one_character_string(self):
        f=dict(offset=1,size=10,type='AnsiString',text='X')
        self.assertEqual(self.emit([f],[(1,11)])[1:11],b'\xff'*4+b'\x01\0\0\0X\0')
if __name__=='__main__':unittest.main()
