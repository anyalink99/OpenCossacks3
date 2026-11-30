"""Tests of d7_except_opcodes_v2 (d7-except-opcodes-v2) on _Unit87.Initialization 004A8784 (PUSHA / CPUID / POPA in a
try/except) and near misses. Fixture: fixtures/d7_rules2 and decomp/game-g/cossacks.exe.

    C:/cossacks-deep/.local/recovery310/Scripts/python.exe -m unittest test_d7_except_opcodes_v2   (from decomp/toolchain/c3)
"""
import re
import sys
import unittest
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(HERE / 'fixtures/d7_rules2'))
import fixture as F  # noqa: E402

VA, SIZE = 0x4A8784, 101


@unittest.skipUnless(F.READY, 'fixture or native image missing')
class ExceptOpcodesV2(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        import d7_except_opcodes_v2 as X
        from address_link import decode
        cls.X, cls.L = X, F.Library('delphi70')
        cls.at, cls.code, cls.va, cls.raw = cls.L.body('004A8784')
        names = cls.L.names
        cls.crt = {k: names[v] for k, v in F.RT_NAMES.items() if v in names}
        cls.bind = dict(cls.L.dep_bindings())
        for k, v in cls.crt.items():
            cls.bind[v] = F.NATIVE_RT[k]
        # the unit initialization counter (`sub dword ptr [counter], 1`), as the probe's counter binder
        a, b = decode(cls.code, cls.at)[5], decode(cls.raw, VA)[5]
        assert a.mnemonic == b.mnemonic == 'sub'
        cls.bind[int(re.search(r'\[(0x[0-9a-f]+)\]', a.op_str)[1], 16)] = int(re.search(r'\[(0x[0-9a-f]+)\]', b.op_str)[1], 16)

    def test_proof_and_replay(self):
        receipt = self.X.prove(self.code, self.at, self.L.pe, self.raw, VA, F.native(), self.bind,
                               compiled_runtimes=self.crt, native_runtimes=F.NATIVE_RT)
        self.assertEqual(receipt['cfg_profile'], 'd7-except-opcodes-v2')
        self.assertEqual(self.X.replay(self.code, self.at, self.L.pe, VA, receipt), self.raw)

    def test_v1_refuses(self):
        import d7_opcodes_except as V1
        from address_link import LinkFailure
        with self.assertRaisesRegex(LinkFailure, 'd7_except_opcode_pushaw'):
            V1.bounded(F.native(), VA, VA + SIZE, F.NATIVE_RT)

    def test_other_opcode_refused(self):
        from address_link import LinkFailure
        n = F.patched({0x4A87A8: b'\x0f\x0b'})  # cpuid -> ud2
        with self.assertRaisesRegex(LinkFailure, 'd7_except_opcode_ud2'):
            self.X.bounded(n, VA, VA + SIZE, F.NATIVE_RT)

    def test_exact_encodings_only(self):
        self.assertEqual(self.X.EXACT, frozenset({b'\x66\x60', b'\x66\x61', b'\x60', b'\x61', b'\x0f\xa2'}))


if __name__ == '__main__':
    unittest.main()
