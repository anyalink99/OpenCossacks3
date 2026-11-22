"""Check preservation and prove the changed data routes against a poisoned template."""
import sys
import unittest

import transition


class ProducerTransition(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        sys.path.insert(0, str(transition.ROOT / 'tools'))
        from project_manifest import load, load_git
        cls.base = load_git(transition.ROOT, transition.BASE)['chunks']
        cls.current = load(transition.ROOT / 'decomp/recovered')['chunks']

    def test_exact_transition(self):
        transition.verify_chunks(self.base, self.current)
        transition.challenge()

    def test_unreviewed_transition(self):
        for changed in (self.current[1:], [*self.current,self.current[0]],
                        [dict(self.current[0], source_sha256='0'*64), *self.current[1:]]):
            with self.assertRaisesRegex(ValueError, 'Unreviewed'):
                transition.verify_chunks(self.base, changed)


if __name__ == '__main__':
    unittest.main()
