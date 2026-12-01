"""Tests of d7_ret_tail (d7-ret-tail-v1) on System.EndThread 004053F8 (Delphi 7.1: `push eax; call ExitThread; ret`,
7 bytes; fixed-index entry 004053F8..004053FE, 6 bytes) and near misses. Fixture: fixtures/d7_rules4 and
decomp/game-g/cossacks.exe.

    C:/cossacks-deep/.local/recovery310/Scripts/python.exe -m unittest test_d7_ret_tail   (from decomp/toolchain/c3)
"""
import copy
import sys
import unittest
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(HERE / 'fixtures/d7_rules4'))
import rules4_fixture as F  # noqa: E402

VA, ENTRY_END, END = 0x4053F8, 0x4053FE, 0x4053FF


@unittest.skipUnless(F.READY, 'fixture or native image missing')
class RetTail(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        import d7_ret_tail as T
        cls.T, cls.index = T, F.index()

    def refused(self, reason, pe=None, va=VA, entry_end=ENTRY_END, end=END, index=None):
        from address_link import LinkFailure
        with self.assertRaisesRegex(LinkFailure, reason):
            self.T.ret_tail(pe or F.native(), va, entry_end, end, index or self.index)

    def test_endthread_tail(self):
        self.assertEqual(self.index['ranges'][str(VA)]['chunks'], [dict(start=VA, end=ENTRY_END)])
        self.assertEqual(self.T.ret_tail(F.native(), VA, ENTRY_END, END, self.index), [dict(start=VA, end=END)])
        self.assertEqual(self.T.tail_instruction(F.native(), ENTRY_END, END).mnemonic, 'ret')

    def test_strict_proof_of_the_whole_extent(self):
        # the row stays ordinary: the bounds walk closes at the RET and prove_body/replay_link cover all 7 bytes
        import address_link
        from address_link import decode, sha
        L = F.Library('delphi71')
        at, code, va, raw = L.body('004053F8')
        self.assertEqual((len(code), raw[-1]), (END - VA, 0xC3))
        bind = L.bindings('004053F8')
        patches = address_link.prove_body(code, at, L.pe, raw, va, F.native(), bind, finally_handlers=[F.FINALLY])
        proof = dict(schema=1, native_va=va, compiled_va=at, size=len(code), compiled_sha256=sha(code), native_sha256=sha(raw),
                     instruction_sizes=[i.size for i in decode(code, at)], patches=patches, compiled_finally_handlers=[])
        self.assertEqual(address_link.replay_link(code, at, L.pe, va, proof), raw)

    def test_multi_chunk_entry_refused(self):
        # 00405B84 has two chunks (the split entry of index-split-v1): no RET tail rule there
        self.refused('ret_tail_entry_not_single_chunk', va=0x405B84, entry_end=0x405BA8, end=0x405BA9)

    def test_entry_end_must_match(self):
        self.refused('ret_tail_entry_not_single_chunk', entry_end=ENTRY_END - 1)

    def test_tail_not_a_ret_refused(self):
        self.refused('ret_tail_not_ret', pe=F.patched({ENTRY_END: b'\xcc'}))

    def test_longer_tail_refused(self):
        self.refused('ret_tail_size', end=ENTRY_END + 4)

    def test_tail_after_a_jmp_refused(self):
        # call ExitThread -> jmp ExitThread: the RET is not reached by fall-through
        self.refused('ret_tail_not_fall_through', pe=F.patched({VA + 1: b'\xe9'}))

    def test_index_entry_inside_the_tail_refused(self):
        index = copy.deepcopy(self.index)
        index['ranges'][str(ENTRY_END)] = dict(chunks=[dict(start=ENTRY_END, end=END)])
        self.refused('ret_tail_index_entry_starts_inside', index=index)

    def test_foreign_chunk_in_the_tail_refused(self):
        index = copy.deepcopy(self.index)
        index['ranges']['1'] = dict(chunks=[dict(start=ENTRY_END, end=END)])
        self.refused('ret_tail_overlaps_index_entry', index=index)


@unittest.skipUnless(F.READY, 'fixture or native image missing')
class RetTailInTheRoundBuild(unittest.TestCase):
    def test_rules4_tail_takes_the_ret_tail_first(self):
        sys.path.insert(0, str(F.ROOT / 'tools/d7_lifter'))
        import rules_wave
        self.assertIn('RETTAIL.tail_instruction(n, entry_end, end)', rules_wave.RULES4_TAIL)
        self.assertIn('return rules2_tail(n, va, entry_end, end, index)', rules_wave.RULES4_TAIL)


if __name__ == '__main__':
    unittest.main()
