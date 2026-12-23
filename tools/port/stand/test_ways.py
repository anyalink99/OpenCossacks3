"""ways.py on made-up files of the tracer: the cause it names must be the one that was put in.   python test_ways.py"""
import struct
import tempfile
import unittest
from pathlib import Path

import ways as W

T0 = 5000.0
SPEED = .12                                                # units in a tenth of a second


class File:
    """a file of tracer.lpr: units are told what they do, look by look"""
    def __init__(self):
        self.b, self.k = b'', 0

    def look(self, units):
        """units: {uid: (x, z, mode, tag, goal, new way or None, dead)}"""
        p = b''.join(W.POS.pack(u, x, z, 0, mode, dead) for u, (x, z, mode, tag, goal, way, dead) in units.items())
        s = b''.join(W.STATE.pack(u, tag, 0, *goal, *goal, 1.2, 222.5, 2, 1, 0, 0, 0, 0, 100, -1, 0, 6, 5, 0, 0, 0)
                     for u, (x, z, mode, tag, goal, way, dead) in units.items())
        w = [(u, v[5]) for u, v in units.items() if v[5]]
        q = b''.join(struct.pack('<iii%df' % len(p_), u, len(p_) // 2, 1, *p_) for u, p_ in w)
        self.b += struct.pack('<4sdddi', b'L\0\0\0', T0 + self.k / 10, .01, self.k * .14, len(units)) + p + \
            struct.pack('<i', len(units)) + s + struct.pack('<i', len(w)) + q
        self.k += 1

    def copy(self):
        with tempfile.TemporaryDirectory() as d:
            f = Path(d) / 'way0.bin'
            f.write_bytes(self.b)
            return W.Copy(f)


def play(f, n=120):
    """f(k) -> what unit 1 does at look k"""
    r = File()
    for k in range(n):
        r.look({1: f(k)})
    return r.copy()


def walk(way, start=0, stand=None):
    """along the way from the look START on (the order comes at look 0 or later), standing from the look STAND on"""
    leg = []
    for i in range(0, len(way) - 2, 2):
        (ax, az), (bx, bz) = way[i:i + 2], way[i + 2:i + 4]
        n = max(1, round(W.apart((ax, az), (bx, bz)) / SPEED))
        leg += [(ax + (bx - ax) * j / n, az + (bz - az) * j / n) for j in range(n)]
    leg.append(tuple(way[-2:]))

    def f(k):
        on = k >= start
        x, z = leg[min(max(0, (k if stand is None else min(k, stand)) - start), len(leg) - 1)]
        return x, z, int(on), W.WALK, tuple(way[-2:]), way if k == start + 1 else None, 0
    return f


class Test(unittest.TestCase):
    def why(self, host, client, L=1.5):
        return [e['why'] for e in W.crossings(play(host), play(client), [L])[0][L]]

    def beyond(self, host, client):
        return W.crossings(host, client, [])[1]

    def test_equal(self):
        f = walk((0, 0, 20, 0))
        self.assertEqual(self.why(f, f), [])
        self.assertEqual(self.beyond(play(f), play(f)), {str(l): 0 for l in W.LEVELS})

    def test_other_way(self):
        self.assertEqual(self.why(walk((0, 0, 8, 6, 16, 0)), walk((0, 0, 8, -6, 16, 0))), [W.OTHER])

    def test_waits(self):
        self.assertEqual(self.why(walk((0, 0, 20, 0)), walk((0, 0, 20, 0), start=20)), [W.WAIT])

    def test_foreign_place(self):
        """the host's unit stops with the enemy's place as its goal, the client's goes there"""
        way = (0, 0, 14, 0)
        go = walk(way)

        def host(k):
            if k < 20:
                return go(k)
            x, z = go(20)[:2]
            return x, z, 0, W.IDLE | W.CHECK, (14, 0), None, 0

        def client(k):
            r = go(k)
            return r if k < 20 else r[:3] + (W.IDLE | W.CHECK, (14, 0), (14., 0.) if k == 20 else None, 0)
        self.assertEqual(self.why(host, client), [W.FOREIGN])
        self.assertEqual(W.stops(play(host), play(client)), {'stops': 1, 'with a foreign place': 1, 'the client ran there': 1})

    def test_death_ends_it(self):
        a, b = walk((0, 0, 8, 6, 16, 0)), walk((0, 0, 8, -6, 16, 0))
        dead = lambda k: a(k)[:6] + (int(k >= 5),)          # noqa: E731
        self.assertEqual(self.why(dead, b), [])

    def test_coarse_steps_are_evened(self):
        f = walk((0, 0, 14, 0))
        coarse = play(lambda k: f(k) if k < 2 else f(k - k % 4)[:5] + (None, 0))
        fine = play(f)
        self.assertGreater(max(W.steps(coarse)), 3)
        self.assertEqual(set(W.steps(fine)), {1})
        self.assertLess(self.beyond(fine, coarse)['0.25'], 5)

    def test_plans(self):
        r = W.plans(play(walk((0, 0, 8, 6, 16, 0))), play(walk((0, 0, 8, -6, 16, 0))))
        self.assertEqual(r['start < 0.05 apart'], [1, 1])
        self.assertEqual(r['same start, the same men in the round'], [1, 1])

    def test_chain(self):
        """another way takes the unit away, the same way walked later leaves a difference along the way only"""
        way = (0, 0, 8, 6, 16, 0)
        r = W.chain(play(walk(way)), play(walk((0, 0, 8, -6, 16, 0))))
        self.assertEqual(r['ways'], {(0, True): [1, 1]})
        r = W.chain(play(walk(way)), play(walk(way, start=6)))
        self.assertEqual(r['ways'], {(0, False): [1, 0]})
        self.assertGreater(r['along'][0], 10 * r['along'][1])

    def test_from_way(self):
        self.assertAlmostEqual(W.from_way((0, 0, 10, 0), 5, 3), 3)
        self.assertAlmostEqual(W.from_way((0, 0, 10, 0), 13, 4), 5)
        self.assertEqual(W.other((0, 0, 10, 0), (0, 0, 5, 4, 10, 0)), 4)


if __name__ == '__main__':
    unittest.main()
