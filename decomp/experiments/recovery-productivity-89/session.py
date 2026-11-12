#!/usr/bin/env python3
"""Bound recovery attempts and account for wall time. Never awards source credit."""
import argparse
import contextlib
import datetime as dt
import hashlib
import json
import os
from pathlib import Path
import sys
import time
import uuid

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT/'tools'))
import recovery_task as legacy
STAGES = ('select', 'analyze', 'edit', 'docs', 'coordination', 'pause')
LIMIT = 3
BUDGET = 20 * 60
OBSERVED_GAP = 5 * 60
if sys.flags.optimize:
    raise RuntimeError('Recovery session requires enabled assertions')


def utc():
    return dt.datetime.now(dt.timezone.utc).isoformat()


def timestamp(value):
    parsed = dt.datetime.fromisoformat(value)
    if parsed.utcoffset() is None:
        raise ValueError('Timezone required')
    return parsed


def digest(path):
    raw = Path(path).read_bytes()
    if not raw:
        raise ValueError('Empty evidence')
    return hashlib.sha256(raw).hexdigest()


def va(value):
    number = int(value, 16)
    if not 0 < number < 2**32:
        raise ValueError('Expected a 32-bit native VA')
    return f'{number:08X}'


def abi_contract(path, targets):
    data = json.loads(Path(path).read_bytes())
    if data.get('schema') != 1 or not set(targets) <= {va(v) for v in data['vas']}:
        raise ValueError('ABI contract does not cover the selected VAs')
    if data.get('basis') not in ('caller', 'vmt', 'export'):
        raise ValueError('Inspect a caller, VMT slot or export before compiling')
    for key in ('references', 'parameters', 'result', 'ownership'):
        if not isinstance(data.get(key), str) or not data[key].strip():
            raise ValueError('Missing ABI fact: ' + key)
    if data.get('unknowns') != []:
        raise ValueError('Unresolved ABI: defer this candidate instead of guessing')
    # Formatting or key order changes do not constitute new ABI evidence.
    data['vas'] = sorted({va(v) for v in data['vas']})
    return hashlib.sha256(json.dumps(data, sort_keys=True, separators=(',', ':')).encode()).hexdigest()


def check_candidates(targets):
    ledger = json.loads((ROOT/'recovery/accepted.json').read_bytes())
    raw = (ROOT/'decomp/reference/native_ranges.json').read_bytes()
    if hashlib.sha256(raw).hexdigest() != ledger['index_sha256']:
        raise ValueError('Native index differs from accepted ledger')
    index = json.loads(raw)['ranges']
    result = {}
    for target in targets:
        row = index[str(int(target, 16))]
        chunks = [(v['start'], v['end']) for v in row['chunks']]
        if any(a < d and c < b for a, b in chunks
               for item in ledger['functions'] for c, d in item['ranges']):
            raise ValueError('Already accepted: ' + target)
        result[target] = sum(b-a for a, b in chunks)
    return result


def read_rows(path):
    rows = [json.loads(line) for line in path.read_text(encoding='utf8').splitlines()]
    if not rows or rows[0].get('event') != 'start' or rows[0].get('schema') != 1:
        raise ValueError('Foreign session journal')
    for i, row in enumerate(rows):
        current_time = timestamp(row['utc'])
        if row.get('seq') != i or (i and current_time < timestamp(rows[i-1]['utc'])):
            raise ValueError('Out-of-order/truncated session journal')
    return rows


def append(path, rows, event):
    row = dict(event, seq=len(rows), utc=utc())
    if rows and timestamp(row['utc']) < timestamp(rows[-1]['utc']):
        raise ValueError('Clock moved backwards; no fabricated duration is written')
    with path.open('a', encoding='utf8', newline='\n') as stream:
        stream.write(json.dumps(row, sort_keys=True) + '\n')
        stream.flush()
        os.fsync(stream.fileno())
    rows.append(row)


