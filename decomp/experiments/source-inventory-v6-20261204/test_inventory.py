"""Tests of inventory v6 (composition of inventory v5 = record v3 and inventory v5-absorption).

    python decomp/experiments/source-inventory-v6-20261204/test_inventory.py

The real-tree run is the inventory itself; these tests check the composition and the pins."""
import hashlib
import importlib.util
from pathlib import Path
import shutil
import sys
import tempfile
import unittest

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]


def load(root=ROOT):
    spec = importlib.util.spec_from_file_location('_inventory_v6_test', root / HERE.relative_to(ROOT) / 'inventory.py')
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


class Composition(unittest.TestCase):
    def test_pins_match_tree(self):
        v6 = load()
        for path, digest in ((v6.V5, v6.V5_SHA256), (v6.V5A, v6.V5A_SHA256)):
            self.assertEqual(hashlib.sha256((ROOT / path).read_bytes()).hexdigest(), digest, path)

    def test_compose(self):
        v6 = load()
        v5, v5a, v4, views_class = v6.compose()
        history = sys.modules['recovery_source_revision_history_v3']
        self.assertIs(v4.history, history)
        self.assertIs(v4.v3.history, history)
        self.assertIs(v4.v3.Views, views_class)
        self.assertTrue(issubclass(views_class, v4.Views))
        self.assertIn(v6.SELF, v4.PINNED)
        self.assertIn(v6.V5A, v4.PINNED)
        self.assertIn(v5.SELF, v4.PINNED)
        self.assertIn(v5.TOOL, v4.PINNED)
        self.assertIn(v5a.SELF, v5a.PINNED)
        self.assertIn(v5a.ABSORPTION_VIEWS, v5a.PINNED)
        self.assertEqual(v5.V4_SHA256, v5a.V4_SHA256)

    def test_changed_wrapper_refused(self):
        for attr in ('V5', 'V5A'):
            with self.subTest(attr=attr):
                scratch = Path(tempfile.mkdtemp(prefix='inv6t'))
                try:
                    v6 = load()
                    path = getattr(v6, attr)
                    target = scratch / path
                    target.parent.mkdir(parents=True)
                    target.write_bytes((ROOT / path).read_bytes() + b'\n# changed\n')
                    v6.ROOT = scratch
                    with self.assertRaisesRegex(ValueError, 'Pinned module changed'):
                        if attr == 'V5':
                            v6.load_pinned(v6.V5, v6.V5_SHA256, '_v5_changed')
                        else:
                            v6.load_pinned(v6.V5A, v6.V5A_SHA256, '_v5a_changed')
                finally:
                    shutil.rmtree(scratch, ignore_errors=True)

    def test_v4_pin_kept(self):
        v6 = load()
        v5 = v6.load_pinned(v6.V5, v6.V5_SHA256, '_v5_pin')
        self.assertEqual(hashlib.sha256((ROOT / v5.V4).read_bytes()).hexdigest(), v5.V4_SHA256)


if __name__ == '__main__':
    unittest.main()
