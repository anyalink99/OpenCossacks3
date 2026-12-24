"""python -m unittest test_economy"""
import re
import unittest

import economy

SITES = [{'x': -56.0, 'z': 0.0, 'ux': -1.0}, {'x': 56.0, 'z': 0.0, 'ux': 1.0}]


class Plan(unittest.TestCase):
    def test_the_seed_decides(self):
        a = [economy.plan(k, 2, SITES, ['pol', 'rus'], [6, 4], 200) for k in (7, 7, 8)]
        self.assertEqual(a[0], a[1])
        self.assertNotEqual(a[0], a[2])

    def test_every_kind_for_every_player(self):
        a = economy.plan(7, 2, SITES, ['pol', 'rus'], [6, 4], 400)
        self.assertEqual({(p, w) for _, p, w, _ in a}, {(p, w) for p in (0, 1) for w in
                                                       ('construct', 'gather', 'mine', 'enter', 'upgrade', 'wall')})
        self.assertLess(max(t for t, *_ in a), 400)

    def test_the_scripts_are_whole(self):
        for _, p, w, code in economy.plan(7, 2, SITES, ['pol', 'rus'], [6, 4], 400):
            self.assertNotIn('%', code)
            words = re.findall(r'\b(begin|end|case)\b', code)
            self.assertEqual(words.count('end'), words.count('begin') + words.count('case'), w)
            self.assertIn('GetPlayerHandleByIndex(%d)' % p, code)


if __name__ == '__main__':
    unittest.main()
