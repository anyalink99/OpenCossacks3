"""Tests of d7_vmt_anyreg (d7-vmt-anyreg-v1) on frmConfig 008EA4C0 (TC008DA7E8 loaded into edi) and near misses.

Fixture: fixtures/d7_rules2 (probe libraries of the RULES2 targets) and decomp/game-g/cossacks.exe; skipped when absent.

    C:/cossacks-deep/.local/recovery310/Scripts/python.exe -m unittest test_d7_vmt_anyreg   (from decomp/toolchain/c3)
"""
import sys
import unittest
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(HERE / 'fixtures/d7_rules2'))
import fixture as F  # noqa: E402


@unittest.skipUnless(F.READY, 'fixture or native image missing')
class VmtAnyReg(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        import d7_vmt_anyreg as V
        cls.V, cls.L = V, F.Library('delphi70')
        cls.at, cls.code, cls.va, cls.raw = cls.L.body('008EA4C0')

    def test_binds_edi_class_reference(self):
        bind = {}
        found = self.V.bindings(self.L.pe, self.at, self.code, F.native(), self.va, self.raw, bind)
        self.assertEqual([v for v in found.values()], [(0x8DA7E8, 'TC008DA7E8')])
        ct = next(iter(found))
        self.assertEqual(bind[ct], 0x8DA7E8)
        self.V.replay(self.L.pe, self.at, self.code, F.native(), self.va, self.raw, bind, found)

    def test_other_destination_register_refused(self):
        # native `mov esi, [slot]` against the compiled `mov edi, [slot]`: not the same instruction
        n = F.patched({0x8EA4F8: b'\x35'})
        self.assertEqual(self.V.bindings(self.L.pe, self.at, self.code, n, self.va, F.image(n, self.va, len(self.raw)), {}), {})

    def test_slot_that_is_not_a_vmt_self_pointer_refused(self):
        n = F.patched({0x8EA4F9: (0x8DA7EC).to_bytes(4, 'little')})
        self.assertEqual(self.V.bindings(self.L.pe, self.at, self.code, n, self.va, F.image(n, self.va, len(self.raw)), {}), {})

    def test_conflicting_binding_refused(self):
        ct = next(iter(self.V.bindings(self.L.pe, self.at, self.code, F.native(), self.va, self.raw, {})))
        with self.assertRaises(AssertionError):
            self.V.bindings(self.L.pe, self.at, self.code, F.native(), self.va, self.raw, {ct: 0x8DA7EC})

    def test_eax_to_edx_left_to_the_accepted_binder(self):
        self.assertEqual(self.V.REGISTERS, ('esi', 'edi', 'ebp'))


if __name__ == '__main__':
    unittest.main()
