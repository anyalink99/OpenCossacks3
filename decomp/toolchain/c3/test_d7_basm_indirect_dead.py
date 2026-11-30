"""Tests of d7_basm_indirect_dead (d7-basm-indirect-dead-v1) on FastCode FillChar_SSE2 00416DE8 (NOP runs of 5 and 12
bytes, a trailing 32-cell DD table and the dead end-RET at 00417318), Pos_JOH_SSE2 00415244 (one table read through three
dispatch bases, `xor eax, eax; ret` after a table dispatch) and near misses.
Fixture: fixtures/d7_rules2 and decomp/game-g/cossacks.exe.

    C:/cossacks-deep/.local/recovery310/Scripts/python.exe -m unittest test_d7_basm_indirect_dead   (from decomp/toolchain/c3)
"""
import json
import sys
import unittest
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(HERE / 'fixtures/d7_rules2'))
import fixture as F  # noqa: E402

FILL, FILL_SIZE = 0x416DE8, 1329
POS, POS_SIZE = 0x415244, 508


@unittest.skipUnless(F.READY, 'fixture or native image missing')
class BasmIndirectDead(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        import d7_basm_indirect_dead as B
        cls.B, cls.L = B, F.Library('delphi70')
        cls.bind = dict(cls.L.dep_bindings())

    def proof_and_replay(self, key, va, size):
        from address_link import sha
        at, code, _, raw = self.L.body(key)
        rraw, nshape, _, _ = self.B.bounded(F.native(), va, va + size, [F.FINALLY])
        ccode, cshape, _, _ = self.B.bounded(self.L.pe, at, at + size + 8, [])
        self.assertEqual((rraw, ccode), (raw, code))
        self.assertEqual(nshape, cshape)
        patches, shape, _ = self.B.prove(code, at, self.L.pe, raw, va, F.native(), self.bind, finally_handlers=[F.FINALLY])
        receipt = json.loads(json.dumps(dict(schema=1, cfg_profile=self.B.PROFILE, compiled_va=at, native_va=va, size=size,
                                             compiled_sha256=sha(code), native_sha256=sha(raw),
                                             compiled_finally_handlers=[], compiled_case_shape=shape, patches=patches)))
        self.assertEqual(self.B.replay(code, at, self.L.pe, va, receipt), raw)
        return nshape

    def test_fillchar_nop_runs_and_dead_ret(self):
        shape = self.proof_and_replay('00416DE8', FILL, FILL_SIZE)
        self.assertEqual(shape['dead_ret'], FILL_SIZE - 1)
        self.assertEqual(shape['dead'], [])
        self.assertEqual(sorted(n for _, n in shape['padding'] if n > 3), [5, 12])
        self.assertIn(FILL_SIZE - 1, [t['offset'] + 4 * t['count'] for t in shape['tables']])  # the RET right after a table

    def test_pos_dead_code_after_a_dispatch(self):
        shape = self.proof_and_replay('00415244', POS, POS_SIZE)
        self.assertEqual(shape['dead'], [[0x415302 - POS, 3]])  # xor eax, eax; ret
        self.assertEqual(len(shape['tables']), 3)  # table, table - 64, table + 68
        self.assertEqual(shape['dead_ret'], None)

    def test_accepted_profile_refuses(self):
        import d7_basm_indirect_link as BI
        from address_link import LinkFailure
        for va, size in ((FILL, FILL_SIZE), (POS, POS_SIZE)):
            with self.assertRaisesRegex(LinkFailure, 'case_unowned_gap'):
                BI.bounded(F.native(), va, va + size, [F.FINALLY])

    def test_without_the_ret_in_the_extent(self):
        _, shape, _, _ = self.B.bounded(F.native(), FILL, FILL + FILL_SIZE - 1, [F.FINALLY])
        self.assertEqual((shape['dead_ret'], shape['size']), (None, FILL_SIZE - 1))

    def test_other_byte_than_ret_not_owned(self):
        n = F.patched({FILL + FILL_SIZE - 1: b'\xcc'})
        _, shape, _, _ = self.B.bounded(n, FILL, FILL + FILL_SIZE, [F.FINALLY])
        self.assertEqual((shape['dead_ret'], shape['size']), (None, FILL_SIZE - 1))

    def test_non_nop_filler_refused(self):
        from address_link import LinkFailure
        _, shape, _, _ = self.B.bounded(F.native(), FILL, FILL + FILL_SIZE, [F.FINALLY])
        start = next(o for o, k in shape['padding'] if k == 12)
        n = F.patched({FILL + start + 5: b'\xcc'})
        with self.assertRaisesRegex(LinkFailure, 'case_unowned_gap'):
            self.B.bounded(n, FILL, FILL + FILL_SIZE, [F.FINALLY])

    def test_dead_code_with_a_branch_refused(self):
        from address_link import LinkFailure
        n = F.patched({0x415302: b'\xeb\x00'})  # xor eax, eax -> jmp +0: not straight-line dead code
        with self.assertRaisesRegex(LinkFailure, 'case_unowned_gap|case_edge_into_data'):
            self.B.bounded(n, POS, POS + POS_SIZE, [F.FINALLY])

    def test_dead_code_without_ret_refused(self):
        from address_link import LinkFailure
        n = F.patched({0x415304: b'\x90'})  # ret -> nop: the run no longer ends in ret
        with self.assertRaisesRegex(LinkFailure, 'case_unowned_gap'):
            self.B.bounded(n, POS, POS + POS_SIZE, [F.FINALLY])

    def test_limits(self):
        self.assertEqual((self.B.MAX_NOP_RUN, self.B.MAX_DEAD), (64, 16))


if __name__ == '__main__':
    unittest.main()
