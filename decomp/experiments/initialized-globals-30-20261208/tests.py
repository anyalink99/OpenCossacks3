"""initialized-globals-30-20261208 tests: the `pchar` binding (COORDINATOR Q-LIT14-1). The native image stands for
both images (same bytes); owners are stubbed. python tests.py"""
from pathlib import Path
import sys
import unittest

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import plan  # noqa: E402

NATIVE = plan.dsc.Image((HERE.parents[2] / 'decomp/game/cossacks.exe').read_bytes())
LIT = 0x577D98  # 'OSWUtilWindow'#0, the literal of UtilWindowClass.lpszClassName (cell 0x8F6FF0)
DATA = (0x8F2000, 0x10000)  # a range covering the cell, standing for the compiled DATA section


class NoOwners:
    def at(self, va):
        return None


class Owned:
    def __init__(self, va):
        self.va = va

    def at(self, va):
        return ('owner',) if va == self.va else None


class PcharTests(unittest.TestCase):
    def test_accepts_equal_text_to_nul(self):
        self.assertEqual(plan.pchar_match(NATIVE, NATIVE, NoOwners(), LIT, LIT, *DATA), len('OSWUtilWindow'))

    def test_native_cell_value(self):
        self.assertEqual(NATIVE.u(0x8F6FF0), LIT)

    def test_refuses_different_text(self):
        self.assertIsNone(plan.pchar_match(NATIVE, NATIVE, NoOwners(), LIT + 1, LIT, *DATA))

    def test_refuses_owned_target_byte(self):
        self.assertIsNone(plan.pchar_match(NATIVE, NATIVE, Owned(LIT + 13), LIT, LIT, *DATA))

    def test_refuses_value_in_compiled_data(self):
        self.assertIsNone(plan.pchar_match(NATIVE, NATIVE, NoOwners(), LIT, LIT, LIT - 4, 16))

    def test_refuses_non_executable(self):
        self.assertFalse(plan.executable(NATIVE, 0x8F6FF0))
        self.assertIsNone(plan.pchar_match(NATIVE, NATIVE, NoOwners(), 0x8F6214, 0x8F6214, *DATA))

    def test_refuses_empty_text(self):
        z = LIT + 13  # the #0 itself: L = 0
        self.assertIsNone(plan.pchar_match(NATIVE, NATIVE, NoOwners(), z, z, *DATA))


THUNK = 0x40888C  # jmp [user32!DefWindowProcA], installed body dep_0040888C (game-template-bodies-166), cell 0x8F6FD0
OTHER = 0x408874  # jmp [user32!CreatePopupMenu]
IMPORTS = plan.imports(NATIVE)
BODY = (THUNK, 6, 'dep_0040888C', 'game-template-bodies-166-20261123')


def code(*rows):
    return plan.Owners([], rows)


class ThunkTests(unittest.TestCase):
    def match(self, owners, v, t, data=DATA, cimports=IMPORTS):
        return plan.thunk_match(NATIVE, NATIVE, owners, v, t, *data, cimports, IMPORTS)

    def test_accepts_same_import_owned_body(self):
        self.assertEqual(self.match(code(BODY), THUNK, THUNK), ('user32.dll', 'DefWindowProcA'))

    def test_native_cell_value(self):
        self.assertEqual(NATIVE.u(0x8F6FD0), THUNK)

    def test_refuses_other_import(self):
        self.assertIsNone(self.match(code(BODY), OTHER, THUNK))

    def test_refuses_unowned_thunk(self):
        self.assertIsNone(self.match(code(), THUNK, THUNK))

    def test_refuses_owner_of_other_size(self):
        self.assertIsNone(self.match(code((THUNK, 8, 'x', 'm')), THUNK, THUNK))

    def test_refuses_owner_not_at_entry(self):
        self.assertIsNone(self.match(code((THUNK - 2, 6, 'x', 'm')), THUNK, THUNK))

    def test_refuses_not_a_thunk(self):
        self.assertIsNone(self.match(code(BODY, (THUNK + 2, 6, 'x', 'm')), THUNK + 2, THUNK + 2))

    def test_refuses_value_in_compiled_data(self):
        self.assertIsNone(self.match(code(BODY), THUNK, THUNK, data=(THUNK - 4, 16)))

    def test_refuses_non_executable(self):
        self.assertIsNone(self.match(code((0x8F6FD0, 6, 'x', 'm')), 0x8F6FD0, 0x8F6FD0))

    def test_refuses_unknown_compiled_slot(self):
        self.assertIsNone(self.match(code(BODY), THUNK, THUNK, cimports={}))

    def test_refuses_same_name_other_dll(self):
        other = {k: (('kernel32.dll', v[1]) if v == ('user32.dll', 'DefWindowProcA') else v) for k, v in IMPORTS.items()}
        self.assertIsNone(self.match(code(BODY), THUNK, THUNK, cimports=other))

    def test_inventory_reads_only_installed_six_byte_bodies(self):
        import json
        import tempfile
        with tempfile.TemporaryDirectory() as tmp:
            rows = [dict(kind='installed_pascal', va=THUNK, size=6, name='dep_0040888C', module=BODY[3]),
                    dict(kind='installed_pascal', va=OTHER, size=7, name='f', module='m'),
                    dict(kind='source_owned_data', va=OTHER, size=6, symbol='s', evidence='e')]
            Path(tmp, 'owners.json').write_text(json.dumps(rows))
            owners = plan.inventory_owners(tmp)
        self.assertEqual(owners.code, {THUNK: BODY})

    def test_recorded_owner_from_placement(self):
        placements = {'thunk:x+4@0040888c': dict(cell=THUNK, via=['thunk', 'layer', list(BODY), 1, 2, 'user32.dll', 'DefWindowProcA'])}
        self.assertEqual(plan.recorded_owners(placements).code, {THUNK: BODY})



class LostPcharTests(unittest.TestCase):
    """verify.py's single tolerated full-inventory difference (COORDINATOR 2026-12-08)."""
    KEY = 'pchar:UtilWindowClass+36@00577d98'
    VIA = ['pchar', 'layer', 1, 2, 13]
    LITERAL_OWNER = (LIT, 14, 'clp11.literal@00577d98', 'decomp/experiments/compiled-literal-pools-11-20261207/proof.json')

    def lost(self, via=None, placements=(), recorded=(), full=None, key=KEY):
        full = plan.Owners([self.LITERAL_OWNER]) if full is None else full
        return plan.lost_pchar(key, via or self.VIA, LIT, set(placements), plan.Owners(list(recorded)), full)

    def test_accepts_literal_with_named_owner(self):
        self.assertTrue(self.lost())

    def test_refuses_other_binding_kind(self):
        self.assertFalse(self.lost(via=['thunk', 'layer', list(BODY), 1, 2, 'user32.dll', 'DefWindowProcA']))

    def test_refuses_selected_binding(self):
        self.assertFalse(self.lost(placements=[self.KEY]))

    def test_refuses_literal_without_owner(self):
        self.assertFalse(self.lost(full=plan.Owners([])))

    def test_refuses_owner_outside_literal(self):
        self.assertFalse(self.lost(full=plan.Owners([(LIT + 14, 4, 'next', 'e')])))

    def test_refuses_unnamed_owner(self):
        self.assertFalse(self.lost(full=plan.Owners([(LIT, 14, '', 'e')])))

    def test_refuses_literal_owned_in_recorded_replay(self):
        self.assertFalse(self.lost(recorded=[self.LITERAL_OWNER]))


if __name__ == '__main__':
    unittest.main()
