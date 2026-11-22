import json
from pathlib import Path
import unittest

import transition


class ProducerTransition(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        import sys
        sys.path.insert(0, str(transition.ROOT/'tools'))
        from project_manifest import load, load_git
        cls.before = load_git(transition.ROOT, transition.BASE)['chunks']
        cls.after = load(transition.ROOT/'decomp/recovered')['chunks']

    def test_original_range_preservation_and_poison(self):
        transition.challenge()

    def test_unreviewed_changes_fail(self):
        for changed in (self.after[1:], [*self.after, self.after[0]],
                        [dict(self.after[0], source_sha256='0'*64), *self.after[1:]]):
            with self.subTest(length=len(changed)):
                with self.assertRaisesRegex(ValueError, 'Unreviewed'):
                    transition.verify_chunks(self.before, changed)

    def test_pascal_and_ledger_still_checked(self):
        original = dict(chunks=self.before, code='accepted')
        def old_guard(left, right, old_ledger, new_ledger):
            if left != right or old_ledger != new_ledger:
                raise ValueError('original guard')
        guard = transition.extend_metadata(old_guard)
        updated = dict(original, chunks=self.after)
        guard(original, updated, [1], [1])
        for project, ledger in ((dict(updated, code='changed'), [1]), (updated, [2])):
            with self.assertRaisesRegex(ValueError, 'original guard'):
                guard(original, project, [1], ledger)


if __name__ == '__main__':
    unittest.main()
