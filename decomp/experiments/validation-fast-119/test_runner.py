"""Small refusal tests; no historical verifier or compiler execution."""
import copy
import json
from pathlib import Path
import tempfile
import unittest
from unittest.mock import Mock

import runner as r


class Contracts(unittest.TestCase):
    def fixture(self):
        project = {'kind': 'fixed', 'pascal_layers': [{'source': 'old'}]}
        ledger = dict(binary_sha256='binary', index_sha256='index', denominator=100,
                      functions=[dict(va=10, ranges=[[10, 20]])],
                      experiments=['old/proof.json'], experiment_verifiers={'old/proof.json': 'old/verify.py'})
        return project, ledger

    def test_historical_mutation_removal_and_document_allowlist(self):
        old = {'decomp/experiments/old/proof.json': 'one', 'README.md': 'two'}
        r.compare(old, dict(old, **{'README.md': 'new'}))
        for current in ({'README.md': 'two'}, dict(old, **{'decomp/experiments/old/proof.json': 'changed'}),
                        dict(old, **{'decomp/experiments/old/shadow.py': 'new'})):
            with self.assertRaises(ValueError):
                r.compare(old, current)

    def test_append_only_project_and_ledger(self):
        project, ledger = self.fixture()
        changed = copy.deepcopy(ledger)
        changed['functions'].append(dict(va=20, ranges=[[20, 30]]))
        r.p.metadata(project, dict(project, pascal_layers=project['pascal_layers'] + [{'source': 'new'}]), ledger, changed)
        r.intervals(changed)
        for key in ('functions', 'experiments'):
            broken = copy.deepcopy(ledger)
            broken[key] = []
            with self.assertRaises(ValueError):
                r.p.metadata(project, project, ledger, broken)
        with self.assertRaises(ValueError):
            r.p.metadata(project, dict(project, pascal_layers=[]), ledger, ledger)
        changed['functions'][1]['ranges'] = [[19, 30]]
        with self.assertRaises(ValueError):
            r.intervals(changed)

    def test_verifier_reassignment_and_historical_script_reuse(self):
        project, ledger = self.fixture()
        for assignments in ({'old/proof.json': 'new/verify.py'},
                            {'old/proof.json': 'old/verify.py', 'new/proof.json': 'old/verify.py'}):
            changed = dict(ledger, experiment_verifiers=assignments)
            with self.assertRaises(ValueError):
                r.p.metadata(project, project, ledger, changed)

    def test_modified_proof_pins(self):
        with tempfile.TemporaryDirectory() as folder:
            root = Path(folder)
            script = 'decomp/experiments/new/verify.py'
            path = root / script
            path.parent.mkdir(parents=True)
            path.write_bytes(b'original')
            manifest = path.parent / 'inputs-sha256.json'
            manifest.write_bytes(r.enc({script.removeprefix('decomp/'): r.sha(path.read_bytes())}))
            tracked = {script: '', manifest.relative_to(root).as_posix(): ''}
            r.pins(root, script, tracked)
            path.write_bytes(b'modified')
            with self.assertRaises(ValueError):
                r.pins(root, script, tracked)

    def test_failed_new_verifier_never_writes_success(self):
        with tempfile.TemporaryDirectory() as folder:
            target = Path(folder) / 'execution.json'
            baseline = Mock()

            def action():
                r.run_new(['new/verify.py'], Mock(side_effect=ValueError('proof failed')), 1)
                baseline()
                return dict(passed=True, complete=True)

            with self.assertRaisesRegex(ValueError, 'proof failed'):
                r.finish(target, action)
            self.assertFalse(target.exists())
            baseline.assert_not_called()

    def test_worker_limit_and_nonce_reuse(self):
        with self.assertRaises(ValueError):
            r.run_new([], Mock(), 5)
        with tempfile.TemporaryDirectory() as folder:
            target = Path(folder) / 'execution.json'
            r.finish(target, lambda: dict(passed=True, complete=True))
            with self.assertRaises(ValueError):
                r.finish(target, Mock())

    def test_failed_guard_cannot_copy_publication_receipt(self):
        with tempfile.TemporaryDirectory() as folder:
            original, storage = Path(folder) / 'checkout', Path(folder) / 'validation'
            original.mkdir()
            storage.mkdir()
            repo = Mock()
            repo.local = original
            repo.current.return_value = ({}, 'captured-remote', {})
            repo.rev.return_value = 'captured-head'
            repo.token_path.side_effect = lambda claim: repo.local / (claim + '.owner.json')
            (original / 'claim.owner.json').write_bytes(b'local capability')
            repo.validate.side_effect = ValueError('new verifier failed')
            with self.assertRaisesRegex(ValueError, 'new verifier failed'):
                r.guarded(repo, 'claim', storage, Path(folder) / 'cache', 1)
            self.assertEqual(repo.local, original)
            self.assertFalse((original / 'claim.validation.json').exists())


if __name__ == '__main__':
    unittest.main()
