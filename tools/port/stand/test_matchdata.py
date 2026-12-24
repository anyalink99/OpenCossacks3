"""matchdata.py on made-up files of the sampler: what it counts must be what was put in.   python test_matchdata.py"""
import gzip
import json
import struct
import tempfile
import unittest
from pathlib import Path

import matchdata as M

T0 = 1000.0


def tick(t, gt, events=(), nxt=100):
    b = struct.pack('<IdddidddiiIIq', ord('T'), t, .01, gt, 10, .2, .02, .02, nxt, 1, 7, int(gt), int(gt) * 1000)
    return b + struct.pack('<i', len(events)) + b''.join(M.EVENT.pack(*e) for e in events)


def full(t, gt, recs, nxt=100):
    return struct.pack('<Idddii', ord('F'), t, .01, gt, nxt, len(recs)) + b''.join(M.REC.pack(*r) for r in recs)


def unit(uid, x=0., z=0., hp=100, tag=8, squad=-1, pl=0, flags=2, id_=5):
    return uid, x, z, hp, tag, 0, x, z, squad, id_, pl, 6, flags, 0


class Test(unittest.TestCase):
    def test_match(self):
        with tempfile.TemporaryDirectory() as d:
            d = Path(d)
            h, c = b'', b''
            for k in range(20):
                t = T0 + k
                far = 6. if 5 <= k < 9 else 0.                          # unit 1 is 6 cells away for 4 looks
                hs = [unit(1), unit(2, tag=M.WALK), unit(9, hp=1000 - 10 * k, id_=1)]
                cs = [unit(1, x=far), unit(2, x=2., tag=M.WALK), unit(9, hp=1000 - 5 * k, id_=1)]
                if k < 10:
                    hs.append(unit(3))
                if k < 13:
                    cs.append(unit(3))                                  # dies 3 s later on the client
                cs.append(unit(4, flags=3))                             # dead here only
                hs.append(unit(4))
                eh = [(M.DEAD, 3, 0, 0, 0, 0, 0, 0)] if k == 10 else []
                ec = [(M.DEAD, 3, 0, 0, 0, 0, 0, 0)] if k == 13 else []
                if k == 2:                                              # an order of the client's player
                    ec.append((M.ORDER, 2, 1, 1, 5., 6., 0, 0))
                    ec = ec[:]
                if k == 3:
                    eh += [(M.ORDER, 2, 1, 1, 5., 6., 0, 0), (M.WALKS, 2, 1, 1, 5., 6., 0, 0)]
                h += tick(t, k * 1.4, eh) + full(t, k * 1.4, hs)
                c += tick(t + .01, k * 1.4 + .1, ec, 101) + full(t + .01, k * 1.4 + .1, cs, 101)
            (d / 'look0.bin').write_bytes(h)
            (d / 'look1.bin').write_bytes(c + b'T\0\0')                 # the file was cut off
            meta = {'marks': {'built': T0 - 9, 'spawned': T0 - 5, 'battle': T0, 'calm': T0 + 15, 'end': T0 + 19},
                    'castles': [9], 'players': 2, 'orders': [{'copy': 1, 'kind': 'move', 'a': T0 + 1.9, 'b': T0 + 2.2}]}
            i, r, series, castle = M.client((str(d), 1, meta, [6001]))
            self.assertEqual((i, r['looks']), (1, 20))
            self.assertEqual(r['deaths']['host'], 1)
            self.assertAlmostEqual(r['deaths']['delay']['max'], 3.01, 2)
            self.assertEqual(r['deaths']['still at the end'], {'host': 0, 'client': 1})
            self.assertEqual(r['deaths']['dead on the host only, looks (s)']['n'], 1)
            self.assertAlmostEqual(r['away > 4 for (s)']['median'], 4, 2)
            self.assertEqual(r['next id'], {'largest': 1, 'end': 1})
            self.assertEqual(r['castles']['9']['max difference'], 95)
            self.assertEqual(r['fight']['> 1 walking'], 100.0)
            self.assertEqual(r['end']['> 4'], 0.0)
            o = M.follow(meta, d)['1']
            self.assertEqual((o['unit orders'], o['not seen on the host'], o['never walked on the host']), (1, 0, 0))
            self.assertAlmostEqual(o['host walks after (s)']['max'], .99, 2)
            k = M.one_copy((str(d), 0, meta))
            self.assertEqual(k['fight']['frame ms mean'], 20.0)

    def test_jumps(self):
        e = [(1., M.JUMP, 2, 0, 6005, 5., .28, 0, 0),                   # 5 cells where 0.7 is possible
             (1., M.JUMP, 2, 0, 6005, 1.05, .28, 0, 0),                 # a unit that runs, a little fast
             (1., M.JUMP, 3, 0, 6005, 1.8, .28, 0, 0),
             (9., M.JUMP, 3, 0, 6005, 9., .28, 0, 0)]                   # after the battle
        r = M.jumps(e, {6005: 2.5}, 0, 2)
        self.assertEqual((r['all'], r['> 1'], r['> 4'], r['units']), (2, 2, 1, 2))

    def test_dump(self):
        with tempfile.TemporaryDirectory() as d:
            f = Path(d) / 'memory1.gz'
            with gzip.open(f, 'wb') as g:
                g.write(struct.pack('<QQ', 0x10000, 8) + bytes(range(8)) + struct.pack('<QQ', 0x10008, 4) + b'abcd')
            m = M.Dump(f)
            self.assertEqual(m.read(0x10006, 4), bytes([6, 7]) + b'ab')
            self.assertEqual(m.u32(0x1000A), 0)

    def test_steady(self):
        row = lambda s, far, clock: (s, 100, 50, far, 0, 10, 0, 0, 0, clock, 0, 0, 0)   # noqa: E731
        r = M.steady([row(k, 90 if 30 <= k < 40 else 2, 1. if k == 30 else 0.) for k in range(100)] + [row(100, 90, 0.)], 99)
        self.assertEqual((r['seconds left out'], r['> 4'], r['> 1']), (21, 2.0, 50.0))

    def test_short_order(self):
        def order(n, k):
            return bytes([0, 3, 1, M.READMOVE, 0]) + struct.pack('<ff??ii', 0, 1, False, False, 0, n) + b''.join(
                struct.pack('<iff', 9000 + q, 1.5, 2.5) for q in range(k)) + bytes([9, 0, 1, 1])
        p = order(3, 3) + order(5, 4) + order(2, 2)
        self.assertEqual([x[1:] for x in M.moves(p)], [(3, 3), (5, 4), (2, 2)])
        self.assertEqual(M.short_orders([(1, [b'h' * 14 + b'x']), (2, [b'c' * 14 + p, b'c' * 14 + b'x'])])[0][2], M.moves(p))

    def test_in_hand(self):
        head = b'h' * 14
        host = [b'H' * 14 + bytes([k]) * 5 for k in range(9)]
        client = [head + bytes([4]) * 5, head + b'own']
        self.assertEqual(M.in_hand([(9, host), (7, client)], 1), bytes([5]) * 5)
        self.assertIsNone(M.in_hand([(9, host), (7, [head + b'own'])], 1))

    def test_path_index(self):
        """which point 0x7CC1B8 reads outside of a path: (points, current, start)"""
        import pathcheck
        for a, want in (((1, 0, 0), ''), ((0, 0, 0), ''), ((5, 0, 0), 'before the start'), ((5, 1, 0), ''), ((5, 0, 1), ''),
                        ((5, 4, 4), ''), ((5, 0, 5), 'past the end'), ((3, 3, 0), 'past the end')):
            self.assertEqual(pathcheck.fault(*a), want, a)

    def test_players_at_the_end(self):
        r = M.players_end([{'pl': '0:1,0,0,12;1:0,1,2,0;'}, None, {'pl': '0:1,0,0,11;'}])
        self.assertEqual(r['0']['units and buildings'], [12, None, 11])
        self.assertEqual(r['1']['victory'], [2, None, None])


if __name__ == '__main__':
    unittest.main()
