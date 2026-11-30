"""Tests of the round-build edits of rules wave 2 (tools/d7_lifter/rules_wave.py RULES2_EDITS): every edit applies exactly
once to the base round's build.py, and the constructor-tail rule (d7-ctor-tail-v1, `rules2_tail`) accepts the real
TXCursorsCollection.Create tail (005A681C: 40-byte index row, 48-byte constructor tail) and refuses near misses.

    C:/cossacks-deep/.local/recovery310/Scripts/python.exe -m unittest test_d7_rules2_wave   (from decomp/toolchain/c3)
"""
import re
import sys
import unittest
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(HERE / 'fixtures/d7_rules2'))
sys.path.insert(0, str(ROOT / 'tools/d7_lifter'))
import fixture as F  # noqa: E402

BASE = ROOT / 'decomp/experiments/game-template-bodies-246-20261123/build.py'


def _patched():
    import rules_wave
    return rules_wave, rules_wave.patch_build(BASE.read_text(encoding='utf-8'))


@unittest.skipUnless(BASE.is_file(), 'base round missing')
class Rules2Patch(unittest.TestCase):
    def test_every_edit_applies_once(self):
        rules_wave, text = _patched()
        compile(text, 'build.py', 'exec')
        for marker in ('def rules2_bind(', 'def rules2_tail(', 'EXCEPT_LINKS = {', 'rules2_bindings=[', 'FCMC.bounded(',
                       'BASMICALL, BASMDEAD, BASMLADDER):\n', 'EXL.prove(', 'VANY.replay('):
            self.assertIn(marker, text)
        self.assertEqual(text.count('    rules2_bind(at, code, va, raw, item)  # rules wave 2\n'.strip()), 1)

    def test_without_rules2_unchanged(self):
        rules_wave, text = _patched()
        plain = rules_wave.patch_build(BASE.read_text(encoding='utf-8'), rules2=False)
        self.assertNotIn('rules2_bind', plain)
        self.assertNotIn('EXCEPT_LINKS', plain)

    def test_twice_refused(self):
        rules_wave, text = _patched()
        with self.assertRaises(SystemExit):
            rules_wave.patch_build(text)


@unittest.skipUnless(BASE.is_file() and F.NATIVE.is_file(), 'base round or native image missing')
class CtorTail(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        from address_link import decode, image_bytes
        _, text = _patched()
        ns = dict(decode=decode, image_bytes=image_bytes, FINALLY=0x404D1C)
        for name in ('handler_tail', 'rules2_tail'):
            m = re.search(r'\ndef %s\(.*?(?=\n\n\n)' % name, text, re.S)
            exec(compile(m.group(0), name, 'exec'), ns)
        cls.tail = staticmethod(ns['rules2_tail'])
        cls.index = {'ranges': {str(0x5A681C): {'chunks': [dict(start=0x5A681C, end=0x5A6844)]}}}

    def test_constructor_tail_accepted(self):
        self.assertEqual(self.tail(F.native(), 0x5A681C, 0x5A6844, 0x5A6874, self.index), [dict(start=0x5A681C, end=0x5A6874)])

    def test_tail_over_another_index_entry_refused(self):
        index = {'ranges': dict(self.index['ranges'], **{str(0x5A6860): {'chunks': [dict(start=0x5A6860, end=0x5A6874)]}})}
        with self.assertRaisesRegex(AssertionError, 'overlaps an index entry'):
            self.tail(F.native(), 0x5A681C, 0x5A6844, 0x5A6874, index)

    def test_without_the_epilogue_refused(self):
        n = F.patched({0x5A6865: bytes.fromhex('90' * 10)})  # pop dword ptr fs:[0] (7) and add esp, 0Ch (3): nops
        with self.assertRaisesRegex(AssertionError, 'ctor tail epilogue'):
            self.tail(n, 0x5A681C, 0x5A6844, 0x5A6874, self.index)

    def test_without_the_constructor_prologue_refused(self):
        n = F.patched({0x5A6825: bytes.fromhex('9090909090')})  # call @ClassCreate -> nops
        with self.assertRaisesRegex(AssertionError, 'constructor prologue'):
            self.tail(n, 0x5A681C, 0x5A6844, 0x5A6874, self.index)


if __name__ == '__main__':
    unittest.main()
