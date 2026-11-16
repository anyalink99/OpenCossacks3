"""Fast120: audited coordination-tool migration with unchanged proof/image gates."""
import argparse
import importlib.util
import json
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / 'tools'))
spec = importlib.util.spec_from_file_location(
    '_fast119_immutable', ROOT / 'decomp/experiments/validation-fast-119/runner.py')
old = importlib.util.module_from_spec(spec)
spec.loader.exec_module(old)
p, require, sha = old.p, old.require, old.sha

# Exact migration surface. Other old files still pass fast119's unchanged check.
MIGRATION = frozenset({
    'tools/recovery.py', 'tools/recovery_coordination.py',
    'tools/recovery_fast_validate.py', 'tools/recovery_preflight.py',
    'tools/recovery_window.py', 'tools/test_recovery_coordination.py',
    'tools/test_recovery_preflight.py',
})
TESTS = ('tools/test_recovery_coordination.py',
         'tools/test_recovery_preflight.py', 'tools/test_recovery_transport.py',
         'decomp/experiments/validation-fast-120/test_runner.py')
SCRIPT = 'decomp/experiments/validation-fast-120/runner.py'
original_compare = old.compare


def compare_migration(previous, current):
    require(MIGRATION <= current.keys(), 'Missing coordination migration input')
    original_compare({k: v for k, v in previous.items() if k not in MIGRATION},
                     {k: v for k, v in current.items() if k not in MIGRATION})


old.compare = compare_migration
old.SCRIPT = SCRIPT


def execute(base, head, storage, cache, workers, nonce):
    from recovery_preflight import preflight
    from recovery_coordination import Repository
    destination = ROOT / '.local/fast119' / ('execution-' + nonce + '.json')

    def perform():
        preflight(Repository(ROOT), base)
        before = old.audit(ROOT, base, head)
        logs = ROOT / '.local/fast119' / nonce
        tooling = [p.command([sys.executable, script], ROOT, logs / (Path(script).stem + '.log'))
                   for script in TESTS]
        actual = old.run_new(before['new'],
                             lambda script: old.new_verifier(script, head, base, storage, nonce), workers)
        p.command([sys.executable, old.BASELINE, '--cache', str(cache), '--workers', str(workers),
                   '--nonce', nonce], ROOT, logs / 'baseline.log')
        evidence = json.loads((ROOT / '.local/baseline95/current.json').read_bytes())
        require(evidence.get('route') == 'canonical-cache95' and evidence.get('request_nonce') == nonce
                and evidence.get('whole_file_byte_exact') is True
                and evidence.get('sha256') == before['binary_sha256'], 'Missing whole-image evidence')
        image = (ROOT / 'decomp/recovered/build/cossacks.exe').read_bytes()
        require(sha(image) == before['binary_sha256'] and len(image) == before['original_size'],
                'Whole image differs')
        old.roles.generated_output(ROOT)
        ledger = p.command([sys.executable, 'tools/recovery.py', 'ledger', '--check'],
                           ROOT, logs / 'ledger.log')
        require(old.audit(ROOT, base, head) == before, 'Checkpoint inputs changed during execution')
        return dict(schema=1, route='fast120', passed=True, complete=True, head=head,
                    remote_base=base, nonce=nonce, audit=before,
                    historical=dict(mode='accepted-input-preservation',
                                    scripts=before['historical'], historical_scripts_executed=False,
                                    authenticated_execution_certificate=False),
                    tooling_tests=tooling, new_executions=actual, current_baseline=evidence,
                    full_EXE_sha256=sha(image), ledger=ledger, runtime_tested=False, workers=workers)

    return old.finish(destination, perform)


def main():
    require(not sys.flags.optimize, 'Enabled assertions required')
    p.raw_git_environment()
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('action', choices=['audit', 'execute', 'validate'])
    parser.add_argument('--claim')
    parser.add_argument('--cache', type=Path)
    parser.add_argument('--storage', type=Path)
    parser.add_argument('--workers', type=int, default=4, choices=range(1, 5))
    parser.add_argument('--base')
    parser.add_argument('--head')
    parser.add_argument('--nonce')
    args = parser.parse_args()
    base = p.git('rev-parse', args.base or 'origin/main').decode().strip()
    head = p.git('rev-parse', args.head or 'HEAD').decode().strip()
    if args.action == 'audit':
        print(json.dumps(old.audit(ROOT, base, head), indent=2))
        return
    require(args.cache is not None, 'Cache required')
    default = Path(ROOT.anchor) / ('fv120-' + sha(str(ROOT).encode())[:8])
    storage = p.owned_storage(args.storage or default)
    cache = args.cache.resolve()
    if args.action == 'execute':
        require(args.base and args.head and args.nonce and len(args.nonce) == 32
                and all(c in '0123456789abcdef' for c in args.nonce),
                'Captured base/head and UUID nonce required')
        result = execute(base, head, storage, cache, args.workers, args.nonce)
        print(json.dumps(dict(passed=True, route='fast120', head=result['head'],
                              executed=len(result['new_executions']))))
    else:
        require(args.claim, 'Claim required')
        from recovery_coordination import Repository
        receipt = old.guarded(Repository(ROOT), args.claim, storage, cache, args.workers)
        print(json.dumps(dict(passed=True, route='fast120', head=receipt['head'],
                              worktree=receipt['worktree'])))


if __name__ == '__main__':
    main()
