"""Tests of the typed-constant literal block zero-tail rule (rule.py, kinds.py, verify.py --inventory).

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
SYMBOL = 'Delphi zero fill after the typed-constant literal block before the procedure at %08X'


def obj(text):
    return b'\xff\xff\xff\xff' + struct.pack('<I', len(text)) + text + b'\x00'


class Kinds(unittest.TestCase):
    def test_preceding_terminator(self):
        self.assertTrue(kinds.preceding(dict(kind='source_owned_data', evidence=LIT, symbol='Table_008F5A9C[1].terminator')))

    def test_preceding_refuses_other_items(self):
        self.assertFalse(kinds.preceding(dict(kind='source_owned_data', evidence=LIT, symbol='Table_008F5A9C[1].payload')))
        self.assertFalse(kinds.preceding(dict(kind='source_owned_data', evidence='x', symbol='Table_008F5A9C[1].terminator')))
        self.assertFalse(kinds.preceding(dict(kind='installed_pascal', name='Get')))

    def test_following_installed_procedure_only(self):
        self.assertTrue(kinds.following(dict(kind='installed_pascal', name='Create')))
        self.assertFalse(kinds.following(dict(kind='source_owned_data', evidence=LIT, symbol='Table_1[0].references')))

    def test_literal_end(self):
        image = b'\x90' + obj(b'Alpha') + b'\x00\x00'
        self.assertEqual(kinds.literal_end(image, 15), (1, 5))
        self.assertEqual(kinds.literal_end(b'\x00' * 3 + obj(b''), 12), (3, 0))
        self.assertIsNone(kinds.literal_end(image, 14))
        self.assertIsNone(kinds.literal_end(b'\xff\xff\xff\xff\x03\x00\x00\x00ab\x00', 11))


class Rule(unittest.TestCase):
    manifest = dict(pascal=dict(functions=[dict(va=0x1000, size=0x10), dict(va=0x1018, size=8)]))

    def test_zero_tail_of_every_length(self):
        for size in (1, 2, 3):
            out = rule.gaps([dict(file_offset=5, va=0x1018 - size, size=size)], self.manifest)
            self.assertEqual(out[0][4], bytes(size))
            self.assertEqual(out[0][3], SYMBOL % 0x1018)

    def test_refuses_unaligned_end(self):
        with self.assertRaises(ValueError):
            rule.gaps([dict(file_offset=5, va=0x1014, size=3)], self.manifest)

    def test_refuses_without_procedure_after(self):
        with self.assertRaises(ValueError):
            rule.gaps([dict(file_offset=5, va=0x1013, size=1)], self.manifest)

    def test_refuses_gap_inside_code(self):
        manifest = dict(pascal=dict(functions=[dict(va=0x1000, size=0x17), dict(va=0x1018, size=8)]))
        with self.assertRaises(ValueError):
            rule.gaps([dict(file_offset=5, va=0x1016, size=2)], manifest)

    def test_fields_are_zero_rows(self):
        out = rule.fields(lambda p: json.dumps([dict(file_offset=0x15, va=0x1015, size=3)]).encode(), self.manifest)
        self.assertEqual(out, [(0x15, SYMBOL % 0x1018, 'typed_constant_block_zero_tail', bytes(3), 'db 0x00, 0x00, 0x00')])


class InventoryCheck(unittest.TestCase):
    def run_check(self, prev_owner, next_owner, image, symbol=SYMBOL % 0x1010, next_kind='installed_pascal'):
        import verify
        lit_end = 1 + len(obj(b'Alpha'))
        owners = [prev_owner, dict(kind='source_owned_data', symbol=symbol), next_owner]
        ranges = [(0, lit_end, 'source_owned_data', 0), (lit_end, 16, 'source_owned_data', 1),
                  (16, len(image), next_kind, 2)]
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
                file_offset=lit_end, va=lit_end + 0x1000, size=16 - lit_end, prev_symbol=prev_owner.get('symbol'),
                next_name='Get', next=0x1010)]))
            old = verify.physical.HERE, verify.physical.ROOT
            try:
                verify.physical.HERE, verify.physical.ROOT = tmp, tmp / 'r'
                verify.inventory_check(tmp)
                return True
            except SystemExit:
                return False
            finally:
                verify.physical.HERE, verify.physical.ROOT = old

    def case(self, prev=None, nxt=None, literal=True, **kw):
        image = b'\x90' + (obj(b'Alpha') if literal else b'\x01' * 14) + b'\x00' + b'\x53\x56\x8b\xf2'
        prev = prev or dict(kind='source_owned_data', evidence=LIT, symbol='Table_008F599C[1].terminator')
        nxt = nxt or dict(kind='installed_pascal', name='Get')
        return self.run_check(prev, nxt, image, **kw)

    def test_accepted(self):
        self.assertTrue(self.case())

    def test_refuses_other_preceding_item(self):
        self.assertFalse(self.case(prev=dict(kind='source_owned_data', evidence=LIT, symbol='Table_1[2].payload')))

    def test_refuses_following_data(self):
        self.assertFalse(self.case(nxt=dict(kind='source_owned_data', evidence=LIT, symbol='Table_1[0].references'),
                                   next_kind='source_owned_data'))

    def test_refuses_without_native_literal(self):
        self.assertFalse(self.case(literal=False))

    def test_refuses_other_owner_of_the_gap(self):
        self.assertFalse(self.case(symbol='Delphi code fill before the typed-constant literal block at 00001010'))


if __name__ == '__main__':
    unittest.main()
