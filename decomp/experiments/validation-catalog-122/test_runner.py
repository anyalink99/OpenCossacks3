"""Narrow derived-catalog exception must fail closed."""
import tempfile
import json
import unittest
from pathlib import Path
from unittest.mock import patch
from types import SimpleNamespace
import runner


class Catalog(unittest.TestCase):
    def setUp(self):
        self.temp = tempfile.TemporaryDirectory()
        self.addCleanup(self.temp.cleanup)
        self.root = Path(self.temp.name)
        for name, data in ((runner.CATALOG, b'exact'), (runner.GENERATOR,
                b'ENC = lambda x: x\ndef generate(): return b"exact"\n')):
            path = self.root / name
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_bytes(data)
        self.old = {runner.CATALOG: 'before', runner.GENERATOR: 'fixed'}
        self.new = {runner.CATALOG: 'after', runner.GENERATOR: 'fixed'}

    def check(self, pins=None):
        scan = SimpleNamespace(returncode=0 if pins else 1,
            stdout=b'base:decomp/experiments/old/inputs-sha256.json\n' if pins else b'')
        with patch.object(runner.p, 'tree', side_effect=[self.old, self.new]), \
             patch.object(runner.subprocess, 'run', return_value=scan), \
             patch.object(runner, 'original_load', return_value=pins):
            return runner.verify_catalog(self.root, 'base', 'head')

    def test_exact_generation_zero_credit(self):
        self.assertEqual(self.check()['source_credit'], 0)

    def test_catalog_corruption_refused(self):
        (self.root / runner.CATALOG).write_bytes(b'corrupt')
        with self.assertRaisesRegex(ValueError, 'exact generation'):
            self.check()

    def test_changed_generator_refused(self):
        self.new[runner.GENERATOR] = 'changed'
        with self.assertRaisesRegex(ValueError, 'generator changed'):
            self.check()

    def test_changed_pinned_catalog_refused(self):
        with self.assertRaisesRegex(ValueError, 'Historical proof pins'):
            self.check({'reference/native_index_v2.json': 'old-digest'})

    def test_historical_code_still_protected(self):
        before = {name: 'same' for name in runner.MIGRATION}
        before.update({runner.LEGACY: 'old', runner.CATALOG: 'old',
                       'decomp/toolchain/c3/fixed_image.py': 'fixed'})
        after = {name: 'same' for name in runner.MIGRATION}
        after.update({runner.INDEX: 'index', runner.CATALOG: 'new',
                      'decomp/toolchain/c3/fixed_image.py': 'changed'})
        after.update(json.loads(runner.INHERITED.read_bytes())['files'])
        with self.assertRaisesRegex(ValueError, 'Historical input changed'):
            runner.compare(before, after)

    def test_inherited_auxiliary_files_exact(self):
        files = json.loads(runner.INHERITED.read_bytes())['files']
        self.assertEqual(runner.inherited_additions({}, files), files)

    def test_inherited_auxiliary_edit_refused(self):
        files = json.loads(runner.INHERITED.read_bytes())['files']
        files[next(iter(files))] = 'changed'
        with self.assertRaisesRegex(ValueError, 'auxiliary input changed'):
            runner.inherited_additions({}, files)

    def test_inherited_cannot_exempt_old_input(self):
        files = json.loads(runner.INHERITED.read_bytes())['files']
        name = next(iter(files))
        with self.assertRaisesRegex(ValueError, 'overlaps historical input'):
            runner.inherited_additions({name: 'old'}, files)


if __name__ == '__main__':
    unittest.main()
