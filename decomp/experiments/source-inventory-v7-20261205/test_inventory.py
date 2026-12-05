"""Tests of inventory v7 (inventory v6 with record v7's check_record bound).

    python decomp/experiments/source-inventory-v7-20261205/test_inventory.py

The real-tree run is the inventory itself; these tests check the pins and the one rebinding."""
import hashlib
import importlib.util
from pathlib import Path
import shutil
import sys
import tempfile
import unittest

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]


def load():
    spec = importlib.util.spec_from_file_location('_inventory_v7_test', HERE / 'inventory.py')
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


class Composition(unittest.TestCase):
    def test_pins_match_tree(self):
        v7 = load()
        self.assertEqual(hashlib.sha256((ROOT / v7.V6).read_bytes()).hexdigest(), v7.V6_SHA256)
        self.assertEqual(hashlib.sha256((ROOT / v7.record.TOOLS[1]).read_bytes()).hexdigest(), v7.record.V6_SHA256)

    def test_compose_binds_record_v7_check_only(self):
        v7 = load()
        v5, v5a, v4, views_class = v7.v6.compose()
        self.assertIs(v7.v6.compose, v7.compose)
        history = v4.history
        self.assertIsInstance(history, v7.History)
        self.assertIs(v4.v3.history, history)
        self.assertIs(v5.history, history)
        self.assertIs(history.check_record, v7.record.check_record)
        base = sys.modules['recovery_source_revision_history_v3']
        for name in ('load_record', 'pre_revision_manifest', 'pre_revision_files', 'overlay', 'RECORDS', 'RECORD',
                     'V2_CODE', 'sha', 'require'):
            self.assertIs(getattr(history, name), getattr(base, name))
        self.assertIs(v4.v3.Views, views_class)  # v6's absorption views kept
        for path in (v7.SELF, v7.V6, *v7.record.TOOLS, v5.SELF, v5.TOOL, v5a.SELF):
            self.assertIn(path, v4.PINNED)
        self.assertIs(v5.PINNED, v4.PINNED)

    def test_changed_v6_refused(self):
        v7 = load()
        scratch = Path(tempfile.mkdtemp(prefix='inv7t'))
        try:
            target = scratch / v7.V6
            target.parent.mkdir(parents=True)
            target.write_bytes((ROOT / v7.V6).read_bytes() + b'\n# changed\n')
            v7.ROOT = scratch
            with self.assertRaisesRegex(ValueError, 'Pinned module changed'):
                v7.load_pinned(v7.V6, v7.V6_SHA256, '_v6_changed')
        finally:
            shutil.rmtree(scratch, ignore_errors=True)

    def test_record_v7_check_relaxes_only_its_two_ties(self):
        v7 = load()
        record = v7.record
        self.assertTrue(record.proof_module_ok({}, 'object-graph-07', 'object-graph-07'))
        self.assertFalse(record.proof_module_ok({}, 'object-graph-07', 'game-template-bodies-168-20261123'))
        self.assertFalse(record.proof_module_ok({'module': 'x'}, 'y', 'y'))


if __name__ == '__main__':
    unittest.main()
