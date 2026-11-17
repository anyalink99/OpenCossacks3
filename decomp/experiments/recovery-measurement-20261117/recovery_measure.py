#!/usr/bin/env python3
"""Local, optional recovery throughput journal. Never grants source credit."""
import argparse
import contextlib
import datetime as dt
import hashlib
import json
import os
from pathlib import Path
import platform
import statistics
import subprocess
import sys
import time

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / 'tools'))
from recovery_task import local_path

STAGES = ('select', 'ownership', 'abi', 'source', 'probe', 'proof',
          'integrate', 'checkpoint', 'review', 'coordination', 'pause')
KINDS = ('probe', 'compile', 'map', 'cfg', 'abi', 'relocation', 'replay',
         'proof', 'integration', 'checkpoint', 'ledger', 'other')
OUTCOMES = ('match', 'refused', 'deferred')
GAP_SECONDS = 300


def now():
    return dt.datetime.now(dt.timezone.utc).isoformat()


def sha(raw):
    return hashlib.sha256(raw).hexdigest()


def parse_time(value):
    result = dt.datetime.fromisoformat(value)
    if result.utcoffset() is None:
        raise ValueError('Timestamp needs timezone')
    return result


def load_ledger(path):
    raw = Path(path).read_bytes()
    data = json.loads(raw)
    if not isinstance(data.get('functions'), list) or not data.get('binary_sha256'):
        raise ValueError('Invalid accepted ledger')
    return data, sha(raw)


def capture_ledger(source, destination):
    """Validate and save the same bytes; never hash a different read."""
    raw = Path(source).read_bytes()
    data = json.loads(raw)
    range_bytes(accepted(data))
    if not data.get('binary_sha256') or not data.get('index_sha256'):
        raise ValueError('Missing ledger identity')
    with destination.open('xb') as out:
        out.write(raw)
    return data, sha(raw)


def accepted(data):
    result = {}
    for item in data['functions']:
        va = item['va']
        if va in result:
            raise ValueError('Duplicate accepted VA')
        ranges = tuple(tuple(pair) for pair in item['ranges'])
        indexed = tuple(tuple(pair) for pair in item.get('indexed_ranges', []))
        for group in (ranges, indexed):
            if any(not (isinstance(a, int) and isinstance(b, int) and 0 <= a < b)
                   for a, b in group):
                raise ValueError('Invalid accepted range')
        result[va] = (ranges, indexed)
    return result


def range_bytes(rows):
    spans = sorted(pair for ranges, _ in rows.values() for pair in ranges)
    previous, total = -1, 0
    for start, end in spans:
        if start < previous:
            raise ValueError('Overlapping accepted ranges')
        total += end - start
        previous = end
    return total


def ledger_delta(before, after):
    if (before['binary_sha256'], before['index_sha256']) != (after['binary_sha256'], after['index_sha256']):
        raise ValueError('Native image or index changed: batches are not comparable')
    old, new = accepted(before), accepted(after)
    if any(va not in new or new[va] != value for va, value in old.items()):
        raise ValueError('Previously accepted intervals changed; inspect ledger before measuring')
    added = {va: value for va, value in new.items() if va not in old}
    # Validate the full union, including old rows, before reporting any credit.
    all_bytes = range_bytes(new)
    old_bytes = range_bytes(old)
    indexed = sum(b-a for _, ranges in added.values() for a, b in ranges)
    installed = [row for row in after['functions'] if row['va'] in added and
                 any(source.startswith('recovered/project.json:') for source in row.get('proof_sources', []))]
    return dict(accepted_bodies=len(added), accepted_full_bytes=all_bytes-old_bytes,
                accepted_indexed_bytes=indexed, installed_bodies=len(installed),
                installed_full_bytes=sum(b-a for row in installed for a, b in row['ranges']),
                added_vas=[f'{va:08X}' for va in sorted(added)])


