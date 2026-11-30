"""Tests of d7_basm_indirect_call (d7-basm-indirect-call-v1) on System._ExceptionHandler 00404EB8 (Delphi 7.1: CALL EDX,
CALL ECX, CALL [RtlUnwindProc], JE into another routine, PUSH offset @@returnAddress) and near misses.
Fixture: fixtures/d7_rules2 and decomp/game-g/cossacks.exe.

    C:/cossacks-deep/.local/recovery310/Scripts/python.exe -m unittest test_d7_basm_indirect_call   (from decomp/toolchain/c3)
"""
import json
import sys
import unittest
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(HERE / 'fixtures/d7_rules2'))
import fixture as F  # noqa: E402

VA, SIZE = 0x404EB8, 157


@unittest.skipUnless(F.READY, 'fixture or native image missing')
class BasmIndirectCall(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        import d7_basm_indirect_call as B
        cls.B, cls.L = B, F.Library('delphi71')
        cls.at, cls.code, cls.va, cls.raw = cls.L.body('00404EB8')
        cls.bind = dict(cls.L.dep_bindings())

    def test_shapes_proof_and_replay(self):
        from address_link import LinkFailure, sha
        raw, nshape, _, _ = self.B.bounded(F.native(), VA, VA + SIZE, [F.FINALLY])
        code, cshape, cins, _ = self.B.bounded(self.L.pe, self.at, self.at + SIZE, [])
        self.assertEqual((raw, code), (self.raw, self.code))
        self.assertEqual(nshape, cshape)
        self.assertEqual(nshape['profile'], 'd7-basm-indirect-call-v1')
        self.assertEqual(len(nshape['labels']), 1)  # @@returnAddress
        self.assertEqual(len(nshape['calls']), 3)   # CALL [RtlUnwindProc], CALL EDX, CALL ECX
        self.assertEqual((nshape['tables'], nshape['opaque']), ([], []))
        patches, shape, _ = self.B.prove(self.code, self.at, self.L.pe, self.raw, VA, F.native(), self.bind, finally_handlers=[F.FINALLY])
        label = next(p for p in patches if p['native_target'] == VA + nshape['labels'][0])
        self.assertEqual(label['evidence'], 'same_internal_instruction')
        receipt = json.loads(json.dumps(dict(schema=1, cfg_profile=self.B.PROFILE, compiled_va=self.at, native_va=VA, size=SIZE,
                                             compiled_sha256=sha(self.code), native_sha256=sha(self.raw),
                                             compiled_finally_handlers=[], compiled_case_shape=shape, patches=patches)))
        self.assertEqual(self.B.replay(self.code, self.at, self.L.pe, VA, receipt), self.raw)
        receipt['cfg_profile'] = 'd7-basm-indirect-condjump-v1'
        with self.assertRaises(LinkFailure):
            self.B.replay(self.code, self.at, self.L.pe, VA, receipt)

    def test_accepted_profiles_refuse(self):
        import d7_basm_indirect_condjump as BIC
        from address_link import LinkFailure
        with self.assertRaisesRegex(LinkFailure, 'basm_indirect_required'):
            BIC.bounded(F.native(), VA, VA + SIZE, [F.FINALLY])

    def test_pushed_address_inside_an_instruction_refused(self):
        from address_link import LinkFailure
        _, nshape, ins, _ = self.B.bounded(F.native(), VA, VA + SIZE, [F.FINALLY])
        push = next(i for i in ins if i.bytes[0] == 0x68)
        target = int.from_bytes(bytes(push.bytes[1:5]), 'little')
        n = F.patched({push.address + 1: (target + 1).to_bytes(4, 'little')})
        with self.assertRaisesRegex(LinkFailure, 'basm_internal_address_operand'):
            self.B.bounded(n, VA, VA + SIZE, [F.FINALLY])

    def test_layout_change_refused(self):
        from address_link import LinkFailure
        _, _, ins, _ = self.B.bounded(F.native(), VA, VA + SIZE, [F.FINALLY])
        call = next(i for i in ins if bytes(i.bytes) == b'\xff\xd2')  # CALL EDX
        n = F.patched({call.address: b'\x90\x90'})
        with self.assertRaises(LinkFailure):
            self.B.prove(self.code, self.at, self.L.pe, F.image(n, VA, SIZE), VA, n, self.bind, finally_handlers=[F.FINALLY])


if __name__ == '__main__':
    unittest.main()
