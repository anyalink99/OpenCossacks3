"""Extend the established batch journal and reports without migrating existing events."""
from collections import Counter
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
        first_attempt_matches=first, first_attempt_match_fraction=first/len(attempted) if attempted else None,
        additional_attempts=sum(len(t)-1 for t in attempted.values()), refusal_or_deferral_reasons=dict(reasons),
        seconds_to_first_recorded_failure=(journal.parse_time(failures[0]['utc'])-
            journal.parse_time(rows[0]['utc'])).total_seconds() if failures else None)
    return data


journal.report = report
main = journal.main
