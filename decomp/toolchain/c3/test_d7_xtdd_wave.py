"""Round-build edits of d7-except-compiler-tail-dead-done-v1 (wave 10 TOOLS2; tools/d7_lifter/rules_wave.py XTDD_EDITS):
applied once on top of the NEST build (also over the index-split/merge and the other wave-10 states), only for a round of
that profile; xtdd=False (every other round) leaves the NEST build byte-identical; pack.py selects the edits by the
round's profile; the probe tries the module only after every accepted exception profile; the installer head and
installed_profiles list the profile.

    C:/cossacks-deep/.local/recovery310/Scripts/python.exe -m unittest test_d7_xtdd_wave   (from decomp/toolchain/c3)
"""
import importlib.util
import sys
import unittest
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
BASE = ROOT / 'decomp/experiments/game-template-bodies-246-20261123/build.py'
PROFILE = 'd7-except-compiler-tail-dead-done-v1'


def rules_wave():
    spec = importlib.util.spec_from_file_location('rules_wave_xtdd_test', ROOT / 'tools/d7_lifter/rules_wave.py')
    m = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(m)
    return m


@unittest.skipUnless(BASE.is_file(), 'base round 246 missing')
class XtddWaveTest(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.rw = rules_wave()
        cls.base = BASE.read_text(encoding='utf-8')

    def test_edits_apply_once_and_compile(self):
        text = self.rw.patch_build(self.base, xtdd=True)
        compile(text, 'build.py', 'exec')
        for line in ('import d7_except_tail_dead_done as XTDD\n', 'EXCEPT_LINKS[XTDD.PROFILE] = XTDD'):
            self.assertEqual(text.count(line), 1, line)
        # the module is imported before the exception link map is built, and joins it right after the RULES2 map
        self.assertLess(text.index('import d7_except_tail_dead_done as XTDD\n'), text.index('EXCEPT_LINKS = {'))
        self.assertLess(text.index('EXCEPT_LINKS = {'), text.index('EXCEPT_LINKS[XTDD.PROFILE] = XTDD'))
        # rows of the profile take the exception branch with their own module's prove and replay (EXL)
        self.assertLess(text.index('EXCEPT_LINKS[XTDD.PROFILE] = XTDD'), text.index("        if item.get('profile') in EXCEPT_LINKS:\n"))
        self.assertEqual(text.count('receipt = EXL.prove(code, at, c, raw, va, n, bindings, compiled_runtimes=crt, '
                                    'native_runtimes=EXCEPT_NATIVE)\n'), 1)
        self.assertEqual(text.count('assert EXL.replay(code, at, c, va, receipt) == raw\n'), 1)

    def test_xtdd_false_is_the_nest_build(self):
        text = self.rw.patch_build(self.base)
        self.assertNotIn('XTDD', text)
        full = self.rw.patch_build(self.base, xtdd=True)
        for old, new in self.rw.XTDD_EDITS:
            full = full.replace(new, old, 1)
        self.assertEqual(full, text)

    def test_with_split_merge_and_other_wave10_states(self):
        compile(self.rw.patch_build(self.base, split=True, xtdd=True), 'build.py', 'exec')
        compile(self.rw.patch_build(self.base, casegap=True, xtdd=True), 'build.py', 'exec')
        compile(self.rw.patch_build(self.base, rtlx=True, xtdd=True), 'build.py', 'exec')
        merged = self.base.replace("        if len(chunks) > 1:\n            # the row may run past",
                                   "        if item.get('merges'):\n            chunks, entry_end = merged_extent(va, item, index)"
                                   "  # index-merge-v1\n            indexed = True\n        elif len(chunks) > 1:\n"
                                   "            # the row may run past", 1)
        compile(self.rw.patch_build(merged, xtdd=True), 'build.py', 'exec')

    def test_only_on_top_of_nest(self):
        for flags in (dict(nest=False), dict(rules4=False), dict(rules3=False), dict(rules2=False)):
            with self.assertRaises(SystemExit):
                self.rw.patch_build(self.base, xtdd=True, **flags)

    def test_pack_selects_the_edits_by_profile(self):
        self.assertEqual(self.rw.XTDD_PROFILES, (PROFILE,))
        pack = (ROOT / 'tools/d7_lifter/pack.py').read_text(encoding='utf-8')
        self.assertEqual(pack.count('_xtdd = bool(_profiles & set(rules_wave.XTDD_PROFILES))'), 1)
        self.assertEqual(pack.count('rtlx=_rtlx, xtdd=_xtdd)'), 1)
        sys.path.insert(0, str(HERE))
        import d7_except_tail_dead_done
        self.assertEqual((d7_except_tail_dead_done.PROFILE,), self.rw.XTDD_PROFILES)

    def test_probe_tries_the_module_after_every_accepted_exception_profile(self):
        probe = (ROOT / 'tools/d7_lifter/probe.py').read_text(encoding='utf-8')
        self.assertEqual(probe.count("XTDD_MODULES=('d7_except_tail_dead_done',)"), 1)
        self.assertNotIn('d7_except_tail_dead_done', probe[probe.index('EXCEPT_MODULES=('):probe.index('def except_prove(')])
        rules = probe[probe.index('def except_rules_prove('):probe.index("XTDD_MODULES=('d7_except_tail_dead_done',)")]
        # the last alternative of the rules-wave exception profiles, after d7-except-dead-unlink-v1
        self.assertLess(rules.index("except_prove(g,at,va,up,('d7_except_dead_unlink',))"),
                        rules.index('except_prove(g,at,va,up,XTDD_MODULES))'))
        self.assertIn("_PV='probe-cache-v28:tools2-20261202'", probe)

    def test_installer_head_and_extensions_list_the_profile(self):
        sys.path.insert(0, str(HERE))
        sys.path.insert(0, str(ROOT / 'tools/d7_lifter'))
        import d7_case_record_copy_install as head
        import d7_except_tail_dead_done as X
        import installed_profiles
        self.assertIn(PROFILE, head.PROFILES)
        self.assertEqual(dict(head._RULES_WAVE)[PROFILE], X.replay)
        self.assertIn(PROFILE, installed_profiles.EXTENSIONS)
        self.assertEqual(installed_profiles.EXTENSIONS[PROFILE][0], 'decomp/toolchain/c3/d7_case_record_copy_install.py')


if __name__ == '__main__':
    unittest.main()