@contextlib.contextmanager
def exclusive(path):
    lock = path.with_suffix(path.suffix + '.lock')
    if lock.is_symlink():
        raise ValueError('Journal lock symlink refused')
    with lock.open('a+b') as stream:
        if stream.tell() == 0:
            stream.write(b'0')
            stream.flush()
        stream.seek(0)
        try:
            if os.name == 'nt':
                import msvcrt
                msvcrt.locking(stream.fileno(), msvcrt.LK_NBLCK, 1)
            else:
                import fcntl
                fcntl.flock(stream.fileno(), fcntl.LOCK_EX | fcntl.LOCK_NB)
        except OSError as error:
            raise ValueError('Measurement journal is already in use') from error
        try:
            yield
        finally:
            stream.seek(0)
            if os.name == 'nt':
                msvcrt.locking(stream.fileno(), msvcrt.LK_UNLCK, 1)
            else:
                fcntl.flock(stream.fileno(), fcntl.LOCK_UN)


def read_rows(path):
    rows = [json.loads(line) for line in path.read_text(encoding='utf8').splitlines()]
    if not rows or rows[0].get('event') != 'start' or rows[0].get('schema') not in (1, 2):
        raise ValueError('Invalid measurement journal')
    for i, row in enumerate(rows):
        if row.get('seq') != i or (i and parse_time(row['utc']) < parse_time(rows[i-1]['utc'])):
            raise ValueError('Out-of-order measurement journal')
        parse_time(row['utc'])
    return rows


def append(path, rows, event):
    row = dict(event, seq=len(rows), utc=now())
    if rows and parse_time(row['utc']) < parse_time(rows[-1]['utc']):
        raise ValueError('Clock moved backwards')
    with path.open('a', encoding='utf8', newline='\n') as out:
        out.write(json.dumps(row, sort_keys=True) + '\n')
        out.flush()
        os.fsync(out.fileno())
    rows.append(row)