@contextlib.contextmanager
def exclusive(path):
    lock = path.with_suffix(path.suffix+'.lock')
    if lock.is_symlink():
        raise ValueError('Lock symlink refused')
    # Kernel locks are released on process death. Never unlink the lock file:
    # unlinking would allow another process to lock a different inode.
    with lock.open('a+b') as stream:
        if stream.tell() == 0:
            stream.write(b'0'); stream.flush()
        stream.seek(0)
        try:
            if os.name == 'nt':
                import msvcrt
                msvcrt.locking(stream.fileno(), msvcrt.LK_NBLCK, 1)
            else:
                import fcntl
                fcntl.flock(stream.fileno(), fcntl.LOCK_EX | fcntl.LOCK_NB)
        except OSError:
            raise ValueError('Session command already active; do not update its journal concurrently')
        try:
            yield
        finally:
            stream.seek(0)
            if os.name == 'nt':
                msvcrt.locking(stream.fileno(), msvcrt.LK_UNLCK, 1)
            else:
                fcntl.flock(stream.fileno(), fcntl.LOCK_UN)


def state(rows):
    result = dict(candidates={}, pending=None, active=[], family='', finished=False)
    for row in rows:
        event = row['event']
        if event == 'candidate':
            result.update(active=row['vas'], family=row['family'])
            for target in row['vas']:
                old = result['candidates'].get(target)
                count = old['attempts'] if old and old['abi'] == row['abi'] else 0
                result['candidates'][target] = dict(abi=row['abi'], attempts=count,
                    status='active', indexed_bytes=row['bytes'][target])
        elif event == 'run-start':
            if row['targets']:
                result['pending'] = dict(id=row['id'], targets=row['targets'], completed=False)
                for target in row['targets']:
                    result['candidates'][target]['attempts'] += 1
        elif event == 'run-end' and result['pending']:
            if row['id'] != result['pending']['id']:
                raise ValueError('Run identity mismatch')
            if row['exit_code'] != 0 or row['timeout']:
                for target in result['pending']['targets']:
                    result['candidates'][target]['status'] = 'command-failed'
                result['pending'] = None
            else:
                result['pending']['completed'] = True
        elif event == 'outcome':
            for target, status in row['results'].items():
                result['candidates'][target]['status'] = status
            result['pending'] = None
            result['active'] = [v for v in result['active']
                                if result['candidates'][v]['status'] != 'reported-match']
        elif event == 'defer':
            for target in row['vas']:
                result['candidates'][target].update(status='deferred', reason=row['reason'])
            result['pending'] = None
            result['active'] = []
        elif event == 'focus':
            result['family'] = row['focus']['family']
        elif event == 'finish':
            result['finished'] = True
    return result


def intervals(rows, now=None):
    focus = dict(stage='coordination', family='', vas=[])
    start = timestamp(rows[0]['utc'])
    pieces = []
    for row in rows[1:]:
        if 'focus' not in row and row['event'] != 'finish':
            continue
        end = timestamp(row['utc'])
        if end < start:
            raise ValueError('Clock regression')
        pieces.append(dict(focus, started=start.isoformat(), seconds=(end-start).total_seconds()))
        focus = row.get('focus', focus)
        start = end
    if rows[-1]['event'] != 'finish':
        end = timestamp(now or utc())
        if end < start:
            raise ValueError('Clock regression')
        pieces.append(dict(focus, started=start.isoformat(), seconds=(end-start).total_seconds()))
    return pieces


def spent(rows, target, now=None):
    # This is an operational wall-time budget, not measured human effort.
    last_abi, epoch = None, rows[0]['utc']
    for row in rows:
        if row['event'] == 'candidate' and target in row['vas']:
            if row['abi'] != last_abi:
                epoch = row['utc']
            last_abi = row['abi']
    return sum(p['seconds'] for p in intervals(rows, now) if p['started'] >= epoch and target in p['vas'] and
               p['stage'] in ('analyze', 'edit', 'command:discovery', 'command:recover'))


