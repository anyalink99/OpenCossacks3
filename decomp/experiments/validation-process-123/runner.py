"""Process123: early preflight, resumable proofs, owned worker pool, full checkpoint."""
import argparse
import json
from pathlib import Path
import sys
import uuid

from common import (ROOT, HERE, ENC, Timings, command, common_root, environment_inventory,
                    legacy, owned_state, p, require, sha)
import preflight
from workers import Workers

SCRIPT = 'decomp/experiments/validation-process-123/runner.py'
legacy.old.SCRIPT = SCRIPT


def read_result(path, head):
    value = json.loads(path.read_bytes())
    require(value.get('passed') is True and value.get('head') == head, 'Wrong structured benchmark result')
    return value


def execute(base, head, storage, cache, workers, nonce, mode='pool', resume=True):
    timings = Timings()
    state = owned_state(storage / 'process-state', common_root(ROOT))
    logs = state / ('logs-' + nonce)
    logs.mkdir(parents=True, exist_ok=True)
    (logs / 'environment.json').write_bytes(ENC(environment_inventory()))
    destination = ROOT / '.local/fast119' / ('execution-' + nonce + '.json')

    def perform():
        before = preflight.run(ROOT, base, head, state, timings)
        tooling = []
        for script in [*legacy.TESTS, 'decomp/experiments/validation-process-123/test_process.py']:
            tooling.append(command([sys.executable, script], ROOT, logs / (Path(script).stem+'.log'),
                                   timings, 'tooling_test'))
        if before['audit']['new']:
            pool = Workers(ROOT, state, head, base, timings, mode, resume)
            actual = pool.run(before['audit']['new'], workers, nonce)
        else:
            actual = []
        baseline = [sys.executable, 'decomp/experiments/validation-catalog-122/compiler_paths.py',
                    'decomp/experiments/validation-manifest-121/baseline.py', '--cache', str(cache),
                    '--workers', str(workers), '--nonce', nonce]
        command(baseline, ROOT, logs / 'baseline.log', timings, 'canonical_whole_exe')
        evidence = json.loads((ROOT / '.local/baseline95/current.json').read_bytes())
        require(evidence.get('route') == 'canonical-cache95' and evidence.get('request_nonce') == nonce
                and evidence.get('whole_file_byte_exact') is True
                and evidence.get('sha256') == before['audit']['binary_sha256'], 'Missing whole-image evidence')
        image = (ROOT / 'decomp/recovered/build/cossacks.exe').read_bytes()
        require(sha(image) == before['audit']['binary_sha256'] and len(image) == before['audit']['original_size'],
                'Whole image differs')
        legacy.old.roles.generated_output(ROOT)
        ledger = command([sys.executable, 'tools/recovery.py', 'ledger', '--check'], ROOT,
                         logs / 'ledger.log', timings, 'ledger')
        with timings.span('final_input_audit'):
            require(legacy.audit(ROOT, base, head) == before['audit'], 'Checkpoint inputs changed')
        return dict(schema=123, route='process123', passed=True, complete=True, head=head,
                    remote_base=base, nonce=nonce, audit=before['audit'], preflight=before['compiler_smoke'],
                    historical=dict(mode='accepted-input-preservation', scripts=before['audit']['historical'],
                                    historical_scripts_executed=False, authenticated_execution_certificate=False),
                    tooling_tests=tooling, new_executions=actual, current_baseline=evidence,
                    full_EXE_sha256=sha(image), ledger=ledger, runtime_tested=False, workers=workers,
                    fresh_proof_executions=sum(row['freshly_executed'] for row in actual),
                    reused_proof_certificates=sum(not row['freshly_executed'] for row in actual),
                    worker_mode=mode, timing_file=str(logs / 'timings.json'))
    try:
        return legacy.old.finish(destination, perform)
    finally:
        timings.write(logs / 'timings.json')


