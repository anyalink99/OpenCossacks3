"""Tests of the typed alignment fill through the emitted route (rule.py, verify.py --inventory).

python tests.py
"""
import json
from pathlib import Path
import sys
import tempfile
import unittest

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import rule  # noqa: E402
import typed  # noqa: E402

TYPED = typed.TYPED_EVIDENCE[0]
SYMBOL = 'Delphi code fill before the type-information record at %08X'


def gap(va, size, prev='struct', nxt='struct'):
    return dict(file_offset=va - 0x1000, va=va, size=size, prev=prev, next=nxt, next_symbol='tkClass.X.self')


class Rule(unittest.TestCase):
    manifest = dict(pascal=dict(functions=[dict(va=0x1000, size=0x10), dict(va=0x1020, size=8)]))

    def test_code_fill_of_every_length(self):
        for size, data in ((1, b'\x90'), (2, b'\x8b\xc0'), (3, b'\x8d\x40\x00')):
            out = rule.gaps([gap(0x1018 - size, size)], self.manifest)
            self.assertEqual(out[0][4], data)
            self.assertEqual(out[0][3], SYMBOL % 0x1018)

    def test_refuses_unaligned_end(self):
        with self.assertRaises(ValueError):
            rule.gaps([gap(0x1014, 3)], self.manifest)

    def test_refuses_procedure_after(self):
        with self.assertRaises(ValueError):
            rule.gaps([gap(0x101e, 2)], self.manifest)

    def test_refuses_gap_inside_code(self):
        with self.assertRaises(ValueError):
            rule.gaps([gap(0x100f, 1)], self.manifest)

    def test_refuses_undeclared_neighbours(self):
        with self.assertRaises(ValueError):
            rule.gaps([gap(0x1015, 3, nxt='string')], self.manifest)
        with self.assertRaises(ValueError):
            rule.gaps([gap(0x1015, 3, prev=None)], self.manifest)

    def test_fields_are_code_fill_rows(self):
        out = rule.fields(lambda p: json.dumps([gap(0x1017, 1)]).encode(), self.manifest)
        self.assertEqual(out, [(0x17, SYMBOL % 0x1018, 'typed_record_code_fill', b'\x90', 'db 0x90')])


class InventoryCheck(unittest.TestCase):
    def run_check(self, prev_owner, next_owner, symbol=SYMBOL % 0x1004, declared_prev='struct'):
        import verify
        owners = [prev_owner, dict(kind='source_owned_data', symbol=symbol), next_owner]
        ranges = [(0, 3, 0), (3, 4, 1), (4, 16, 2)]
        with tempfile.TemporaryDirectory() as tmp:
            tmp = Path(tmp)
            head = ('file_start,file_end,bytes,va_start,section,physical_kind,build_origin,source_availability,'
                    'system_hint,attribution_tier,owner_id\n')
            (tmp / 'physical-ranges.csv').write_text(head + ''.join(
                '%s,%s,%d,%s,CODE,x,y,source_owned_data,z,0,%d\n' % (hex(a), hex(b), b - a, hex(a + 0x1000), o)
                for a, b, o in ranges))
            (tmp / 'owners.json').write_text(json.dumps(owners))
            (tmp / 'selection.json').write_text(json.dumps([dict(
                file_offset=3, va=0x1003, size=1, prev=declared_prev, next='struct',
                next_symbol=next_owner.get('symbol'))]))
            old = verify.physical.HERE
            try:
                verify.physical.HERE = tmp
                verify.inventory_check(tmp)
                return True
            except SystemExit:
                return False
            finally:
                verify.physical.HERE = old

    def case(self, prev=None, nxt=None, **kw):
        prev = prev or dict(kind='source_owned_data', evidence=TYPED, symbol='tkClass.A.name')
        nxt = nxt or dict(kind='source_owned_data', evidence=TYPED, symbol='tkClass.X.self')
        return self.run_check(prev, nxt, **kw)

    def test_accepted(self):
        self.assertTrue(self.case())
        self.assertTrue(self.case(prev=dict(kind='installed_pascal', name='Get'), declared_prev='code'))

    def test_refuses_other_preceding_kind(self):
        self.assertFalse(self.case(prev=dict(kind='source_owned_data', evidence='x', symbol='Lit.payload')))
        self.assertFalse(self.case(prev=dict(kind='retained_original_or_unassigned')))

    def test_refuses_following_item_inside_a_record(self):
        self.assertFalse(self.case(nxt=dict(kind='source_owned_data', evidence=TYPED, symbol='tkClass.X.name')))
        self.assertFalse(self.case(nxt=dict(kind='source_owned_data', evidence='x', symbol='tkClass.X.self')))

    def test_refuses_other_owner_of_the_gap(self):
        self.assertFalse(self.case(symbol='Delphi zero fill after the literal pool'))


if __name__ == '__main__':
    unittest.main()
