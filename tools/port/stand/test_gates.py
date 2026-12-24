import collections
import unittest

import gates
import scripts as S
import siege


class Gates(unittest.TestCase):
    def test_box(self):
        for p in range(3):
            wall, doors, gaps = gates.pieces(p)
            z0 = gates.CENTRES[p]
            self.assertEqual((len(doors), len(gaps)), (4, 4))
            towers = {(x + d, z) for x, z in doors for d in (-1, 0, 1)}
            self.assertFalse(towers & wall or towers & set(gaps) or set(gaps) & wall)
            line = {(x, z) for x in range(-gates.HALF, gates.HALF + 1) for z in (z0 - gates.DEEP, z0 + gates.DEEP)}
            self.assertEqual(line, {q for q in wall | towers | set(gaps) if abs(q[1] - z0) == gates.DEEP})
            for x, z in gaps:                              # one piece wide: both neighbours stand
                self.assertTrue({(x - 1, z), (x + 1, z)} <= wall | towers)
            self.assertIsNone(gates.inside(0, z0 + 20))
            self.assertEqual(gates.inside(0, z0), p)
            self.assertEqual(gates.across(0, z0 - 9), (p, -1))

    def test_plan(self):
        o = {'seed': 7, 'nations': ['aus', 'fra', 'pol'], 'pace': 1.0, 'units': 1500, 'copies': 3, 'gates': 1}
        a, b = gates.plan(o, 3, 140), gates.plan(o, 3, 140)
        self.assertEqual(a, b)
        n = collections.Counter(x[2] for x in a)
        self.assertEqual(n['piece falls'], n['piece again'])
        self.assertTrue(n['through'] > 60 and n['open'] + n['shut'] > 40 and n['piece falls'] > 45, n)
        for t, p, kind, code in a:
            words = code.replace(';', ' ; ').split()
            self.assertEqual(words.count('begin'), words.count('end'), kind)
            if kind == 'through' and t < gates.FIRST:      # to the own box only
                self.assertIn('%.3f' % (gates.CENTRES[p] + gates.AWAY), code.replace('%.3f' % (gates.CENTRES[p] - gates.AWAY), '%.3f' % (gates.CENTRES[p] + gates.AWAY)))
        self.assertTrue(all(x[1] == 0 for x in a if x[2] in ('piece falls', 'piece again', 'reserve')))

    def test_player(self):
        o = {'seed': 7, 'nations': ['aus', 'fra', 'pol'], 'pace': 1.0, 'units': 1500, 'copies': 3, 'gates': 2}
        a = gates.plan(o, 3, 140)
        n = collections.Counter(x[2] for x in a)
        self.assertEqual((n['Del'] * gates.TRIES, n['piece falls'], n['piece again']), (n['draw'], 0, 0))
        self.assertTrue(n['Del'] > 45)
        self.assertEqual({x[1] for x in a if x[2] == 'draw'}, {0, 1, 2})
        self.assertFalse([x for x in a if x[2] in ('Del', 'draw') and 'ConstructBuildingList' in x[3]])

        o['gamemod'] = 'Renaissance_0.42'
        b = gates.plan(o, 3, 140)
        self.assertEqual([x[:3] for x in b], [x[:3] for x in a])
        self.assertFalse([x for x in a if 'CanPlaceWallForConstruction' in x[3]])
        self.assertEqual(sum('CanPlaceWallForConstruction' in x[3] for x in b), n['draw'])

    def test_refresh(self):
        s = gates.refresh(0)
        self.assertIn('_misc_UpdateTopology(-24, -85, 25, -66);', s)
        self.assertIn('GetPlayerHandleByIndex(0)', s)
        self.assertNotIn('%', s + gates.zones(2))
        self.assertEqual(s.replace('_misc_UpdateTopology(-24, -85, 25, -66);\n', ''), gates.zones(0))

    def test_army(self):
        for p, nation in enumerate(('aus', 'fra', 'pol')):
            at = gates.spots(p, [g for g in S.army(nation, 1500) if g[1][0][0] not in S.GUNS])
            for x, z, _ in at:
                self.assertTrue(gates.DEEP + 1 < abs(z - gates.CENTRES[p]) < 50 and abs(z) < 122, (p, z))


if __name__ == '__main__':
    unittest.main()