def ready(rows, targets, now=None):
    current = state(rows)
    if not targets or current['pending']:
        raise ValueError('Select candidates and record the previous outcome first')
    for target in targets:
        candidate = current['candidates'][target]
        if candidate['status'] in ('deferred', 'reported-match'):
            raise ValueError('Candidate already closed: ' + target)
        if candidate['attempts'] >= LIMIT or spent(rows, target, now) >= BUDGET:
            raise ValueError('Defer '+target+': three variants or 20 minutes used; reopen only with new ABI evidence')


def outcomes(path, targets):
    data = json.loads(Path(path).read_bytes())
    result = {}
    for item in data.get('results', data.get('functions', [])):
        number = item.get('va')
        target = f'{number:08X}' if isinstance(number, int) else va(number)
        if target not in targets:
            continue
        if target in result:
            raise ValueError('Duplicate candidate outcome')
        if item.get('status') in ('MATCH', 'full_pascal_exact'):
            result[target] = 'reported-match'
        elif item.get('status') == 'REFUSED' and item.get('reason'):
            result[target] = 'mismatch'
        else:
            raise ValueError('Unknown outcome; exit0 alone is not a match')
    if set(result) != set(targets):
        raise ValueError('Missing outcomes for selected candidates')
    return result


def summary(rows, now=None):
    stages, families = {}, {}
    unobserved = 0
    pieces = intervals(rows, now)
    for piece in pieces:
        seconds, stage = piece['seconds'], piece['stage']
        if seconds > OBSERVED_GAP and not stage.startswith('command:') and stage != 'pause':
            unobserved += seconds
            continue
        stages[stage] = stages.get(stage, 0) + seconds
        if piece['family']:
            families[piece['family']] = families.get(piece['family'], 0) + seconds
    current = state(rows)
    return dict(wall_seconds=sum(p['seconds'] for p in pieces), stage_seconds=stages,
        family_seconds=families, unobserved_seconds=unobserved, candidates=current['candidates'],
        pending=current['pending'], accepted_source_credit=0,
        note='Declared focus wall time, not CPU/human effort. Long unobserved gaps are not labelled analysis. Reported matches require normal independent acceptance.')


