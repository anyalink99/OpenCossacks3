"""Tests of d7_basm_indirect_dead_end_ret (d7-basm-indirect-dead-end-ret-v1) on the Indy IdWinSock2 stubs
WS2Stub_WSACleanup 005ADD48 and WS2Stub_accept 005ADD58 (`mov eax, N; call WS2Call; jmp eax` and the assembler's dead
end-RET, 13 bytes; then the linker's `8d 40 00` fill) and near misses. Fixture: fixtures/d7_rules4 and
decomp/game-g/cossacks.exe.

    C:/cossacks-deep/.local/recovery310/Scripts/python.exe -m unittest test_d7_basm_indirect_dead_end_ret   (from decomp/toolchain/c3)
"""
import json
import sys
import unittest
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(HERE / 'fixtures/d7_rules4'))
import rules4_fixture as F  # noqa: E402

VA, SIZE = 0x5ADD48, 13


@unittest.skipUnless(F.READY, 'fixture or native image missing')
class BasmIndirectDeadEndRet(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        import d7_basm_indirect_dead_end_ret as R
        cls.R, cls.L = R, F.Library('delphi70')
        cls.at, cls.code, _, cls.raw = cls.L.body('005ADD48')
        cls.bind = cls.L.bindings('005ADD48')

    def receipt(self, key='005ADD48'):
        from address_link import sha
        at, code, va, raw = self.L.body(key)
        patches, cshape, _ = self.R.prove(code, at, self.L.pe, raw, va, F.native(), self.L.bindings(key),
                                          finally_handlers=[F.FINALLY])
        return json.loads(json.dumps(dict(schema=1, cfg_profile=self.R.PROFILE, compiled_va=at, native_va=va, size=len(code),
                                          compiled_sha256=sha(code), native_sha256=sha(raw), compiled_finally_handlers=[],
                                          compiled_case_shape=cshape, patches=patches)))

    def test_walks(self):
        raw, nshape, _, _ = self.R.bounded(F.native(), VA, VA + SIZE, [F.FINALLY])
        # the compiled walk runs to the routine's MAP extent (RET and fill): it owns the RET, never the fill
        code, cshape, _, _ = self.R.bounded(self.L.pe, self.at, self.at + SIZE + 3, [])
        self.assertEqual((raw, code), (self.raw, self.code))
        self.assertEqual(raw[-3:], bytes.fromhex('ffe0c3'))
        self.assertEqual((nshape['dead_ret'], cshape['dead_ret'], nshape['opaque'], nshape['tables']), (SIZE - 1, SIZE - 1, [10], []))
        self.assertEqual(F.R3.image(self.L.pe, self.at + SIZE, 3), bytes.fromhex('8d4000'))

    def test_proof_and_replay(self):
        for key in ('005ADD48', '005ADD58'):
            at, code, va, raw = self.L.body(key)
            self.assertEqual(self.R.replay(code, at, self.L.pe, va, self.receipt(key)), raw)

    def test_accepted_walk_leaves_the_ret(self):
        import d7_basm_indirect_link as BI
        self.assertEqual(len(BI.bounded(F.native(), VA, VA + SIZE, [F.FINALLY])[0]), SIZE - 1)

    def test_ret_outside_the_extent_is_not_owned(self):
        from address_link import LinkFailure
        with self.assertRaisesRegex(LinkFailure, 'basm_no_dead_end_ret'):
            self.R.bounded(F.native(), VA, VA + SIZE - 1, [F.FINALLY])

    def test_other_byte_refused(self):
        from address_link import LinkFailure
        with self.assertRaisesRegex(LinkFailure, 'basm_no_dead_end_ret'):
            self.R.bounded(F.patched({VA + SIZE - 1: b'\xcc'}), VA, VA + SIZE, [F.FINALLY])

    def test_after_a_computed_call_refused(self):
        from address_link import LinkFailure
        # jmp eax -> call eax: the RET is reached and no computed jump is left (the pinned indirect walk refuses)
        with self.assertRaisesRegex(LinkFailure, 'basm_indirect_required'):
            self.R.bounded(F.patched({VA + 10: b'\xff\xd0'}), VA, VA + SIZE, [F.FINALLY])

    def test_after_a_direct_jmp_refused(self):
        from address_link import LinkFailure
        # jmp eax -> jmp $ (a direct jump): not a computed tail transfer (d7-basm-dead-end-ret-v1's case)
        with self.assertRaisesRegex(LinkFailure, 'basm_indirect_required'):
            self.R.bounded(F.patched({VA + 10: b'\xeb\xfe'}), VA, VA + SIZE, [F.FINALLY])

    def test_jumped_to_ret_refused(self):
        from address_link import LinkFailure
        # call WS2Call -> jz <the RET>; nop x3: the computed jmp stays, but an edge reaches the RET (code, not dead)
        with self.assertRaisesRegex(LinkFailure, 'basm_no_dead_end_ret'):
            self.R.bounded(F.patched({VA + 5: b'\x74\x05\x90\x90\x90'}), VA, VA + SIZE, [F.FINALLY])

    def test_compiled_without_the_ret_refused(self):
        from address_link import LinkFailure
        with self.assertRaisesRegex(LinkFailure, 'basm_no_dead_end_ret'):
            self.R.prove(self.code[:-1], self.at, self.L.pe, self.raw[:-1], VA, F.native(), self.bind,
                         finally_handlers=[F.FINALLY])

    def test_replay_of_another_profile_refused(self):
        from address_link import LinkFailure
        with self.assertRaisesRegex(LinkFailure, 'case_profile_version'):
            self.R.replay(self.code, self.at, self.L.pe, VA, dict(self.receipt(), cfg_profile='d7-basm-indirect-v1'))

    def test_replay_of_the_accepted_shape_refused(self):
        from address_link import LinkFailure
        # a receipt whose shape lacks the dead RET (the accepted 12-byte walk) does not replay the 13-byte body
        receipt = self.receipt()
        receipt['compiled_case_shape'] = dict(receipt['compiled_case_shape'], dead_ret=None, size=SIZE - 1)
        with self.assertRaisesRegex(LinkFailure, 'case_control_or_table_changed'):
            self.R.replay(self.code, self.at, self.L.pe, VA, receipt)


if __name__ == '__main__':
    unittest.main()
