"""Tests of d7_basm_dead_end_ret (d7-basm-dead-end-ret-v1) on System.WStrError 00405B18 (Delphi 7.1 asm `MOV AL,
reOutOfMemory; JMP Error`: 7 bytes of code and the assembler's dead end-RET at 00405B1F) and near misses.
Fixture: fixtures/d7_rules3 and decomp/game-g/cossacks.exe.

    C:/cossacks-deep/.local/recovery310/Scripts/python.exe -m unittest test_d7_basm_dead_end_ret   (from decomp/toolchain/c3)
"""
import json
import sys
import unittest
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(HERE / 'fixtures/d7_rules3'))
import rules3_fixture as F  # noqa: E402  (a module name of its own: the RULES2 tests import `fixture`)

VA, SIZE = 0x405B18, 8


@unittest.skipUnless(F.READY, 'fixture or native image missing')
class BasmDeadEndRet(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        import d7_basm_dead_end_ret as R
        cls.R, cls.L = R, F.Library('delphi71')
        cls.at, cls.code, _, cls.raw = cls.L.body('00405B18')
        cls.bind = cls.L.bindings('00405B18')

    def receipt(self):
        from address_link import decode, sha
        patches = self.R.prove(self.code, self.at, self.L.pe, self.raw, VA, F.native(), self.bind, finally_handlers=[F.FINALLY])
        return json.loads(json.dumps(dict(schema=1, cfg_profile=self.R.PROFILE, native_va=VA, compiled_va=self.at,
                                          size=SIZE, compiled_sha256=sha(self.code), native_sha256=sha(self.raw),
                                          instruction_sizes=[i.size for i in decode(self.code, self.at)], patches=patches,
                                          compiled_finally_handlers=[])))

    def test_walks(self):
        raw, nshape = self.R.bounded(F.native(), VA, VA + SIZE, F.FINALLY)
        code, cshape = self.R.bounded(self.L.pe, self.at, self.at + SIZE, 0)
        self.assertEqual((raw, code), (self.raw, self.code))
        self.assertEqual((nshape['dead_ret'], cshape['dead_ret']), (SIZE - 1, SIZE - 1))

    def test_proof_and_replay(self):
        self.assertEqual(self.R.replay(self.code, self.at, self.L.pe, VA, self.receipt()), self.raw)

    def test_accepted_walk_and_proof_refuse(self):
        import d7_basm_bounds as BASM
        import address_link
        from address_link import LinkFailure
        self.assertEqual(len(BASM.bounded(F.native(), VA, VA + SIZE, F.FINALLY)[0]), SIZE - 1)
        with self.assertRaisesRegex(LinkFailure, 'unreachable_body_bytes'):
            address_link.prove_body(self.code, self.at, self.L.pe, self.raw, VA, F.native(), self.bind,
                                    finally_handlers=[F.FINALLY])

    def test_ret_outside_the_extent_is_not_owned(self):
        from address_link import LinkFailure
        with self.assertRaisesRegex(LinkFailure, 'regex62_no_dead_end_ret'):
            self.R.bounded(F.native(), VA, VA + SIZE - 1, F.FINALLY)

    def test_other_byte_refused(self):
        from address_link import LinkFailure
        with self.assertRaisesRegex(LinkFailure, 'regex62_no_dead_end_ret'):
            self.R.bounded(F.patched({VA + SIZE - 1: b'\xcc'}), VA, VA + SIZE, F.FINALLY)

    def test_after_a_falling_instruction_refused(self):
        from address_link import LinkFailure
        # jmp Error -> call Error: the RET is reached, the walk owns it as code, nothing is dead
        n = F.patched({VA + 2: b'\xe8'})
        with self.assertRaisesRegex(LinkFailure, 'regex62_no_dead_end_ret'):
            self.R.bounded(n, VA, VA + SIZE, F.FINALLY)

    def test_compiled_without_the_ret_refused(self):
        from address_link import LinkFailure
        with self.assertRaisesRegex(LinkFailure, 'dead_end_ret_differs'):
            self.R.prove(self.code[:-1], self.at, self.L.pe, self.raw[:-1], VA, F.native(), self.bind,
                         finally_handlers=[F.FINALLY])

    def test_replay_of_another_profile_refused(self):
        from address_link import LinkFailure
        with self.assertRaisesRegex(LinkFailure, 'dead_end_ret_profile_changed'):
            self.R.replay(self.code, self.at, self.L.pe, VA, dict(self.receipt(), cfg_profile='d7-basm-bounds-v1'))


if __name__ == '__main__':
    unittest.main()
