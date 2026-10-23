"""Bounded retries for explicit read-only Git transport failures."""
import subprocess
import unittest
from pathlib import Path
from unittest.mock import call, patch

from recovery_coordination import Repository, Refusal, READ_TRANSPORT_DELAYS

TLS = "fatal: unable to access 'https://example.invalid/repo.git/': TLS connect error: error:0A000126:SSL routines::unexpected eof while reading"


def result(code=128, stderr=TLS):
    return subprocess.CompletedProcess([], code, b'remote-output', stderr.encode())


class ReadTransportTests(unittest.TestCase):
    def execute(self, args, responses, check=True):
        with patch('recovery_coordination.subprocess.run', side_effect=responses) as run:
            with patch('recovery_coordination.time.sleep') as sleep:
                actual = Repository._execute(Path('.'), *args, check=check)
        return actual, run, sleep

    def test_transient_fetch_replays_identical_read_then_returns_success(self):
        args = ('fetch', '--no-tags', 'origin', 'refs/heads/main:refs/remotes/origin/main')
        actual, run, sleep = self.execute(args, [result(), result(0, '')])
        self.assertEqual(actual.returncode, 0)
        self.assertEqual(run.call_count, 2)
        self.assertEqual(run.call_args_list[0], run.call_args_list[1])
        self.assertEqual(run.call_args.args[0], ['git', '-c', 'http.version=HTTP/1.1', *args])
        sleep.assert_called_once_with(READ_TRANSPORT_DELAYS[0])

    def test_read_exhaustion_is_bounded_and_preserves_last_failure(self):
        actual, run, sleep = self.execute(('ls-remote', '--heads', 'origin'),
                                          [result() for _ in range(4)], check=False)
        self.assertEqual(run.call_count, 4)
        self.assertEqual(sleep.call_args_list, [call(delay) for delay in READ_TRANSPORT_DELAYS])
        self.assertEqual(actual.stderr, TLS)
        self.assertEqual(actual.stdout, 'remote-output')
        with patch('recovery_coordination.subprocess.run', side_effect=[result() for _ in range(4)]) as run:
            with patch('recovery_coordination.time.sleep'):
                with self.assertRaises(Refusal) as failure:
                    Repository._execute(Path('.'), 'fetch', 'origin')
        self.assertEqual(failure.exception.code, 'git_error')
        self.assertIn('unexpected eof', str(failure.exception))
        self.assertEqual(run.call_count, 4)

    def test_push_and_local_mutations_are_never_automatically_replayed(self):
        for command in ('push', 'commit-tree', 'worktree', 'hash-object'):
            with self.subTest(command=command):
                actual, run, sleep = self.execute((command, 'origin'), [result()], check=False)
                self.assertEqual(actual.returncode, 128)
                run.assert_called_once()
                sleep.assert_not_called()

    def test_auth_certificate_ref_and_normal_no_match_failures_are_not_retried(self):
        failures = [(128, 'fatal: Authentication failed'),
                    (128, 'fatal: SSL certificate problem: certificate has expired'),
                    (128, 'fatal: gnutls_handshake() failed: certificate verification failed'),
                    (128, 'fatal: non-fast-forward'),
                    (128, "fatal: couldn't find remote ref missing"),
                    (2, '')]
        for code, message in failures:
            with self.subTest(message=message):
                _, run, sleep = self.execute(('ls-remote', '--exit-code', 'origin'),
                                             [result(code, message)], check=False)
                run.assert_called_once()
                sleep.assert_not_called()

    def test_explicit_handshake_and_transport_timeouts_retry(self):
        for diagnostic in ('fatal: gnutls_handshake() failed: The TLS connection was non-properly terminated.',
                           'fatal: schannel: failed to receive handshake, SSL/TLS connection failed',
                           "fatal: unable to access 'https://example.invalid': Operation timed out after 30000 milliseconds"):
            with self.subTest(diagnostic=diagnostic):
                _, run, sleep = self.execute(('ls-remote', 'origin'), [result(stderr=diagnostic), result(0, '')])
                self.assertEqual(run.call_count, 2)
                sleep.assert_called_once()


if __name__ == '__main__':
    unittest.main()
