"""Focused tests for optional recovery measurement; no native build or network."""
import contextlib
import copy
import io
import json
from pathlib import Path
import sys
import tempfile
import unittest
from unittest import mock

sys.path.insert(0, str(Path(__file__).resolve().parent))
import recovery_measure as m


def ledger(rows):
    return dict(binary_sha256='binary', index_sha256='index', functions=rows)


def body(va, start, end, installed=True):
    return dict(va=va, ranges=[[start, end]], indexed_ranges=[[start, end-2]],
                proof_sources=['recovered/project.json:set1'] if installed else ['experiment/proof.json'])


def comparison_report():
    return dict(schema=2, name='batch1', started='2026-11-17T00:00:00+00:00',
        finished=True, interrupted_runs=[], variant='baseline', frozen_final_ledger=True,
        final_ledger_sha256='final', measurement_code_sha256='tool', binary_sha256='binary',
        index_sha256='index', family='family', workload='cases1', workers=1,
        execution_mode='fresh', observation='basic',
        environment=dict(machine='test-machine', compiler_profile='pinned', platform='test', python='3.10'),
        selected_installed_full_bytes_per_hour=100, batch_scope=dict(
            selected_installed_full_bytes=20, unselected_accepted_full_bytes=0),
        wall_seconds=720, unobserved_seconds=0)


