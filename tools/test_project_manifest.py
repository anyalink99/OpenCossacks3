"""Storage regressions: no proof loss, stale edits, corruption or unsafe refs."""
import copy
import json
from pathlib import Path
import subprocess
import tempfile
import unittest
from unittest.mock import patch

import project_manifest as m


def fixture():
    layer = {'source_directory': 'pascal-a', 'libraries': [{'path': 'a.dcu', 'sha256': '1' * 64}],
             'compiler_support': [], 'functions': [{'va': 123, 'size': 4,
             'link_proof': {'instruction_sizes': [1, 3], 'patches': [], 'value': True}}]}
    return {'schema': 1, 'chunks': [], 'pascal': copy.deepcopy(layer),
            'pascal_layers': [copy.deepcopy(layer), copy.deepcopy(layer)]}


class Storage(unittest.TestCase):
    def setUp(self):
        self.temp = tempfile.TemporaryDirectory()
        self.root = Path(self.temp.name)
        self.value = fixture()
        (self.root / m.LEGACY).write_bytes(m.encode(self.value))

    def tearDown(self):
        self.temp.cleanup()

    def test_lossless_shared_lists_remain_independent(self):
        m.pack(self.root)
        result = m.load(self.root)
        self.assertEqual(m.canonical(result), m.canonical(self.value))
        self.assertEqual(len(list((self.root / m.DIRECTORY / 'shared').glob('libraries-*'))), 1)
        result['pascal_layers'][0]['libraries'][0]['path'] = 'changed'
        self.assertEqual(result['pascal_layers'][1]['libraries'][0]['path'], 'a.dcu')

    def test_fresh_checkout_and_deterministic_pack(self):
        m.pack(self.root)
        before = {p.relative_to(self.root): p.read_bytes() for p in (self.root / m.DIRECTORY).rglob('*.json')}
        (self.root / m.LEGACY).unlink()
        m.ensure(self.root)
        self.assertEqual(json.loads((self.root / m.LEGACY).read_bytes()), self.value)
        m.pack(self.root)
        self.assertEqual(before, {p.relative_to(self.root): p.read_bytes() for p in (self.root / m.DIRECTORY).rglob('*.json')})
        self.assertTrue(m.check(self.root)['passed'])

    def test_local_edits_are_not_lost(self):
        m.pack(self.root)
        edited = copy.deepcopy(self.value)
        edited['pascal_layers'][0]['functions'][0]['size'] = 7
        data = m.encode(edited)
        (self.root / m.LEGACY).write_bytes(data)
        with self.assertRaisesRegex(ValueError, 'local edits'):
            m.ensure(self.root)
        self.assertEqual((self.root / m.LEGACY).read_bytes(), data)
        with self.assertRaisesRegex(ValueError, 'differs'):
            m.check(self.root)
        m.pack(self.root)
        self.assertEqual(m.load(self.root), edited)

    def test_upstream_refresh_of_unedited_generated_file(self):
        m.pack(self.root)
        original = (self.root / m.LEGACY).read_bytes()
        self.value['pascal_layers'].append(copy.deepcopy(self.value['pascal']))
        (self.root / m.LEGACY).write_bytes(m.encode(self.value))
        m.pack(self.root)
        # Simulate Git switching bundle files while the previous generated file remains.
        (self.root / m.LEGACY).write_bytes(original)
        (self.root / '.local/project-manifest-generated.json').write_bytes(m.encode({'sha256': m.sha(original)}))
        m.ensure(self.root)
        self.assertEqual(m.parse((self.root / m.LEGACY).read_bytes()), self.value)

    def test_corruption_and_traversal_fail_closed(self):
        m.pack(self.root)
        index = m.parse((self.root / m.INDEX).read_bytes())
        target = self.root / index['base']['path']
        target.write_bytes(target.read_bytes() + b' ')
        with self.assertRaisesRegex(ValueError, 'hash mismatch'):
            m.load(self.root)
        index['base']['path'] = '../outside.json'
        (self.root / m.INDEX).write_bytes(m.encode(index))
        with self.assertRaisesRegex(ValueError, 'Unsafe'):
            m.load(self.root)

    def test_semantic_digest_and_unreferenced_part(self):
        m.pack(self.root)
        index = m.parse((self.root / m.INDEX).read_bytes())
        index['expanded_sha256'] = '0' * 64
        (self.root / m.INDEX).write_bytes(m.encode(index))
        with self.assertRaisesRegex(ValueError, 'digest mismatch'):
            m.load(self.root)
        index['expanded_sha256'] = m.sha(m.canonical(self.value))
        (self.root / m.INDEX).write_bytes(m.encode(index))
        (self.root / m.DIRECTORY / 'extra.json').write_bytes(b'{}')
        with self.assertRaisesRegex(ValueError, 'Unreferenced'):
            m.check(self.root)

    def test_budget_duplicate_keys_and_nan(self):
        with self.assertRaisesRegex(ValueError, 'Duplicate'):
            m.parse('{"x": 1, "x": 2}')
        with self.assertRaisesRegex(ValueError, 'Non-finite'):
            m.parse('{"x": NaN}')
        self.value['pascal']['extra'] = 'x' * m.LIMIT
        (self.root / m.LEGACY).write_bytes(m.encode(self.value))
        with self.assertRaisesRegex(ValueError, '10 MiB'):
            m.pack(self.root)
        self.assertFalse((self.root / m.INDEX).exists())

    def test_git_reads_selected_revision_not_working_tree(self):
        root = self.root / 'repo'
        project = root / 'decomp/recovered'
        project.mkdir(parents=True)
        (project / m.LEGACY).write_bytes(m.encode(self.value))
        def git(*args):
            return subprocess.run(['git', *args], cwd=root, check=True, capture_output=True).stdout
        git('init', '-q')
        git('add', '.')
        git('-c', 'user.name=Test', '-c', 'user.email=test@example.invalid', 'commit', '-qm', 'legacy')
        prior = git('rev-parse', 'HEAD').decode().strip()
        m.pack(project)
        git('rm', '--cached', 'decomp/recovered/project.json')
        git('add', 'decomp/recovered/project-manifest', 'decomp/recovered/project-manifest.json')
        git('-c', 'user.name=Test', '-c', 'user.email=test@example.invalid', 'commit', '-qm', 'bundle')
        (project / m.LEGACY).write_bytes(b'{}')
        self.assertEqual(m.load_git(root, prior), self.value)
        self.assertEqual(m.load_git(root, 'HEAD'), self.value)

    def test_validate_routes_bundle_to_guarded_checkpoint(self):
        import recovery
        project = self.root / 'decomp/recovered'
        project.mkdir(parents=True)
        (project / m.INDEX).write_bytes(b'{}')
        with patch('recovery.Repository'), patch('recovery.subprocess.run') as run:
            run.return_value.returncode = 0
            self.assertEqual(recovery.main(['--repo', str(self.root), 'validate', '--claim', 'owned']), 0)
            command = run.call_args.args[0]
            self.assertEqual(command[1], str(self.root / 'tools/recovery_fast_validate.py'))
            self.assertEqual(command[2:4], ['--claim', 'owned'])


if __name__ == '__main__':
    unittest.main()
