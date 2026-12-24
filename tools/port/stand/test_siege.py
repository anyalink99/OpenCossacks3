"""python -m unittest test_siege"""
import unittest

import siege


def unit(x, z, tag=16, kind=2, flags=0):
    """uid x z hp tag sto sx sz squad id player country flags order"""
    return (1, x, z, 100, tag, 0, 0, 0, -1, kind, 0, 6, flags, 0)


WALL, GATE = 6052, 6053


class Walls(unittest.TestCase):
    def test_types(self):
        w, g, b = siege.types(';6001:peapol:False;6034:polcen:True;6052:ukrwwa_01:True;6053:ukrwga_14:True;6050:eurswa_03:True;6055:eursga_15:True')
        self.assertEqual((w, g), ({6052, 6050}, {6053, 6055}))
        self.assertEqual(b, {6034, 6052, 6053, 6050, 6055})

    def test_through(self):
        """a long wall along x with an open gate at 20 and a shut one at 30; each gate is three cells wide"""
        look = {x: unit(x + .5, .5, kind=52, flags=2) for x in range(41) if not (19 <= x <= 21 or 29 <= x <= 31 or x in (6, 7))}
        look[6] = unit(6.5, .5, kind=52)                   # drawn, not built yet: units walk through it
        look[20], look[30] = unit(20.5, .5, tag=1 << siege.OPEN_BIT, kind=53, flags=2), unit(30.5, .5, tag=1 << 20, kind=53, flags=2)
        w, g, every = siege.cells(look, {WALL}, {GATE}, 1 << siege.OPEN_BIT)
        self.assertEqual((len(w), sorted(g), 6 in every), (33, [20, 30], True))
        ways = {10: 14.5, 11: 21.5, 12: 29.5, 13: 45.5, 14: 14.5, 15: 6.5, 16: 8.6}
        old = {u: unit(x, -.6) for u, x in ways.items()}
        new = {u: unit(x, 1.6) for u, x in ways.items()}
        new[14] = unit(14.5, .5)                           # stands in the wall now: not through it
        # 16 stands beside the hole at 6 and 7: it can have gone round the end of the wall
        self.assertEqual(siege.crossed(old, new, w, g, {WALL, GATE}), {10: 'wall', 11: 'open gate', 12: 'shut gate'})

    def test_way_round(self):
        shut = {(x, 0) for x in range(-5, 6)}
        self.assertFalse(siege.way_round((0, -1), (0, 1), shut, 5))
        self.assertTrue(siege.way_round((0, -1), (0, 1), shut, 16))
        self.assertFalse(siege.way_round((0, 0), (1, 1), {(1, 0), (0, 1)}, 2))   # not between two corners

    def test_inside(self):
        left = {'x': -78.0, 'z': 0.0, 'ux': -1.0}
        self.assertTrue(siege.inside(left, -78, 0, 0))
        self.assertFalse(siege.inside(left, -64, 0, 0))    # between the rings
        self.assertTrue(siege.inside(left, -64, 0, 1))
        self.assertFalse(siege.inside(left, -78, 21, 0))
        self.assertTrue(siege.inside(left, -100, 0, 0))    # behind the castle

    def test_how_long(self):
        runs, since = siege.collections.defaultdict(list), {}
        for t, now in ((0, {5}), (1, {5, 6}), (2, {6}), (3, set())):
            siege.keep(runs, since, 'a', now, t)
        self.assertEqual(sorted(runs['a']), [1, 1])


class Orders(unittest.TestCase):
    def test_the_same_for_a_seed(self):
        sites = [{'x': -78.0, 'z': 0.0, 'ux': -1.0, 'uz': 0.0, 'side': 0, 'pea': 'peapol'},
                 {'x': 78.0, 'z': 0.0, 'ux': 1.0, 'uz': 0.0, 'side': 0, 'pea': 'pearus'}]
        o = {'seed': 7, 'nations': ['pol', 'rus'], 'pace': 1}
        a, b = (siege.plan(o, 2, [1, 2], sites, 200) for _ in range(2))
        self.assertEqual(a, b)
        self.assertTrue({'clash', 'assault', 'shut', 'open', 'shoot', 'draw', 'draw poor', 'new gate', 'shut all'} <= {x[2] for x in a})
        self.assertNotEqual(a, siege.plan(dict(o, seed=8), 2, [1, 2], sites, 200))

    def test_batch(self):
        s = siege.batch(["res := 'n=1';", "res := 'n=2|q=3';"])
        self.assertEqual(s.count("res := '';"), 2)
        self.assertIn('bench\\once', s)


if __name__ == '__main__':
    unittest.main()
