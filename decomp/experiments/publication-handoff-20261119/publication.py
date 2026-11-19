"""Reuse an exact checkpoint across windows and finish accepted claims together."""
import argparse
import json
from pathlib import Path
import re
import subprocess
import sys
from uuid import UUID


ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / 'tools'))
from recovery_coordination import Repository, Refusal, digest, encoded, now


RUNNER = 'decomp/experiments/recovery-iteration-126/runner.py'


def require(condition, code, message):
    if not condition:
        raise Refusal(code, message)


def claim_id(value):
    try:
        return str(UUID(value))
    except (ValueError, AttributeError):
        raise argparse.ArgumentTypeError('Expected a claim UUID') from None


def read(path):
    return json.loads(path.read_bytes())


def finish_many(repo, identities, reason):
    identities = tuple(dict.fromkeys(identities))
    require(identities, 'empty_claim', 'Select at least one native claim')

    def apply(state, _base, accepted):
        claims = {row['id']: row for row in state['claims']}
        proved = [interval for row in accepted['functions'] for interval in row['ranges']]
        selected = []
        for identity in identities:
            row = claims.get(identity)
            require(row is not None, 'unknown_claim', identity)
            repo.owner(row, identity)
            require(row['status'] in ('active', 'completed'), 'inactive_claim', identity)
            owned = [interval for target in row['targets'] for interval in target['ranges']]
            require(owned, 'validation_required', f'{identity}: expected a native claim')
            require(all(any(a <= lo and hi <= b for a, b in proved) for lo, hi in owned),
                    'proof_missing', f'{identity}: upstream ledger does not cover every interval')
            selected.append(row)
        stamp = now()
        for row in selected:
            if row['status'] == 'active':
                row.update(status='completed', reason=reason, finished_at=stamp, renewed_at=stamp)
        return {'status': 'completed', 'claims': list(identities)}

    return repo.mutate(apply, f'Finish {len(identities)} accepted native claims')


def command_options(receipt):
    commands = receipt['commands']
    setup, execute = commands
    require(all(row['exit_code'] == 0 for row in commands) and
            setup['command'][1:] == ['tools/recovery.py', 'setup', '--skip-venv'],
            'receipt_invalid', 'Expected a successful guarded checkpoint')
    command = execute['command']
    require(command[1:3] == [RUNNER, 'execute'] and len(command[3:]) % 2 == 0,
            'receipt_invalid', 'Expected the current iteration126 checkpoint route')
    options = dict(zip(command[3::2], command[4::2]))
    require(set(options) == {'--head', '--base', '--nonce', '--storage', '--cache', '--workers'} and
            len(command) == 15 and re.fullmatch('[0-9a-f]{32}', options['--nonce']) and
            options['--head'] == receipt['head'] and options['--base'] == receipt['remote_base'],
            'receipt_invalid', 'Checkpoint command does not match its receipt')
    return options


def committed_audit(repo, base, head, storage):
    result = subprocess.run([sys.executable, RUNNER, 'audit', '--base', base, '--head', head,
                             '--storage', storage],
                            cwd=repo.root, capture_output=True)
    require(result.returncode == 0, 'audit_failed', result.stderr.decode(errors='replace').strip())
    return json.loads(result.stdout)


