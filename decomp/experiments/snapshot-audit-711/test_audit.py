"""Negative controls for real worker scans sharing one process-local content table."""
from concurrent.futures import ThreadPoolExecutor
import os
from pathlib import Path
import shutil
import stat
import subprocess
import sys
from tempfile import TemporaryDirectory
from threading import Barrier, Lock
from types import SimpleNamespace
import unittest
from unittest.mock import patch

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent/'recovery-iteration-126'))
from runner import process
from timing import Timings
from common import snapshot_file


class AuditTests(unittest.TestCase):
    def setUp(self):
        temp = TemporaryDirectory()
        self.addCleanup(temp.cleanup)
        self.parent = Path(temp.name).resolve()
        (self.parent/'src').mkdir()
        for name, value in [('unit.pas', b'original'), ('other.pas', b'changed!')]:
            (self.parent/'src'/name).write_bytes(value)
        project = self.parent/'decomp/recovered'
        project.mkdir(parents=True)
        self.generated = Path('decomp/recovered/project.json')
        manifest = process.legacy.manifest
        (self.parent/self.generated).write_bytes(manifest.encode(dict(schema=1, pascal={}, pascal_layers=[])))
        manifest.pack(project)
        def git(*args):
            return subprocess.check_output(['git', *args], cwd=self.parent)
        git('init', '-q')
        git('-c', 'core.autocrlf=false', 'add', 'src', 'decomp/recovered/'+manifest.INDEX,
            'decomp/recovered/'+manifest.DIRECTORY)
        git('-c', 'user.name=fixture', '-c', 'user.email=fixture@example.invalid', 'commit', '-qm', 'fixture')
        self.head = git('rev-parse', 'HEAD').decode().strip()
        self.tracked = process.p.tree(self.head, self.parent)
        self.roots = [self.parent/'.local'/str(i) for i in range(4)]
        for root in self.roots:
            for folder in ('src','decomp'):
                shutil.copytree(self.parent/folder, root/folder)
        self.pool = process.Workers.__new__(process.Workers)
        self.pool.snapshot_lock = Lock()
        self.pool.timings = Timings()
        self.pool.verified_manifests = {}
        self.pool.verified_blob_ids = {}
        self.baseline = self.scan(self.parent)

    def scan(self, root):
        return self.pool.snapshot(root, self.head, self.tracked, 'control')

    def test_worker_modification_with_size_and_timestamp_preserved(self):
        ready = Barrier(4, timeout=30)
        target = self.roots[2]/'src/unit.pas'

        def lane(root):
            self.assertEqual(self.scan(root), self.baseline)
            ready.wait()
            if root == self.roots[2]:
                times = target.stat()
                # These bytes are already authenticated under a different Git blob ID.
                target.write_bytes(b'changed!')
                os.utime(target, ns=(times.st_atime_ns, times.st_mtime_ns))
                self.assertEqual(target.stat().st_mtime_ns, times.st_mtime_ns)
                self.assertEqual(target.stat().st_size, times.st_size)
            return self.scan(root)

        with ThreadPoolExecutor(4) as executor:
            results = [executor.submit(lane, root) for root in self.roots]
            for i, result in enumerate(results):
                if i == 2:
                    with self.assertRaisesRegex(ValueError,'differs from committed snapshot: src/unit.pas'):
                        result.result()
                else:
                    self.assertEqual(result.result(),self.baseline)
        target.write_bytes(b'original')
        self.assertEqual(self.scan(self.roots[2]),self.baseline)

    def test_changed_generated_manifest(self):
        target = self.roots[0]/self.generated
        old = target.read_bytes()
        changed = old.replace(b'"schema": 1', b'"schema": 2')
        self.assertNotEqual(old,changed)
        target.write_bytes(changed)
        with self.assertRaisesRegex(ValueError,'Generated worker manifest differs'):
            self.scan(self.roots[0])
        self.assertEqual(self.scan(self.roots[1]),self.baseline)
        target.write_bytes(old)
        self.assertEqual(self.scan(self.roots[0]),self.baseline)

    def test_warm_scan_rechecks_links_on_leaf_and_parent(self):
        original = Path.lstat
        for name, mode, attributes in [('src',stat.S_IFDIR,0x400), ('src/unit.pas',stat.S_IFLNK,0)]:
            suspect = self.roots[0]/name
            def report(path):
                if path == suspect:
                    return SimpleNamespace(st_mode=mode,st_file_attributes=attributes)
                return original(path)
            with patch.object(Path,'lstat', report), self.assertRaisesRegex(ValueError,'Linked input'):
                self.scan(self.roots[0])

    def test_unsafe_paths_still_rejected(self):
        for name in ('../outside', str(self.parent.resolve()), ''):
            with self.assertRaisesRegex(ValueError,'Unsafe input path'):
                snapshot_file(self.parent,name,set())


if __name__ == '__main__':
    unittest.main()
