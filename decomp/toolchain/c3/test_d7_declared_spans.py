"""Tests of d7_declared_spans (d7-declared-global-spans-v1): the dep_spans rule applied to declared globals named in
targets.json, and its refusals (not a target, dep_ name, code segment, ambiguous MAP symbol), plus the cap.

    C:/cossacks-deep/.local/recovery310/Scripts/python.exe -m unittest test_d7_declared_spans   (from decomp/toolchain/c3)
"""
import sys
import unittest
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(HERE.parents[2] / 'tools/d7_lifter'))
import d7_declared_spans as S  # noqa: E402
from dep_spans import dep_spans  # noqa: E402


def e(symbol, address, segment=2):
    return dict(symbol=symbol, address=address, segment=segment)


class DeclaredSpans(unittest.TestCase):
    def test_declared_global_span_like_dep_spans(self):
        entries = [e('U.FrameRecord', 0x10000), e('U.Other', 0x10020), e('U.dep_008F7010', 0x10040), e('U.Last', 0x10100)]
        got = S.declared_spans(entries, {'U.FrameRecord': 0x8FAB90})
        self.assertEqual(got, [dict(rebuilt=0x10000, native=0x8FAB90, size=0x20)])
        # the same layout under a dep_ name gives the same span through dep_spans
        dep = dep_spans([e('U.dep_008FAB90', 0x10000), e('U.Other', 0x10020)])
        self.assertEqual(dep, got)

    def test_dep_names_left_to_dep_spans(self):
        entries = [e('U.dep_008F7010', 0x10000), e('U.Next', 0x10010)]
        self.assertEqual(S.declared_spans(entries, {'U.dep_008F7010': 0x8F7010}), [])

    def test_not_a_target(self):
        self.assertEqual(S.declared_spans([e('U.X', 0x10000), e('U.Y', 0x10010)], {'U.Y': 0x900000}),
                         [dict(rebuilt=0x10010, native=0x900000, size=16)])

    def test_code_segment_never_spanned(self):
        self.assertEqual(S.declared_spans([e('U.Proc', 0x401000, 1), e('U.Q', 0x401010, 1)], {'U.Proc': 0x500000}), [])

    def test_ambiguous_symbol_refused(self):
        entries = [e('U.X', 0x10000), e('U.X', 0x10010), e('U.Z', 0x10020)]
        self.assertEqual(S.declared_spans(entries, {'U.X': 0x900000}), [])

    def test_next_symbol_of_same_segment_and_cap(self):
        entries = [e('U.A', 0x10000, 2), e('U.B', 0x10004, 3), e('U.C', 0x10400, 2)]
        self.assertEqual(S.declared_spans(entries, {'U.A': 0x900000}), [dict(rebuilt=0x10000, native=0x900000, size=S.LIMIT)])

    def test_last_symbol_sixteen_bytes(self):
        self.assertEqual(S.declared_spans([e('U.A', 0x10000)], {'U.A': 0x900000}),
                         [dict(rebuilt=0x10000, native=0x900000, size=16)])

    def test_extents_like_array_low_bound(self):
        import d7_array_low_bound as ALOW
        entries = [e('U.Tab', 0x10008), e('U.Next', 0x10040), e('U.Last', 0x10080)]
        got = S.declared_extents(entries, {'U.Tab': 0x8FB068})
        self.assertEqual(got, [(0x10008, 0x8FB068, 0x38)])
        dep = ALOW.extents([e('U.dep_008FB068', 0x10008), e('U.Next', 0x10040)])
        self.assertEqual(dep, got)

    def test_extents_refusals(self):
        entries = [e('U.dep_008FB068', 0x10000), e('U.X', 0x10010), e('U.X', 0x10020), e('U.C', 0x401000, 1),
                   e('U.C2', 0x401010, 1), e('U.Last', 0x10040)]
        targets = {'U.dep_008FB068': 0x8FB068, 'U.X': 0x900000, 'U.C': 0x500000, 'U.Last': 0x900100}
        self.assertEqual(S.declared_extents(entries, targets), [])


if __name__ == '__main__':
    unittest.main()
