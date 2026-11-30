"""Tests of d7_frames_cmc (d7-frames-cmc-v1) on Win32NLSEnableIME 00496FAC (`cmc` and `call dword ptr [abs]` in one
frameless body) and near misses. Native image decomp/game-g/cossacks.exe (fixtures/d7_rules2 helper).

    C:/cossacks-deep/.local/recovery310/Scripts/python.exe -m unittest test_d7_frames_cmc   (from decomp/toolchain/c3)
"""
import sys
import unittest
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(HERE / 'fixtures/d7_rules2'))
import fixture as F  # noqa: E402

VA, SIZE = 0x496FAC, 27


@unittest.skipUnless(F.NATIVE.is_file(), 'native image missing')
class FramesCmc(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        import d7_frames_cmc as M
        cls.M = M

    def test_walk_admits_cmc_with_a_procedure_variable_call(self):
        code, fields, shape = self.M.bounded(F.native(), VA, VA + SIZE, (F.FINALLY,))
        self.assertEqual(len(code), SIZE)
        self.assertEqual(self.M.PROFILE, 'd7-frames-cmc-v1')

    def test_accepted_walks_refuse(self):
        import d7_opcodes_frames as OPF
        import d7_cmc_bounds as CMCB
        from address_link import LinkFailure
        with self.assertRaisesRegex(Exception, 'graph_instruction_not_supported: cmc'):
            OPF.bounded(F.native(), VA, VA + SIZE, (F.FINALLY,))
        with self.assertRaises(LinkFailure):
            CMCB.bounded(F.native(), VA, VA + SIZE, F.FINALLY)

    def test_only_the_one_byte_cmc(self):
        # F5 is the only addition: a near miss with another one-byte instruction outside the set stays refused
        n = F.patched({0x496FB8: b'\xf4'})  # cmc -> hlt
        with self.assertRaisesRegex(Exception, 'graph_instruction_not_supported: hlt'):
            self.M.bounded(n, VA, VA + SIZE, (F.FINALLY,))

    def test_other_opcodes_rule_unchanged(self):
        self.assertEqual(self.M.CMC, b'\xf5')


if __name__ == '__main__':
    unittest.main()
