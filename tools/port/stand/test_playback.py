"""python -m unittest test_playback"""
import unittest

import playback


class Compare(unittest.TestCase):
    def test_numbers(self):
        a = {'5': ['0', '5', 'pea', '1', '1.0', '2.0', 'dead=False'], '6': ['1', '6', 'pea', '1', '0', '0'], '7': ['1', '7', 'pea', '1', '0', '0']}
        b = {5: ['0', '5', 'pea', '1', '1.0', '2.5'], 6: ['0', '6', 'pea', '1', '0', '5'], 8: ['0', '8', 'pea', '1', '0', '5']}
        r = playback.compare(a, b)
        self.assertEqual((r['recorded'], r['played'], r['missing'], r['extra'], r['other type or owner']), (3, 3, 1, 1, 1))
        self.assertEqual((r['> 1, %'], r['> 4, %'], r['> 16, %'], r['farthest']), (50.0, 50.0, 0.0, 5.0))

    def test_the_main_thread_saves(self):
        self.assertIn('GUIDelayExecuteState', playback.CALL)
        self.assertNotIn('SaveReplay', playback.CALL)


if __name__ == '__main__':
    unittest.main()
