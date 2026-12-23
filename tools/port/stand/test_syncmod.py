"""syncmod.py: every piece is there once in made-up scripts, and nothing is written for others.   python test_syncmod.py"""
import tempfile
import unittest
from pathlib import Path

import syncmod as M


class Test(unittest.TestCase):
    def setUp(self):
        self.d = tempfile.TemporaryDirectory()
        self.game, self.out = Path(self.d.name) / 'scripts', Path(self.d.name) / 'mod'
        text = {}
        for pieces in M.CHANGES.values():
            for file, old, _ in pieces:
                text[file] = text.get(file, 'first\n') + old + '\nlast \xe4\n'
        for file, t in text.items():
            (self.game / file).parent.mkdir(parents=True, exist_ok=True)
            (self.game / file).write_bytes(t.replace('\n', '\r\n').encode('latin-1'))

    def tearDown(self):
        self.d.cleanup()

    def test_all(self):
        M.write(self.game, self.out, M.names('all'))
        for pieces in M.CHANGES.values():
            for file, _, new in pieces:
                b = (self.out / file).read_bytes()
                self.assertIn(new.replace('\n', '\r\n').encode('latin-1'), b)
                self.assertEqual(b.count(b'\n'), b.count(b'\r\n'))
                self.assertTrue(b.endswith(b'last \xe4\r\n'))

    def test_only_what_is_wanted(self):
        M.write(self.game, self.out, M.names('foreignplace'))
        self.assertEqual([f.name for f in self.out.rglob('*') if f.is_file()], ['unit.script'])
        self.assertEqual(M.names(''), [])
        self.assertRaises(SystemExit, M.names, 'foreignplace+nonsense')

    def test_other_scripts_are_refused(self):
        f = self.game / 'lib/unit.script'
        f.write_bytes(f.read_bytes() * 2)
        self.assertRaises(SystemExit, M.write, self.game, self.out, ['foreignplace'])
        self.assertFalse(self.out.exists())


if __name__ == '__main__':
    unittest.main()
