"""gamemod.py: the servers of a mod, the commands of the stand in its doprogress.inc, the record of a unit; matchdata.memory."""
import tempfile
import unittest
from pathlib import Path

import gamemod
import matchdata

GLOBAL = """
   gc_many = 2;
   TOrderInfo : struct.begin
      trg = Integer
      x = Float
      y = Float
%s   struct.end

   TOrder : struct.begin
      //uid = Integer
      itype = Integer
      info = TOrderInfo
      bexecute = Boolean
      bremove = Boolean
      static = Boolean
   struct.end

   TObj : struct.begin
      baseid = Integer
      id = Integer
      uid = Integer
      pl = Integer
      cid = Integer
      hp = Integer
      bdead = Boolean
      bbuilt = Boolean
%s      insideofuid = Integer
      squad = Integer
      brally = Boolean
      orders = TOrder[gc_many]
      last = Byte // something
   struct.end
"""


class Record(unittest.TestCase):
    def test_shipped(self):
        r = gamemod.record(GLOBAL % ('', ''))
        self.assertEqual(r, {'o_dead': 24, 'o_built': 25, 'o_inside': 26, 'o_squad': 30, 'o_order': 36, 'o_next': 20, 'o_exec': 16})

    def test_fields_of_a_mod_come_last(self):
        r = gamemod.record(GLOBAL % ('', ''), GLOBAL % ('      ctrl = Boolean\n', '      builttime = Float\n'))
        self.assertEqual((r['o_inside'], r['o_squad'], r['o_order'], r['o_next'], r['o_exec']), (26, 30, 36, 24, 20))

    def test_another_order_is_refused(self):
        with self.assertRaises(SystemExit):
            gamemod.record((GLOBAL % ('', '')).replace('      x = Float\n', '      n = Integer\n      x = Float\n'))


class Folder(unittest.TestCase):
    def test_foreign_servers(self):
        with tempfile.TemporaryDirectory() as d:
            f = Path(d) / 'data/resources/servers.dat'
            f.parent.mkdir(parents=True)
            f.write_text('section.begin\n   //* = 10.0.0.1:1\n   * = 127.0.0.1:31523\nsection.end')
            self.assertEqual(gamemod.foreign(d), [])
            f.write_text('section.begin\n   * = 10.0.0.1:31523\n   * = 127.0.0.1:31523\nsection.end')
            self.assertEqual(gamemod.foreign(d), ['10.0.0.1:31523'])

    def test_only_copies_inside_the_stand(self):
        with tempfile.TemporaryDirectory() as d:
            with self.assertRaises(SystemExit):
                gamemod.prepare(d)

    def test_commands_are_put_in_once(self):
        for line in ('\n', '\r\n'):
            t = line.join(('section.begin', '   Name = DoProgress', '   Code : struct.begin', '      [*] = ;x := 1;', ''))
            a = gamemod.hooked(t)
            self.assertEqual(a.count('EvaluateFile(botFile);'), 1)
            self.assertEqual(gamemod.hooked(a), a)
            self.assertEqual(a.count('\n'), a.count(line))
        with self.assertRaises(SystemExit):
            gamemod.hooked('nothing')


class MainThread(unittest.TestCase):
    def test_both_hooks(self):
        t = 'section.begin\n   Name = DoAutoSave\n   Code : struct.begin\n      [*] = ;x := 1;\n'
        a = gamemod.hooked(t, gamemod.GUI_HOOK, "'gui.script'")
        self.assertEqual(a.count('EvaluateFile(guiFile);'), 1)
        self.assertEqual(gamemod.hooked(a, gamemod.GUI_HOOK, "'gui.script'"), a)


class Memory(unittest.TestCase):
    def test_least_and_each_copy(self):
        rows = [[0, 9000, 20000, [[100, 200]]], [5, 7000, 15000, [[150, 300], [90, 250]]], [10, 8000, 16000, [[1, 350], None]]]
        r = matchdata.memory(rows, {'menu': 1, 'battle': 6}, None)
        self.assertEqual(r['least free, MB'], 7000)
        self.assertEqual(r['most of each copy, MB'], [350, 250])
        self.assertEqual(r['each copy, battle, MB'], [300, 250])

    def test_the_relay(self):
        text = '   //* = 1.2.3.4:5\n   * = 127.0.0.1:31523\nsection.end'
        self.assertEqual(gamemod.through(text, 31777), '   //* = 1.2.3.4:5\n   * = 127.0.0.1:31777\nsection.end')

    def test_one_folder_for_each_line(self):
        """each has its own servers.dat, the rest are the same files; the folder of the mod stays as it is"""
        with tempfile.TemporaryDirectory() as d:
            old, gamemod.MODS = gamemod.MODS, Path(d)
            try:
                f = Path(d) / 'm'
                (f / 'data/resources').mkdir(parents=True)
                (f / 'data/resources/servers.dat').write_text('* = 127.0.0.1:1\n')
                (f / 'data/other.txt').write_text('x')
                for port in (5, 6, 5):
                    new = gamemod.behind(f, port)
                    self.assertEqual((new / 'data/resources/servers.dat').read_text(), '* = 127.0.0.1:%d\n' % port)
                    self.assertTrue((new / 'data/other.txt').samefile(f / 'data/other.txt'))
                self.assertEqual((f / 'data/resources/servers.dat').read_text(), '* = 127.0.0.1:1\n')
            finally:
                gamemod.MODS = old


if __name__ == '__main__':
    unittest.main()
