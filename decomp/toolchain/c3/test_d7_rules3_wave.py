"""Tests of the round-build edits of rules wave 3 (tools/d7_lifter/rules_wave.py RULES3_EDITS): every edit applies exactly
once after the RULES2 edits to the base round's build.py, the three new profiles are wired into the build, the installer
head and installed_profiles, and pack.py takes a row's profile from its probe result.

    C:/cossacks-deep/.local/recovery310/Scripts/python.exe -m unittest test_d7_rules3_wave   (from decomp/toolchain/c3)
"""
import sys
import unittest
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(ROOT / 'tools/d7_lifter'))

BASE = ROOT / 'decomp/experiments/game-template-bodies-246-20261123/build.py'
PROFILES = ('d7-except-dead-unlink-v1', 'd7-dead-statement-v1', 'd7-basm-label-entry-v1')


@unittest.skipUnless(BASE.is_file(), 'base round missing')
class Rules3Patch(unittest.TestCase):
    def test_every_edit_applies_once(self):
        import rules_wave
        text = rules_wave.patch_build(BASE.read_text(encoding='utf-8'))
        compile(text, 'build.py', 'exec')
        for marker in ('import d7_except_dead_unlink as EXDEADU\n', 'import d7_dead_statement as DEADST\n',
                       'import d7_basm_label_entry as LABEL\n', 'RULES_LINK[EXDEADU.PROFILE] = EXDEADU',
                       'RULES_LINK[LABEL.PROFILE] = LABEL', 'code, shape = DEADST.bounded(pe, at, upper, handler)',
                       'patches = DEADST.prove(', 'assert DEADST.replay(', 'elif L is LABEL:', 'patches = LABEL.prove(',
                       "item.get('profile') in (ALIGNPAD.PROFILE, DEADST.PROFILE) and len(chunks) > 1"):
            self.assertEqual(text.count(marker), 1, marker)

    def test_without_rules3_unchanged(self):
        import rules_wave
        plain = rules_wave.patch_build(BASE.read_text(encoding='utf-8'), rules3=False)
        for marker in ('EXDEADU', 'DEADST', 'LABEL'):
            self.assertNotIn(marker, plain)
        compile(plain, 'build.py', 'exec')

    def test_rules3_needs_rules2(self):
        import rules_wave
        plain = rules_wave.patch_build(BASE.read_text(encoding='utf-8'), rules2=False)
        self.assertNotIn('DEADST', plain)

    def test_profiles_installable(self):
        import installed_profiles
        import d7_case_record_copy_install as head
        for p in PROFILES:
            self.assertIn(p, installed_profiles.EXTENSIONS)
            self.assertIn(p, head.PROFILES)
        import rules_wave
        self.assertEqual(set(rules_wave.RULES3_LINK_PROFILES + rules_wave.RULES3_ORDINARY_PROFILES), set(PROFILES))

    def test_pack_takes_the_probe_profile(self):
        text = (ROOT / 'tools/d7_lifter/pack.py').read_text(encoding='utf-8')
        self.assertIn("_p = (_g.get('proved') or {}).get('profile')", text)
        self.assertIn('differs from its probe result', text)


if __name__ == '__main__':
    unittest.main()
