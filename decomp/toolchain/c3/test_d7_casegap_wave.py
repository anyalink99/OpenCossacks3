"""Case-table gap round-build edits (wave 10 TOOLS; tools/d7_lifter/rules_wave.py CASEGAP_EDITS): applied once on top of
the NEST build (also over pack's index-merge-v1 and index-split-v1 states), only for a round of a CASEGAP profile;
casegap=False (every other round) leaves the NEST build byte-identical; pack.py selects the edits by the round's profile.

    C:/cossacks-deep/.local/recovery310/Scripts/python.exe -m unittest test_d7_casegap_wave   (from decomp/toolchain/c3)
"""
import importlib.util
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
BASE = ROOT / 'decomp/experiments/game-template-bodies-246-20261123/build.py'


def rules_wave():
    spec = importlib.util.spec_from_file_location('rules_wave_casegap_test', ROOT / 'tools/d7_lifter/rules_wave.py')
    m = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(m)
    return m


@unittest.skipUnless(BASE.is_file(), 'base round 246 missing')
class CaseGapWaveTest(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.rw = rules_wave()
        cls.base = BASE.read_text(encoding='utf-8')

    def test_edits_apply_once_and_compile(self):
        text = self.rw.patch_build(self.base, casegap=True)
        compile(text, 'build.py', 'exec')
        for line in ('import d7_case_byte_link_v2 as CASEB2\n', 'import d7_case_table_gap as CASEGAP\n',
                     'RULES_LINK[CASEB2.PROFILE] = CASEB2', 'CASEGAP_ROWS = []',
                     'elif L in (BASMIND, BASMINDC, CASEOPC, BASMICALL, BASMDEAD, BASMLADDER, CASEB2):',
                     "CASEGAP_ROWS.append(CASEGAP.check(index, va, item['size'], nshape0, L.PROFILE, raw))",
                     'case_table_gap_rows=CASEGAP_ROWS,'):
            self.assertEqual(text.count(line), 1, line)
        # the check runs on the native walk of the guarded-case sub-branch, before any binder or proof
        sub = text.split('elif L in (BASMIND, BASMINDC, CASEOPC, BASMICALL, BASMDEAD, BASMLADDER, CASEB2):', 1)[1]
        self.assertLess(sub.index('CASEGAP.check('), sub.index('rules_bind(at, vcode, va, vraw, item)'))
        self.assertLess(sub.index('raw, nshape0, _, _ = L.bounded(n, va, end, [FINALLY])'), sub.index('CASEGAP.check('))
        # the rules link branch is taken before the base case branch (d7_case_link) and the ordinary path (handler_gaps)
        self.assertLess(text.index("        if item.get('profile') in RULES_LINK:\n"), text.index("        if item.get('profile') == CASE.PROFILE:\n"))

    def test_casegap_false_is_the_nest_build(self):
        text = self.rw.patch_build(self.base)
        self.assertNotIn('CASEGAP', text)
        self.assertNotIn('d7_case_byte_link_v2', text)
        full = self.rw.patch_build(self.base, casegap=True)
        for old, new in self.rw.CASEGAP_EDITS:
            full = full.replace(new, old, 1)
        self.assertEqual(full, text)

    def test_with_split_and_merge_states(self):
        compile(self.rw.patch_build(self.base, split=True, casegap=True), 'build.py', 'exec')
        merged = self.base.replace("        if len(chunks) > 1:\n            # the row may run past",
                                   "        if item.get('merges'):\n            chunks, entry_end = merged_extent(va, item, index)"
                                   "  # index-merge-v1\n            indexed = True\n        elif len(chunks) > 1:\n"
                                   "            # the row may run past", 1)
        self.assertNotEqual(merged, self.base)
        compile(self.rw.patch_build(merged, casegap=True), 'build.py', 'exec')

    def test_only_on_top_of_nest(self):
        for flags in (dict(nest=False), dict(rules4=False), dict(rules3=False), dict(rules2=False)):
            with self.assertRaises(SystemExit):
                self.rw.patch_build(self.base, casegap=True, **flags)

    def test_pack_selects_the_edits_by_profile(self):
        self.assertEqual(self.rw.CASEGAP_PROFILES, ('d7-guarded-two-level-case-v2',))
        pack = (ROOT / 'tools/d7_lifter/pack.py').read_text(encoding='utf-8')
        self.assertEqual(pack.count('_casegap = bool(_profiles & set(rules_wave.CASEGAP_PROFILES))'), 1)
        # the pack line also passes the later wave-10 flags (rtlx: TOOLS, xtdd: TOOLS2)
        self.assertEqual(pack.count('b = rules_wave.patch_build(b, split=_SPLIT, casegap=_casegap, rtlx=_rtlx, xtdd=_xtdd)'), 1)
        import sys
        sys.path.insert(0, str(ROOT / 'decomp/toolchain/c3'))
        import d7_case_table_gap
        self.assertEqual(d7_case_table_gap.PROFILES, self.rw.CASEGAP_PROFILES)


if __name__ == '__main__':
    unittest.main()
