import sys
from pathlib import Path
import unittest

sys.path.insert(0,str(Path(__file__).resolve().parents[3]/'tools'))
from recovery_storage import Archive, assignments, source_index, checked
from predict import HOME, RECEIPT


class DeclarationTests(unittest.TestCase):
    def test_global_and_local_shadow(self):
        raw=b"""unit U;
implementation
var
  Shared, Other: Cardinal;
  Default: Pointer = nil;
procedure Write(Shared: Cardinal);
var
  Other: Pointer;
begin
  Shared := 4;
  U.Shared := 5;
  Other := nil;
end;
end."""
        decl,routines=source_index(raw)
        self.assertEqual(set(decl),{'shared','other','default'})
        self.assertEqual(len(decl['other']),1)
        self.assertEqual([r['rhs'] for r in assignments(routines['write'],'U','U','Shared')],['5'])
        self.assertEqual(assignments(routines['write'],'U','U','Other'),[])
        self.assertEqual([r['rhs'] for r in assignments(routines['write'],'U','External','Shared')],['5'])

    def test_overload_and_comments(self):
        raw=b"""implementation
var
  { Masked: Integer; }
  Real: Cardinal;
procedure SetIt;
begin
  Real := 1;
end;
procedure SetIt(Value: Integer);
begin
  Real := Value;
end;
"""
        decl,routines=source_index(raw)
        self.assertEqual(set(decl),{'real'})
        self.assertFalse(assignments(routines['setit'],'U','U','Real'))

    def test_changed_receipt(self):
        with self.assertRaisesRegex(ValueError,'digest differs'):
            checked(Path(__file__),'0'*64)


class ArchivedBindingTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.archive=Archive(HOME,RECEIPT)

    def test_swapped_cells(self):
        q=self.archive.query('Controls.DoDragOver',0x4c6b94,0x9000ac)
        self.assertNotEqual(q['status'],'corroborated_candidate')
        self.assertFalse(q['consumer_site'])

    def test_map_alias(self):
        names=self.archive.reverse[2,0x4c6b94]
        names.add('AnotherUnit.DragObject')
        try:
            q=self.archive.query('Controls.DoDragOver',0x4c6b94,0x900090)
            self.assertEqual(q['status'],'ambiguous')
        finally:
            names.remove('AnotherUnit.DragObject')

    def test_bss_and_same_writer(self):
        q=self.archive.query('Graphics.InitScreenLogPixels',0x4c689c,0x8ffd58)
        self.assertEqual(q['status'],'unresolved')
        self.assertTrue(q['consumer_site'])
        api_writes=[s for s in q['sites'] if s.get('value',{}).get('api')=='GetDeviceCaps']
        self.assertEqual({s['owner'] for s in api_writes},{'Graphics.InitScreenLogPixels'})


if __name__=='__main__':
    unittest.main()
