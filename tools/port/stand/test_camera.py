"""python -m unittest test_camera"""
import struct
import tempfile
import unittest
from pathlib import Path

import camera
import matchdata


class View(unittest.TestCase):
    def test_words(self):
        self.assertEqual(camera.parse('away', 3), ['away'] * 3)
        self.assertEqual(camera.parse('crowd,away', 2), ['crowd', 'away'])
        with self.assertRaises(SystemExit):
            camera.parse('crowd,away', 3)

    def test_the_crowd_that_fights(self):
        march = [(-60 + x % 10, x // 10, 0) for x in range(200)]              # many, but alone
        fight = [(20 + x % 10, x // 10, x % 2) for x in range(100)]
        x, z, n = camera.largest(march + fight, [1, 2])
        self.assertEqual((round(x), round(z), n), (24, 4, 100))
        # another one that is only a little larger does not take the camera away
        other = [(70 + x % 10, x // 10, x % 2) for x in range(120)]
        self.assertAlmostEqual(camera.largest(march + fight + other, [1, 2], (x, z, n))[0], x, delta=1)
        self.assertGreater(camera.largest(march + fight + other * 2, [1, 2], (x, z, n))[0], 60)

    def test_in_view(self):
        for quad in ([[0, 0], [10, 0], [12, 8], [-2, 8]], [[-2, 8], [12, 8], [10, 0], [0, 0]]):
            self.assertTrue(camera.in_view(quad, 5, 4))
            self.assertFalse(camera.in_view(quad, 13, 4))
            self.assertFalse(camera.in_view(quad, 5, -1))

    def test_a_file_that_still_grows(self):
        rec = matchdata.REC.pack(9000, 1.5, 2.5, 100, 16, 0, 0, 0, -1, 2, 1, 6, 2, 0)
        t = b'T\0\0\0' + struct.pack('<dddidddii', 1, 0, 0, 1, 0, 0, 0, 5, 1) + matchdata.SENDER.pack(0, 1, 2) + struct.pack('<i', 1) + bytes(matchdata.EVENT.size)
        f = b'F\0\0\0' + struct.pack('<dddii', 1, 0, 0, 5, 1) + rec
        with tempfile.TemporaryDirectory() as d:
            p = Path(d) / 'look'
            p.write_bytes(t + f + t + f[:40])
            tail = camera.Tail(p)
            self.assertEqual(list(tail.units()), [9000])
            self.assertIsNone(tail.units())
            with open(p, 'ab') as g:
                g.write(f[40:])
            self.assertEqual(tail.units()[9000][1], 1.5)
            tail.f.close()


if __name__ == '__main__':
    unittest.main()
