"""python -m unittest test_clockstep"""
import unittest

import clockstep


class Steps(unittest.TestCase):
    def test_a_step_back(self):
        looks = [(k / 10, 1.4 * k / 10 - (4 if k >= 50 else 0)) for k in range(100)]
        self.assertEqual(clockstep.steps(looks), [(5.0, -4.0)])
        self.assertEqual(clockstep.halts(looks), [])

    def test_a_halt_is_found(self):
        looks = [(k / 10, 1.4 * min(k, 30) / 10 if k < 60 else 4.2 + 1.4 * (k - 60) / 10) for k in range(100)]
        (a, b), = clockstep.halts(looks)
        self.assertAlmostEqual(a, 3.0)
        self.assertAlmostEqual(b, 6.0)

    def test_a_slightly_faster_clock_is_no_step(self):
        looks, g = [], 0
        for k in range(200):
            looks.append((k / 10, g))
            g += .14 * (1.125 if k > 100 else 1)
        self.assertEqual(clockstep.steps(looks), [])

    def test_the_clock_of_a_client(self):
        """the client's clock goes on while the host stands for 4 s, then it is set back; once it is thrown forward"""
        rows, h, c = [], 0, 0
        for k in range(400):
            h += 0 if 100 <= k < 180 else .07
            c += .07
            if k == 200:
                c = h
            if k == 300:
                c += .5
            rows.append([k / 20, round(h, 3), round(c, 3)])
        host, client = clockstep.clocks(rows)
        self.assertEqual((host['stood 2 s and more'], host['steps back'], host['steps forward']), (1, 0, 0))
        self.assertAlmostEqual(host['longest stand, s'], 4.0, delta=.1)
        self.assertEqual((client['steps back'], client['steps forward']), (1, 1))
        self.assertAlmostEqual(client['largest back, s'], 5.6, delta=.2)
        self.assertAlmostEqual(client['largest forward, s'], .5, delta=.05)

    def test_jumps_at_a_step(self):
        ticks = [x * .2 for x in range(50)]
        r = clockstep.jumped(ticks, [(ticks[10], 6.0), (ticks[30], 2.0), (ticks[40], 3.5)], [ticks[10] - .05])
        self.assertEqual((r['at a step']['over 3'], r['at a step']['over 1.5'], r['at a step']['longest']), (1, 1, 4.6))
        self.assertEqual((r['else']['over 3'], r['else']['over 1.5'], r['else']['longest']), (0, 1, 2.1))
        self.assertEqual(r['at a step']['looks'] + r['else']['looks'], 49)


if __name__ == '__main__':
    unittest.main()
