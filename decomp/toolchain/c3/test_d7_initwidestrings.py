"""Tests of d7_initwidestrings (d7-initwidestrings-v1) on _Unit461.Initialization 008DFDA0 (eleven initialized
WideStrings) and near misses. Fixture: fixtures/d7_rules2 and decomp/game-g/cossacks.exe.

    C:/cossacks-deep/.local/recovery310/Scripts/python.exe -m unittest test_d7_initwidestrings   (from decomp/toolchain/c3)
"""
import sys
import unittest
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(HERE / 'fixtures/d7_rules2'))
import fixture as F  # noqa: E402


@unittest.skipUnless(F.READY, 'fixture or native image missing')
class InitWideStrings(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        import d7_initwidestrings as W
        cls.W, cls.L = W, F.Library('delphi70')
        cls.at, cls.code, cls.va, cls.raw = cls.L.body('008DFDA0')
        cls.iws = cls.L.names[W.SYMBOL]
        cls.base = {cls.L.names[k]: v for k, v in cls.L.targets['008DFDA0']['binds'].items()}
        cls.base[cls.iws] = 0x405130

    def run_binder(self, n=None, bind=None):
        n = n or F.native()
        bind = dict(self.base) if bind is None else bind
        return self.W.bindings(self.L.pe, self.at, self.code, n, self.va, F.image(n, self.va, len(self.raw)), bind,
                               self.iws), bind

    def test_binds_the_table(self):
        found, bind = self.run_binder()
        (ct, rec), = found.items()
        self.assertEqual((rec['native_va'], rec['count'], rec['native_call']), (0x8DFD44, 11, 0x405130))
        self.assertEqual(rec['variables'][0], 0x8FB948)  # SWideHelp first in the table, as natively
        self.W.replay(self.L.pe, self.at, self.code, F.native(), self.va, self.raw, bind, self.iws, found)

    def test_changed_literal_refused(self):
        n = F.patched({0x8DFC4C + 4: b'z'})  # 'Yes' -> 'Yez'
        self.assertEqual(self.run_binder(n)[0], {})

    def test_unbound_variable_refused(self):
        bind = dict(self.base)
        bind.pop(self.L.names['GB008DFDA0_OUT3.SWideOK'])
        self.assertEqual(self.run_binder(bind=bind)[0], {})

    def test_other_count_refused(self):
        n = F.patched({0x8DFD44: (10).to_bytes(4, 'little')})
        self.assertEqual(self.run_binder(n)[0], {})

    def test_other_routine_refused(self):
        bind = dict(self.base)
        bind[self.iws] = 0x405134  # the compiled call is not bound to the native call's target
        self.assertEqual(self.run_binder(bind=bind)[0], {})


if __name__ == '__main__':
    unittest.main()
