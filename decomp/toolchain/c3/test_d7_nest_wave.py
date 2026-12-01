"""NEST (wave 8) round-build edits (tools/d7_lifter/rules_wave.py NEST_EDITS): applied once after RULES4, also over
pack's index-merge-v1 and index-split-v1 states; nest=False leaves the RULES4 build unchanged."""
import importlib.util
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
BASE = ROOT / 'decomp/experiments/game-template-bodies-246-20261123/build.py'


def rules_wave():
    spec = importlib.util.spec_from_file_location('rules_wave_nest_test', ROOT / 'tools/d7_lifter/rules_wave.py')
    m = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(m)
    return m


@unittest.skipUnless(BASE.is_file(), 'base round 246 missing')
class NestWaveTest(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.rw = rules_wave()
        cls.base = BASE.read_text(encoding='utf-8')

    def test_edits_apply_once_and_compile(self):
        text = self.rw.patch_build(self.base)
        compile(text, 'build.py', 'exec')
        self.assertEqual(text.count('import d7_catch_class as CATCH\n'), 1)
        self.assertEqual(text.count('catch_bind(at, code, va, raw, crt, EXCEPT_NATIVE)  # NEST'), 1)
        self.assertEqual(text.count('catch_bind(at, code, va, raw, crt, nrt)  # NEST'), 1)
        self.assertEqual(text.count('set(catches.values()) | '), 1)
        self.assertEqual(text.count('catch_class_bindings=['), 1)
        self.assertEqual(text.count('CATCH.bindings(c, at_, cn_, n, va_, nn_, {}'), 1)

    def test_nest_false_is_the_rules4_build(self):
        text = self.rw.patch_build(self.base, nest=False)
        self.assertNotIn('d7_catch_class', text)
        full = self.rw.patch_build(self.base)
        for old, new in self.rw.NEST_EDITS:
            full = full.replace(new, old, 1)
        self.assertEqual(full, text)

    def test_with_split_and_merge_states(self):
        compile(self.rw.patch_build(self.base, split=True), 'build.py', 'exec')
        merged = self.base.replace("        if len(chunks) > 1:\n            # the row may run past",
                                   "        if item.get('merges'):\n            chunks, entry_end = merged_extent(va, item, index)"
                                   "  # index-merge-v1\n            indexed = True\n        elif len(chunks) > 1:\n"
                                   "            # the row may run past", 1)
        self.assertNotEqual(merged, self.base)
        compile(self.rw.patch_build(merged), 'build.py', 'exec')

    def test_only_on_top_of_rules4(self):
        for flags in (dict(rules4=False), dict(rules3=False), dict(rules2=False)):
            self.assertNotIn('d7_catch_class', self.rw.patch_build(self.base, **flags))


if __name__ == '__main__':
    unittest.main()
