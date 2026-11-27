"""Extend the established batch journal and reports without migrating existing events."""
from collections import Counter
import argparse
import hashlib
import importlib.util
from pathlib import Path

HERE = Path(__file__).resolve().parent
spec = importlib.util.spec_from_file_location('_batch_measure_v2',
    HERE.parent / 'recovery-measurement-20261117/recovery_measure.py')
journal = importlib.util.module_from_spec(spec)
spec.loader.exec_module(journal)
original_report = journal.report
journal.STAGES += ('map-bindings', 'carrier-setup', 'failure-analysis', 'acceptance-preflight')
journal.KINDS += ('dependency-plan', 'default-acceptance')


def report(rows, before, after, current_time=None):
    data = original_report(rows, before, after, current_time)
    candidates = data['candidates']
    attempted = {va: trials for va, trials in data['attempts'].items() if va in candidates}
    first = sum(trials[0]['outcome'] == 'match' for trials in attempted.values())
    reasons = Counter(t['reason'] or 'unspecified' for trials in attempted.values()
                      for t in trials if t['outcome'] != 'match')
    wall = data['wall_seconds']
    stages = {**data['stage_seconds'], 'unobserved': data['unobserved_seconds']}
    end = data['ended']
    # Attribute elapsed intervals to the union of running commands, even with
    # interrupted journals. Unmarked time includes reasoning, pauses and waits.
    active = set()
    previous = rows[0]['utc']
    command_seconds = 0
    for r in [*rows, dict(event='end', utc=end)]:
        if active:
            command_seconds += (journal.parse_time(r['utc'])-journal.parse_time(previous)).total_seconds()
        previous = r['utc']
        if r['event'] == 'run-start':
            active.add(r['id'])
        elif r['event'] == 'run-end':
            active.discard(r['id'])
    failures = [r for r in rows if (r['event']=='run-end' and r['exit_code'])
                or (r['event']=='attempt' and r['outcome']=='refused')]
    data['bottlenecks'] = dict(
        report_version=126, extension_sha256=hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
        command_wall_seconds=command_seconds, outside_command_seconds=wall-command_seconds,
        stage_wall_percent={k: 100*v/wall if wall else None for k,v in stages.items()},
        selected_with_attempt=len(attempted), selected_without_attempt=len(candidates)-len(attempted),
        first_recorded_candidate_matches=first,
        first_recorded_candidate_match_fraction=first/len(attempted) if attempted else None,
        additional_recorded_candidate_attempts=sum(len(t)-1 for t in attempted.values()),
        refusal_or_deferral_reasons=dict(reasons),
        seconds_to_first_recorded_failure=(journal.parse_time(failures[0]['utc'])-
            journal.parse_time(rows[0]['utc'])).total_seconds() if failures else None)
    probes = [r for r in rows if r['event']=='run-start' and r['kind']=='probe']
    outcomes = {r['id']:r for r in rows if r['event']=='probe-result'}
    ordered = [outcomes.get(r['id']) for r in probes]
    complete = next((i for i,r in enumerate(ordered,1) if r and r['matched']==r['selected']), None)
    data['bottlenecks']['probes'] = dict(commands=len(probes), missing_outcomes=ordered.count(None),
        outcomes=ordered, first_observed_full_match_at=complete,
        first_probe_match_fraction=(ordered[0]['matched']/ordered[0]['selected'] if ordered and ordered[0] else None))
    return data


journal.report = report


def main(argv):
    parser = argparse.ArgumentParser(add_help=False)
    parser.add_argument('--journal', type=Path)
    option, args = parser.parse_known_args(argv)
    if args[:1] != ['probe-result']:
        return journal.main(argv)
    parser = argparse.ArgumentParser(description='Record the result of a measured probe, including partial matches')
    parser.add_argument('--run-id', required=True)
    parser.add_argument('--selected', type=int, required=True)
    parser.add_argument('--matched', type=int, required=True)
    parser.add_argument('--reason')
    parser.add_argument('--evidence', type=Path, required=True)
    result = parser.parse_args(args[1:])
    if not option.journal or not 0 <= result.matched <= result.selected or result.selected == 0:
        raise ValueError('Supply the journal and valid match counts')
    path = journal.local_path(option.journal)
    with journal.exclusive(path):
        rows = journal.read_rows(path)
        run = [r for r in rows if r.get('id')==result.run_id]
        if (rows[-1]['event']=='finish' or [r['event'] for r in run]!=['run-start','run-end']
                or run[0]['kind']!='probe' or (run[1]['exit_code'] and result.matched==result.selected)
                or (result.matched < result.selected and not result.reason)):
            raise ValueError('Require a completed, unreported probe and reason for a shortfall')
        journal.append(path, rows, dict(event='probe-result', id=result.run_id,
            selected=result.selected, matched=result.matched, reason=result.reason,
            evidence_sha256=journal.sha(result.evidence.read_bytes())))
    return 0