def main():
    require(not sys.flags.optimize, 'Enabled assertions required')
    p.raw_git_environment()
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('action', choices=['audit', 'preflight', 'validate', 'execute', 'benchmark', 'benchmark-execute'])
    parser.add_argument('--claim')
    parser.add_argument('--cache', type=Path)
    parser.add_argument('--storage', type=Path)
    parser.add_argument('--workers', type=int, choices=range(1, 5), default=4)
    parser.add_argument('--worker-mode', choices=['pool', 'fresh'], default='pool')
    parser.add_argument('--no-resume', action='store_true')
    parser.add_argument('--detail-profile', action='store_true')
    parser.add_argument('--script', action='append', default=[])
    parser.add_argument('--base')
    parser.add_argument('--head')
    parser.add_argument('--nonce')
    parser.add_argument('--result-file', type=Path)
    args = parser.parse_args()
    base = p.git('rev-parse', args.base or 'origin/main').decode().strip()
    head = p.git('rev-parse', args.head or 'HEAD').decode().strip()
    storage = p.owned_storage(args.storage or ROOT / '.local/p123')
    if args.action == 'benchmark':
        require(args.script, 'Supply explicitly selected representative verifiers')
        require(not p.git('status', '--porcelain', root=ROOT).strip(), 'Commit benchmark inputs first')
        state = owned_state(storage / 'process-state', common_root(ROOT))
        bootstrap = Timings()
        nonce = uuid.uuid4().hex
        work = storage / ('b-' + nonce[:12])
        with bootstrap.span('benchmark_snapshot_create'):
            p.git('worktree', 'add', '--detach', str(work), head, root=ROOT)
        command([sys.executable, 'tools/recovery.py', 'setup', '--skip-venv'], work,
                state / ('bootstrap-' + nonce + '.log'), bootstrap, 'benchmark_snapshot_setup')
        args_child = [sys.executable, SCRIPT, 'benchmark-execute', '--base', base, '--head', head,
                      '--storage', str(storage), '--workers', str(args.workers),
                      '--worker-mode', args.worker_mode,
                      '--result-file', str(state / ('child-result-' + nonce + '.json'))]
        if args.no_resume:
            args_child.append('--no-resume')
        if args.detail_profile:
            args_child.append('--detail-profile')
        for script in args.script:
            args_child.extend(['--script', script])
        try:
            command(args_child, work, state / ('benchmark-' + nonce + '.log'), bootstrap, 'benchmark_session')
            result = read_result(state / ('child-result-' + nonce + '.json'), head)
            result['bootstrap_timings'] = str(state / ('bootstrap-' + nonce + '.json'))
            result['benchmark_snapshot'] = str(work)
            result['trial_file'] = str(state / ('trial-' + nonce + '.json'))
            Path(result['trial_file']).write_bytes(ENC(result))
            print(json.dumps(result, indent=2))
        finally:
            bootstrap.write(state / ('bootstrap-' + nonce + '.json'))
        return
    if args.action == 'audit':
        print(json.dumps(legacy.audit(ROOT, base, head), indent=2))
        return
    if args.action in ('preflight', 'benchmark-execute'):
        timings = Timings()
        state = owned_state(storage / 'process-state', common_root(ROOT))
        nonce = uuid.uuid4().hex
        (state / ('environment-' + nonce + '.json')).write_bytes(ENC(environment_inventory()))
        try:
            checked = preflight.run(ROOT, base, head, state, timings)
            if args.action == 'benchmark-execute':
                require(args.script, 'Supply explicitly selected representative verifiers')
                pool = Workers(ROOT, state, head, base, timings, args.worker_mode,
                               not args.no_resume, args.detail_profile)
                rows = pool.run(args.script, args.workers, nonce)
                result = dict(passed=True, head=head, remote_base=base, source_credit=0,
                              worker_mode=args.worker_mode, resume=not args.no_resume,
                              results=rows, timing_file=str(state / ('benchmark-'+nonce+'.json')),
                              environment_inventory=str(state / ('environment-'+nonce+'.json')))
                (state / ('result-'+nonce+'.json')).write_bytes(ENC(result))
                if args.result_file:
                    args.result_file.resolve().relative_to(state)
                    require(not args.result_file.exists(), 'Result nonce already exists')
                    args.result_file.write_bytes(ENC(result))
            else:
                result = checked
            print(json.dumps(result, indent=2))
        finally:
            timings.write(state / ('benchmark-'+nonce+'.json'))
        return
    require(args.cache is not None, 'Canonical cache required')
    if args.action == 'execute':
        require(args.base and args.head and args.nonce and len(args.nonce) == 32
                and all(c in '0123456789abcdef' for c in args.nonce), 'Captured base/head/nonce required')
        result = execute(base, head, storage, args.cache.resolve(), args.workers, args.nonce,
                         args.worker_mode, not args.no_resume)
        print(json.dumps(dict(passed=True, route='process123', head=result['head'],
                              fresh=result['fresh_proof_executions'], reused=result['reused_proof_certificates'])))
    else:
        require(args.claim, 'Publication-window claim required for validation')
        from recovery_coordination import Repository
        # Keep Repository.validate/publish and its receipt ownership unchanged.
        if args.worker_mode != 'pool' or args.no_resume:
            raise ValueError('Guarded validation uses the tested pool/resume policy; benchmark controls are separate')
        receipt = legacy.old.guarded(Repository(ROOT), args.claim, storage, args.cache.resolve(), args.workers)
        print(json.dumps(dict(passed=True, route='process123', head=receipt['head'], worktree=receipt['worktree'])))


if __name__ == '__main__':
    main()
