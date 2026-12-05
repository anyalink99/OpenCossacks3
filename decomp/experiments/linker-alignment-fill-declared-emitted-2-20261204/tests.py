"""Tests of the declared-kind alignment fill through the emitted route (rule.py, verify.py --inventory).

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
LIT = 'decomp/experiments/compiled-literal-operands-20261130/proof.json'


def gap(va, size, prev='string', nxt='string'):
    return dict(file_offset=va - 0x1000, va=va, size=size, prev=prev, next=nxt, next_symbol='x')


class Rule(unittest.TestCase):
    manifest = dict(pascal=dict(functions=[dict(va=0x1000, size=0x10), dict(va=0x1020, size=8)]))

    def test_zero_before_string(self):
        for size in (1, 2, 3):
            out = rule.gaps([gap(0x1018 - size, size)], self.manifest)
            self.assertEqual(out[0][4], bytes(size))
            self.assertEqual(out[0][3], 'Delphi zero fill before the string item at 00001018')

    def test_code_fill_before_struct_and_code(self):
        out = rule.gaps([gap(0x1015, 3, 'string', 'struct'), gap(0x101f, 1, 'struct', 'code')], self.manifest)
        self.assertEqual([o[4] for o in out], [b'\x8d\x40\x00', b'\x90'])
        self.assertEqual(out[1][3], 'Delphi code fill before the code item at 00001020')

    def test_refuses_code_to_code(self):
        with self.assertRaises(ValueError):
            rule.gaps([gap(0x101f, 1, 'code', 'code')], self.manifest)

    def test_refuses_procedure_mismatch(self):
        with self.assertRaises(ValueError):
            rule.gaps([gap(0x101f, 1, 'struct', 'string')], self.manifest)
        with self.assertRaises(ValueError):
            rule.gaps([gap(0x1017, 1, 'struct', 'code')], self.manifest)

    def test_refuses_shape_and_inside_code(self):
        with self.assertRaises(ValueError):
            rule.gaps([gap(0x1014, 3)], self.manifest)
        with self.assertRaises(ValueError):
            rule.gaps([gap(0x100f, 1)], self.manifest)
        with self.assertRaises(ValueError):
            rule.gaps([gap(0x1017, 1, None, 'string')], self.manifest)

    def test_fields(self):
        out = rule.fields(lambda p: json.dumps([gap(0x1016, 2)]).encode(), self.manifest)
        self.assertEqual(out, [(0x16, 'Delphi zero fill before the string item at 00001018', 'declared_alignment_fill',
                                b'\x00\x00', 'db 0x00, 0x00')])


class InventoryCheck(unittest.TestCase):
    def run_check(self, prev, nxt, declared=('string', 'string'), nav='source_owned_data', symbol=None):
        import verify
        symbol = symbol or ('Delphi zero fill before the string item at 00001004' if declared[1] == 'string'
                            else 'Delphi code fill before the %s item at 00001004' % declared[1])
        owners = [prev, dict(kind='source_owned_data', symbol=symbol), nxt]
        ranges = [(0, 3, 'source_owned_data', 0), (3, 4, 'source_owned_data', 1), (4, 16, nav, 2)]
        with tempfile.TemporaryDirectory() as tmp:
            tmp = Path(tmp)
            head = ('file_start,file_end,bytes,va_start,section,physical_kind,build_origin,source_availability,'
                    'system_hint,attribution_tier,owner_id\n')
            (tmp / 'physical-ranges.csv').write_text(head + ''.join(
                '%s,%s,%d,%s,CODE,x,y,%s,z,0,%d\n' % (hex(a), hex(b), b - a, hex(a + 0x1000), av, o)
                for a, b, av, o in ranges))
            (tmp / 'owners.json').write_text(json.dumps(owners))
            (tmp / 'selection.json').write_text(json.dumps([dict(
                file_offset=3, va=0x1003, size=1, prev=declared[0], next=declared[1],
                next_symbol=nxt.get('symbol') or nxt.get('name', ''))]))
            old = verify.physical.HERE
            try:
                verify.physical.HERE = tmp
                verify.inventory_check(tmp)
                return True
            except SystemExit:
                return False
            finally:
                verify.physical.HERE = old

    lit = dict(kind='source_owned_data', evidence=LIT, symbol='literal@00001004.P', source='x/compiled_literal_operands_30/c.asm')
    vmt = dict(kind='source_owned_data', evidence='v', symbol='C3_class_T_vmtSelfPtr', source='decomp/recovered/asm/c.asm')
    code = dict(kind='installed_pascal', name='Create')

    def test_accepted(self):
        self.assertTrue(self.run_check(self.lit, self.lit))
        self.assertTrue(self.run_check(self.code, self.lit, ('code', 'string')))
        self.assertTrue(self.run_check(self.lit, self.vmt, ('string', 'struct')))
        self.assertTrue(self.run_check(self.vmt, self.code, ('struct', 'code'), nav='installed_pascal'))

    def test_refuses_wrong_declared_kind(self):
        self.assertFalse(self.run_check(self.lit, self.vmt, ('string', 'string'),
                                        symbol='Delphi zero fill before the string item at 00001004'))
        self.assertFalse(self.run_check(dict(kind='retained_original_or_unassigned'), self.lit))

    def test_refuses_type_information_record(self):
        rec = dict(kind='source_owned_data', evidence=TYPED, symbol='tkClass.X.self')
        self.assertFalse(self.run_check(self.lit, rec, ('string', 'struct')))

    def test_refuses_code_without_installed_procedure(self):
        self.assertFalse(self.run_check(self.vmt, self.code, ('struct', 'code'), nav='source_owned_data'))


if __name__ == '__main__':
    unittest.main()
