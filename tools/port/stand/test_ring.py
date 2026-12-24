"""python -m unittest test_ring"""
import struct
import unittest

import ring


def around(marks, start, end, direction=1):
    return {'ring': [[x, y, p] for (x, y), p in marks.items()], 'start': list(start), 'end': list(end), 'direction': direction, 'label': 5}


class Ring(unittest.TestCase):
    def test_a_walk_that_ends(self):
        marks = {(x, 0): x for x in range(9)}
        self.assertEqual(ring.walk(around(marks, (1, 0), (6, 0))), ('ends', 5))
        self.assertEqual(ring.walk(around(marks, (6, 0), (1, 0), -1)), ('ends', 5))
        self.assertEqual(ring.walk(around({(0, 0): 0, (5, 5): 1}, (0, 0), (5, 5)))[0], 'no way')

    def test_a_walk_for_ever(self):
        """the numbers lead into a ring of four cells that has neither the start nor the end"""
        ringed = {(1, 0): 1, (2, 1): 2, (1, 2): 3, (0, 1): 0, (0, 3): 2, (7, 7): 9}
        got = ring.walk(around(ringed, (0, 3), (7, 7)))
        self.assertEqual(got[0], 'for ever')
        self.assertEqual(sorted(got[1]), [(0, 1), (1, 0), (1, 2), (2, 1)])

    def test_the_frame(self):
        """the return address, the static link behind it and the same number saved before it"""
        esp = 0x1000
        d = bytearray(64)
        struct.pack_into('<III', d, 20, 0x1100, 0x7E01F7, 0x1100)
        u = lambda a: struct.unpack_from('<I', d, a - esp)[0]     # noqa: E731
        self.assertEqual(ring.frame(bytes(d), esp, u), (esp + 20, 0x1100))
        struct.pack_into('<I', d, 24, 0x7E01F8)
        self.assertIsNone(ring.frame(bytes(d), esp, u))


if __name__ == '__main__':
    unittest.main()
