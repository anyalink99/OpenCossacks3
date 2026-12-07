"""initialized-globals-28-20261207 tests: the `pchar` binding (COORDINATOR Q-LIT14-1). The native image stands for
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


if __name__ == '__main__':
    unittest.main()