def verify_archive(repo, receipt, base, head, baseline_sha):
    options = command_options(receipt)
    nonce = options['--nonce']
    work = Path(receipt['worktree']).resolve()
    storage = Path(options['--storage']).resolve()
    require(work.parent == storage and re.fullmatch(r'validation-[0-9a-f-]{36}', work.name),
            'receipt_invalid', 'Expected a validation checkout inside the recorded storage')
    worktrees = repo.git('worktree', 'list', '--porcelain', '-z').stdout.split('\0\0')
    require(any(f'worktree {work.as_posix()}' in row.split('\0') and
                f'HEAD {head}' in row.split('\0') and 'detached' in row.split('\0')
                for row in worktrees), 'receipt_invalid', 'Validation checkout is no longer retained at this HEAD')
    execution_path = work / '.local/fast119' / f'execution-{nonce}.json'
    raw_execution = execution_path.read_bytes()
    result = json.loads(raw_execution)
    require(result['route'] == 'iteration126' and result['passed'] is True and result['complete'] is True and
            (result['head'], result['remote_base'], result['nonce']) == (head, base, nonce) and
            result['full_EXE_sha256'] == baseline_sha, 'evidence_invalid', 'Execution receipt does not match')
    audit = result['audit']
    baseline = result['current_baseline']
    require(baseline == read(work / '.local/baseline95/current.json') and
            baseline['route'] == 'canonical-cache95' and baseline['request_nonce'] == nonce and
            baseline['whole_file_byte_exact'] is True and baseline['sha256'] == baseline_sha and
            baseline['size'] == audit['original_size'] and audit['binary_sha256'] == baseline_sha,
            'evidence_invalid', 'Canonical baseline receipt differs')
    image = (work / 'decomp/recovered/build/cossacks.exe').read_bytes()
    require(len(image) == baseline['size'] and digest(image) == baseline_sha,
            'evidence_invalid', 'Archived full EXE differs from the pinned baseline')
    jobs = result['new_executions']
    ledger = result['ledger']
    tests = result['tooling_tests']
    logs = storage / 'process-state' / f'logs-{nonce}'
    require([job['script'] for job in jobs] == audit['new'] and ledger['exit_code'] == 0 and
            ledger['command'] == ['tools/recovery.py', 'ledger', '--check'] and
            digest((logs / 'ledger.log').read_bytes()) == ledger['output_sha256'] and
            result['historical']['mode'] == 'accepted-input-preservation' and
            result['historical']['scripts'] == audit['historical'] and tests and
            all(test['exit_code'] == 0 and digest((logs / (Path(test['command'][0]).stem + '.log')).read_bytes())
                == test['output_sha256'] for test in tests),
            'evidence_invalid', 'Checkpoint obligations are incomplete')
    for job in jobs:
        log = logs / Path(job['script']).parent.name / 'verifier.log'
        require(job['head'] == head and job['isolated_snapshot'] is True and job['exit_code'] == 0 and
                job['proof_inputs'] == audit['proof_inputs'][job['script']] and
                Path(job['log']).resolve() == log and digest(log.read_bytes()) == job['output_sha256'],
                'evidence_invalid', f"Proof evidence differs: {job['script']}")
    require(committed_audit(repo, base, head, options['--storage']) == audit,
            'stale_validation', 'Current input audit differs')
    return {'execution': str(execution_path), 'execution_sha256': digest(raw_execution), 'nonce': nonce}


def adopt_checkpoint(repo, identity, source):
    require(identity != source, 'receipt_invalid', 'Select two different publication windows')
    row, base, accepted = repo.current(identity)
    repo.require_publication_window(row)
    shared = repo.sync()
    head = repo.rev()
    require(not repo.dirty() and shared['remote_main'] == base and shared['base_is_ancestor'],
            'stale_validation', 'Require a clean checkout based on current origin/main')
    prior = next((item for item in shared['claims'] if item['id'] == source), None)
    require(prior is not None and prior['status'] == 'released', 'inactive_claim',
            'Source must be a released publication window')
    repo.owner(prior, source)
    repo.require_publication_window(prior)
    original = (repo.local / f'{source}.validation.json').read_bytes()
    receipt = json.loads(original)
    require(receipt['claim'] == source and (receipt['head'], receipt['remote_base']) == (head, base) and
            'rebound_from' not in receipt and 'adopted_from' not in receipt,
            'stale_validation', 'Require the original checkpoint for this exact HEAD and origin/main')
    evidence = verify_archive(repo, receipt, base, head, accepted['binary_sha256'])
    _, current_base, _ = repo.current(identity)
    require(current_base == base and repo.rev() == head and not repo.dirty(),
            'stale_validation', 'HEAD or origin/main changed during receipt verification')
    receipt.update(claim=identity, adopted_from=dict(claim=source, receipt_sha256=digest(original),
                   at=now(), **evidence))
    with (repo.local / f'{identity}.validation.json').open('xb') as target:
        target.write(encoded(receipt))
    return receipt


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--repo', type=Path, default=ROOT)
    commands = parser.add_subparsers(dest='action', required=True)
    adopt = commands.add_parser('adopt-checkpoint')
    adopt.add_argument('--claim', required=True, type=claim_id)
    adopt.add_argument('--from-claim', required=True, type=claim_id)
    finish = commands.add_parser('finish-many')
    finish.add_argument('--claim', required=True, action='append', type=claim_id)
    finish.add_argument('--reason', required=True)
    args = parser.parse_args()
    try:
        repo = Repository(args.repo)
        result = (adopt_checkpoint(repo, args.claim, args.from_claim) if args.action == 'adopt-checkpoint'
                  else finish_many(repo, args.claim, args.reason))
    except (Refusal, OSError, ValueError, KeyError, TypeError) as error:
        print(json.dumps({'status': 'refused', 'code': getattr(error, 'code', 'evidence_invalid'),
                          'message': str(error)}), file=sys.stderr)
        return 2
    print(json.dumps(result, indent=2))
    return 0


if __name__ == '__main__':
    raise SystemExit(main())
