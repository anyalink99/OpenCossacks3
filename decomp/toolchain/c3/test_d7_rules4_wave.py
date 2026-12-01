"""Rules wave 4 (RULES4) integration: the round build's edits (tools/d7_lifter/rules_wave.py RULES4_EDITS and the
index-split-v1 SPLIT_EDITS) apply exactly once on the base round's build.py after the RULES2/RULES3 edits, and the two new
link profiles are replayed by the whole-image installer head and listed as installable.

    C:/cossacks-deep/.local/recovery310/Scripts/python.exe -m unittest test_d7_rules4_wave   (from decomp/toolchain/c3)
"""
import sys
import unittest
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(ROOT / 'tools/d7_lifter'))
BASE = ROOT / 'decomp/experiments/game-template-bodies-246-20261123/build.py'
PROFILES = ('d7-basm-dead-end-ret-v1', 'd7-basm-indirect-dead-end-ret-v1')


@unittest.skipUnless(BASE.is_file(), 'base round missing')
class RulesWave4(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        import rules_wave
        cls.W, cls.base = rules_wave, BASE.read_text(encoding='utf-8')

    def test_edits_apply_once(self):
        text = self.W.patch_build(self.base)
        for name in ('import d7_basm_dead_end_ret as DEADRET', 'import d7_basm_indirect_dead_end_ret as BIDERET',
                     'import d7_ret_tail as RETTAIL', 'RULES_LINK[DEADRET.PROFILE] = DEADRET',
                     'RULES_LINK[BIDERET.PROFILE] = BIDERET', 'elif L is DEADRET:', 'def rules4_tail(',
                     'chunks = rules4_tail(n, va, entry_end', 'ret_tail_rows=sorted(RET_TAIL_ROWS)'):
            self.assertEqual(text.count(name), 1, name)
        self.assertEqual(text.count('elif L is BIDERET:'), 1)
        self.assertIn('BASMICALL, BASMDEAD, BASMLADDER):\n', text)  # the RULES2 line stays as it was
        self.assertNotIn('import d7_index_split as SPLIT', text)
        compile(text, 'build.py', 'exec')

    def test_split_edits(self):
        text = self.W.patch_build(self.base, split=True)
        for name in ('import d7_index_split as SPLIT', 'split = SPLIT.check_row(index, va, item', "kinds = SPLIT.classify(",
                     "covered = {va, *item.get('merges', [])} - set(split)", 'in_index = sum(x[\'end\'] - x[\'start\'] for x in mine) + sum(split.values())'):
            self.assertEqual(text.count(name), 1, name)
        compile(text, 'build.py', 'exec')

    def test_earlier_waves_unchanged_without_rules4(self):
        text = self.W.patch_build(self.base, rules4=False)
        self.assertNotIn('DEADRET', text)
        self.assertIn('chunks = rules2_tail(n, va, entry_end', text)
        with self.assertRaises(SystemExit):
            self.W.patch_build(self.base, rules4=False, split=True)

    def test_installer_replays_the_new_profiles(self):
        import d7_case_record_copy_install as head
        for profile in PROFILES:
            self.assertIn(profile, head.PROFILES)
        import installed_profiles
        for profile in PROFILES:
            self.assertIn(profile, installed_profiles.EXTENSIONS)


if __name__ == '__main__':
    unittest.main()
