"""Regression boundaries for the versioned tool migration allowance."""
import unittest

import runner


class Migration(unittest.TestCase):
    def setUp(self):
        self.old = {name: 'old' for name in runner.MIGRATION}
        self.old['unchanged/proof.py'] = 'same'
        self.current = {name: 'new' for name in runner.MIGRATION}
        self.current['unchanged/proof.py'] = 'same'

    def test_exact_tool_allowance(self):
        runner.compare_migration(self.old, self.current)

    def test_historical_proof_remains_immutable(self):
        self.current['unchanged/proof.py'] = 'changed'
        with self.assertRaises(ValueError):
            runner.compare_migration(self.old, self.current)

    def test_unlisted_tool_addition_refused(self):
        self.current['tools/unknown.py'] = 'new'
        with self.assertRaises(ValueError):
            runner.compare_migration(self.old, self.current)


if __name__ == '__main__':
    unittest.main()
