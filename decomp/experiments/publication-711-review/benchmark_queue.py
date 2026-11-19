"""Measure queue preparation and replay recorded four-worker publication timelines."""
from collections import defaultdict
import argparse
import json
import subprocess
from pathlib import Path, PureWindowsPath
from statistics import median
from tempfile import TemporaryDirectory
from time import perf_counter
import sys

from review import (ARCHIVE, ARCHIVE_ROOT, BASE, FIFTH, FINAL, FIRST, SECOND, HERE, LEDGER,
                    PROJECT, ROOT, RUNS, git, paths, read_blobs, record)
sys.path.insert(0, str(HERE.parent / 'recovery-iteration-126'))
from proof_queue import plan, SCOPE_FILE
from project_manifest import encode, load_git


def histories(timings, scripts):
    """Per-worker observed slots run from setup to the following setup."""
    lanes = []
    for lane in range(4):
        groups = defaultdict(list)
        for s in timings['spans']:
            if PureWindowsPath(s.get('cwd', '')).name == 'w' + str(lane):
                groups[s['phase']].append(s)
        setups, proofs = [sorted(groups[name], key=lambda r: r['start_seconds'])
                          for name in ('worker_setup', 'proof_process')]
        if len(setups) != len(proofs):
            raise ValueError('Incomplete worker setup and proof pairs')
        events = {}
        for i, (setup, proof) in enumerate(zip(setups, proofs)):
            command = proof['command']
            script = command[command.index('--verify') + 1]
            if script != scripts[lane::4][i]:
                raise ValueError('Archive differs from original round-robin schedule: ' + script)
            start = setup['start_seconds']
            proof_start = proof['start_seconds']
            outcome = proof_start + proof['seconds']
            if i + 1 < len(setups):
                end = setups[i + 1]['start_seconds']
            elif proof['passed']:
                archive, = [s for s in timings['spans'] if s['phase'] == 'artifact_archive'
                            and s['script'] == script]
                end = archive['start_seconds'] + archive['seconds']
            else:
                end = outcome
            if not start <= proof_start <= outcome <= end:
                raise ValueError('Unordered recorded phases: ' + script)
            events[script] = dict(slot=end-start, proof_start=proof_start-start,
                                  outcome=outcome-start, passed=proof['passed'])
        lanes.append((setups[0]['start_seconds'], events))
    return lanes


def simulate(order, lanes):
    started, proofs, failures, ends = [], [], [], []
    for lane, (now, events) in enumerate(lanes):
        for script in order[lane::4]:
            event = events[script]
            started.append(now)
            proofs.append(now + event['proof_start'])
            if not event['passed']:
                failures.append(now + event['outcome'])
                now = failures[-1]
                break
            now += event['slot']
        ends.append(now)
    first = min(failures, default=None)
    return dict(first_failure_s=first,
                setups_started=sum(first is None or t <= first for t in started),
                verifiers_started=sum(first is None or t <= first for t in proofs),
                pool_end_s=max(ends))


def benchmark():
    base_assignments = set(record(BASE, LEDGER)['experiment_verifiers'].values())
    result = {}
    with TemporaryDirectory() as directory:
        root = Path(directory)
        project = root / PROJECT
        project.mkdir(parents=True)
        # Outside the timer: materialize the already-audited generated manifest
        # and tracked proof inputs a detached worker normally has before planning.
        (project / 'project.json').write_bytes(encode(load_git(ROOT, FIRST)))
        for head in (FIRST, SECOND, FIFTH, FINAL):
            if git('rev-parse', head + ':' + PROJECT + 'project-manifest') != git(
                    'rev-parse', FIRST + ':' + PROJECT + 'project-manifest'):
                raise ValueError('Manifest fixtures are no longer interchangeable')
            ledger = record(head, LEDGER)
            scripts = sorted(set(ledger['experiment_verifiers'].values()) - base_assignments)
            selected = set(scripts)
            reports = [p for p, s in ledger['experiment_verifiers'].items() if s in selected]
            tracked = set(paths(head, '.'))
            inputs = reports + ([SCOPE_FILE] if SCOPE_FILE in tracked else [])
            for path, data in read_blobs(head, inputs, False).items():
                dest = root / path
                dest.parent.mkdir(parents=True, exist_ok=True)
                dest.write_bytes(data)
            samples = []
            for _ in range(5):
                start = perf_counter()
                q = plan(root, scripts, 4, ledger, tracked)
                samples.append(perf_counter()-start)
            elapsed = median(samples)
            reasons = q['reasons']
            outcome = dict(plan_samples_s=samples, plan_median_s=elapsed, order=q['order'],
                           scope_carriers=sorted({r['carrier'] for rows in reasons.values()
                                                  for r in rows if r['kind']=='source search scope'}),
                           overloads={s: [r for r in rows if r['kind']=='accepted overload']
                                      for s, rows in reasons.items() if any(r['kind']=='accepted overload' for r in rows)})
            if head in (FIFTH, FINAL):
                run = RUNS[0 if head == FIFTH else 1]
                timing = record(ARCHIVE, ARCHIVE_ROOT + 'process-state/logs-' + run + '/timings.json')
                lanes = histories(timing, scripts)
                old, new = simulate(scripts, lanes), simulate(q['order'], lanes)
                if old['first_failure_s'] is not None and abs(
                        timing['seconds_to_first_failure'] - old['first_failure_s']) > 0.001:
                    raise ValueError('Baseline simulation did not reproduce first refusal')
                new['pool_end_s'] += elapsed
                extra_tests = 0.0
                if new['first_failure_s'] is not None:
                    new['first_failure_s'] += elapsed
                    failed, = [s for _, events in lanes for s, e in events.items() if not e['passed']]
                    outcome['failed_script'] = failed
                    outcome['original_position'] = scripts.index(failed) + 1
                    outcome['scheduled_position'] = q['order'].index(failed) + 1
                else:
                    samples = []
                    for _ in range(3):
                        start = perf_counter()
                        subprocess.run([sys.executable, str(HERE.parent / 'recovery-iteration-126/test_proof_queue.py')],
                                       capture_output=True, cwd=ROOT, check=True)
                        samples.append(perf_counter() - start)
                    extra_tests = median(samples)
                    outcome['queue_test_samples_s'] = samples
                # Hold unobserved final cleanup and all non-pool work fixed.
                outcome.update(original=old, scheduled=new, recorded_wall_s=timing['wall_seconds'],
                               projected_wall_s=timing['wall_seconds'] + new['pool_end_s'] - old['pool_end_s'] + extra_tests)
            result[head] = outcome
    return result


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--output', type=Path)
    args = parser.parse_args()
    text = json.dumps(benchmark(), indent=2) + '\n'
    if args.output:
        args.output.write_text(text, encoding='utf-8')
    else:
        print(text)
