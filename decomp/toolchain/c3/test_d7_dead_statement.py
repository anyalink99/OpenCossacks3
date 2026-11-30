"""Tests of d7_dead_statement (d7-dead-statement-v1) on XTerrain TXTerrain.RayCastIntersect 00810B70 (1,555 B: `while
True do ... end; Result := False;` - the loop's back edge `jmp 00810CFF` at 0081116E, the dead `mov byte ptr [ebp-9], 0`
at 00811173, the exit label at 00811177) and near misses. Fixture: fixtures/d7_rules3 and decomp/game-g/cossacks.exe.

    C:/cossacks-deep/.local/recovery310/Scripts/python.exe -m unittest test_d7_dead_statement   (from decomp/toolchain/c3)
"""
import json
import sys
import unittest
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(HERE / 'fixtures/d7_rules3'))
import rules3_fixture as F  # noqa: E402  (a module name of its own: the RULES2 tests import `fixture`)

VA, SIZE = 0x810B70, 1555
BACK, DEAD, EXIT = 0x81116E, 0x811173, 0x811177


@unittest.skipUnless(F.READY, 'fixture or native image missing')
class DeadStatement(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        import d7_dead_statement as D
        cls.D, cls.L = D, F.Library('delphi70')
        cls.at, cls.code, _, cls.raw = cls.L.body('00810B70')
        cls.bind = cls.L.constant_bindings(cls.at, cls.code, VA, cls.raw, cls.L.bindings('00810B70'))
        cls.L.cell_bindings(cls.at, cls.code, VA, cls.raw, cls.bind)

    def receipt(self, code, raw, n):
        from address_link import decode, sha
        patches = self.D.prove(code, self.at, self.L.pe, raw, VA, n, self.bind, finally_handlers=[F.FINALLY])
        return json.loads(json.dumps(dict(schema=1, cfg_profile=self.D.PROFILE, native_va=VA, compiled_va=self.at,
                                          size=len(code), compiled_sha256=sha(code), native_sha256=sha(raw),
                                          instruction_sizes=[i.size for i in decode(code, self.at)], patches=patches,
                                          compiled_finally_handlers=[])))

    def test_bounds_on_both_images(self):
        raw, nshape = self.D.bounded(F.native(), VA, VA + SIZE, F.FINALLY)
        code, cshape = self.D.bounded(self.L.pe, self.at, self.at + SIZE, 0)
        self.assertEqual((raw, code), (self.raw, self.code))
        self.assertEqual(nshape['dead'], [[DEAD - VA, 4]])
        self.assertEqual(cshape['dead'], nshape['dead'])

    def test_proof_and_replay(self):
        receipt = self.receipt(self.code, self.raw, F.native())
        self.assertEqual(self.D.replay(self.code, self.at, self.L.pe, VA, receipt), self.raw)
        self.assertEqual(self.D.dead_offsets(self.raw, VA, F.native()), [[DEAD - VA, 'c645f700']])

    def test_accepted_walk_and_proof_refuse(self):
        import address_link
        from address_link import LinkFailure
        sys.path.insert(0, str(F.ROOT / 'decomp/experiments/regex-62'))
        import bitset_finally
        with self.assertRaisesRegex(LinkFailure, 'regex62_unowned_bytes'):
            bitset_finally.bounded(F.native(), VA, VA + SIZE, F.FINALLY)
        with self.assertRaisesRegex(LinkFailure, 'unreachable_body_bytes'):
            address_link.prove_body(self.code, self.at, self.L.pe, self.raw, VA, F.native(), self.bind,
                                    finally_handlers=[F.FINALLY])

    def test_reached_statement_is_no_rule(self):
        from address_link import LinkFailure
        n = F.patched({BACK: b'\xe9\x00\x00\x00\x00'})  # the back edge -> jmp +0: the statement is reached, nothing dead
        with self.assertRaisesRegex(LinkFailure, 'regex62_no_dead_statement'):
            self.D.bounded(n, VA, VA + SIZE, F.FINALLY)

    def test_forward_jump_before_the_gap_refused(self):
        from address_link import LinkFailure
        n = F.patched({BACK: b'\xe9\x04\x00\x00\x00'})  # back edge -> jmp to the exit label (forward): no loop back edge
        with self.assertRaisesRegex(LinkFailure, 'regex62_unowned_bytes'):
            self.D.bounded(n, VA, VA + SIZE, F.FINALLY)

    def test_branch_in_the_gap_refused(self):
        from address_link import LinkFailure
        n = F.patched({DEAD: b'\xeb\x00\x90\x90'})  # the dead statement -> jmp +0; nop; nop
        with self.assertRaisesRegex(LinkFailure, 'regex62_unowned_bytes'):
            self.D.bounded(n, VA, VA + SIZE, F.FINALLY)

    def test_dead_bytes_differ_refused(self):
        from address_link import LinkFailure
        n = F.patched({DEAD: b'\xc6\x45\xf7\x01'})  # Result := True in the native dead statement
        with self.assertRaisesRegex(LinkFailure, 'dead_statement_differs'):
            self.D.prove(self.code, self.at, self.L.pe, F.image(n, VA, SIZE), VA, n, self.bind, finally_handlers=[F.FINALLY])

    def test_replay_of_another_profile_refused(self):
        from address_link import LinkFailure
        receipt = dict(self.receipt(self.code, self.raw, F.native()), cfg_profile='d7-basm-align-pad-v1')
        with self.assertRaisesRegex(LinkFailure, 'dead_statement_profile_changed'):
            self.D.replay(self.code, self.at, self.L.pe, VA, receipt)

    def test_limits(self):
        self.assertEqual(self.D.MAX_RUN, 16)


if __name__ == '__main__':
    unittest.main()
