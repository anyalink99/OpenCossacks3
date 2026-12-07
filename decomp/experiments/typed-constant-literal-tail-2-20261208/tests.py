"""Tests of the typed-constant literal zero-tail rule, version 2 (rule.py, kinds.py, verify.py --inventory).

Version 1's tests with the selection rows carrying next_kind / prev_kind, plus the version-2 kinds and their refusals.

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
        self.assertEqual(kinds.preceding(dict(kind='source_owned_data', evidence=LIT, symbol='Table_008F5A9C[1].terminator')), 'terminator')

    def test_preceding_refuses_other_items(self):
        self.assertFalse(kinds.preceding(dict(kind='source_owned_data', evidence=LIT, symbol='Table_008F5A9C[1].payload')))
        self.assertFalse(kinds.preceding(dict(kind='source_owned_data', evidence='x', symbol='Table_008F5A9C[1].terminator')))
        self.assertFalse(kinds.preceding(dict(kind='installed_pascal', name='Get')))

    def test_following_installed_procedure_only(self):
        self.assertEqual(kinds.following(dict(kind='installed_pascal', name='Create')), 'procedure')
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
            out = rule.gaps([dict(file_offset=5, va=0x1018 - size, size=size, next_kind='procedure')], self.manifest)
            self.assertEqual(out[0][4], bytes(size))
            self.assertEqual(out[0][3], SYMBOL % 0x1018)

    def test_refuses_unaligned_end(self):
        with self.assertRaises(ValueError):
            rule.gaps([dict(file_offset=5, va=0x1014, size=3, next_kind='procedure')], self.manifest)

    def test_refuses_without_procedure_after(self):
        with self.assertRaises(ValueError):
            rule.gaps([dict(file_offset=5, va=0x1013, size=1, next_kind='procedure')], self.manifest)

    def test_refuses_gap_inside_code(self):
        manifest = dict(pascal=dict(functions=[dict(va=0x1000, size=0x17), dict(va=0x1018, size=8)]))
        with self.assertRaises(ValueError):
            rule.gaps([dict(file_offset=5, va=0x1016, size=2, next_kind='procedure')], manifest)

    def test_fields_are_zero_rows(self):
        out = rule.fields(lambda p: json.dumps([dict(file_offset=0x15, va=0x1015, size=3, next_kind='procedure')]).encode(), self.manifest)
        self.assertEqual(out, [(0x15, SYMBOL % 0x1018, 'typed_constant_block_zero_tail', bytes(3), 'db 0x00, 0x00, 0x00')])


class InventoryCheck(unittest.TestCase):
    def run_check(self, prev_owner, next_owner, image, symbol=SYMBOL % 0x1010, next_kind='installed_pascal', prev_start=0):
        import verify
        lit_end = 1 + len(obj(b'Alpha'))
        owners = [prev_owner, dict(kind='source_owned_data', symbol=symbol), next_owner]
        ranges = [(prev_start, lit_end, 'source_owned_data', 0), (lit_end, 16, 'source_owned_data', 1),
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
                prev_kind=kinds.preceding(prev_owner), next_kind=kinds.following(next_owner) or 'procedure',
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

    def vmt_case(self, value, symbol='C3_class_TQ_00105c_vmtSelfPtr'):
        image = b'\x90' + obj(b'Alpha') + b'\x00' + struct.pack('<I', value)
        prev = dict(kind='source_owned_data', evidence=kinds.STRING_EVIDENCE,
                    symbol="U.S.literal (whole field: dd -1, 5 / db 'Alpha', 0)")
        nxt = dict(kind='source_owned_data', evidence=kinds.VMT_EVIDENCE, symbol=symbol)
        return self.run_check(prev, nxt, image, next_kind='source_owned_data', prev_start=1,
                              symbol='Delphi zero fill after the typed-constant literal block before the VMT at 00001010')

    def test_vmt_follower_accepted(self):
        self.assertTrue(self.vmt_case(0x105C))

    def test_NEG_vmt_follower_wrong_self_pointer(self):
        self.assertFalse(self.vmt_case(0x1060))
        self.assertFalse(self.vmt_case(0x105C, symbol='C3_class_TQ_001060_vmtSelfPtr'))

    def test_refuses_other_owner_of_the_gap(self):
        self.assertFalse(self.case(symbol='Delphi code fill before the typed-constant literal block at 00001010'))


REC, STR, PCH, VMT = kinds.RECORD_EVIDENCE, kinds.STRING_EVIDENCE, kinds.PCHAR_EVIDENCE, kinds.VMT_EVIDENCE
STR_SYM = "SysUtils.HexDisplayPrefix.literal (whole field: dd -1, 1 / db '$', 0)"


class KindsV2(unittest.TestCase):
    def test_new_preceding_kinds(self):
        self.assertEqual(kinds.preceding(dict(kind='source_owned_data', evidence=REC,
                                              symbol='SynEditKeyCmds.EditorCommandStrs')), 'record_literal')
        self.assertEqual(kinds.preceding(dict(kind='source_owned_data', evidence=STR, symbol=STR_SYM)), 'string_constant')
        self.assertEqual(kinds.preceding(dict(kind='source_owned_data', evidence=PCH,
                                              symbol='source_operand_fields:PAnsiChar:TApplication')), 'pchar_constant')

    def test_NEG_preceding_needs_symbol_and_evidence(self):
        for owner in (dict(kind='source_owned_data', evidence=REC, symbol='SynEditKeyCmds.Other'),
                      dict(kind='source_owned_data', evidence=LIT, symbol='SynEditKeyCmds.EditorCommandStrs'),
                      dict(kind='source_owned_data', evidence=STR, symbol='SysUtils.HexDisplayPrefix.terminator'),
                      dict(kind='source_owned_data', evidence=REC, symbol=STR_SYM),
                      dict(kind='source_owned_data', evidence=PCH, symbol='source_operand_fields:PWideChar:X'),
                      dict(kind='source_owned_data', evidence=STR, symbol='source_operand_fields:PAnsiChar:X'),
                      dict(kind='installed_pascal', evidence=PCH, symbol='source_operand_fields:PAnsiChar:X')):
            self.assertIsNone(kinds.preceding(owner), owner)

    def test_vmt_following(self):
        cell = dict(kind='source_owned_data', evidence=VMT, symbol='C3_class_TThreadLocalCounter_40bafc_vmtSelfPtr')
        self.assertEqual(kinds.following(cell), 'vmt')
        self.assertIsNone(kinds.following(dict(cell, evidence=LIT)))
        self.assertIsNone(kinds.following(dict(cell, symbol='C3_class_TThreadLocalCounter_40bafc_vmtIntfTable')))

    def test_vmt_start(self):
        image = b'\x00' * 4 + struct.pack('<I', 0x40BAFC)
        self.assertTrue(kinds.vmt_start(image, 4, 0x40BAB0, 'C3_class_T_40bafc_vmtSelfPtr'))

    def test_NEG_vmt_start(self):
        image = b'\x00' * 4 + struct.pack('<I', 0x40BAFC)
        self.assertFalse(kinds.vmt_start(image, 4, 0x40BAB4, 'C3_class_T_40bafc_vmtSelfPtr'))  # cell not at VMT - $4C
        self.assertFalse(kinds.vmt_start(image, 4, 0x40BAB0, 'C3_class_T_40bb00_vmtSelfPtr'))  # symbol names other VMT
        self.assertFalse(kinds.vmt_start(b'\x00' * 8, 4, 0x40BAB0, 'C3_class_T_40bafc_vmtSelfPtr'))  # cell value

    def test_object_kinds_need_one_whole_object(self):
        image = b'\x90' + obj(b'Alpha') + b'\x00\x00'
        owner = dict(kind='source_owned_data', evidence=STR, symbol=STR_SYM)
        self.assertTrue(kinds.preceding_ok('string_constant', owner, image, 1, 15, {}, None))
        self.assertTrue(kinds.preceding_ok('record_literal', owner, image, 1, 15, {}, None))

    def test_NEG_object_kinds_partial_or_no_object(self):
        image = b'\x90' + obj(b'Alpha') + b'\x00\x00'
        owner = dict(kind='source_owned_data', evidence=STR, symbol=STR_SYM)
        self.assertFalse(kinds.preceding_ok('string_constant', owner, image, 5, 15, {}, None))  # owner is a part only
        self.assertFalse(kinds.preceding_ok('record_literal', owner, image, 1, 16, {}, None))  # gap start not the end
        self.assertFalse(kinds.preceding_ok('string_constant', owner, b'\x01' * 20, 1, 15, {}, None))

    def pchar(self, text=b'TApp', symbol='source_operand_fields:PAnsiChar:TApp', cells=1, where='DATA', end=None):
        image = bytearray(b'\x90' * 4 + text + b'\x00' + b'\x00' * 3 + b'\x00' * 16)
        for k in range(cells):
            struct.pack_into('<I', image, 12 + 4 * k, 0x1004)
        sections = {'CODE': (0, 12), where: (12, 28)}
        owner = dict(kind='source_owned_data', evidence=PCH, symbol=symbol)
        return kinds.preceding_ok('pchar_constant', owner, bytes(image), 4, end or 4 + len(text) + 1, sections,
                                  lambda off: off + 0x1000)

    def test_pchar_constant(self):
        self.assertTrue(self.pchar())

    def test_NEG_pchar_constant(self):
        self.assertFalse(self.pchar(symbol='source_operand_fields:PAnsiChar:TApq'))  # text differs from the symbol
        self.assertFalse(self.pchar(cells=0))  # no typed-constant cell
        self.assertFalse(self.pchar(cells=2))  # more than one reference
        self.assertFalse(self.pchar(where='BSS'))  # the reference is not in DATA
        self.assertFalse(self.pchar(end=4 + 4))  # owner range lacks the NUL


class RuleV2(unittest.TestCase):
    manifest = dict(pascal=dict(functions=[dict(va=0x1000, size=0x10), dict(va=0x1018, size=8)]))

    def test_vmt_gap(self):
        out = rule.gaps([dict(file_offset=5, va=0x1012, size=2, next_kind='vmt')], self.manifest)
        self.assertEqual(out[0][3], 'Delphi zero fill after the typed-constant literal block before the VMT at 00001014')
        self.assertEqual(out[0][4], b'\x00\x00')

    def test_NEG_vmt_gap_where_a_procedure_starts(self):
        with self.assertRaises(ValueError):
            rule.gaps([dict(file_offset=5, va=0x1016, size=2, next_kind='vmt')], self.manifest)

    def test_NEG_unknown_or_missing_kind(self):
        for kind in (None, 'typeinfo'):
            with self.assertRaises(ValueError):
                rule.gaps([dict(file_offset=5, va=0x1012, size=2, next_kind=kind)], self.manifest)

    def test_NEG_vmt_gap_shape(self):
        for va, size in ((0x1011, 2), (0x1010, 4), (0x100e, 2)):
            with self.assertRaises(ValueError):
                rule.gaps([dict(file_offset=5, va=va, size=size, next_kind='vmt')], self.manifest)


if __name__ == '__main__':
    unittest.main()
