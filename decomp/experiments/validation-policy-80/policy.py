"""Versioned validation: immutable historical execution plus current obligations.

Narrative documentation is not executable proof input. No historical checker,
source, frozen result or verifier assignment is edited or redirected.
"""
import argparse
import hashlib
import importlib.util
import json
import os
import shutil
import subprocess
import sys
import time
import uuid
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
EXP = Path(__file__).resolve().parent
BASE = 'd70085e2cd47c67087fcd80d546ccca5fcffc459'
DOCS = frozenset({
    'README.md', 'decomp/README.md', 'AGENTS.md', 'CONTRIBUTING.md',
    'DEVELOPMENT_DIRECTION.md', '.agents/skills/cossacks-recovery/SKILL.md',
    'PROGRESS.md', 'RECOVERY_WORKFLOW.md', 'docs/RECOVERY_HISTORY.md',
    'docs/RESEARCH_GUIDE.md', 'docs/VALIDATION.md',
})
NEW_FILES = frozenset({
    'tools/recovery_data.py', 'tools/recovery_validate.py',
    'decomp/toolchain/c3/source_data.py', 'decomp/recovered/source-data.json',
    'decomp/recovered/SOURCE_DATA.md',
})
METADATA = {'decomp/recovered/project.json', 'recovery/accepted.json'}
REPORT = 'decomp/experiments/validation-policy-80/proof.json'
VERIFY = 'decomp/experiments/validation-policy-80/verify.py'
ENC = lambda value: (json.dumps(value, indent=2, sort_keys=True) + '\n').encode()
SHA = lambda data: hashlib.sha256(data).hexdigest()


def require(ok, message):
    if not ok:
        raise ValueError(message)


def git(*args, root=ROOT):
    return subprocess.check_output(['git', '-c', 'core.autocrlf=false', *args], cwd=root)


def raw_git_environment():
    # git archive also applies autocrlf. The legacy snapshots must retain blob bytes.
    count = int(os.environ.get('GIT_CONFIG_COUNT', '0'))
    entries = [(os.environ.get('GIT_CONFIG_KEY_' + str(i)),
                os.environ.get('GIT_CONFIG_VALUE_' + str(i))) for i in range(count)]
    matching = [v for k, v in entries if k == 'core.autocrlf']
    if matching and matching[-1] == 'false':
        return
    os.environ['GIT_CONFIG_KEY_' + str(count)] = 'core.autocrlf'
    os.environ['GIT_CONFIG_VALUE_' + str(count)] = 'false'
    os.environ['GIT_CONFIG_COUNT'] = str(count + 1)


def tree(head, root=ROOT):
    result = {}
    for row in git('ls-tree', '-rz', head, root=root).split(b'\0'):
        if not row:
            continue
        meta, name = row.split(b'\t', 1)
        mode, kind, identity = meta.split()
        require(mode in (b'100644', b'100755') and kind == b'blob', 'Linked/non-file Git input')
        result[name.decode()] = identity.decode()
    return result


def allowed_addition(name, old):
    if name in DOCS or name in NEW_FILES:
        return True
    parts = Path(name).parts
    if len(parts) > 3 and parts[:2] in [('decomp', 'experiments'), ('decomp', 'recovered')]:
        prefix = '/'.join(parts[:3]) + '/'
        return not any(p.startswith(prefix) for p in old)
    return False


def compare_trees(old, current):
    require(set(old) <= set(current), 'Historical input removed')
    for name, identity in old.items():
        if name not in DOCS | METADATA:
            require(current[name] == identity, 'Historical proof/code input changed: ' + name)
    for name in set(current) - set(old):
        require(allowed_addition(name, old), 'New input/shadow file in historical directory: ' + name)


def metadata(old_project, project, old_ledger, ledger):
    # Reuse the unchanged, independently regression-tested append-only contract.
    path = ROOT / 'decomp/experiments/validation-flow-63'
    if str(path) not in sys.path:
        sys.path.insert(0, str(path))
    import epoch62
    return epoch62.metadata(old_project, project, old_ledger, ledger)


def load_json(head, name, root=ROOT):
    return json.loads(git('show', head + ':' + name, root=root))


