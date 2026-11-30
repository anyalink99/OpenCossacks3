"""Tests of d7_basm_indirect_ladder (d7-basm-indirect-ladder-v1) on FastCode FillChar_MMX 004173C0 (store ladder ending at
its own @@Done RET) and FillChar_SSE 0041731C (ladder ending at @@Done 004173BC, a separately accepted 1-byte body),
and near misses. Fixture: fixtures/d7_rules2 and decomp/game-g/cossacks.exe.

    C:/cossacks-deep/.local/recovery310/Scripts/python.exe -m unittest test_d7_basm_indirect_ladder   (from decomp/toolchain/c3)
"""
import json
import sys
import unittest
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(HERE / 'fixtures/d7_rules2'))
import fixture as F  # noqa: E402

MMX, MMX_SIZE = 0x4173C0, 145
SSE, SSE_SIZE = 0x41731C, 160


@unittest.skipUnless(F.READY, 'fixture or native image missing')
class BasmIndirectLadder(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        import d7_basm_indirect_ladder as B
        cls.B, cls.L = B, F.Library('delphi70')
        cls.bind = dict(cls.L.dep_bindings())

    def proof_and_replay(self, key, va, size):
        from address_link import sha
        at, code, _, raw = self.L.body(key)
        rraw, nshape, _, _ = self.B.bounded(F.native(), va, va + size, [F.FINALLY])
        ccode, cshape, _, _ = self.B.bounded(self.L.pe, at, at + size, [])
        self.assertEqual((rraw, ccode), (raw, code))
        self.assertEqual(nshape, cshape)
        patches, shape, _ = self.B.prove(code, at, self.L.pe, raw, va, F.native(), self.bind, finally_handlers=[F.FINALLY])
        receipt = json.loads(json.dumps(dict(schema=1, cfg_profile=self.B.PROFILE, compiled_va=at, native_va=va, size=size,
                                             compiled_sha256=sha(code), native_sha256=sha(raw),
                                             compiled_finally_handlers=[], compiled_case_shape=shape, patches=patches)))
        self.assertEqual(self.B.replay(code, at, self.L.pe, va, receipt), raw)
        return nshape, patches

    def test_ladder_with_its_own_label(self):
        shape, patches = self.proof_and_replay('004173C0', MMX, MMX_SIZE)
        (ladder,) = shape['ladders']
        self.assertEqual((ladder['label'], ladder['count'], ladder['end']), (MMX_SIZE - 1, 16, False))
        lea = next(p for p in patches if p['native_target'] == MMX + ladder['label'] and p['kind'] == 'image_memory')
        self.assertEqual(lea['evidence'], 'same_internal_instruction')

    def test_ladder_ending_at_a_separate_ret(self):
        shape, patches = self.proof_and_replay('0041731C', SSE, SSE_SIZE)
        (ladder,) = shape['ladders']
        self.assertEqual((ladder['label'], ladder['count'], ladder['end']), (SSE_SIZE, 16, True))
        ends = [p for p in patches if p['native_target'] == SSE + SSE_SIZE]
        self.assertEqual({p['kind'] for p in ends}, {'image_memory', 'relative_branch'})  # lea and jle @@Done
        self.assertTrue(all(p['evidence'] == 'same_internal_instruction' for p in ends))

    def test_accepted_profile_refuses(self):
        import d7_basm_indirect_link as BI
        from address_link import LinkFailure
        with self.assertRaisesRegex(LinkFailure, 'case_unowned_gap'):
            BI.bounded(F.native(), MMX, MMX + MMX_SIZE, [F.FINALLY])

    def test_end_label_without_ret_refused(self):
        from address_link import LinkFailure
        n = F.patched({SSE + SSE_SIZE: b'\xcc'})
        with self.assertRaises(LinkFailure):
            self.B.bounded(n, SSE, SSE + SSE_SIZE, [F.FINALLY])

    def test_other_scale_is_not_a_ladder(self):
        from address_link import LinkFailure
        _, shape, ins, _ = self.B.bounded(F.native(), MMX, MMX + MMX_SIZE, [F.FINALLY])
        lea = next(i for i in ins if i.mnemonic == 'lea' and i.op_str.startswith('edx, [edx*2'))
        sib = lea.address + 2
        self.assertEqual(F.image(F.native(), sib, 1), b'\x55')  # scale 2, index edx, no base
        n = F.patched({sib: b'\x95'})  # scale 4
        with self.assertRaisesRegex(LinkFailure, 'case_unowned_gap'):
            self.B.bounded(n, MMX, MMX + MMX_SIZE, [F.FINALLY])

    def test_limit(self):
        self.assertEqual(self.B.MAX_STEPS, 64)


if __name__ == '__main__':
    unittest.main()
