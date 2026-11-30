"""Tests of d7_except_dead_unlink (d7-except-dead-unlink-v1) on Classes.TReader.ReadRootComponent 0042A928 (812 B:
`while True do try GlobalFixupReferences; Break; except ... end` - the Break's unlink + jmp at 0042ABA1, the dead normal
unlink without jmp at 0042ABAB right before the handler thunk at 0042ABB3) and near misses.
Fixture: fixtures/d7_rules3 and decomp/game-g/cossacks.exe.

    C:/cossacks-deep/.local/recovery310/Scripts/python.exe -m unittest test_d7_except_dead_unlink   (from decomp/toolchain/c3)
"""
import json
import sys
import unittest
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(HERE / 'fixtures/d7_rules3'))
import rules3_fixture as F  # noqa: E402  (a module name of its own: the RULES2 tests import `fixture`)

VA, SIZE = 0x42A928, 812
DEAD, EXIT, HANDLER, RESUME = 0x42ABAB, 0x42ABA1, 0x42ABB3, 0x42ABD6


@unittest.skipUnless(F.READY, 'fixture or native image missing')
class ExceptDeadUnlink(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        import d7_except_dead_unlink as X
        cls.X, cls.L = X, F.Library('delphi70')
        cls.at, cls.code, _, cls.raw = cls.L.body('0042A928')
        cls.crt = {k: cls.L.names[v] for k, v in F.RT_NAMES.items() if v in cls.L.names}
        cls.bind = cls.L.bindings('0042A928')
        for k, v in cls.crt.items():
            cls.bind[v] = F.NATIVE_RT[k]

    def frame(self, shape):
        dead = [f for f in shape['frames'] if f.get('dead_unlink')]
        self.assertEqual(len(dead), 1)
        return dead[0]

    def test_proof_and_replay(self):
        receipt = json.loads(json.dumps(self.X.prove(self.code, self.at, self.L.pe, self.raw, VA, F.native(), self.bind,
                                                     compiled_runtimes=self.crt, native_runtimes=F.NATIVE_RT)))
        self.assertEqual(receipt['cfg_profile'], 'd7-except-dead-unlink-v1')
        self.assertEqual(self.X.replay(self.code, self.at, self.L.pe, VA, receipt), self.raw)
        f = self.frame(receipt['native_graph'])
        self.assertEqual((f['unlink'], f['handler'], f['resume'], f['exit_store']),
                         (DEAD - VA, HANDLER - VA, RESUME - VA, EXIT + 5 - VA))
        self.assertEqual(receipt['compiled_graph'], receipt['native_graph'])

    def test_accepted_profiles_refuse(self):
        import d7_except_dead_tail_link as DT, d7_except_opcodes_v2 as O2
        from address_link import LinkFailure
        for M in (DT, O2):
            with self.assertRaisesRegex(LinkFailure, 'd7_except_catch_unlink'):
                M.bounded(F.native(), VA, VA + SIZE, F.NATIVE_RT)

    def test_without_the_exit_jmp_refused(self):
        from address_link import LinkFailure
        n = F.patched({EXIT + 8: b'\x90\x90'})  # the Break's jmp -> nops: no exit before the dead unlink
        with self.assertRaisesRegex(LinkFailure, 'd7_except_catch_unlink'):
            self.X.bounded(n, VA, VA + SIZE, F.NATIVE_RT)

    def test_other_bytes_than_the_unlink_refused(self):
        from address_link import LinkFailure
        n = F.patched({DEAD + 2: b'\x58'})  # pop edx -> pop eax
        with self.assertRaisesRegex(LinkFailure, 'd7_except_catch_unlink'):
            self.X.bounded(n, VA, VA + SIZE, F.NATIVE_RT)

    def test_reached_unlink_refused(self):
        from address_link import LinkFailure
        n = F.patched({EXIT + 8: b'\xeb\x00'})  # the Break's jmp lands on the "dead" unlink: it is reached
        with self.assertRaisesRegex(LinkFailure, 'd7_except_dead_unlink_reached'):
            self.X.bounded(n, VA, VA + SIZE, F.NATIVE_RT)

    def test_handler_without_done_except_refused(self):
        from address_link import LinkFailure
        n = F.patched({0x42ABD1: b'\x90' * 5})  # call @DoneExcept -> nops: the resume becomes the outer frame's
        with self.assertRaises(LinkFailure):
            self.X.bounded(n, VA, VA + SIZE, F.NATIVE_RT)

    def test_compiled_and_native_differ_refused(self):
        from address_link import LinkFailure
        n = F.patched({0x42ABC8: b'\x84\xdb'})  # test al, al -> test bl, bl in the handler
        with self.assertRaisesRegex(LinkFailure, 'non_address_bytes'):
            self.X.prove(self.code, self.at, self.L.pe, F.image(n, VA, SIZE), VA, n, self.bind,
                         compiled_runtimes=self.crt, native_runtimes=F.NATIVE_RT)


if __name__ == '__main__':
    unittest.main()
