"""Challenge the exact combined data transition with an inverted image template."""
import sys
import unittest

from transition import BASE, DATA_BYTES, ROOT, verify_chunks

sys.path.insert(0, str(ROOT / 'tools'))
from project_manifest import load, load_git
from recovery_opaque_audit import dependencies


class CombinedDataTransition(unittest.TestCase):
    def test_combined_template_poison(self):
        prior = load_git(ROOT, BASE)
        current = load(ROOT / 'decomp/recovered')
        verify_chunks(prior['chunks'], current['chunks'])
        with self.assertRaisesRegex(ValueError, 'Unreviewed'):
            verify_chunks(prior['chunks'], current['chunks'][:-1])
        native = (ROOT / 'decomp/game/cossacks.exe').read_bytes()
        # Hold Pascal code fixed to attribute the byte delta to these producers.
        old_mask, _ = dependencies(prior, native, 2, True)
        new_mask, _ = dependencies(dict(prior, chunks=current['chunks']), native, 2, True)
        self.assertFalse(any(not old and new for old, new in zip(old_mask, new_mask)))
        self.assertEqual(sum(old_mask) - sum(new_mask), DATA_BYTES)


if __name__ == '__main__':
    unittest.main()
