"""Fast119: preserve accepted inputs, execute new proofs, check one full image.

No old test execution or raw-log cache is implied by input preservation.
The unchanged Repository.validate/publish protocol owns publication receipts.
"""
import argparse
from concurrent.futures import ThreadPoolExecutor
import hashlib
import importlib.util
import json
import os
from pathlib import Path
import subprocess
import sys
import threading
import uuid

ROOT = Path(__file__).resolve().parents[3]
HERE = Path(__file__).resolve().parent
SCRIPT = HERE.relative_to(ROOT).as_posix() + '/runner.py'
BASELINE = 'decomp/experiments/validation-baseline-95/baseline.py'


def load(name, path):
    spec = importlib.util.spec_from_file_location(name, path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


p = load('_fast119_policy80', ROOT / 'decomp/experiments/validation-policy-80/policy.py')
roles = load('_fast119_roles38', ROOT / 'decomp/experiments/save-replay-38/archival_verify.py')
require, enc, sha = p.require, p.ENC, p.SHA
DOCS = p.DOCS | frozenset({
    'decomp/recovered/FAST_RECOVERY_20261115.md',
    'decomp/recovered/VCL110.md', 'decomp/recovered/VCL114.md',
    'decomp/recovered/VCL116.md',
})
GIT_LOCK = threading.Lock()


def compare(old, current):
    require(set(old) <= set(current), 'Historical input removed')
    for name, identity in old.items():
        if name not in DOCS | p.METADATA:
            require(current[name] == identity, 'Historical input changed: ' + name)
    for name in current.keys() - old.keys():
        require(name in DOCS or p.allowed_addition(name, old),
                'New input in historical directory: ' + name)


def intervals(ledger):
    """Each accepted byte has one source owner, including unindexed tails."""
    rows = []
    owners = set()
    for function in ledger['functions']:
        owner = function['va']
        require(owner not in owners, 'Duplicate accepted entry')
        owners.add(owner)
        for lo, hi in function['ranges']:
            require(isinstance(lo, int) and isinstance(hi, int) and 0 <= lo < hi <= 2**32,
                    'Invalid accepted interval')
            rows.append((lo, hi, owner))
    end, previous = -1, None
    for lo, hi, owner in sorted(rows):
        require(lo >= end, 'Overlapping accepted intervals: ' + str((previous, owner)))
        end, previous = hi, owner


def safe_file(root, name, checked=None):
    relative = Path(name)
    require(not relative.is_absolute() and not relative.drive and '..' not in relative.parts, 'Unsafe input path')
    target = root / relative
    for path in [target, *target.parents]:
        if path == root.parent:
            break
        if checked is not None and path in checked:
            continue
        require(not path.is_symlink() and not (getattr(path.lstat(), 'st_file_attributes', 0) & 0x400),
                'Linked input: ' + name)
        if checked is not None and path != target:
            checked.add(path)
    return target


def pins(root, script, tracked, checked=None):
    manifest = str(Path(script).parent / 'inputs-sha256.json').replace('\\', '/')
    require(manifest in tracked, 'New verifier requires committed inputs-sha256.json: ' + script)
    entries = json.loads(safe_file(root, manifest, checked).read_bytes())
    require(isinstance(entries, dict) and entries, 'Empty proof input inventory')
    require(script.removeprefix('decomp/') in entries, 'Verifier absent from its pinned inputs')
    for name, digest in entries.items():
        rel = 'decomp/' + name
        require(rel in tracked, 'Uncommitted pinned input: ' + rel)
        require(sha(safe_file(root, rel, checked).read_bytes()) == digest, 'Proof pin mismatch: ' + rel)
    return dict(manifest=manifest, sha256=sha(safe_file(root, manifest, checked).read_bytes()), count=len(entries))


def audit(root, base, head):
    require(p.git('rev-parse', 'HEAD', root=root).decode().strip() == head, 'Snapshot HEAD changed')
    p.git('merge-base', '--is-ancestor', base, head, root=root)
    old, current = p.tree(base, root), p.tree(head, root)
    compare(old, current)
    project = p.load_json(head, 'decomp/recovered/project.json', root)
    ledger = p.load_json(head, 'recovery/accepted.json', root)
    historical = p.metadata(p.load_json(base, 'decomp/recovered/project.json', root), project,
                            p.load_json(base, 'recovery/accepted.json', root), ledger)
    intervals(ledger)
    require(set(ledger['experiments']) == set(ledger['experiment_verifiers']), 'Report assignment set differs')
    required = sorted(set(ledger['experiment_verifiers'].values()))
    fresh = sorted(set(required) - set(historical))
    for report, script in ledger['experiment_verifiers'].items():
        require(report in current and script in current and script.endswith('.py'),
                'Uncommitted report/verifier')
    protected = {}
    checked = set()
    output, role_contract = roles.generated_roles(root, project)
    for name, identity in current.items():
        if output(name) or name == roles.GENERATED_REPORT:
            continue
        data = safe_file(root, name, checked).read_bytes()
        if name in DOCS:
            require(data.replace(b'\r\n', b'\n') == p.git('show', head + ':' + name, root=root).replace(b'\r\n', b'\n'),
                    'Uncommitted narrative document: ' + name)
        else:
            actual = hashlib.sha1(b'blob ' + str(len(data)).encode() + b'\0' + data).hexdigest()
            require(actual == identity, 'Uncommitted current input: ' + name)
        protected[name] = sha(data)
    # Repository.validate creates these exact top-level transport logs itself.
    transport = {'validation-0.log', 'validation-1.log'}
    untracked = set(filter(None, p.git('ls-files', '--others', '--exclude-standard', '-z', root=root).decode().split('\0')))
    unexpected = {name for name in untracked - transport if not output(name)}
    require(not unexpected, 'Untracked input: ' + str(sorted(unexpected)))
    inputs = {script: pins(root, script, current, checked) for script in fresh}
    require(sha(safe_file(root, 'decomp/reference/native_ranges.json').read_bytes()) == ledger['index_sha256'],
            'Native index changed')
    return dict(head=head, remote_base=base, historical=historical, new=fresh,
                protected_digest=sha(enc(protected)), proof_inputs=inputs, output_roles=role_contract,
                binary_sha256=ledger['binary_sha256'], original_size=project['original_size'],
                documentation={name: current[name] for name in sorted(DOCS & current.keys())})


def new_verifier(script, head, base, storage, nonce):
    work = storage / ('n-' + uuid.uuid4().hex[:12])
    logdir = storage / ('logs-' + nonce) / (Path(script).parent.name + '-' + work.name)
    with GIT_LOCK:
        p.git('worktree', 'add', '--detach', str(work), head)
    # Each process owns its entire checkout, .local archives and temporary carriers.
    # No assumption about arbitrary verifiers' shared output names is necessary.
    p.command([sys.executable, 'tools/recovery.py', 'setup', '--skip-venv'], work, logdir / 'setup.log')
    require(p.git('rev-parse', 'HEAD', root=work).decode().strip() == head, 'Worker HEAD differs')
    tracked = p.tree(head, work)
    before = pins(work, script, tracked, set())
    p.git('diff', '--exit-code', head, '--', root=work)
    result = p.command([sys.executable, script], work, logdir / 'verifier.log')
    require(pins(work, script, tracked, set()) == before, 'Verifier changed pinned inputs')
    p.git('diff', '--exit-code', head, '--', root=work)
    require(not p.git('ls-files', '--others', '--exclude-standard', '-z', root=work).strip(), 'Verifier created untracked inputs')
    result.update(script=script, isolated_snapshot=True, head=head, proof_inputs=before,
                  log=str(logdir / 'verifier.log'))
    with GIT_LOCK:
        p.git('worktree', 'remove', '--force', str(work))
    return result


def run_new(scripts, worker, workers):
    require(1 <= workers <= 4, 'Workers must be between 1 and 4')
    with ThreadPoolExecutor(max_workers=workers) as pool:
        return list(pool.map(worker, scripts))


def finish(path, action):
    """A failure never writes the success record; each invocation has a fresh nonce."""
    require(not path.exists(), 'Execution nonce already used')
    result = action()
    require(result.get('passed') is True and result.get('complete') is True, 'Incomplete execution')
    path.parent.mkdir(parents=True, exist_ok=True)
    temporary = path.with_suffix('.tmp')
    temporary.write_bytes(enc(result))
    os.replace(temporary, path)
    return result


def execute(base, head, storage, cache, workers, nonce):
    destination = ROOT / '.local/fast119' / ('execution-' + nonce + '.json')

    def perform():
        before = audit(ROOT, base, head)
        actual = run_new(before['new'], lambda script: new_verifier(script, head, base, storage, nonce), workers)
        logs = ROOT / '.local/fast119' / nonce
        p.command([sys.executable, BASELINE, '--cache', str(cache), '--workers', str(workers), '--nonce', nonce],
                  ROOT, logs / 'baseline.log')
        evidence = json.loads((ROOT / '.local/baseline95/current.json').read_bytes())
        require(evidence.get('route') == 'canonical-cache95' and evidence.get('request_nonce') == nonce
                and evidence.get('whole_file_byte_exact') is True
                and evidence.get('sha256') == before['binary_sha256'], 'Missing or stale whole-image evidence')
        image = (ROOT / 'decomp/recovered/build/cossacks.exe').read_bytes()
        require(sha(image) == before['binary_sha256'] and len(image) == before['original_size'], 'Whole image differs')
        roles.generated_output(ROOT)
        ledger = p.command([sys.executable, 'tools/recovery.py', 'ledger', '--check'], ROOT, logs / 'ledger.log')
        require(audit(ROOT, base, head) == before, 'Checkpoint inputs changed during execution')
        return dict(schema=1, route='fast119', passed=True, complete=True, head=head, remote_base=base, nonce=nonce,
                    audit=before, historical=dict(mode='accepted-input-preservation',
                    scripts=before['historical'], historical_scripts_executed=False,
                    authenticated_execution_certificate=False), new_executions=actual,
                    current_baseline=evidence, full_EXE_sha256=sha(image), ledger=ledger,
                    runtime_tested=False, workers=workers)

    return finish(destination, perform)


def guarded(repo, claim, storage, cache, workers):
    _, base, _ = repo.current(claim)
    head, nonce = repo.rev(), uuid.uuid4().hex
    original = repo.local
    token = repo.token_path(claim).read_bytes()
    try:
        repo.local = storage
        target = repo.token_path(claim)
        require(not target.exists() or target.read_bytes() == token, 'Foreign claim owner')
        target.write_bytes(token)
        commands = [[sys.executable, 'tools/recovery.py', 'setup', '--skip-venv'],
                    [sys.executable, SCRIPT, 'execute', '--base', base, '--head', head, '--nonce', nonce,
                     '--storage', str(storage), '--cache', str(cache), '--workers', str(workers)]]
        receipt = repo.validate(claim, commands)
        result = json.loads((Path(receipt['worktree']) / '.local/fast119' / ('execution-' + nonce + '.json')).read_bytes())
        require(receipt['head'] == head and receipt['remote_base'] == base, 'Guard changed captured HEAD/base')
        require(result.get('passed') is True and result.get('complete') is True and result.get('head') == head
                and result.get('remote_base') == base and result.get('nonce') == nonce, 'Wrong execution receipt')
        require([r['script'] for r in result['new_executions']] == result['audit']['new'], 'Missing new obligation')
        (original / (claim + '.validation.json')).write_bytes(enc(receipt))
        return receipt
    finally:
        repo.local = original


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
    if args.action == 'audit':
        base = p.git('rev-parse', args.base or 'origin/main').decode().strip()
        head = p.git('rev-parse', args.head or 'HEAD').decode().strip()
        print(json.dumps(audit(ROOT, base, head), indent=2))
        return
    require(args.cache is not None, 'Cache required')
    default = Path(ROOT.anchor) / ('fv119-' + sha(str(ROOT).encode())[:8])
    storage = p.owned_storage(args.storage or default)
    cache = args.cache.resolve()
    if args.action == 'execute':
        require(args.base and args.head and args.nonce and len(args.nonce) == 32
                and all(c in '0123456789abcdef' for c in args.nonce), 'Captured base/head and UUID nonce required')
        result = execute(args.base, args.head, storage, cache, args.workers, args.nonce)
        print(json.dumps(dict(passed=True, head=result['head'], executed=len(result['new_executions']))))
    else:
        require(args.claim, 'Claim required')
        sys.path.insert(0, str(ROOT / 'tools'))
        from recovery_coordination import Repository
        receipt = guarded(Repository(ROOT), args.claim, storage, cache, args.workers)
        print(json.dumps(dict(passed=True, route='fast119', head=receipt['head'], worktree=receipt['worktree'])))


if __name__ == '__main__':
    main()
