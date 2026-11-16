"""Small proof-boundary fixtures for the early integration gate."""
import copy
import json
import subprocess
import tempfile
import unittest
from pathlib import Path
from types import SimpleNamespace

from recovery_coordination import Refusal, Repository
from recovery_preflight import inspect_project
from recovery_window import compose, plan


class FakeRepository:
    def __init__(self, project):
        self.project = project

    def json_at(self, _base, _path):
        return self.project


class Preflight(unittest.TestCase):
    def setUp(self):
        self.old = {'pascal': {'functions': []}, 'pascal_layers': [
            {'module': 'stock', 'origin': 'stock_dcu',
             'functions': [{'va': 0x401000, 'size': 32}]}]}
        self.repo = FakeRepository(self.old)

    def layer(self, va=0x402000, compiled_va=0x420000):
        return {'module': 'new', 'origin': 'recovered_pascal',
                'functions': [{'va': va, 'size': 24, 'unit': 'Sample', 'name': 'Run',
                               'link_proof': {'compiled_va': compiled_va}}]}

    def test_disjoint_pascal_layer_passes(self):
        current = copy.deepcopy(self.old)
        current['pascal_layers'].append(self.layer())
        additions, intervals = inspect_project(self.repo, 'base', current)
        self.assertEqual(len(additions), 1)
        self.assertEqual(intervals[0][0], (0x402000, 0x402018))

    def test_stock_dcu_overlap_fails_before_build(self):
        current = copy.deepcopy(self.old)
        current['pascal_layers'].append(self.layer(0x401010))
        with self.assertRaises(Refusal) as failure:
            inspect_project(self.repo, 'base', current)
        self.assertEqual(failure.exception.code, 'installed_overlap')

    def test_manifest_prefix_and_map_binding_fail_early(self):
        current = copy.deepcopy(self.old)
        current['pascal_layers'][0]['module'] = 'rewritten'
        with self.assertRaises(Refusal) as failure:
            inspect_project(self.repo, 'base', current)
        self.assertEqual(failure.exception.code, 'manifest_prefix_changed')
        current = copy.deepcopy(self.old)
        layer = self.layer()
        del layer['functions'][0]['link_proof']
        current['pascal_layers'].append(layer)
        with self.assertRaises(Refusal) as failure:
            inspect_project(self.repo, 'base', current)
        self.assertEqual(failure.exception.code, 'map_binding_missing')

    def test_window_rejects_cross_branch_interval_overlap(self):
        class Branches:
            def __init__(self, second):
                self.ledgers = {'base': {'functions': []},
                                'one': {'functions': [{'va': 0x402000, 'ranges': [[0x402000, 0x402020]]}]},
                                'two': {'functions': [{'va': second, 'ranges': [[second, second + 16]]}]}}

            def json_at(self, ref, _path):
                return self.ledgers[ref]

            def git(self, *_args, **_kwargs):
                return SimpleNamespace(returncode=0)

            def rev(self, ref):
                return ref

        self.assertEqual(plan(Branches(0x403000), 'base', ['one', 'two'])['new_intervals'], 2)
        with self.assertRaises(Refusal) as failure:
            plan(Branches(0x402010), 'base', ['one', 'two'])
        self.assertEqual(failure.exception.code, 'window_overlap')

    def test_window_composes_disjoint_local_branches(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)

            def git(*args):
                result = subprocess.run(['git', *args], cwd=root, capture_output=True, text=True)
                if result.returncode:
                    raise AssertionError(result.stderr)
                return result.stdout.strip()

            git('init', '-b', 'main')
            git('config', 'user.name', 'Fixture')
            git('config', 'user.email', 'fixture@example.invalid')
            (root / '.gitignore').write_text('.local/\n')
            (root / 'decomp/recovered').mkdir(parents=True)
            (root / 'decomp/recovered/project.json').write_text(json.dumps({
                'pascal': {'functions': []}, 'pascal_layers': []}))
            (root / 'recovery').mkdir()
            (root / 'recovery/accepted.json').write_text(json.dumps({
                'binary_sha256': '1' * 64, 'index_sha256': '2' * 64,
                'denominator': 100, 'functions': [], 'experiments': [],
                'experiment_verifiers': {}}))
            git('add', '.')
            git('commit', '-m', 'base')
            for branch in ('one', 'two'):
                git('switch', '-c', branch, 'main')
                (root / (branch + '.txt')).write_text(branch)
                git('add', '.')
                git('commit', '-m', branch)
            git('switch', 'main')
            repo = Repository(root)
            result = compose(repo, 'main', ['one', 'two'])
            self.assertEqual(result['preflight']['new_layers'], 0)
            self.assertTrue((Path(result['worktree']) / 'one.txt').exists())
            self.assertTrue((Path(result['worktree']) / 'two.txt').exists())
            repo.git('worktree', 'remove', '--force', result['worktree'])


if __name__ == '__main__':
    unittest.main()
