import unittest

import lostsave

L = lostsave


class Judge(unittest.TestCase):
    def test_stands_for_good(self):
        rows = [(t / 10, min(t / 10, 5.0)) for t in range(0, 300)]
        r = lostsave.judge(rows, 3.0)
        self.assertAlmostEqual(r['still stands since'], 2.0, delta=.3)
        self.assertAlmostEqual(r['game time that went by'], 2.0, delta=.2)

    def test_goes_on(self):
        rows = [(t / 10, t / 10 if t < 50 else max(5.0, t / 10 - 4)) for t in range(0, 300)]
        r = lostsave.judge(rows, 3.0)
        self.assertIsNone(r['still stands since'])
        self.assertEqual(len(r['stood']), 1)
        self.assertAlmostEqual(r['stood'][0][1], 4.0, delta=.3)


class WaysOut(unittest.TestCase):
    """what a player can do at a copy that stands: every key and button is tried, and an answer that does not come is noted"""

    def setUp(self):
        self.old = L.M.Probe, L.M.commands, L.press, L.time.sleep
        self.keys, self.now = [], [0.0]

        class Probe:
            def __init__(p, c):
                pass

            def time(p):
                return self.now[0]
        L.M.Probe, L.press, L.time.sleep = Probe, lambda c, key: self.keys.append(key), lambda s: None

    def tearDown(self):
        L.M.Probe, L.M.commands, L.press, L.time.sleep = self.old

    def test_a_copy_that_answers(self):
        def commands(c, code, timeout=0):
            if code == L.LEAVE:
                self.now[0] = 5.0
            return {'pause': str(self.now[0] == 0)}
        L.M.commands = commands
        out = L.ways_out(type('C', (), {'i': 3}))
        self.assertEqual(self.keys, [19, 27])
        self.assertEqual([x[0] for x in out], ['nothing', 'Pause', 'Escape', 'the event of the menu button',
                                               'the event of the button that leaves the match'])
        self.assertEqual([x[1]['pause'] for x in out], ['True'] * 4 + ['False'])

    def test_a_copy_without_an_answer(self):
        def commands(c, code, timeout=0):
            raise TimeoutError('no answer')
        L.M.commands = commands
        out = L.ways_out(type('C', (), {'i': 1}))
        self.assertEqual(len(out), 5)
        self.assertTrue(all('no answer' in x[1] for x in out))


if __name__ == '__main__':
    unittest.main()