def report(rows, before, after, current_time=None):
    events = [row['event'] for row in rows]
    if events.count('start') != 1 or events.count('finish') > 1:
        raise ValueError('Invalid measurement lifecycle')
    end = rows[-1]['utc'] if rows[-1]['event'] == 'finish' else (current_time or now())
    wall = (parse_time(end)-parse_time(rows[0]['utc'])).total_seconds()
    if wall < 0:
        raise ValueError('Clock moved backwards')
    stages = {}
    va_seconds = {}
    unobserved = 0.0
    timeline = [row for row in rows if row['event'] in ('start', 'mark', 'run-start', 'run-end', 'finish')]
    if timeline[-1]['event'] != 'finish':
        timeline.append(dict(utc=end, event='end'))
    stage = 'select'
    active_va = None
    in_run = False
    for left, right in zip(timeline, timeline[1:]):
        if left['event'] in ('start', 'mark'):
            stage = left['stage']
            active_va = left.get('va')
        elif left['event'] == 'run-start':
            in_run = True
        elif left['event'] == 'run-end':
            in_run = False
        seconds = (parse_time(right['utc'])-parse_time(left['utc'])).total_seconds()
        if seconds < 0:
            raise ValueError('Clock moved backwards')
        if seconds > GAP_SECONDS and stage != 'pause' and not in_run:
            unobserved += seconds
        else:
            stages[stage] = stages.get(stage, 0) + seconds
            if active_va:
                va_seconds[active_va] = va_seconds.get(active_va, 0) + seconds
    operations = {}
    pending = {}
    for row in rows:
        if row['event'] == 'run-start':
            pending[row['id']] = row
        elif row['event'] == 'run-end':
            start = pending.pop(row['id'], None)
            if start is None:
                raise ValueError('Unmatched run-end')
            kind = start['kind']
            item = operations.setdefault(kind, dict(count=0, seconds=0.0, failed=0, cache_hits=0, cache_misses=0))
            item['count'] += 1
            item['seconds'] += row['seconds']
            item['failed'] += row['exit_code'] != 0
            item['cache_hits'] += start.get('cache') == 'hit'
            item['cache_misses'] += start.get('cache') == 'miss'
    candidates, attempts, dependencies, readiness, usage = {}, {}, {}, {}, {}
    for row in rows:
        if row['event'] == 'candidate':
            candidates[row['va']] = {key: row[key] for key in ('family', 'source', 'boundary', 'abi')}
        elif row['event'] == 'attempt':
            attempts.setdefault(row['va'], []).append(dict(outcome=row['outcome'], reason=row.get('reason', '')))
        elif row['event'] == 'dependency':
            dependencies[row['name']] = dict(status=row['status'], evidence_sha256=row['evidence_sha256'])
        elif row['event'] == 'readiness':
            readiness[row['stage']] = dict(status=row['status'], evidence_sha256=row.get('evidence_sha256'))
        elif row['event'] == 'usage':
            metric = row['metric']
            usage[metric] = (max(usage.get(metric, 0), row['value']) if metric == 'peak-rss-mb'
                             else usage.get(metric, 0) + row['value'])
    delta = ledger_delta(before, after)
    accepted_vas = set(delta['added_vas'])
    selected = set(candidates)
    matched = {va for va, trials in attempts.items() if any(trial['outcome'] == 'match' for trial in trials)}
    deferred = {va for va, trials in attempts.items() if trials[-1]['outcome'] == 'deferred'}
    candidate_metrics = dict(selected=len(selected), attempts=sum(map(len, attempts.values())),
                             reported_matches=len(matched), accepted_selected=len(selected & accepted_vas),
                             deferred=len(deferred), selected_acceptance_rate=(len(selected & accepted_vas)/len(selected) if selected else None))
    selected_new = [r for r in after['functions'] if f"{r['va']:08X}" in selected & accepted_vas]
    selected_bytes = sum(b-a for r in selected_new for a, b in r['ranges'])
    selected_installed = [r for r in selected_new if any(
        p.startswith('recovered/project.json:') for p in r.get('proof_sources', []))]
    installed_bytes = sum(b-a for r in selected_installed for a, b in r['ranges'])
    scope = dict(selected_accepted_bodies=len(selected_new), selected_accepted_full_bytes=selected_bytes,
                 selected_installed_bodies=len(selected_installed), selected_installed_full_bytes=installed_bytes,
                 unselected_accepted_bodies=delta['accepted_bodies']-len(selected_new),
                 unselected_accepted_full_bytes=delta['accepted_full_bytes']-selected_bytes)
    frozen = events[-1] == 'finish' and bool(rows[-1].get('final_ledger_sha256'))
    return dict(schema=2, name=rows[0]['name'], variant=rows[0]['variant'],
                family=rows[0].get('family'), change=rows[0].get('change'),
                environment=rows[0].get('environment'),
                workload=rows[0].get('workload'), execution_mode=rows[0].get('execution_mode'),
                workers=rows[0].get('workers'), observation=rows[0].get('observation'),
                binary_sha256=before['binary_sha256'], index_sha256=before['index_sha256'],
                baseline_ledger_sha256=rows[0].get('ledger_sha256'),
                final_ledger_sha256=rows[-1].get('final_ledger_sha256') if frozen else None,
                frozen_final_ledger=frozen, measurement_code_sha256=sha(Path(__file__).read_bytes()),
                started=rows[0]['utc'], ended=end, finished=events[-1] == 'finish',
                wall_seconds=wall, stage_seconds=stages, va_seconds=va_seconds,
                unobserved_seconds=unobserved,
                operations=operations, interrupted_runs=list(pending),
                candidates=candidates, attempts=attempts, candidate_metrics=candidate_metrics,
                dependencies=dependencies,
                readiness=readiness, usage=usage, ledger=delta, batch_scope=scope,
                selected_installed_full_bytes_per_hour=(installed_bytes*3600/wall if wall else None),
                accepted_full_bytes_per_hour=(delta['accepted_full_bytes']*3600/wall if wall else None),
                checkpoint_evidence_sha256=rows[-1].get('checkpoint_evidence_sha256') if events[-1] == 'finish' else None,
                note='Code-ledger observations, not acceptance or whole-image source accounting. Candidate membership is declared, not proof of exclusive authorship. Legacy reports may use a live final ledger. Evidence hashes are references, not validation.')


