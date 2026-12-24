"""python -m unittest test_formation"""
import unittest

import formation


def unit(uid, squad, kind, dead=0):
    return (uid, 0, 0, 100, 0, 0, 0, 0, squad, kind, 1, 6, dead, 0)


class Roles(unittest.TestCase):
    def test_kinds(self):
        name = formation.names(';6007:officer:False;6008:drummer:False;6009:pikemanpol:False')
        us = {u[0]: u for u in (unit(1, 3, 7), unit(2, 3, 8), unit(3, 3, 9), unit(4, -1, 9), unit(5, -1, 8), unit(6, 4, 9), unit(7, 3, 9, 1))}
        # 6 is in a squad without an officer: only a group
        self.assertEqual(formation.roles(us, name), {1: 'officer', 2: 'drummer', 3: 'man', 4: 'single', 5: 'single', 6: 'single'})

    def test_squads(self):
        a = {'squads': '0:5:38:100:True:True:9.4;0:6:38:200:True:False:9.4;'}
        b = {'squads': '0:5:37:90:True:True:9.4;0:6:38:200:True:False:0;'}
        r = formation.compare([[0, [a, a]], [1, [a, b]], [2, [a, b]], [3, [a, None]]])
        self.assertEqual((r['looks'], r['members'], r['members, lasting'], r['search radius'], r['looks without an answer']), (3, 2, 1, 2, 1))
        self.assertEqual((r['squads on the host'], r['radius on the host']), (6, {'9.4': 6}))
        self.assertEqual(r['first look: formations, with officer, with drummer, each copy'], [(2, 2, 1), (2, 2, 1)])

    def test_states(self):
        i3, i4 = (lambda v: v.to_bytes(3, 'little')), (lambda v: v.to_bytes(4, 'little'))
        one = i3(9000) + bytes([24 | 1 | 2]) + i4(1 << 7) + i3(9001) + b'abcdefgh'
        two = i3(9009) + bytes([8 | 4]) + i4(1 << 4) + b'wxyz'
        d = b'\x00\x03\x01\x09\x00abc' + b'\x09' + i3(12345) + i4(2) + one + two
        self.assertEqual(formation.states(d), [(9000, 1 << 7), (9009, 1 << 4)])
        self.assertIsNone(formation.states(d + b'x'))
        e = b'\x09' + i3(1) + i4(1) + i3(9000) + b'\x08' + i4(1 << 4)
        self.assertEqual(formation.sent([d, e, b'']), ({9000: [2, 1], 9009: [1, 0]}, 1))


if __name__ == '__main__':
    unittest.main()