def audit(root=ROOT, head='HEAD', baseline=BASE):
    old, current = tree(baseline, root), tree(head, root)
    compare_trees(old, current)
    # Inspect real current files, not merely Git names. Known legacy generated
    # outputs are classified by the unchanged output-role checker below.
    sys.path.insert(0, str(root / 'decomp/experiments/save-replay-38'))
    spec = importlib.util.spec_from_file_location('_policy80_roles', root / 'decomp/experiments/save-replay-38/archival_verify.py')
    helper = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(helper)
    output, _ = helper.generated_roles(root)
    protected = {}
    for name, identity in current.items():
        if output(name) or name == helper.GENERATED_REPORT:
            continue
        path = root / name
        require(not path.is_symlink(), 'Linked current input')
        data = path.read_bytes()
        actual = hashlib.sha1(b'blob ' + str(len(data)).encode() + b'\0' + data).hexdigest()
        if name in DOCS:
            require(data.replace(b'\r\n', b'\n') == git('show', head + ':' + name, root=root).replace(b'\r\n', b'\n'),
                    'Uncommitted documentation: ' + name)
        else:
            require(actual == identity, 'Uncommitted current input: ' + name)
        protected[name] = SHA(data)
    untracked = git('ls-files', '--others', '--exclude-standard', '-z', root=root).decode().split('\0')
    for name in filter(None, untracked):
        require(output(name), 'Untracked current input: ' + name)
    project = load_json(head, 'decomp/recovered/project.json', root)
    ledger = load_json(head, 'recovery/accepted.json', root)
    historical = metadata(load_json(baseline, 'decomp/recovered/project.json', root), project,
                          load_json(baseline, 'recovery/accepted.json', root), ledger)
    required = sorted(set(ledger['experiment_verifiers'].values()))
    fresh = sorted(set(required) - set(historical))
    require(set(historical) <= set(required), 'Missing historical obligations')
    for report, script in ledger['experiment_verifiers'].items():
        require(report in current and script in current, 'Uncommitted report/verifier')
    return dict(head=git('rev-parse', head, root=root).decode().strip(), checkpoint=baseline, historical=historical,
                fresh=fresh, required=required, protected_digest=SHA(ENC(protected)),
                documentation={p:current[p] for p in sorted(DOCS & current.keys())},
                binary_sha256=ledger['binary_sha256'])


def owned_storage(storage):
    storage = Path(storage).resolve()
    require(len(str(storage / ('v-' + '0'*32) / 'decomp/recovered/pascal-castle-presets/C3CastlePresets.pas')) <= 125,
            'Use a shorter storage path for Delphi 7')
    common = Path(git('rev-parse', '--git-common-dir').decode().strip())
    if not common.is_absolute(): common = ROOT/common
    expected = dict(schema=1, purpose='validation-policy80', git_common_dir=str(common.resolve()))
    marker = storage / 'owner.json'
    if storage.exists():
        require(marker.is_file() and json.loads(marker.read_bytes()) == expected, 'Foreign validation storage')
    else:
        storage.mkdir(parents=True)
        marker.write_bytes(ENC(expected))
    return storage


def checkpoint(storage):
    path = storage / 'history'
    if not path.exists():
        git('worktree', 'add', '--detach', str(path), BASE)
    require(git('rev-parse', 'HEAD', root=path).decode().strip() == BASE, 'Historical checkout HEAD changed')
    # This excludes only typed compiler outputs, never old source/checker files.
    audit(path, BASE)
    return path


def command(args, root, log):
    log.parent.mkdir(parents=True, exist_ok=True)
    with log.open('w', encoding='utf-8') as stream:
        result = subprocess.run(args, cwd=root, stdout=stream, stderr=subprocess.STDOUT)
    require(result.returncode == 0, 'Validation command failed; log: ' + str(log))
    return dict(command=args[1:], exit_code=0, output_sha256=SHA(log.read_bytes()))


def validate_history_result(result, scripts):
    require(result.get('passed') is True and result.get('complete') is True and result.get('head') == BASE,
            'Incomplete/wrong historical execution')
    require(result['plan']['required'] == scripts, 'Historical obligation set mismatch')
    rows = result['results']
    histories = [r for r in rows if r.get('kind') == 'history']
    require(len(histories) == 1, 'Missing historical parent')
    actual = [r['script'] for r in rows if r.get('kind') == 'fresh']
    expected = result['plan']['additional_fresh']
    require(len(actual) == len(set(actual)) and set(actual) == set(expected), 'Missing/duplicate historical fresh result')
    require(set(result['plan']['historical']) | set(actual) == set(scripts), 'Historical obligations incomplete')
    require(all(r.get('exit_code') == 0 and r.get('isolated_snapshot') is True for r in rows if r.get('kind') == 'fresh'),
            'Failed/unisolated historical obligation')
    require(result['full_EXE_sha256'] == load_json(BASE, 'decomp/recovered/project.json')['original_sha256'], 'Historical EXE differs')