def compare_reports(items):
    """Refuse incompatible measurements rather than silently pooling them."""
    cohorts = {}
    context = None
    for item in items:
        if (item.get('schema') != 2 or not item.get('finished') or item.get('interrupted_runs')
                or not item.get('frozen_final_ledger') or not item.get('final_ledger_sha256')):
            raise ValueError('Compare requires finished schema-2 reports with frozen ledgers and no interrupted runs')
        env = item.get('environment') or {}
        fields = {k: item.get(k) for k in ('family', 'workload', 'workers', 'execution_mode',
                                           'observation', 'binary_sha256', 'index_sha256')}
        fields.update({k: env.get(k) for k in ('machine', 'compiler_profile', 'platform', 'python')})
        if any(v is None or v == '' or v == 'unspecified' for v in fields.values()):
            raise ValueError('Comparison context is incomplete; record workload, workers, mode, machine and profile')
        if context is not None and fields != context:
            changed = ', '.join(k for k in fields if fields[k] != context[k])
            raise ValueError('Incompatible comparison context: '+changed)
        context = fields
        if not item['wall_seconds'] > 0 or item['selected_installed_full_bytes_per_hour'] is None:
            raise ValueError('Comparison requires positive elapsed time')
        cohorts.setdefault(item['variant'], []).append(item)
    result = {}
    for variant, group in cohorts.items():
        rates = [i['selected_installed_full_bytes_per_hour'] for i in group]
        wall = [i['wall_seconds'] for i in group]
        result[variant] = dict(batches=len(group),
            median_selected_installed_full_bytes_per_hour=statistics.median(rates),
            min_selected_installed_full_bytes_per_hour=min(rates),
            max_selected_installed_full_bytes_per_hour=max(rates),
            median_wall_seconds=statistics.median(wall), min_wall_seconds=min(wall), max_wall_seconds=max(wall),
            total_selected_installed_full_bytes=sum(i['batch_scope']['selected_installed_full_bytes'] for i in group),
            total_unselected_accepted_full_bytes=sum(i['batch_scope']['unselected_accepted_full_bytes'] for i in group),
            total_wall_seconds=sum(wall), total_unobserved_seconds=sum(i['unobserved_seconds'] for i in group),
            reports=[dict(name=i['name'], started=i['started'], wall_seconds=i['wall_seconds'],
                          final_ledger_sha256=i['final_ledger_sha256'],
                          measurement_code_sha256=i['measurement_code_sha256'],
                          start_head=(i.get('environment') or {}).get('start_head')) for i in group])
    return dict(schema=2, context=context, variants=result,
                caveat='Descriptive comparison, not a speedup claim. Context labels do not prove equal difficulty. Keep failures and unknown time; repeat paired trials. Rates cover newly accepted selected code installed at finish, not source-data or installation of previously accepted code.')


