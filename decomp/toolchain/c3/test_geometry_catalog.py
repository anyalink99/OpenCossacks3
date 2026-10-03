"""Geometry probe declarations and candidate gates, without compiling upstream."""
import unittest
from types import SimpleNamespace

from geometry_catalog import (conditional_interface, has_relocations,
                              public_headers, relocation_rvas, retention_probe,
                              structural_body, linked_body, literal_hits)


class GeometryCatalogTests(unittest.TestCase):
    @staticmethod
    def fake_image(base, code):
        return SimpleNamespace(OPTIONAL_HEADER=SimpleNamespace(ImageBase=base),
                               sections=[SimpleNamespace(VirtualAddress=0x1000,
                                                         Misc_VirtualSize=len(code))],
                               get_data=lambda rva,size: code[rva-0x1000:rva-0x1000+size])

    def test_literal_preserves_duplicate_native_addresses_as_ambiguity(self):
        native = self.fake_image(0x400000,bytes.fromhex('31c0c331c0c3'))
        probe = self.fake_image(0x500000,bytes.fromhex('31c0c39090909090'))
        functions = [{'ea':at,'size':3,'chunks':[[at,at+3]]} for at in (0x401000,0x401003)]
        symbol = {'address':0x501000,'symbol':'Probe.Zero','unit':'Probe'}
        boundary = {'address':0x501008,'symbol':'Probe.Next','unit':'Probe'}
        hits = literal_hits(native,probe,functions,[symbol],[symbol,boundary])
        self.assertEqual(hits[0]['matches'][0]['native_addresses'],[0x401000,0x401003])
        self.assertTrue(hits[0]['ambiguous'])

    def test_literal_rejects_dead_native_suffix_not_in_independent_probe_span(self):
        native = self.fake_image(0x400000,bytes.fromhex('31c0c390'))
        probe = self.fake_image(0x500000,bytes.fromhex('31c0c39090909090'))
        functions = [{'ea':0x401000,'size':4,'chunks':[[0x401000,0x401004]]}]
        symbol = {'address':0x501000,'symbol':'Probe.Zero','unit':'Probe'}
        boundary = {'address':0x501008,'symbol':'Probe.Next','unit':'Probe'}
        self.assertEqual(literal_hits(native,probe,functions,[symbol],[symbol,boundary]),[])

    def test_structural_masks_calls_but_keeps_scalar_constants_and_registers(self):
        ranges = [(0x400000,0x500000)]
        first = bytes.fromhex('e8fb0f000083c002c3')
        second = bytes.fromhex('e8fb1f000083c002c3')
        a = structural_body(first,0x401000,ranges,set(),0x400000)
        b = structural_body(second,0x401000,ranges,set(),0x400000)
        self.assertEqual(a[0],b[0])
        self.assertNotEqual(a[1],b[1])
        scalar = structural_body(second.replace(b'\x02',b'\x03'),0x401000,ranges,set(),0x400000)
        self.assertNotEqual(a[0],scalar[0])
        self.assertEqual(a[1][0]['kind'],'direct_call')

    def test_structural_image_operands_require_relocation_and_stay_unresolved(self):
        ranges = [(0x400000,0x500000)]
        a = bytes.fromhex('a100004800c3')
        b = bytes.fromhex('a100004900c3')
        self.assertIsNone(structural_body(a,0x401000,ranges,set(),0x400000))
        first = structural_body(a,0x401000,ranges,{0x1001},0x400000)
        second = structural_body(b,0x401000,ranges,{0x1001},0x400000)
        self.assertEqual(first[0],second[0])
        self.assertNotEqual(first[1],second[1])
        self.assertEqual(first[1][0]['target'],0x480000)

    def test_structural_rejects_open_cfg_and_unreachable_suffix(self):
        self.assertIsNone(structural_body(bytes.fromhex('eb7fc3'),0x401000,[],set(),0x400000))
        self.assertIsNone(structural_body(bytes.fromhex('c390'),0x401000,[],set(),0x400000))

    def test_linked_span_follows_branch_past_early_return_and_excludes_padding(self):
        code = bytes.fromhex('85c07401c3c39090')
        probe = SimpleNamespace(OPTIONAL_HEADER=SimpleNamespace(ImageBase=0x400000),
                                get_data=lambda rva,size: code[rva-0x1000:rva-0x1000+size])
        self.assertEqual(linked_body(probe,0x401000,0x401008),code[:6])
        self.assertIsNone(linked_body(probe,0x401000,0x401005))

    def test_d7_excludes_unavailable_conditional_overloads(self):
        text = '''unit Probe; interface
{$IFDEF FPC_HAS_TYPE_EXTENDED}
function MinFloat(A, B: Extended): Extended;
{$ENDIF}
{$IFNDEF GEOMETRY_NO_ASM}
function Round(A: Single): Integer;
{$ELSE}
function Round(A: Extended): Int64;
{$ENDIF}
{$IFNDEF FPC}
procedure DelphiOnly;
{$ENDIF}
implementation
end.'''
        headers, counts = public_headers(text)
        self.assertEqual([h['name'] for h in headers], ['Round', 'DelphiOnly'])
        self.assertIn('Single', headers[0]['heading'])
        self.assertEqual(counts['round'], 1)

    def test_unknown_and_unbalanced_conditions_fail_closed(self):
        for text in ('{$IFDEF OTHER}{$ENDIF}', '{$ENDIF}', '{$ELSE}',
                     '{$IFDEF FPC}', '{$IFDEF FPC}{$ELSE}{$ELSE}{$ENDIF}'):
            with self.subTest(text=text), self.assertRaises(ValueError):
                conditional_interface(text)

    def test_nested_conditions_keep_parent_state(self):
        text = '{$IFDEF FPC}bad{$IFNDEF GEOMETRY_NO_ASM}also bad{$ENDIF}'
        text += '{$ELSE}good{$IFDEF FPC_HAS_TYPE_EXTENDED}bad{$ENDIF}{$ENDIF}'
        self.assertEqual(conditional_interface(text), 'good')

    def test_typed_anchors_retain_each_overload_and_remove_simple_defaults(self):
        headers, _ = public_headers('''interface
function Make(A: Single; W: Single = 0): Single;
function Make(A: Double): Double;
implementation
end.''')
        probe = retention_probe(headers)
        self.assertIn('TTarget0000 = function(A: Single; W: Single): Single;', probe)
        self.assertIn('TTarget0001 = function(A: Double): Double;', probe)
        self.assertEqual(probe.count('Target := GLVectorGeometry.Make;'), 2)

    def test_relocation_lookup_uses_half_open_span_and_ignores_padding(self):
        pe = SimpleNamespace(DIRECTORY_ENTRY_BASERELOC=[SimpleNamespace(entries=[
            SimpleNamespace(rva=20, type=3), SimpleNamespace(rva=10, type=3),
            SimpleNamespace(rva=5, type=0), SimpleNamespace(rva=20, type=3)])])
        relocs = relocation_rvas(pe)
        self.assertEqual(relocs, [10, 20])
        self.assertFalse(has_relocations(relocs, 5, 5))
        self.assertTrue(has_relocations(relocs, 10, 1))
        self.assertFalse(has_relocations(relocs, 11, 9))
        self.assertTrue(has_relocations(relocs, 11, 10))
        self.assertFalse(has_relocations([], 0, 100))


if __name__ == '__main__':
    unittest.main()
