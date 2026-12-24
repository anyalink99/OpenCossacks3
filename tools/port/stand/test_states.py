"""states.py: walks on the spot and states that differ, on made-up looks."""
import unittest

import states
from states import BITS, WALK

STAND = BITS['stands']


class Spots(unittest.TestCase):
    def test_a_walk_on_the_spot(self):
        looks = [(t, {1: (0, 0, WALK), 2: (t, 0, WALK), 3: (0, 0, STAND)}) for t in range(15)]
        self.assertEqual(states.spots(looks), {1: [0, 14]})

    def test_a_stop_ends_it(self):
        looks = [(t, {1: (0, 0, STAND if t == 7 else WALK)}) for t in range(15)]
        self.assertEqual(states.spots(looks), {})


class Differ(unittest.TestCase):
    def test_times(self):
        p = [(0, {1: (STAND, STAND)}), (1, {1: (WALK, STAND)}), (2, {1: (WALK, STAND)}), (5, {1: (WALK, WALK)})]
        self.assertEqual(states.differ(p), [(4, 1, 'walks', 'stands')])

    def test_open_at_the_end_and_other_bits(self):
        p = [(0, {1: (WALK, STAND), 2: (WALK | 1 << 29, WALK)}), (3, {1: (WALK, STAND), 2: (WALK, WALK)})]
        self.assertEqual(states.differ(p), [(3, 1, 'walks', 'stands')])


if __name__ == '__main__':
    unittest.main()