class MeasurementTests(unittest.TestCase):
    def test_accepted_delta_and_installed_are_distinct(self):
        before = ledger([body(0x1000, 10, 20)])
        after = ledger([body(0x1000, 10, 20), body(0x2000, 20, 30), body(0x3000, 40, 45, False)])
        delta = m.ledger_delta(before, after)
        self.assertEqual((delta['accepted_bodies'], delta['accepted_full_bytes'],
                          delta['accepted_indexed_bytes'], delta['installed_bodies']), (2, 15, 11, 1))

    def test_changed_history_and_overlaps_refused(self):
        before = ledger([body(0x1000, 10, 20)])
        with self.assertRaisesRegex(ValueError, 'Previously accepted'):
            m.ledger_delta(before, ledger([body(0x1000, 10, 21)]))
        with self.assertRaisesRegex(ValueError, 'Overlapping'):
            m.ledger_delta(before, ledger([body(0x1000, 10, 20), body(0x2000, 19, 25)]))

    def test_report_counts_failures_gaps_and_no_unproven_credit(self):
        rows = [dict(event='start', schema=1, seq=0, utc='2026-11-17T00:00:00+00:00',
                     name='batch', variant='baseline', stage='select'),
                dict(event='candidate', seq=1, utc='2026-11-17T00:00:10+00:00',
                     va='00002000', family='f', source='known', boundary='proved', abi='known'),
                dict(event='attempt', seq=2, utc='2026-11-17T00:00:20+00:00',
                     va='00002000', outcome='match'),
                dict(event='mark', seq=3, utc='2026-11-17T00:01:00+00:00', stage='proof'),
                dict(event='run-start', seq=4, utc='2026-11-17T00:01:01+00:00',
                     id='a', kind='compile', cache='miss'),
                dict(event='run-end', seq=5, utc='2026-11-17T00:01:02+00:00',
                     id='a', seconds=1.0, exit_code=1),
                dict(event='finish', seq=6, utc='2026-11-17T00:07:00+00:00',
                     checkpoint_evidence_sha256='hash')]
        result = m.report(rows, ledger([]), ledger([]))
        self.assertEqual(result['ledger']['accepted_full_bytes'], 0)
        self.assertEqual(result['candidate_metrics']['reported_matches'], 1)
        self.assertEqual(result['candidate_metrics']['accepted_selected'], 0)
        self.assertEqual(result['operations']['compile']['failed'], 1)
        self.assertEqual(result['operations']['compile']['cache_misses'], 1)
        self.assertEqual(result['unobserved_seconds'], 358)

    def test_cli_lifecycle_uses_baseline_and_guarded_run(self):
        with tempfile.TemporaryDirectory() as folder:
            root = Path(folder)
            path = root/'measure.jsonl'
            current = root/'accepted.json'
            checkpoint = root/'checkpoint.json'
            current.write_text(json.dumps(ledger([body(0x1000, 10, 20)])))
            checkpoint.write_text('{}')
            with mock.patch.object(m, 'local_path', side_effect=lambda path: Path(path)):
                self.assertEqual(m.main(['--journal', str(path), 'start', '--name', 'trial',
                                         '--variant', 'before', '--family', 'test', '--ledger', str(current)]), 0)
                self.assertEqual(m.main(['--journal', str(path), 'mark', '--stage', 'probe']), 0)
                with mock.patch.object(m.subprocess, 'call', return_value=0) as called:
                    self.assertEqual(m.main(['--journal', str(path), 'run', '--kind', 'compile',
                                             '--claim', 'claim-id', '--', 'python', 'probe.py']), 0)
                    self.assertIn('recovery.py', called.call_args.args[0][1])
                    self.assertEqual(called.call_args.args[0][2:5], ['run', '--claim', 'claim-id'])
                self.assertEqual(m.main(['--journal', str(path), 'usage', '--metric', 'input-tokens',
                                         '--value', '12', '--evidence', str(checkpoint)]), 0)
                current.write_text(json.dumps(ledger([body(0x1000, 10, 20), body(0x2000, 20, 30)])))
                with contextlib.redirect_stdout(io.StringIO()) as output:
                    self.assertEqual(m.main(['--journal', str(path), 'report', '--ledger', str(current)]), 0)
                interim = json.loads(output.getvalue())
                self.assertEqual(interim['ledger']['accepted_bodies'], 1)
                self.assertEqual(interim['usage']['input-tokens'], 12)
                self.assertEqual(m.main(['--journal', str(path), 'finish', '--ledger', str(current),
                                         '--checkpoint', str(checkpoint)]), 0)
                with contextlib.redirect_stdout(io.StringIO()) as output:
                    m.main(['--journal', str(path), 'report', '--ledger', str(current)])
                frozen_report = json.loads(output.getvalue())
                current.write_text(json.dumps(ledger([body(0x1000, 10, 20), body(0x2000, 20, 30),
                                                     body(0x3000, 40, 60)])))
                with contextlib.redirect_stdout(io.StringIO()) as output:
                    m.main(['--journal', str(path), 'report', '--ledger', str(current)])
                self.assertEqual(json.loads(output.getvalue()), frozen_report)
                path.with_suffix('.final.json').write_text(current.read_text())
                with self.assertRaisesRegex(ValueError, 'Final ledger snapshot changed'):
                    m.main(['--journal', str(path), 'report', '--ledger', str(current)])
                with self.assertRaisesRegex(ValueError, 'finished'):
                    m.main(['--journal', str(path), 'mark', '--stage', 'proof'])

    def test_snapshot_tampering_refused(self):
        with tempfile.TemporaryDirectory() as folder:
            root = Path(folder)
            path, current = root/'measure.jsonl', root/'accepted.json'
            current.write_text(json.dumps(ledger([])))
            with mock.patch.object(m, 'local_path', side_effect=lambda path: Path(path)):
                m.main(['--journal', str(path), 'start', '--name', 'trial', '--variant', 'before', '--family', 'test',
                        '--ledger', str(current)])
                path.with_suffix('.baseline.json').write_text('{}')
                with self.assertRaisesRegex(ValueError, 'snapshot changed'):
                    m.main(['--journal', str(path), 'report', '--ledger', str(current)])

    def test_guarded_measurement_forwards_capture_spec(self):
        with tempfile.TemporaryDirectory() as folder:
            path=Path(folder)/'measure.jsonl';current=Path(folder)/'ledger.json'
            current.write_text(json.dumps(ledger([])))
            with mock.patch.object(m,'local_path',side_effect=lambda p:Path(p)):
                m.main(['--journal',str(path),'start','--name','batch','--variant','current','--family','fixture','--ledger',str(current)])
                with mock.patch.object(m.subprocess,'call',return_value=7) as called:
                    result=m.main(['--journal',str(path),'run','--kind','probe','--claim','owned',
                                  '--capture-spec','capture.json','--','python','producer.py'])
                self.assertEqual(result,7)
                self.assertEqual(called.call_args.args[0][2:7],['run','--claim','owned','--capture-spec','capture.json'])

    def test_long_guarded_command_is_observed(self):
        rows = [dict(event='start', schema=1, seq=0, utc='2026-11-17T00:00:00+00:00',
                     name='batch', variant='baseline', stage='select'),
                dict(event='run-start', seq=1, utc='2026-11-17T00:00:01+00:00',
                     id='a', kind='proof', cache='none'),
                dict(event='run-end', seq=2, utc='2026-11-17T00:20:01+00:00',
                     id='a', seconds=1200, exit_code=0),
                dict(event='finish', seq=3, utc='2026-11-17T00:20:02+00:00',
                     checkpoint_evidence_sha256='hash')]
        result = m.report(rows, ledger([]), ledger([]))
        self.assertEqual(result['unobserved_seconds'], 0)
        self.assertEqual(result['operations']['proof']['seconds'], 1200)

    def test_compare_groups_finished_reports(self):
        with tempfile.TemporaryDirectory() as folder:
            path = Path(folder)/'report.json'
            path.write_text(json.dumps(comparison_report()))
            with contextlib.redirect_stdout(io.StringIO()) as output:
                self.assertEqual(m.main(['compare', '--report', str(path)]), 0)
            self.assertEqual(json.loads(output.getvalue())['variants']['baseline']['batches'], 1)

    def test_batch_scope_excludes_other_ledger_growth_and_uninstalled_proofs(self):
        rows = [dict(event='start', stage='select', utc='2026-11-17T00:00:00+00:00',
                     name='test', variant='baseline'),
                *[dict(event='candidate', va=va, family='f', source='known', boundary='proved', abi='known')
                  for va in ['00002000', '00003000']],
                dict(event='finish', utc='2026-11-17T00:01:00+00:00')]
        after = ledger([body(0x2000, 20, 30), body(0x3000, 40, 45, False), body(0x4000, 50, 150)])
        result = m.report(rows, ledger([]), after)
        self.assertEqual(result['ledger']['accepted_full_bytes'], 115)
        self.assertEqual(result['batch_scope']['selected_accepted_full_bytes'], 15)
        self.assertEqual(result['batch_scope']['selected_installed_full_bytes'], 10)
        self.assertEqual(result['batch_scope']['unselected_accepted_full_bytes'], 100)
        self.assertEqual(result['selected_installed_full_bytes_per_hour'], 600)

    def test_compare_refuses_incompatible_and_unknown_contexts(self):
        base = comparison_report()
        for field in ['family', 'workload', 'workers', 'execution_mode', 'observation',
                      'binary_sha256', 'index_sha256']:
            changed = copy.deepcopy(base)
            changed[field] = 'different'
            with self.subTest(field=field), self.assertRaisesRegex(ValueError, 'Incompatible'):
                m.compare_reports([base, changed])
        for field in ['machine', 'compiler_profile', 'platform', 'python']:
            changed = copy.deepcopy(base)
            changed['environment'][field] = 'different'
            with self.subTest(field=field), self.assertRaisesRegex(ValueError, 'Incompatible'):
                m.compare_reports([base, changed])
        changed = copy.deepcopy(base)
        changed['workload'] = 'unspecified'
        with self.assertRaisesRegex(ValueError, 'incomplete'):
            m.compare_reports([changed])

    def test_compare_rejects_legacy_unfinished_interrupted_and_zero_time(self):
        for edit in [dict(schema=1), dict(frozen_final_ledger=False), dict(finished=False),
                     dict(interrupted_runs=['pending']), dict(wall_seconds=0)]:
            item = dict(comparison_report(), **edit)
            with self.subTest(edit=edit), self.assertRaises(ValueError):
                m.compare_reports([item])

    def test_compare_preserves_spread_and_run_identity(self):
        a = comparison_report()
        b = dict(a, name='batch2', wall_seconds=360, selected_installed_full_bytes_per_hour=200)
        result = m.compare_reports([a, b])['variants']['baseline']
        self.assertEqual(result['median_wall_seconds'], 540)
        self.assertEqual(result['median_selected_installed_full_bytes_per_hour'], 150)
        self.assertEqual(result['min_selected_installed_full_bytes_per_hour'], 100)
        self.assertEqual(result['max_selected_installed_full_bytes_per_hour'], 200)
        self.assertEqual(len(result['reports']), 2)

    def test_compare_rejects_duplicate_report_files(self):
        with tempfile.TemporaryDirectory() as folder:
            a, b = Path(folder)/'a.json', Path(folder)/'b.json'
            for p in [a, b]:
                p.write_text(json.dumps(comparison_report()))
            for paths in [(a, a), (a, b)]:
                with self.assertRaisesRegex(ValueError, 'Duplicate'):
                    m.main(['compare', '--report', str(paths[0]), '--report', str(paths[1])])


if __name__ == '__main__':
    unittest.main()
