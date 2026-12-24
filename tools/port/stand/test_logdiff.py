"""python -m unittest test_logdiff"""
import unittest

import logdiff


class Shapes(unittest.TestCase):
    def test_numbers_do_not_count(self):
        a = 'ERR|274 |_unit_AddOrder : goHnd=64168224 squad=-1'
        b = 'ERR| 75 |_unit_AddOrder : goHnd=1092342368 squad=12'
        self.assertEqual(logdiff.shape(a), logdiff.shape(b))
        self.assertNotEqual(logdiff.shape(a), logdiff.shape(a.replace('ERR', 'LOG')))

    def test_the_stand_is_left_out(self):
        self.assertEqual(logdiff.shape(r'ERROR|280 |FileStreamExists: C:\x\bench\ack210.txt'), '')

    def test_differ(self):
        a = logdiff.shapes(['X|1 |one 1\nX|2 |two 5', 'X|1 |one 2'])
        b = logdiff.shapes(['X|1 |one 1\nX|2 |three 5\n' + 'X|3 |two 1\n' * 9, ''])
        new, gone, more = logdiff.differ(a, b)
        self.assertEqual([x[0] for x in new], ['X|three #'])
        self.assertEqual(gone, [])
        self.assertEqual(more, [('X|two #', [1, 0], [9, 0])])


if __name__ == '__main__':
    unittest.main()
