import unittest

import short


class Short(unittest.TestCase):
    def test_texts(self):
        for text in (short.order(17, 1, 2), short.KILL % {'k': 3, 'n': 2}, short.GRID % 3, short.FULL):
            words = text.replace(';', ' ; ').split()
            self.assertEqual(words.count('begin'), words.count('end'))
        self.assertIn('fUID=17', short.order(17, 1, 2))
        self.assertIn('if False then', short.order(17, 1, 2))


if __name__ == '__main__':
    unittest.main()