def command(rows, journal, args, execute=legacy.execute):
    current = state(rows)
    targets = current['active'] if args.phase in ('discovery', 'recover') else []
    if targets:
        ready(rows, targets)
        if not args.hypothesis:
            raise ValueError('A source variant needs a concrete hypothesis')
    elif args.phase in ('discovery', 'recover'):
        raise ValueError('Select ABI-qualified candidates before probing')
    if current['pending']:
        raise ValueError('Record the preceding outcome or defer it first')
    values = args.command[1:] if args.command[:1] == ['--'] else args.command
    if not values:
        raise ValueError('Command required')
    timeout = min(BUDGET-spent(rows, target) for target in targets) if targets else None
    identity = uuid.uuid4().hex
    append(journal, rows, dict(event='run-start', id=identity, targets=targets,
        hypothesis=args.hypothesis, command_sha256=hashlib.sha256(json.dumps(values).encode()).hexdigest(),
        focus=dict(stage='command:'+args.phase, family=current['family'], vas=targets)))
    argv = [sys.executable, str(ROOT/'tools/recovery_task.py'), '--journal', rows[0]['phase_journal'],
            'run', '--claim', args.claim, '--phase', args.phase, '--label', args.label, '--', *values]
    start = time.monotonic()
    try:
        code, timed_out = execute(argv, timeout)
    except KeyboardInterrupt:
        code, timed_out = 130, False
    if timed_out:
        code = 124
    append(journal, rows, dict(event='run-end', id=identity, exit_code=code,
        timeout=timed_out, seconds=time.monotonic()-start,
        focus=dict(stage='analyze' if targets else 'select', family=current['family'], vas=targets)))
    return code


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--journal', type=Path, required=True)
    sub = parser.add_subparsers(dest='action', required=True)
    start = sub.add_parser('start'); start.add_argument('--name', required=True)
    start.add_argument('--phase-journal', type=Path, required=True)
    focus = sub.add_parser('focus'); focus.add_argument('--stage', choices=STAGES, required=True)
    focus.add_argument('--family', required=True)
    candidate = sub.add_parser('candidate'); candidate.add_argument('--va', action='append', required=True)
    candidate.add_argument('--abi', type=Path, required=True); candidate.add_argument('--new-facts')
    run = sub.add_parser('run'); run.add_argument('--phase', choices=legacy.PHASES, required=True)
    run.add_argument('--claim', required=True); run.add_argument('--hypothesis', default='')
    run.add_argument('--label', default=''); run.add_argument('command', nargs=argparse.REMAINDER)
    outcome = sub.add_parser('outcome'); outcome.add_argument('--report', type=Path, required=True)
    defer = sub.add_parser('defer'); defer.add_argument('--reason', required=True)
    sub.add_parser('report'); sub.add_parser('finish')
    args = parser.parse_args(); journal = legacy.local_path(args.journal)
    if args.action == 'report':
        print(json.dumps(summary(read_rows(journal)), indent=2)); return 0
    with exclusive(journal):
        if args.action == 'start':
            if journal.exists():
                raise ValueError('Existing session is never overwritten')
            phase = legacy.local_path(args.phase_journal)
            if not phase.exists():
                raise ValueError('Start the existing recovery_task phase journal first')
            append(journal, [], dict(event='start', schema=1, name=args.name, phase_journal=str(phase)))
            return 0
        rows = read_rows(journal); current = state(rows)
        if current['finished']:
            raise ValueError('Session already finished')
        if args.action == 'run':
            return command(rows, journal, args)
        if args.action == 'focus':
            if current['pending']:
                raise ValueError('Record the probe outcome before changing focus')
            if current['active'] and args.family != current['family']:
                raise ValueError('Defer unfinished candidates before switching families')
            append(journal, rows, dict(event='focus', focus=dict(stage=args.stage,
                family=args.family, vas=current['active'])))
        elif args.action == 'candidate':
            if current['pending']:
                raise ValueError('Probe outcome is pending')
            targets = sorted({va(v) for v in args.va}); abi = abi_contract(args.abi, targets)
            if not current['family']:
                raise ValueError('Select one coherent family first')
            for old in current['active']:
                if old not in targets and current['candidates'][old]['status'] not in ('reported-match', 'deferred'):
                    raise ValueError('Defer the unfinished candidate first')
            for target in targets:
                old = current['candidates'].get(target)
                if old and old['status'] == 'reported-match':
                    raise ValueError('Reuse the reported match rather than reprobe it')
                if old and old['abi'] != abi and not args.new_facts:
                    raise ValueError('Explain new ABI facts before reopening')
                if old and old['abi'] == abi and old['status'] == 'deferred':
                    raise ValueError('Same ABI evidence; deferred candidate stays deferred')
            append(journal, rows, dict(event='candidate', vas=targets, abi=abi,
                bytes=check_candidates(targets), family=current['family'], new_facts=args.new_facts,
                focus=dict(stage='analyze', family=current['family'], vas=targets)))
        elif args.action == 'outcome':
            if not current['pending'] or not current['pending']['completed']:
                raise ValueError('No pending successful command')
            result = outcomes(args.report, current['pending']['targets'])
            active = [v for v in current['active'] if result.get(v) != 'reported-match']
            append(journal, rows, dict(event='outcome', results=result, evidence=digest(args.report),
                focus=dict(stage='analyze' if active else 'select', family=current['family'], vas=active)))
        elif args.action == 'defer':
            if not args.reason.strip() or not current['active']:
                raise ValueError('Active candidate and concrete reason required')
            append(journal, rows, dict(event='defer', vas=current['active'], reason=args.reason,
                focus=dict(stage='select', family=current['family'], vas=[])))
        elif args.action == 'finish':
            if current['pending'] or any(current['candidates'][v]['status'] not in ('reported-match', 'deferred') for v in current['active']):
                raise ValueError('Record outcomes/defer remaining work before finishing')
            append(journal, rows, dict(event='finish'))
    return 0


if __name__ == '__main__':
    raise SystemExit(main())
