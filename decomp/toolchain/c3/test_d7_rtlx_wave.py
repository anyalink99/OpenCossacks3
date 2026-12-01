"""RTL exception-dispatcher round-build edits (wave 10 TOOLS; tools/d7_lifter/rules_wave.py RTLX_EDITS): applied once on
top of the NEST build (also over the index-merge/split states), only for a round of d7-rtl-except-handler-v1; rtlx=False
(every other round) leaves the NEST build byte-identical; pack.py selects the edits by the round's profile.

    C:/cossacks-deep/.local/recovery310/Scripts/python.exe -m unittest test_d7_rtlx_wave   (from decomp/toolchain/c3)
"""
import importlib.util
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
BASE = ROOT / 'decomp/experiments/game-template-bodies-246-20261123/build.py'


def rules_wave():
    spec = importlib.util.spec_from_file_location('rules_wave_rtlx_test', ROOT / 'tools/d7_lifter/rules_wave.py')
    m = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(m)
    return m


@unittest.skipUnless(BASE.is_file(), 'base round 246 missing')
class RtlxWaveTest(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.rw = rules_wave()
        cls.base = BASE.read_text(encoding='utf-8')

    def test_edits_apply_once_and_compile(self):
        text = self.rw.patch_build(self.base, rtlx=True)
        compile(text, 'build.py', 'exec')
        for line in ('import d7_rtl_except_handler as RTLX\n', 'RULES_LINK[RTLX.PROFILE] = RTLX',
                     '            elif L is RTLX:\n', 'receipt = RTLX.prove(code, at, c, raw, va, n, bindings, tls, spans=spans'):
            self.assertEqual(text.count(line), 1, line)
        # the branch sits in the rules link profiles, before the label-entry branch, and replays through the common tail
        self.assertLess(text.index('            elif L is RTLX:\n'), text.index('            elif L is LABEL:\n'))
        self.assertLess(text.index("        if item.get('profile') in RULES_LINK:\n"), text.index('            elif L is RTLX:\n'))

    def test_rtlx_false_is_the_nest_build(self):
        text = self.rw.patch_build(self.base)
        self.assertNotIn('RTLX', text)
        full = self.rw.patch_build(self.base, rtlx=True)
        for old, new in self.rw.RTLX_EDITS:
            full = full.replace(new, old, 1)
        self.assertEqual(full, text)

    def test_with_split_merge_and_casegap_states(self):
        compile(self.rw.patch_build(self.base, split=True, rtlx=True), 'build.py', 'exec')
        compile(self.rw.patch_build(self.base, casegap=True, rtlx=True), 'build.py', 'exec')
        merged = self.base.replace("        if len(chunks) > 1:\n            # the row may run past",
                                   "        if item.get('merges'):\n            chunks, entry_end = merged_extent(va, item, index)"
                                   "  # index-merge-v1\n            indexed = True\n        elif len(chunks) > 1:\n"
                                   "            # the row may run past", 1)
        compile(self.rw.patch_build(merged, rtlx=True), 'build.py', 'exec')

    def test_only_on_top_of_nest(self):
        for flags in (dict(nest=False), dict(rules4=False), dict(rules3=False), dict(rules2=False)):
            with self.assertRaises(SystemExit):
                self.rw.patch_build(self.base, rtlx=True, **flags)

    def test_pack_selects_the_edits_by_profile(self):
        self.assertEqual(self.rw.RTLX_PROFILES, ('d7-rtl-except-handler-v1',))
        pack = (ROOT / 'tools/d7_lifter/pack.py').read_text(encoding='utf-8')
        self.assertEqual(pack.count('_rtlx = bool(_profiles & set(rules_wave.RTLX_PROFILES))'), 1)
        import sys
        sys.path.insert(0, str(ROOT / 'decomp/toolchain/c3'))
        import d7_rtl_except_handler
        self.assertEqual((d7_rtl_except_handler.PROFILE,), self.rw.RTLX_PROFILES)


if __name__ == '__main__':
    unittest.main()
