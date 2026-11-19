"""Exercise publication handoff and batched claim closure against a bare Git remote."""
from pathlib import Path
import sys
import unittest
from unittest.mock import patch

import publication
from publication import Refusal, digest, encoded, read
import test_recovery_coordination as fixture


git = fixture.git


class Publication(fixture.Coordination):
    def test_finish_many_updates_one_ref_and_is_retryable(self):
        claims = [self.claim(self.ra, va=va) for va in ('00401000', '00402000')]
        ids = [row['id'] for row in claims]
        self.push_ledger([target for row in claims for target in row['targets']])
        _, before = self.ra.fetch()
        self.assertEqual(publication.finish_many(self.ra, ids + ids, 'accepted')['claims'], ids)
        _, after = self.ra.fetch()
        self.assertEqual(self.ra.rev(after + '^'), before)
        by_id = {row['id']: row for row in self.ra.state(after)['claims']}
        self.assertEqual([by_id[identity]['status'] for identity in ids], ['completed'] * 2)
        publication.finish_many(self.ra, ids, 'retry')
        self.assertEqual([row['reason'] for row in self.ra.sync()['claims']], ['accepted'] * 2)

    def test_finish_many_refuses_partial_and_foreign_claims_atomically(self):
        full = self.claim(self.ra, va='00401000')
        partial = self.ra.claim('a', 'partial', self.ra.targets(['00402000', '00403000']))
        foreign = self.rb.claim('b', 'foreign native claim', self.rb.targets(ranges=['00404000:00404020']),
                                ownership='fixture interval')
        self.push_ledger([*full['targets'], partial['targets'][0]])
        _, before = self.ra.fetch()
        for row, code in ((partial, 'proof_missing'), (foreign, 'not_owner')):
            with self.assertRaises(Refusal) as error:
                publication.finish_many(self.ra, [full['id'], row['id']], 'accepted')
            self.assertEqual(error.exception.code, code)
            self.assertEqual(self.ra.fetch()[1], before)

    def push_ledger(self, functions):
        self.ledger['functions'] = functions
        (self.seed / 'recovery/accepted.json').write_bytes(encoded(self.ledger))
        git(self.seed, 'add', 'recovery/accepted.json')
        git(self.seed, 'commit', '-m', 'accepted ledger fixture')
        git(self.seed, 'push', 'origin', 'main')

    def archive(self):
        image = b'byte-exact fixture'
        binary = digest(image)
        self.ledger['binary_sha256'] = binary
        self.push_ledger([])
        git(self.a, 'pull', '--ff-only')
        old = self.claim(self.ra, resource='main-publication-window')['id']
        self.proposal(self.ra, 'a')
        receipt = self.ra.validate(old, [[sys.executable, '-c', 'print("fixture")']])
        work = Path(receipt['worktree'])
        nonce = 'f' * 32
        storage = self.ra.local
        receipt['commands'] = [
            {'command': [sys.executable, 'tools/recovery.py', 'setup', '--skip-venv'], 'exit_code': 0},
            {'command': [sys.executable, publication.RUNNER, 'execute', '--base', receipt['remote_base'],
                         '--head', receipt['head'], '--nonce', nonce, '--storage', str(storage),
                         '--cache', str(storage), '--workers', '4'], 'exit_code': 0},
        ]
        (self.ra.local / f'{old}.validation.json').write_bytes(encoded(receipt))
        script = 'decomp/experiments/sample/verify.py'
        logs = storage / 'process-state' / f'logs-{nonce}' / 'sample'
        log = logs / 'verifier.log'
        logs.mkdir(parents=True)
        log.write_bytes(b'passed')
        for name in ('ledger.log', 'test_fixture.log'):
            (logs.parent / name).write_bytes(b'passed')
        log_hash = digest(b'passed')
        pins = {'manifest': 'proof pins', 'sha256': 'd' * 64, 'count': 1}
        audit = {'new': [script], 'historical': [], 'proof_inputs': {script: pins},
                 'binary_sha256': binary, 'original_size': len(image), 'protected_digest': 'protected'}
        baseline = {'route': 'canonical-cache95', 'request_nonce': nonce, 'whole_file_byte_exact': True,
                    'sha256': binary, 'size': len(image)}
        execution = {'route': 'iteration126', 'passed': True, 'complete': True, 'head': receipt['head'],
                     'remote_base': receipt['remote_base'], 'nonce': nonce, 'full_EXE_sha256': binary,
                     'audit': audit, 'current_baseline': baseline,
                     'ledger': {'command': ['tools/recovery.py', 'ledger', '--check'], 'exit_code': 0,
                                'output_sha256': log_hash},
                     'historical': {'mode': 'accepted-input-preservation', 'scripts': []},
                     'tooling_tests': [{'command': ['tools/test_fixture.py'], 'exit_code': 0,
                                        'output_sha256': log_hash}], 'new_executions': [
                         {'script': script, 'exit_code': 0, 'head': receipt['head'], 'isolated_snapshot': True,
                          'proof_inputs': pins, 'log': str(log), 'output_sha256': digest(log.read_bytes())}]}
        exe = work / 'decomp/recovered/build/cossacks.exe'
        for path, data in ((exe, image), (work / '.local/baseline95/current.json', encoded(baseline)),
                           (work / '.local/fast119' / f'execution-{nonce}.json', encoded(execution))):
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_bytes(data)
        self.ra.change(old, 'released', 'local checkpoint only')
        new = self.claim(self.ra, resource='main-publication-window')['id']
        return old, new, audit, exe, log

    def test_adopt_preserves_original_and_publishes_with_new_window(self):
        old, new, audit, _, _ = self.archive()
        path = self.ra.local / f'{old}.validation.json'
        original = path.read_bytes()
        with patch.object(publication, 'committed_audit', return_value=audit):
            adopted = publication.adopt_checkpoint(self.ra, new, old)
        self.assertEqual(adopted['claim'], new)
        self.assertEqual(adopted['adopted_from']['receipt_sha256'], digest(original))
        self.assertEqual(path.read_bytes(), original)
        self.assertEqual(read(self.ra.local / f'{new}.validation.json'), adopted)
        self.assertEqual(self.ra.publish(new)['status'], 'completed')
        self.assertEqual(self.ra.sync()['remote_main'], adopted['head'])

    def test_adopt_rejects_corruption_and_changed_input_before_writing_receipt(self):
        old, new, audit, exe, log = self.archive()
        for path in (exe, log):
            original = path.read_bytes()
            path.write_bytes(b'changed')
            with self.assertRaises(Refusal) as error:
                publication.adopt_checkpoint(self.ra, new, old)
            self.assertEqual(error.exception.code, 'evidence_invalid')
            path.write_bytes(original)
        with patch.object(publication, 'committed_audit', return_value={**audit, 'protected_digest': 'changed'}):
            with self.assertRaises(Refusal) as error:
                publication.adopt_checkpoint(self.ra, new, old)
            self.assertEqual(error.exception.code, 'stale_validation')
        self.assertFalse((self.ra.local / f'{new}.validation.json').exists())
        (self.seed / 'README.md').write_text('new remote input')
        git(self.seed, 'add', 'README.md')
        git(self.seed, 'commit', '-m', 'upstream changed')
        git(self.seed, 'push', 'origin', 'main')
        with self.assertRaises(Refusal) as error:
            publication.adopt_checkpoint(self.ra, new, old)
        self.assertEqual(error.exception.code, 'stale_validation')


if __name__ == '__main__':
    unittest.main()