def _main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--journal', type=Path)
    sub = parser.add_subparsers(dest='action', required=True)
    start = sub.add_parser('start')
    start.add_argument('--name', required=True)
    start.add_argument('--variant', required=True, help='Process/configuration label for later comparison')
    start.add_argument('--family', required=True)
    start.add_argument('--change', default='none', help='Single process change being evaluated')
    start.add_argument('--machine', default='unspecified')
    start.add_argument('--compiler-profile', default='unspecified')
    start.add_argument('--workload', default='unspecified', help='Comparable workload/family cohort, not a unique run name')
    start.add_argument('--workers', type=int, default=1)
    start.add_argument('--execution-mode', choices=('fresh', 'reused', 'mixed', 'unspecified'), default='unspecified')
    start.add_argument('--observation', choices=('basic', 'detailed'), default='basic')
    start.add_argument('--ledger', type=Path, default=ROOT/'recovery/accepted.json')
    mark = sub.add_parser('mark')
    mark.add_argument('--stage', choices=STAGES, required=True)
    mark.add_argument('--va', help='Attribute this interval to one candidate VA')
    candidate = sub.add_parser('candidate')
    candidate.add_argument('--va', required=True)
    candidate.add_argument('--family', required=True)
    candidate.add_argument('--source', required=True)
    candidate.add_argument('--boundary', required=True)
    candidate.add_argument('--abi', required=True)
    attempt = sub.add_parser('attempt')
    attempt.add_argument('--va', required=True)
    attempt.add_argument('--outcome', choices=OUTCOMES, required=True)
    attempt.add_argument('--reason', default='')
    run = sub.add_parser('run')
    run.add_argument('--kind', choices=KINDS, required=True)
    run.add_argument('--claim', required=True)
    run.add_argument('--capture-spec', help='Preserve this producer attempt through the guarded capture wrapper')
    run.add_argument('--cache', choices=('hit', 'miss', 'none'), default='none')
    run.add_argument('command', nargs=argparse.REMAINDER)
    dependency = sub.add_parser('dependency')
    dependency.add_argument('--name', required=True)
    dependency.add_argument('--status', choices=('open', 'closed'), required=True)
    dependency.add_argument('--evidence', type=Path, required=True)
    readiness = sub.add_parser('readiness')
    readiness.add_argument('--stage', choices=('source-edit', 'cpu-fixture', 'engine-runtime', 'natural-game'), required=True)
    readiness.add_argument('--status', choices=('pending', 'passed'), required=True)
    readiness.add_argument('--evidence', type=Path)
    usage = sub.add_parser('usage')
    usage.add_argument('--metric', choices=('input-tokens', 'output-tokens', 'cpu-seconds',
                                            'peak-rss-mb', 'api-cost-usd'), required=True)
    usage.add_argument('--value', type=float, required=True)
    usage.add_argument('--evidence', type=Path, required=True)
    sub.add_parser('report')
    finish = sub.add_parser('finish')
    finish.add_argument('--checkpoint', type=Path, required=True)
    for action in ('report', 'finish'):
        sub.choices[action].add_argument('--ledger', type=Path, default=ROOT/'recovery/accepted.json')
    compare = sub.add_parser('compare')
    compare.add_argument('--report', type=Path, action='append', required=True)
    args = parser.parse_args(argv)
    if args.action == 'compare':
        if len(set(path.resolve() for path in args.report)) != len(args.report):
            raise ValueError('Duplicate report path')
        items = [json.loads(path.read_bytes()) for path in args.report]
        if len({(i.get('name'), i.get('started'), i.get('final_ledger_sha256')) for i in items}) != len(items):
            raise ValueError('Duplicate measurement run')
        print(json.dumps(compare_reports(items), indent=2))
        return 0
    if args.journal is None:
        parser.error('--journal is required for this action')
    journal = local_path(args.journal)
    snapshot = local_path(journal.with_suffix('.baseline.json'))
    final_snapshot = local_path(journal.with_suffix('.final.json'))
    if args.action == 'start':
        if journal.exists() or snapshot.exists() or final_snapshot.exists():
            raise ValueError('Measurement journal or baseline already exists')
        if args.workers < 1:
            raise ValueError('Workers must be positive')
        before, digest = capture_ledger(args.ledger, snapshot)
        append(journal, [], dict(event='start', schema=2, name=args.name, variant=args.variant,
                                 family=args.family, change=args.change,
                                 workload=args.workload, workers=args.workers,
                                 execution_mode=args.execution_mode, observation=args.observation,
                                 environment=dict(machine=args.machine,
                                                  compiler_profile=args.compiler_profile,
                                                  platform=platform.platform(), python=sys.version.split()[0],
                                                  start_head=subprocess.check_output(
                                                      ['git', 'rev-parse', 'HEAD'], cwd=ROOT, text=True).strip()),
                                 ledger_sha256=digest, stage='select'))
        return 0
    rows = read_rows(journal)
    if sha(snapshot.read_bytes()) != rows[0]['ledger_sha256']:
        raise ValueError('Baseline ledger snapshot changed')
    if args.action == 'report':
        before, _ = load_ledger(snapshot)
        frozen = rows[-1].get('final_ledger_sha256') if rows[-1]['event'] == 'finish' else None
        after, digest = load_ledger(final_snapshot if frozen else args.ledger)
        if frozen and digest != frozen:
            raise ValueError('Final ledger snapshot changed')
        print(json.dumps(report(rows, before, after), indent=2))
        return 0
    if rows[-1]['event'] == 'finish':
        raise ValueError('Measurement already finished')
    if args.action == 'mark':
        va = f'{int(args.va, 16):08X}' if args.va else None
        if va and not any(row['event'] == 'candidate' and row['va'] == va for row in rows):
            raise ValueError('Record candidate before attributing time to its VA')
        append(journal, rows, dict(event='mark', stage=args.stage, va=va))
    elif args.action in ('candidate', 'attempt'):
        va = f'{int(args.va, 16):08X}'
        if args.action == 'candidate':
            append(journal, rows, dict(event='candidate', va=va, family=args.family,
                                       source=args.source, boundary=args.boundary, abi=args.abi))
        else:
            if not any(row['event'] == 'candidate' and row['va'] == va for row in rows):
                raise ValueError('Record candidate before attempt')
            if args.outcome != 'match' and not args.reason:
                raise ValueError('Refusal or deferral needs reason')
            append(journal, rows, dict(event='attempt', va=va, outcome=args.outcome, reason=args.reason))
    elif args.action == 'run':
        command = args.command[1:] if args.command[:1] == ['--'] else args.command
        if not command:
            raise ValueError('Command required')
        run_id = sha(os.urandom(16))[:16]
        append(journal, rows, dict(event='run-start', id=run_id, kind=args.kind, cache=args.cache,
                                   command_sha256=sha(json.dumps(command).encode())))
        began = time.perf_counter()
        try:
            capture_args = ['--capture-spec', args.capture_spec] if args.capture_spec else []
            code = subprocess.call([sys.executable, str(ROOT/'tools/recovery.py'), 'run',
                                    '--claim', args.claim, *capture_args, '--', *command])
        except KeyboardInterrupt:
            code = 130
        append(journal, rows, dict(event='run-end', id=run_id, exit_code=code,
                                   seconds=time.perf_counter()-began))
        return code
    elif args.action in ('dependency', 'readiness', 'usage'):
        if args.action == 'usage' and (not 0 <= args.value < float('inf') or not args.evidence.is_file()):
            raise ValueError('Finite nonnegative usage and evidence file required')
        if args.action == 'readiness' and args.status == 'pending' and args.evidence is None:
            digest = None
        else:
            if args.evidence is None or not args.evidence.is_file():
                raise ValueError('Evidence file required')
            digest = sha(args.evidence.read_bytes())
        if args.action == 'dependency':
            append(journal, rows, dict(event='dependency', name=args.name, status=args.status,
                                       evidence_sha256=digest))
        elif args.action == 'readiness':
            append(journal, rows, dict(event='readiness', stage=args.stage, status=args.status,
                                       evidence_sha256=digest))
        else:
            append(journal, rows, dict(event='usage', metric=args.metric, value=args.value,
                                       evidence_sha256=digest))
    elif args.action == 'finish':
        if not args.checkpoint.is_file():
            raise ValueError('Checkpoint evidence file required')
        before, _ = load_ledger(snapshot)
        if any(row['event'] == 'run-start' and not any(end['event'] == 'run-end' and end['id'] == row['id'] for end in rows)
               for row in rows):
            raise ValueError('Interrupted run remains unresolved')
        # Validate before writing so a refused finish does not leave a snapshot.
        raw = args.ledger.read_bytes()
        after = json.loads(raw)
        ledger_delta(before, after)
        with final_snapshot.open('xb') as out:
            out.write(raw)
        append(journal, rows, dict(event='finish', final_ledger_sha256=sha(raw),
                                  checkpoint_evidence_sha256=sha(args.checkpoint.read_bytes())))
    return 0


def main(argv=None):
    pre = argparse.ArgumentParser(add_help=False)
    pre.add_argument('--journal', type=Path)
    args, _ = pre.parse_known_args(argv)
    if args.journal is None:
        return _main(argv)
    journal = local_path(args.journal)
    with exclusive(journal):
        return _main(argv)


if __name__ == '__main__':
    try:
        raise SystemExit(main())
    except (OSError, ValueError, KeyError) as error:
        print(f'measurement_error: {error}', file=sys.stderr)
        raise SystemExit(2)
