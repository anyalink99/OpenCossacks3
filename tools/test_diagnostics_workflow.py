"""Diagnostics board races and handoffs against temporary bare Git remotes only."""
import copy
import json
import subprocess
import sys
import unittest
from pathlib import Path

import test_recovery_coordination as fixture
from diagnostics_workflow import Workflow, KEY, PREFIX, PLAN, GUIDE
from recovery_coordination import Refusal

CLI = Path(__file__).with_name('diagnostics_workflow.py')


class DiagnosticsWorkflow(unittest.TestCase):
    def setUp(self):
        fixture.Coordination.setUp(self)
        for name in (PLAN, GUIDE):
            path = self.a / name
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_text('Fixture plan and guide\n')
        fixture.git(self.a, 'add', 'docs')
        fixture.git(self.a, 'commit', '-m', 'fixture docs')
        fixture.git(self.a, 'push', 'origin', 'main')
        fixture.git(self.b, 'pull', '--ff-only')
        self.wa, self.wb = Workflow(self.ra), Workflow(self.rb)
        self.wa.init('integrator')

    def tearDown(self):
        fixture.Coordination.tearDown(self)

    def refusal(self, code, function, *args, **kwargs):
        with self.assertRaises(Refusal) as failure:
            function(*args, **kwargs)
        self.assertEqual(code, failure.exception.code)

    def report(self, repo, name='result.md'):
        (repo.root / name).write_text('Checked fixture result; runtime pending\n')
        fixture.git(repo.root, 'add', name)
        fixture.git(repo.root, 'commit', '-m', 'fixture result ' + name)
        return repo.rev()

    def accept_g0(self):
        self.wa.take('G0', 'integrator')
        self.report(self.ra, 'contract.md')
        self.wa.update('G0', 'submit', 'contract ready', 'contract.md')
        self.wa.update('G0', 'accept', 'contract reviewed')

    def processes(self, tasks):
        children = [subprocess.Popen([sys.executable, str(CLI), '--repo', str(repo),
                                     'take', task, '--actor', repo.name],
                                    stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True)
                    for repo, task in tasks]
        return [(child.returncode, out, err) for child in children
                for out, err in [child.communicate(timeout=60)]]

    def test_same_task_race_has_one_owner(self):
        results = self.processes([(self.a, 'A0'), (self.b, 'A0')])
        self.assertEqual([0, 2], sorted(row[0] for row in results), results)
        self.assertIn('task_busy', ''.join(row[2] for row in results))
        task = self.wa.status()['tasks']['A0']
        self.assertEqual('active', task['status'])

    def test_disjoint_race_preserves_both_and_existing_claims(self):
        other = self.ra.claim('unrelated', 'camera work', [], ['unrelated-camera'])
        results = self.processes([(self.a, 'A0'), (self.b, 'B0')])
        self.assertEqual([0, 0], [row[0] for row in results], results)
        state, board, _ = self.wa.snapshot()
        self.assertEqual(other, next(r for r in state['claims'] if r['id'] == other['id']))
        self.assertEqual(['active', 'active'], [board['tasks'][k]['status'] for k in ['A0', 'B0']])

    def test_standard_claim_conflicts_with_workflow_resource(self):
        self.rb.claim('other', 'source investigation', [], [PREFIX + 'source'])
        self.refusal('claim_conflict', self.wa.take, 'A0', 'a')
        self.wa.take('B0', 'a')
        self.refusal('claim_conflict', self.rb.claim, 'other', 'code', [], [PREFIX + 'code'])

    def test_dependencies_require_acceptance_and_local_commit(self):
        self.refusal('dependencies_pending', self.wb.take, 'A', 'b')
        self.accept_g0()
        self.refusal('dependency_not_integrated', self.wb.take, 'C', 'b')
        fixture.git(self.b, 'fetch', str(self.a), 'main')
        fixture.git(self.b, 'merge', '--ff-only', 'FETCH_HEAD')
        self.assertEqual('C', self.wb.take('C', 'b')['task'])

    def test_coordinator_role_and_ownership(self):
        self.refusal('not_owner', self.wb.take, 'G0', 'pretend-integrator')
        self.wb.take('A0', 'b')
        self.refusal('not_owner', self.wa.update, 'A0', 'block', 'not my task')
        self.report(self.rb)
        self.wb.update('A0', 'submit', 'ready', 'result.md')
        self.refusal('not_owner', self.wb.update, 'A0', 'accept', 'self review')

    def test_handoff_requires_merge_then_releases_only_task(self):
        claimed = self.wb.take('A0', 'b')['claim']
        native = self.rb.claim('b', 'separate source interval', self.rb.targets(['00401000']))
        sha = self.report(self.rb)
        self.wb.update('A0', 'submit', 'static research complete', 'result.md')
        self.refusal('not_integrated', self.wa.update, 'A0', 'accept', 'not fetched')
        fixture.git(self.a, 'fetch', str(self.b), 'main')
        fixture.git(self.a, 'merge', '--ff-only', 'FETCH_HEAD')
        self.wa.update('A0', 'accept', 'reviewed result and report')
        state, board, _ = self.wa.snapshot()
        self.assertEqual(sha, board['tasks']['A0']['submission']['commit'])
        self.assertEqual('accepted', board['tasks']['A0']['status'])
        rows = {r['id']: r for r in state['claims']}
        self.assertEqual('released', rows[claimed['id']]['status'])
        self.assertEqual('active', rows[native['id']]['status'])
        self.assertEqual('active', rows[board['coordinator_claim']]['status'])

    def test_block_return_and_release_are_audited(self):
        self.wb.take('A0', 'b')
        self.wb.update('A0', 'block', 'need loader evidence')
        self.refusal('task_busy', self.wa.take, 'A0', 'a')
        self.refusal('wrong_status', self.wb.run, 'A0', [sys.executable, '-c', 'pass'])
        self.wb.update('A0', 'resume', 'new evidence found')
        self.report(self.rb)
        self.wb.update('A0', 'submit', 'ready', 'result.md')
        self.wa.update('A0', 'return', 'add include ordering evidence')
        self.assertEqual('active', self.wb.status()['tasks']['A0']['status'])
        self.wb.update('A0', 'release', 'handoff scope abandoned')
        task = self.wa.status()['tasks']['A0']
        self.assertIsNone(task['claim'])
        self.assertEqual(['take', 'block', 'resume', 'submit', 'return', 'release'],
                         [e['action'] for e in task['history']])
        self.wa.take('A0', 'a')

    def test_submit_rejects_dirty_missing_and_outside_report(self):
        self.wb.take('A0', 'b')
        (self.b / 'dirty.txt').write_text('keep me')
        self.refusal('dirty_worktree', self.wb.update, 'A0', 'submit', 'ready', 'result.md')
        fixture.git(self.b, 'add', 'dirty.txt')
        fixture.git(self.b, 'commit', '-m', 'fixture dirty file')
        self.refusal('report_path', self.wb.update, 'A0', 'submit', 'ready', '../outside.md')
        self.refusal('report_missing', self.wb.update, 'A0', 'submit', 'ready', 'missing.md')
        self.refusal('report_missing', self.wb.update, 'A0', 'submit', 'ready', 'docs')

    def test_standard_mutation_preserves_board_and_no_takeover(self):
        before = copy.deepcopy(self.wa.status()['tasks'])
        claim = self.rb.claim('other', 'unrelated', [], ['elsewhere'])
        self.rb.change(claim['id'], 'released', 'done')
        self.assertEqual(before, self.wa.status()['tasks'])
        self.refusal('already_initialized', self.wb.init, 'other')

    def test_run_retains_existing_upstream_guard(self):
        self.wb.take('A0', 'b')
        self.report(self.ra, 'new-main.md')
        fixture.git(self.a, 'push', 'origin', 'main')
        self.refusal('stale_base', self.wb.run, 'A0',
                     [sys.executable, '-c', "open('should-not-run', 'w').write('bad')"])
        self.assertFalse((self.b / 'should-not-run').exists())

    def test_definition_mismatch_fails_closed(self):
        def change(state, base, accepted):
            state[KEY]['definition_sha256'] = 'future-version'
            return {'fixture': True}
        self.ra.mutate(change, 'fixture incompatible board')
        self.refusal('workflow_version', self.wb.take, 'A0', 'b')

    def test_coordinator_migration_needs_offer_and_exact_checkpoint(self):
        self.refusal('handoff_not_open', self.wb.adopt, 'new-coordinator')
        self.accept_g0()
        accepted = copy.deepcopy(self.wa.status()['tasks']['G0'])
        task = self.wa.take('B0', 'integrator')['claim']
        unrelated = self.ra.claim('integrator', 'separate native work', self.ra.targets(['00401000']))
        offer = self.wa.handoff(['B0'], 'Move diagnostic work to another computer')
        self.refusal('handoff_not_integrated', self.wb.adopt, 'new-coordinator')
        fixture.git(self.b, 'fetch', str(self.a), 'main')
        fixture.git(self.b, 'merge', '--ff-only', 'FETCH_HEAD')
        adopted = self.wb.adopt('new-coordinator')
        self.assertNotEqual(offer['from_claim'], adopted['coordinator_claim'])
        self.refusal('handoff_not_open', self.wa.adopt, 'old-coordinator')
        self.refusal('not_owner', self.wa.handoff, [], 'old token must not work')
        self.wb.take('B0', 'new-coordinator')
        state, board, _ = self.wb.snapshot()
        self.assertEqual(accepted['submission'], board['tasks']['G0']['submission'])
        claims = {r['id']: r for r in state['claims']}
        self.assertEqual('released', claims[task['id']]['status'])
        self.assertEqual('active', claims[unrelated['id']]['status'])
        self.assertFalse(self.rb.token_path(offer['from_claim']).exists())

    def test_handoff_cannot_release_foreign_task_and_is_atomic(self):
        mine = self.wa.take('B0', 'integrator')['claim']
        self.wb.take('A0', 'worker')
        self.refusal('not_owner', self.wb.handoff, [], 'pretend coordinator')
        self.refusal('not_owner', self.wa.handoff, ['B0', 'A0'], 'cannot transfer worker token')
        state, board, _ = self.wa.snapshot()
        self.assertEqual('active', board['tasks']['B0']['status'])
        self.assertEqual('active', next(r for r in state['claims'] if r['id'] == mine['id'])['status'])
        self.assertNotIn('coordinator_handoff', board)

    def test_adopt_race_has_one_coordinator(self):
        self.wa.handoff([], 'race fixture')
        processes = [subprocess.Popen([sys.executable, str(CLI), '--repo', str(repo),
                                       'adopt', '--actor', repo.name],
                                      stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True)
                     for repo in (self.a, self.b)]
        results = [(p.returncode, out, err) for p in processes
                   for out, err in [p.communicate(timeout=60)]]
        self.assertEqual([0, 2], sorted(r[0] for r in results), results)
        self.assertIn('handoff_not_open', ''.join(r[2] for r in results))


if __name__ == '__main__':
    unittest.main()
