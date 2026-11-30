"""Tests of d7_basm_label_entry (d7-basm-label-entry-v1) on System._ClassCreate 004048EC (77 B, Delphi 7.1 asm:
`MOV [ECX].TExcFrame.desc, offset @desc` at 00404904, `@desc: JMP _HandleAnyException` at 00404915 and the handler code
after it up to the RET at 00404938) and near misses. Fixture: fixtures/d7_rules3 and decomp/game-g/cossacks.exe.

    C:/cossacks-deep/.local/recovery310/Scripts/python.exe -m unittest test_d7_basm_label_entry   (from decomp/toolchain/c3)
"""
import json
import sys
import unittest
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(HERE / 'fixtures/d7_rules3'))
import rules3_fixture as F  # noqa: E402  (a module name of its own: the RULES2 tests import `fixture`)

VA, SIZE, ITEM = 0x4048EC, 77, 80  # the item extent ends after 3 bytes of code fill (lea eax, [eax+0])
DESC, STORE = 0x404915, 0x404904


@unittest.skipUnless(F.READY, 'fixture or native image missing')
class BasmLabelEntry(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        import d7_basm_label_entry as B
        cls.B, cls.L = B, F.Library('delphi71')
        cls.at, cls.code, _, cls.raw = cls.L.body('004048EC')
        cls.bind = cls.L.bindings('004048EC')
        t = cls.L.targets['004048EC']
        cls.routine = t['symbol'][len(t['unit']) + 1:]
        cls.handler = cls.L.names['System.@HandleFinally']

    def walks(self, n=None):
        n = n or F.native()
        raw, nshape = self.B.bounded(n, VA, VA + ITEM, F.FINALLY, self.B.EXCEPT_RUNTIMES)
        code, cshape = self.B.bounded(self.L.pe, self.at, self.at + ITEM, self.handler,
                                      self.B.compiled_except_handlers(self.bind))
        return raw, nshape, code, cshape

    def test_walks(self):
        raw, nshape, code, cshape = self.walks()
        self.assertEqual((raw, code), (self.raw, self.code))
        self.assertEqual(nshape['labels'], [DESC - VA])
        self.assertEqual(cshape['labels'], nshape['labels'])
        self.assertEqual(len(raw), SIZE)  # the walk ends at the handler's RET, before the code fill

    def test_proof_and_replay(self):
        from address_link import decode, sha
        source = 'implementation\nfunction _ClassCreate(AClass: TClass; Alloc: Boolean): TObject;\nasm\nend;\n'
        patches = self.B.prove(self.code, self.at, self.L.pe, self.raw, VA, F.native(), self.bind,
                               finally_handlers=[F.FINALLY], source=source, routine=self.routine,
                               compiled_finally=self.handler)
        label = [p for p in patches if p['native_target'] == DESC]
        self.assertEqual([(p['offset'], p['evidence']) for p in label], [(STORE + 3 - VA, 'same_internal_instruction')])
        receipt = json.loads(json.dumps(dict(
            schema=1, cfg_profile=self.B.PROFILE, native_va=VA, compiled_va=self.at, size=SIZE, compiled_sha256=sha(self.code),
            native_sha256=sha(self.raw), instruction_sizes=[i.size for i in decode(self.code, self.at)], patches=patches,
            compiled_finally_handlers=[], compiled_except_handlers=self.B.compiled_except_handlers(self.bind, self.code, self.at))))
        self.assertEqual(len(receipt['compiled_except_handlers']), 1)
        self.assertEqual(self.B.replay(self.code, self.at, self.L.pe, VA, receipt), self.raw)
        # without the receipt's exception runtime the closed CFG refuses the handler code as unreachable
        with self.assertRaisesRegex(Exception, 'unreachable_body_bytes'):  # the loaded address_link's LinkFailure
            self.B.replay(self.code, self.at, self.L.pe, VA, dict(receipt, compiled_except_handlers=[]))

    def test_accepted_walk_ends_before_the_label(self):
        import d7_basm_seh_bounds as SEH
        code, _ = SEH.bounded(F.native(), VA, VA + ITEM, F.FINALLY)
        self.assertEqual(len(code), DESC - VA)

    def test_not_an_asm_routine_refused(self):
        from address_link import LinkFailure
        with self.assertRaisesRegex(LinkFailure, 'label_entry_not_basm_routine'):
            self.B.prove(self.code, self.at, self.L.pe, self.raw, VA, F.native(), self.bind, finally_handlers=[F.FINALLY],
                         source='implementation\nfunction _ClassCreate: TObject;\nbegin\nend;\n', routine=self.routine,
                         compiled_finally=self.handler)

    def test_thunk_to_another_routine_does_not_continue(self):
        # the label's jmp retargeted to @RaiseAgain (not an exception runtime): the walk ends the body after that jmp,
        # the handler code is not owned
        n = F.patched({DESC + 1: (0x404D7C - (DESC + 5)).to_bytes(4, 'little', signed=True)})
        code, shape = self.B.bounded(n, VA, VA + ITEM, F.FINALLY, self.B.EXCEPT_RUNTIMES)
        self.assertEqual((len(code), shape['labels']), (DESC + 5 - VA, [DESC - VA]))

    def test_label_outside_the_body_refused(self):
        from address_link import LinkFailure
        # an extent that ends at the label: the immediate names no in-body address, no label entry
        with self.assertRaisesRegex(LinkFailure, 'no_label_entry'):
            self.B.bounded(F.native(), VA, DESC, F.FINALLY, self.B.EXCEPT_RUNTIMES)

    def test_runtimes(self):
        self.assertEqual(self.B.EXCEPT_RUNTIMES, (0x404A68, 0x404B94))


if __name__ == '__main__':
    unittest.main()
