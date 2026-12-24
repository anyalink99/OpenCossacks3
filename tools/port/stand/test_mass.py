import collections
import unittest

import gamemod
import mass
import scripts as S


def site(p):
    side = -1 if p == 0 else 1
    return {'x': 78.0 * side, 'z': float(mass.side(p)), 'ux': float(side), 'pea': 'peaaus', 'castle': 1}


class Mass(unittest.TestCase):
    def test_army(self):
        for n in (500, 4000, 8000):
            blocks = mass.layout('aus', n)
            fs = [b[5] for b in blocks if b[5]]
            self.assertEqual(sorted(mass.formations('aus', n)), sorted(fs))                 # every formation has a place
            men = sum(b[3] for b in blocks) + 2 * len(fs)
            self.assertTrue(n <= men < 1.05 * n, (n, men))
            inside = sum(f[1] + 2 for f in fs)
            self.assertTrue(.5 < inside / n < .7)
        self.assertEqual(len(set(f[1:] for f in fs) | {(s, x) for s in mass.SIZES for x in mass.SHAPES}), 18)
        self.assertEqual({f[1] for f in fs}, set(mass.SIZES))

    def test_blocks_do_not_overlap(self):
        cells = collections.Counter()
        for a, b, kind, count, row, f in mass.layout('aus', 8000):
            w = row * (mass.STEP if kind not in S.GUNS else 1.6)
            for i in range(int(a), int(a + w)):
                for j in range(int(b), int(b + w)):
                    cells[i, j] += 1
            self.assertTrue(-84 <= a <= -21 and -32 <= b <= 32)
        self.assertLess(sum(v > 1 for v in cells.values()), .12 * len(cells))                 # only corners cut by rounding

    def test_bases(self):
        self.assertTrue(mass.alone([1, 2, 3]) and not mass.alone([1, 1, 2]) and not mass.alone([1, 2]))
        for p in range(3):
            s = site(p)
            for a, b in mass.GRID:
                self.assertTrue(abs(s['z'] + mass.yard(s) + b) < 146)

    def test_buttons(self):
        c = mass.spared(S.click(1, 6, 0, 0, True), 'aus', site(0))
        self.assertIn("='officer'", c)
        self.assertEqual(mass.spared('res := 1;', 'aus', site(1)), 'res := 1;')
        self.assertIn('fBaseCount>=400', mass.send(0, 1, 2, 3, 4))
        self.assertIn('countunits', mass.button(0, 'form', 5))
        for text in (c, mass.send(0, 1, 2, 3, 4), mass.button(0, 'fill', 5), mass.button(0, 'form', 5), mass.make(0, 'aus', 1, 2, 'pikeman', 72, 'LINE'),
                     mass.again(0, 'aus', 1, 2, ('pikeman', 'grenadierdip'), 72, 'KARE', 3), mass.cycle(0, 'aus', site(0), 4), mass.produce(0, mass.workshop('aus', 'peaaus'), 1, 2),
                     mass.reserve(0, 'aus', [(1, 2)] * 4, 500, 7), mass.ringed(0, 0, 'officer', 1, 1, 2, 0)):
            words = text.replace(';', ' ; ').split()
            self.assertEqual(words.count('begin'), words.count('end'), text)

    def test_what_is_new(self):
        r = lambda u, sq, flags=0: (u, 0, 0, 1, 0, 0, 0, 0, sq, 5, 1, 0, flags, 0)            # noqa: E731
        old = {u: r(u, -1) for u in range(40)}
        new = {u: r(u, 3 if u < 17 else -1) for u in range(40)}
        self.assertEqual([(k, len(v)) for k, v in mass.made(old, new)], [((1, 3), 17)])
        self.assertEqual(mass.made(new, new), [])
        self.assertEqual(mass.buckets(15), 15)
        self.assertEqual(collections.Counter(mass.groups(new, set(), {(1, 3): 15}).values()), {'loose': 23, 'formation 15': 17})


    def test_stood(self):
        ticks = [(k * .2, 0, 0, 0 if 5 <= k * .2 <= 9 else 6) for k in range(100)]
        self.assertAlmostEqual(mass.stood(ticks, 0), 4.8)
        self.assertIsNone(mass.stood(ticks, 10))


class Turn(unittest.TestCase):
    """several matches in one turn at the lock"""

    def test_caller_holds_it(self):
        import os
        from unittest import mock
        import match
        with mock.patch.dict(os.environ, OC3_TURN='1'), mock.patch.object(match.subprocess, 'run', side_effect=AssertionError):
            self.assertEqual((match.lock('take', 9), match.lock('free')), ('taken', 'held by the caller'))


class Players(unittest.TestCase):
    def test_games(self):
        import match
        got = [x for x in ('cossacks.exe', 'Cossacks_mod.exe', 'cossacks_gog.exe', 'cossacks-gameserver.exe', 'OC3Std0.exe', 'python.exe') if match.FOREIGN.match(x)]
        self.assertEqual(got, ['cossacks.exe', 'Cossacks_mod.exe', 'cossacks_gog.exe'])


class Search(unittest.TestCase):
    TEXT = ('// x\r\nfunction a : Integer;\r\n   function FindBestPosition(goHnd : Integer) : Boolean;\r\n   begin\r\n      if (pobj<>nil) then\r\n      begin\r\n'
            '         _unit_OrderMove(goHnd, 1);\r\n         _unit_OrderMove(goHnd, 2);\r\n      end;\r\n   end;\r\n   var plInd : Integer = TObj(pobj).pl;\r\n')

    def test_counter(self):
        t = gamemod.counted(self.TEXT)
        self.assertEqual((t.count('gint_stand_orders := '), t.count('gint_stand_tries := '), t.count('global ')), (2, 1, 1))
        self.assertLess(t.index('global '), t.index('function a'))

    def test_time(self):
        self.assertIn('0.1*6-gc', gamemod.every('gc_unit_TimeFindBestPosition = 0.1*31-gc_unit_TimeEpsilon;', 6))
        with self.assertRaises(SystemExit):
            gamemod.every('x', 6)

    def test_names(self):
        self.assertEqual([gamemod.is_mod(x) for x in ('', 'none', 'stand-search06', 'Renaissance_0.42')], [False, False, False, True])


class Players(unittest.TestCase):
    def test_names(self):
        import match
        for name, mine in (('cossacks_gog.exe', 1), ('cossacks_mod.exe', 1), ('Cossacks.exe', 1), ('OC3Demo.exe', 1),
                           ('cossacks-gameserver.exe', 0), ('OC3Std0.exe', 0), ('OC3Diag1.exe', 0), ('python.exe', 0)):
            self.assertEqual(bool(match.FOREIGN.match(name)), bool(mine), name)


if __name__ == '__main__':
    unittest.main()