def maintenance_contract(old_project, project, old_ledger, ledger):
    """No installed-code change or new source credit may use this narrow route."""
    require(project == old_project, 'Maintenance requires an unchanged installed project')
    before = {k:v for k,v in old_ledger.items() if k not in ('experiments', 'experiment_verifiers')}
    after = {k:v for k,v in ledger.items() if k not in ('experiments', 'experiment_verifiers')}
    require(before == after, 'Maintenance requires unchanged accepted source and accounting')
    metadata(old_project, project, old_ledger, ledger)


def accepted_history(checked):
    # This is preservation of already accepted evidence, NOT an execution cache
    # certificate. Full history execution remains separately available below.
    baseline = checked['checkpoint']
    require(baseline == git('rev-parse', 'origin/main').decode().strip(), 'Accepted remote base changed')
    git('merge-base', '--is-ancestor', baseline, 'HEAD')
    maintenance_contract(load_json(baseline, 'decomp/recovered/project.json'),
                         load_json('HEAD', 'decomp/recovered/project.json'),
                         load_json(baseline, 'recovery/accepted.json'),
                         load_json('HEAD', 'recovery/accepted.json'))
    return dict(mode='accepted-input-preservation', checkpoint=baseline,
                scripts=checked['historical'], historical_scripts_executed=False,
                authenticated_execution_certificate=False,
                protected_inputs_digest=checked['protected_digest'])


def history(storage, cache, scripts, certify=False):
    old = checkpoint(storage)
    command([sys.executable, 'tools/recovery.py', 'setup', '--skip-venv'], old, storage/'history-setup.log')
    sys.path.insert(0, str(ROOT / 'decomp/toolchain/c3'))
    import fixed_image_cached
    import importlib
    engine = importlib.import_module('_c3_validation54.engine')
    Store = importlib.import_module('_c3_validation54.store').Store
    store = Store(cache)
    # No plaintext receipt or previous incomplete run can become a certificate.
    # Source runtime is identical at BASE by audit; all current tool/runtime bytes
    # are still part of the key, including new frontend implementation.
    runtime = engine.runtime()
    key = dict(schema=1, checkpoint=BASE, tree=tree(BASE), scripts=scripts,
               runtime=runtime, policy_sha256=SHA(Path(__file__).read_bytes()))
    identity = store.key('history80', key)
    hit = store.read(store.root/'entries/history80'/identity, 'history80', identity, key)
    if hit is None:
        require(certify, 'No authenticated history80: explicitly use --certify for a full historical run')
        def produce():
            print('policy80: full immutable historical execution', flush=True)
            command([sys.executable, 'tools/recovery_flow.py', 'execute', '--cache', str(cache),
                     '--storage', str(storage/'historical-runs'), '--workers', '1', '--allow-cold-history'],
                    old, storage/'history-execution.log')
            result = json.loads((old/'.local/flow63-execution.json').read_bytes())
            validate_history_result(result, scripts)
            command([sys.executable, 'tools/recovery.py', 'ledger', '--check'], old, storage/'history-ledger.log')
            audit(old, BASE)
            require(engine.runtime() == runtime, 'Runtime changed during historical execution')
            return result, {'execution.json.bin':ENC(result)}
        value, files, reused = store.get('history80', key, produce)
    else:
        value, files = hit
        reused = True
    validate_history_result(value, scripts)
    require(json.loads(files['execution.json.bin']) == value, 'Historical certificate payload differs')
    audit(old, BASE)
    return dict(reused=reused, checkpoint=BASE, scripts=scripts, execution_sha256=SHA(files['execution.json.bin']))


