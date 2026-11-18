import contextlib
import io
import json
from pathlib import Path
import tempfile
import unittest
from unittest.mock import Mock, patch

import catalog_batch  # also selects the repository's tools directory
import project_manifest as manifest
from recovery_coordination import Refusal, Repository
from test_project_manifest import fixture


class BatchTests(unittest.TestCase):
    def test_shared_inputs_and_per_address_gaps_with_duplicate_queries(self):
        class Example:
            gaps = ['unavailable journal']
            def query(self, va):
                self.gaps.append(str(va))
                return dict(va=va, gaps=self.gaps)

        snapshot = Example()
        snapshot.add_attempts = Mock()
        snapshot.add_archives = Mock()
        output = io.StringIO()
        with patch.object(catalog_batch, 'Packet', return_value=snapshot) as load:
            with contextlib.redirect_stdout(output):
                catalog_batch.main(['0x2', '1', '0x2', '--format', 'json', '--journal', 'log'])
        load.assert_called_once()
        snapshot.add_attempts.assert_called_once_with([], ['log'])
        self.assertEqual(json.loads(output.getvalue()), [
            {'va': va, 'gaps': ['unavailable journal', str(va)]} for va in (2, 1, 2)])


class FetchTests(unittest.TestCase):
    def setUp(self):
        self.repo = object.__new__(Repository)
        self.repo.remote = 'origin'
        self.repo.main = 'main'
        self.repo.rev = Mock(side_effect=lambda ref: ref.rsplit('/', 1)[-1])

    def test_joint_fetch_uses_one_transport(self):
        self.repo.git = Mock(return_value=Mock(returncode=0))
        self.assertEqual(self.repo.fetch(), ('main', 'recovery-coordination'))
        self.repo.git.assert_called_once_with('fetch', '--atomic', '--no-tags', 'origin',
            'refs/heads/main:refs/remotes/origin/main',
            'refs/heads/recovery-coordination:refs/remotes/origin/recovery-coordination',
            check=False)

    def test_absent_server_branch_ignores_stale_tracking_ref(self):
        self.repo.git = Mock(side_effect=[Mock(returncode=128), Mock(returncode=2), Mock(returncode=0)])
        self.assertEqual(self.repo.fetch(), ('main', None))
        self.repo.rev.assert_called_once_with('refs/remotes/origin/main')

    def test_failed_fetch_or_uncertain_absence_blocks_work(self):
        for status in (0, 128):
            with self.subTest(status=status):
                self.repo.git = Mock(side_effect=[Mock(returncode=128, stderr='fetch failed'),
                                                  Mock(returncode=status, stderr='transport')])
                with self.assertRaises(Refusal):
                    self.repo.fetch()
                self.repo.rev.assert_not_called()


class ManifestTests(unittest.TestCase):
    def test_preserves_alternative_format_and_checks_authoritative_digest(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            target = root / manifest.LEGACY
            data = json.dumps(fixture(), separators=(',', ':')).encode()
            target.write_bytes(data)
            manifest.pack(root)
            manifest.ensure(root)
            self.assertEqual(target.read_bytes(), data)
            receipt = json.loads((root / '.local/project-manifest-generated.json').read_bytes())
            self.assertEqual(receipt, {'sha256': manifest.sha(data)})
            index = json.loads((root / manifest.INDEX).read_bytes())
            index['expanded_sha256'] = '0' * 64
            (root / manifest.INDEX).write_bytes(manifest.encode(index))
            with self.assertRaisesRegex(ValueError, 'digest mismatch'):
                manifest.ensure(root)


if __name__ == '__main__':
    unittest.main()
