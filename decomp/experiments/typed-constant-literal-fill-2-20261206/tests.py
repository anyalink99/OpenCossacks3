"""Tests of the typed-constant literal block code-fill rule (rule.py, kinds.py, verify.py --inventory).

python tests.py
"""
import json
from pathlib import Path
import struct
import sys
import tempfile
import unittest

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import kinds  # noqa: E402
import rule  # noqa: E402

LIT = kinds.LITERAL_EVIDENCE
TYPED = kinds.TYPED_EVIDENCE[0]
PROP = kinds.PROPINFO_EVIDENCE[0]


def obj(text):
    return b'\xff\xff\xff\xff' + struct.pack('<I', len(text)) + text + b'\x00'


class Kinds(unittest.TestCase):
    def test_following_literal_refcount(self):
        self.assertTrue(kinds.following(dict(kind='source_owned_data', evidence=LIT,
                                             symbol='Table_008F599C[0].references')))

    def test_following_refuses_other_items(self):
        self.assertFalse(kinds.following(dict(kind='source_owned_data', evidence=LIT, symbol='Table_008F599C[0].length')))
        self.assertFalse(kinds.following(dict(kind='source_owned_data', evidence=TYPED,
                                              symbol='Table_008F599C[0].references')))
        self.assertFalse(kinds.following(dict(kind='installed_pascal', name='X')))

    def test_following_other_literal_producers(self):
        clp7 = 'decomp/experiments/compiled-literal-pools-7-20261204/proof.json'
        tcs = 'decomp/experiments/typed-constant-string-objects-1-20261205/proof.json'
        self.assertTrue(kinds.following(dict(kind='source_owned_data', evidence=clp7,
                                             symbol='literal@00875004.lit:TangentAttribName+0@0087500c')))
        self.assertTrue(kinds.following(dict(kind='source_owned_data', evidence=tcs,
                                             symbol='SysUtils.HexDisplayPrefix.literal (whole field: dd -1, 1)')))
        # address-read pool pieces of the same family and other items are not typed-constant literal objects
        self.assertFalse(kinds.following(dict(kind='source_owned_data', evidence=clp7,
                                              symbol='literal@00875004.sub_00875000')))
        self.assertFalse(kinds.following(dict(kind='source_owned_data', evidence=TYPED,
                                              symbol='literal@00875004.lit:TangentAttribName+0@0087500c')))

    def test_preceding_class_metadata_witness(self):
        self.assertEqual(kinds.preceding(dict(kind='source_owned_data',
                                              evidence='decomp/experiments/class-metadata-witness-26-20261205/proof.json',
                                              source='decomp/recovered/class_metadata_witness_31w/chunk_004c1005.asm')),
                         'struct')

    def test_preceding_struct(self):
        self.assertEqual(kinds.preceding(dict(kind='source_owned_data', evidence=TYPED)), 'struct')
        self.assertEqual(kinds.preceding(dict(kind='source_owned_data', evidence=PROP)), 'struct')
        self.assertEqual(kinds.preceding(dict(kind='source_owned_data', evidence='x', source='asm/vmt.asm')), 'struct')

    def test_preceding_refuses_literals_code_and_unowned(self):
        self.assertIsNone(kinds.preceding(dict(kind='source_owned_data', evidence=LIT, symbol='Table_1[0].payload')))
        self.assertIsNone(kinds.preceding(dict(kind='installed_pascal', name='Get')))
        self.assertIsNone(kinds.preceding(dict(kind='retained_original_or_unassigned')))

    def test_literal_at(self):
        image = b'\x90' + obj(b'Alpha') + b'\x00\x00'
        self.assertEqual(kinds.literal_at(image, 1), 5)
        self.assertIsNone(kinds.literal_at(image, 0))
        self.assertIsNone(kinds.literal_at(b'\xff\xff\xff\xff\x03\x00\x00\x00ab\x00\x00', 0))


class Rule(unittest.TestCase):
    manifest = dict(pascal=dict(functions=[dict(va=0x1000, size=0x10), dict(va=0x1020, size=8)]))

    def test_gap_after_data(self):
        out = rule.gaps([dict(file_offset=5, va=0x1015, size=3)], self.manifest)
        self.assertEqual(out[0][4], b'\x8d\x40\x00')

    def test_refuses_unaligned_end(self):
        with self.assertRaises(ValueError):
            rule.gaps([dict(file_offset=5, va=0x1014, size=3)], self.manifest)

    def test_refuses_procedure_after(self):
        with self.assertRaises(ValueError):
            rule.gaps([dict(file_offset=5, va=0x101e, size=2)], self.manifest)

    def test_refuses_gap_inside_code(self):
        with self.assertRaises(ValueError):
            rule.gaps([dict(file_offset=5, va=0x100f, size=1)], self.manifest)


class InventoryCheck(unittest.TestCase):
    def run_check(self, prev_owner, next_owner, image, gap_at, pad, symbol='Delphi code fill before the typed-constant literal block'):
        import verify
        owners = [prev_owner, dict(kind='source_owned_data', symbol=symbol), next_owner]
        ranges = [(0, gap_at, 'source_owned_data', 0), (gap_at, gap_at + pad, 'source_owned_data', 1),
                  (gap_at + pad, len(image), 'source_owned_data', 2)]
        with tempfile.TemporaryDirectory() as tmp:
            tmp = Path(tmp)
            head = ('file_start,file_end,bytes,va_start,section,physical_kind,build_origin,source_availability,'
                    'system_hint,attribution_tier,owner_id\n')
            (tmp / 'physical-ranges.csv').write_text(head + ''.join(
                '%s,%s,%d,%s,CODE,x,y,%s,z,0,%d\n' % (hex(a), hex(b), b - a, hex(a + 0x1000), av, o)
                for a, b, av, o in ranges))
            (tmp / 'owners.json').write_text(json.dumps(owners))
            (tmp / 'r/decomp/game').mkdir(parents=True)
            (tmp / 'r/decomp/game/cossacks.exe').write_bytes(image)
            (tmp / 'selection.json').write_text(json.dumps([dict(
                file_offset=gap_at, va=gap_at + 0x1000, size=pad, prev_symbol='', next_symbol=next_owner.get('symbol'),
                next=gap_at + pad + 0x1000)]))
            old = verify.physical.HERE, verify.physical.ROOT
            try:
                verify.physical.HERE, verify.physical.ROOT = tmp, tmp / 'r'
                verify.inventory_check(tmp)
                return True
            except SystemExit:
                return False
            finally:
                verify.physical.HERE, verify.physical.ROOT = old

    def case(self, prev=None, nxt=None, literal=True):
        image = b'\x01A\x00' + b'\x90' + (obj(b'Alpha') if literal else b'\x00' * 14) + b'\x00\x00'
        prev = prev or dict(kind='source_owned_data', evidence=PROP, symbol='X.A.name')
        nxt = nxt or dict(kind='source_owned_data', evidence=LIT, symbol='Table_008F599C[0].references')
        return self.run_check(prev, nxt, image, 3, 1)

    def test_accepted(self):
        self.assertTrue(self.case())

    def test_refuses_literal_before(self):
        self.assertFalse(self.case(prev=dict(kind='source_owned_data', evidence=LIT, symbol='Table_1[2].terminator')))

    def test_refuses_other_following_item(self):
        self.assertFalse(self.case(nxt=dict(kind='source_owned_data', evidence=TYPED, symbol='tkClass.X.self')))

    def test_refuses_without_native_literal(self):
        self.assertFalse(self.case(literal=False))


if __name__ == '__main__':
    unittest.main()