def execute(storage, cache, certify=False, maintenance=False):
    baseline_head = git('rev-parse', 'origin/main').decode().strip() if maintenance else BASE
    before = audit(baseline=baseline_head)
    logs = ROOT / '.local/policy80'
    logs.mkdir(parents=True, exist_ok=True)
    print('policy80: history and current input audit', flush=True)
    historic = accepted_history(before) if maintenance else history(storage, cache, before['historical'], certify)
    print('policy80: current full baseline', flush=True)
    command([sys.executable,'decomp/decomp.py','mixed','build','--project','recovered'], ROOT, logs/'baseline.log')
    baseline = json.loads((ROOT/'decomp/recovered/build/report.json').read_bytes())
    require(baseline['whole_file_byte_exact'] and baseline['sha256'] == before['binary_sha256'], 'Current baseline differs')
    command([sys.executable,'tools/recovery.py','ledger','--check'], ROOT, logs/'ledger.log')
    rows = []
    for script in before['fresh']:
        print('policy80: fresh ' + script, flush=True)
        out = storage / ('n-' + uuid.uuid4().hex[:8])
        require(out.resolve().parent == storage.resolve() and not out.exists(), 'Unsafe fresh workspace')
        git('worktree','add','--detach',str(out),before['head'])
        command([sys.executable,'tools/recovery.py','setup','--skip-venv'],out,logs/(out.name+'-setup.log'))
        row = command([sys.executable,script],out,logs/(out.name+'.log'))
        rows.append(dict(script=script, **row))
        # Only this run's verified owned worktree is removed; failures keep evidence.
        require(out.resolve().parent == storage.resolve() and git('rev-parse','HEAD',root=out).decode().strip() == before['head'], 'Workspace ownership changed')
        git('worktree','remove','--force',str(out))
    require([r['script'] for r in rows] == before['fresh'], 'Missing fresh obligations')
    require(audit(baseline=baseline_head) == before, 'Inputs changed during validation')
    result = dict(passed=True, complete=True, head=before['head'], audit=before,
                  historical=historic, fresh=rows, full_EXE_sha256=baseline['sha256'])
    (logs/'execution.json').write_bytes(ENC(result))
    print(json.dumps(dict(passed=True, historical=len(before['historical']), fresh=len(rows),
                          historical_mode=historic.get('mode', 'authenticated-execution'),
                          reused=historic.get('reused'))), flush=True)
    return result


def main():
    require(not sys.flags.optimize, 'Enabled assertions required')
    raw_git_environment()
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('action', choices=['audit','history','execute','validate'])
    parser.add_argument('--storage', type=Path, required=True)
    parser.add_argument('--cache', type=Path, required=True)
    parser.add_argument('--claim')
    parser.add_argument('--certify', action='store_true')
    parser.add_argument('--maintenance', action='store_true',
                        help='Preserve accepted history without replay; refuses installed-source/accounting changes')
    args = parser.parse_args()
    require(not (args.maintenance and args.certify), 'Maintenance cannot certify historical execution')
    require(not args.maintenance or args.action in ('execute', 'validate'), 'Maintenance requires execute/validate')
    storage = owned_storage(args.storage)
    cache = args.cache.resolve()
    if args.action == 'audit':
        print(json.dumps(audit(), indent=2)); return
    if args.action == 'history':
        print(json.dumps(history(storage,cache,audit()['historical'],args.certify))); return
    if args.action == 'execute':
        execute(storage,cache,args.certify,args.maintenance); return
    require(args.claim, 'Claim required')
    spec = importlib.util.spec_from_file_location('_policy80_guard', ROOT/'decomp/experiments/validation-flow-63-v3/driver.py')
    adapter = importlib.util.module_from_spec(spec); spec.loader.exec_module(adapter)
    repo = adapter.repository()(ROOT)
    repo.current(args.claim)
    original = repo.local
    token = repo.token_path(args.claim).read_bytes()
    repo.local = storage
    target = repo.token_path(args.claim)
    require(not target.exists() or target.read_bytes() == token, 'Foreign claim owner')
    target.write_bytes(token)
    script = 'tools/recovery_validate.py'
    commands = [[sys.executable,'tools/recovery.py','setup','--skip-venv'],
                [sys.executable,script,'execute','--storage',str(storage),'--cache',str(cache)]]
    if args.certify: commands[1].append('--certify')
    if args.maintenance: commands[1].append('--maintenance')
    receipt = repo.validate(args.claim, commands)
    result = json.loads((Path(receipt['worktree'])/'.local/policy80/execution.json').read_bytes())
    require(result['passed'] and result['complete'] and result['head'] == receipt['head'], 'Incomplete current execution')
    if args.maintenance:
        require(result['audit']['checkpoint'] == receipt['remote_base'], 'Maintenance must preserve the validated remote base')
    (original/(args.claim+'.validation.json')).write_bytes((storage/(args.claim+'.validation.json')).read_bytes())
    print(json.dumps(dict(passed=True,head=receipt['head'],historical=len(result['audit']['historical']),fresh=len(result['fresh']))))


if __name__ == '__main__':
    main()
