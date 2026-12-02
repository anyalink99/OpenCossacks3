"""Program-carrier round-build edits (wave 10 PROG; tools/d7_lifter/rules_wave.py patch_program = PROG_EDITS +
program_build): applied once on top of the NEST build, only for a program round (pack.py calls patch_program after
patch_build when the items carry `program`); every other round's build is the unchanged patch_build output; the round's
carrier names are the program's; the whole-image installer head replays d7-program-block-v1 with d7_program_block.replay
and installed_profiles lists it.

    C:/cossacks-deep/.local/recovery310/Scripts/python.exe -m unittest test_d7_prog_wave   (from decomp/toolchain/c3)
"""
import importlib.util
import re
import sys
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
BASE = ROOT / 'decomp/experiments/game-template-bodies-246-20261123/build.py'


def load(name, path):
    spec = importlib.util.spec_from_file_location(name, path)
    m = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(m)
    return m


@unittest.skipUnless(BASE.is_file(), 'base round 246 missing')
class ProgWaveTest(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.rw = load('rules_wave_prog_test', ROOT / 'tools/d7_lifter/rules_wave.py')
        cls.base = BASE.read_text(encoding='utf-8')

    def test_edits_apply_once_and_compile(self):
        text = self.rw.patch_program(self.rw.patch_build(self.base), 'cossacks')
        compile(text, 'build.py', 'exec')
        for line in ('import d7_program_block as PROG\n', "        if item.get('profile') == PROG.PROFILE:\n",
                     'rc = PROG.prove(code, at, c, raw, va, n, bindings, spans=spans', 'assert PROG.replay(code, at, c, va',
                     "| set(progs.values()) | set(progpchars.values()) |", 'program_bindings=dict(init_table='):
            self.assertEqual(text.count(line), 1, line)
        # the program branch comes first in the row loop, before the rules link profiles
        self.assertLess(text.index("        if item.get('profile') == PROG.PROFILE:\n"),
                        text.index("        if item.get('profile') in RULES_LINK:\n"))

    def test_carrier_names(self):
        text = self.rw.patch_program(self.rw.patch_build(self.base), 'cossacks')
        self.assertEqual(re.findall(r'^ENTRY, IMAGE = .*$', text, re.M),
                         ["ENTRY, IMAGE = 'cossacks.dpr', 'cossacks.exe'  # PROG: a program carrier"])
        self.assertEqual(text.count("build/cossacks.map'"), 1)
        self.assertNotIn("GameTemplateBodies246.dll", text)
        with self.assertRaises(SystemExit):
            self.rw.program_build(text, 'cossacks')  # no library carrier left to rename
        with self.assertRaises(SystemExit):
            self.rw.patch_program(self.rw.patch_build(self.base), 'bad name')

    def test_reverting_the_edits_gives_the_nest_build(self):
        text = self.rw.patch_build(self.base)
        self.assertNotIn('PROG.', text)
        full = self.rw.patch_program(self.rw.patch_build(self.base), 'cossacks')
        found = re.findall(r"^ENTRY, IMAGE = '(GameTemplateBodies\d+)\.dpr'", self.base, re.M)[0]
        full = full.replace("ENTRY, IMAGE = 'cossacks.dpr', 'cossacks.exe'  # PROG: a program carrier",
                            "ENTRY, IMAGE = '%s.dpr', '%s.dll'" % (found, found)).replace(
            "build/cossacks.map'", "build/%s.map'" % found)
        for old, new in reversed(self.rw.PROG_EDITS):
            full = full.replace(new, old, 1)
        self.assertEqual(full, text)

    def test_with_other_wave_states(self):
        for flags in (dict(split=True), dict(casegap=True), dict(rtlx=True), dict(xtdd=True)):
            compile(self.rw.patch_program(self.rw.patch_build(self.base, **flags), 'cossacks'), 'build.py', 'exec')

    def test_only_on_top_of_nest(self):
        with self.assertRaises(SystemExit):
            self.rw.patch_program(self.base, 'cossacks')  # no rules wave at all
        for flags in (dict(nest=False), dict(rules4=False), dict(rules3=False), dict(rules2=False)):
            with self.assertRaises(SystemExit):
                self.rw.patch_program(self.rw.patch_build(self.base, **flags), 'cossacks')
        with self.assertRaises(SystemExit):  # applied twice
            self.rw.patch_program(self.rw.patch_program(self.rw.patch_build(self.base), 'cossacks'), 'cossacks')

    def test_pack_passes_the_program(self):
        pack = (ROOT / 'tools/d7_lifter/pack.py').read_text(encoding='utf-8')
        self.assertEqual(pack.count('        b = rules_wave.patch_program(b, _program)\n'), 1)
        self.assertLess(pack.index('b = rules_wave.patch_build(b, '), pack.index('b = rules_wave.patch_program(b, _program)'))
        self.assertEqual(pack.count("(U / (g['unit'] + ('.dpr' if _program else '.pas')))"), 1)
        self.assertEqual(pack.count("if not _program:  # PROG: a program round's carrier is the program itself"), 1)
        self.assertEqual(self.rw.PROG_PROFILES, ('d7-program-block-v1',))

    def test_installer_head_and_installed_profiles(self):
        sys.path.insert(0, str(ROOT / 'decomp/toolchain/c3'))
        import d7_program_block
        import d7_case_record_copy_install as head
        self.assertIn((d7_program_block.PROFILE, d7_program_block.replay), head._RULES_WAVE)
        self.assertIn(d7_program_block.PROFILE, head.PROFILES)
        ip = load('installed_profiles_prog_test', ROOT / 'tools/d7_lifter/installed_profiles.py')
        self.assertEqual(ip.EXTENSIONS[d7_program_block.PROFILE][0], 'decomp/toolchain/c3/d7_case_record_copy_install.py')
        self.assertEqual(self.rw.PROG_PROFILES, (d7_program_block.PROFILE,))


if __name__ == '__main__':
    unittest.main()
