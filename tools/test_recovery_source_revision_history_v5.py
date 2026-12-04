"""Record v5 (Q-INTEG10-1 option A): exact `git revert` pairs are left out of a layer file's first-parent history."""
import hashlib
from pathlib import Path
import subprocess
import sys
import tempfile
import unittest

sys.path.insert(0, str(Path(__file__).resolve().parent))
import recovery_source_revision_history_v4 as history_v4
import recovery_source_revision_history_v5 as history

NW = getattr(subprocess, 'CREATE_NO_WINDOW', 0)


class Repo:
    def __init__(self, root):
        self.root = root
        self.git('init', '-q')
        self.git('config', 'user.email', 't@t')
        self.git('config', 'user.name', 't')
        self.git('config', 'core.autocrlf', 'false')

    def git(self, *args):
        return subprocess.run(['git', *args], cwd=self.root, check=True, capture_output=True,
                              creationflags=NW).stdout.decode().strip()

    def commit(self, subject, **files):
        for name, data in files.items():
            path = Path(self.root) / name
            if data is None:
                path.unlink()
            else:
                path.write_bytes(data)
        self.git('add', '-A')
        self.git('commit', '-q', '--allow-empty', '-m', subject)
        return self.git('rev-parse', 'HEAD')

    def revert(self, commit):
        self.git('revert', '--no-edit', commit)
        return self.git('rev-parse', 'HEAD')


class RevertPairTests(unittest.TestCase):
    def setUp(self):
        self.tmp = tempfile.TemporaryDirectory()
        self.repo = Repo(self.tmp.name)
        self.a = self.repo.commit('add', **{'f.json': b'1\n'})

    def tearDown(self):
        self.tmp.cleanup()

    def history(self):
        return history._first_parent('f.json', cwd=self.tmp.name)

    def test_pins(self):
        data = (Path(history.__file__).parent / 'recovery_source_revision_history_v4.py').read_bytes()
        self.assertEqual(hashlib.sha256(data).hexdigest(), history.V4_SHA256)
        self.assertIs(history.v3.v1._first_parent, history._first_parent)
        self.assertIs(history.v3.v1.revision.retirements, history_v4.revision.retirements)

    def test_exact_revert_pair_is_left_out(self):
        c = self.repo.commit('revision attempt', **{'f.json': b'2\n'})
        r = self.repo.revert(c)
        d = self.repo.commit('revision', **{'f.json': b'3\n'})
        self.assertEqual(self.history(), (self.a, [d, self.a]))

    def test_added_then_reverted_file_starts_at_the_real_round(self):
        self.tmp2 = tempfile.TemporaryDirectory()
        repo = Repo(self.tmp2.name)
        base = repo.commit('base', **{'g.json': b'x\n'})
        c = repo.commit('attempt', **{'f.json': b'2\n'})
        repo.revert(c)
        d = repo.commit('round', **{'f.json': b'2\n'})
        self.assertEqual(history._first_parent('f.json', cwd=self.tmp2.name), (d, [d]))
        self.tmp2.cleanup()

    def test_without_revert_history_is_v1s(self):
        c = self.repo.commit('change', **{'f.json': b'2\n'})
        self.assertEqual(self.history(), (self.a, [c, self.a]))

    def test_non_identical_restore_is_kept(self):
        c = self.repo.commit('attempt', **{'f.json': b'2\n'})
        r = self.repo.commit('Revert "attempt"', **{'f.json': b'1 \n'})
        self.assertEqual(self.history(), (self.a, [r, c, self.a]))

    def test_subject_mismatch_is_kept(self):
        c = self.repo.commit('attempt', **{'f.json': b'2\n'})
        r = self.repo.commit('undo attempt', **{'f.json': b'1\n'})
        self.assertEqual(self.history(), (self.a, [r, c, self.a]))

    def test_change_in_between_is_kept(self):
        c = self.repo.commit('attempt', **{'f.json': b'2\n'})
        m = self.repo.commit('middle', **{'f.json': b'4\n'})
        r = self.repo.commit('Revert "attempt"', **{'f.json': b'1\n'})
        self.assertEqual(self.history(), (self.a, [r, m, c, self.a]))

    def test_unrecorded_change_still_refused_by_history(self):
        c = self.repo.commit('attempt', **{'f.json': b'2\n'})
        self.repo.revert(c)
        d = self.repo.commit('other change', **{'f.json': b'5\n'})
        added, commits = self.history()
        self.assertEqual(set(commits) - {added}, {d})  # _history requires d to be a recorded revision commit


    def test_recorded_commit_in_pair_is_refused(self):
        c = self.repo.commit('attempt', **{'f.json': b'2\n'})
        r = self.repo.revert(c)
        self.history()
        history._no_recorded_pair('f.json', set())
        with self.assertRaises(ValueError):
            history._no_recorded_pair('f.json', {c})
        with self.assertRaises(ValueError):
            history._no_recorded_pair('f.json', {r})

    def test_revert_of_a_revert_is_an_ordinary_change(self):
        c = self.repo.commit('attempt', **{'f.json': b'2\n'})
        r = self.repo.revert(c)
        rr = self.repo.revert(r)
        added, commits = self.history()
        self.assertEqual(added, self.a)
        self.assertEqual(commits, [rr, self.a])


if __name__ == '__main__':
    unittest.main(verbosity=2)
