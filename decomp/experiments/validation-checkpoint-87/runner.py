"""Authenticated append-only source86 checkpoint; retain the policy80 proof rules."""
import importlib.util
import json
import sys
import uuid
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
HERE = Path(__file__).resolve().parent
BASE = '7d43778cbbf3def56514a30958116304a12c65db'
FRONTEND = 'tools/recovery_validate.py'
VERIFY = 'decomp/experiments/validation-checkpoint-87/verify.py'
REPORT = 'decomp/experiments/validation-checkpoint-87/proof.json'
sys.path.insert(0, str(ROOT/'decomp/experiments/validation-policy-80'))
import policy as p


def load(name, path):
    spec = importlib.util.spec_from_file_location(name, path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def implementation():
    paths = [*HERE.glob('*.py'), HERE/'README.md', ROOT/FRONTEND]
    return {q.relative_to(ROOT).as_posix():p.SHA(q.read_bytes()) for q in sorted(paths)}


def audit():
    p.require(implementation() == json.loads((HERE/'inputs-sha256.json').read_bytes()),
              'Checkpoint87 implementation changed')
    before = p.audit()
    old = p.tree(BASE)
    current = p.tree('HEAD')
    # One explicitly inventoried frontend changes routing, never a proof rule.
    compared = dict(current)
    compared[FRONTEND] = old[FRONTEND]
    p.compare_trees(old, compared)
    historical = p.metadata(p.load_json(BASE,'decomp/recovered/project.json'),
                            p.load_json('HEAD','decomp/recovered/project.json'),
                            p.load_json(BASE,'recovery/accepted.json'),
                            p.load_json('HEAD','recovery/accepted.json'))
    fresh = sorted(set(before['required']) - set(historical))
    p.require(VERIFY in fresh, 'Checkpoint87 verifier must remain fresh')
    ledger = p.load_json('HEAD','recovery/accepted.json')
    p.require(ledger['experiment_verifiers'].get(REPORT) == VERIFY,
              'Missing checkpoint87 verifier assignment')
    return before, historical, fresh


def validate_certificate(value, expected, binary):
    p.require(value.get('passed') is True and value.get('complete') is True
              and value.get('head') == BASE, 'Incomplete/wrong checkpoint87 execution')
    checked = value['audit']
    p.require(checked['required'] == expected, 'Checkpoint87 required set differs')
    parent = value['historical']
    p.require(parent.get('cache_schema') == 2 and parent.get('checkpoint') == p.BASE
              and parent.get('scripts') == checked['historical']
              and len(parent.get('execution_sha256','')) == 64,
              'Unauthenticated checkpoint87 historical parent')
    rows = value['fresh']
    p.require([q.get('script') for q in rows] == checked['fresh']
              and len({q.get('script') for q in rows}) == len(rows),
              'Missing/duplicate checkpoint87 obligation')
    p.require(set(checked['historical']).isdisjoint(checked['fresh'])
              and sorted(set(checked['historical']) | set(checked['fresh'])) == expected,
              'Incomplete checkpoint87 obligation partition')
    p.require(all(q.get('exit_code') == 0 and len(q.get('output_sha256','')) == 64 for q in rows),
              'Failed checkpoint87 obligation')
    p.require(value.get('full_EXE_sha256') == binary, 'Checkpoint87 baseline differs')


def checkpoint(storage):
    old = storage/'checkpoint87'
    if not old.exists():
        p.git('worktree','add','--detach',str(old),BASE)
    p.require(p.git('rev-parse','HEAD',root=old).decode().strip() == BASE,
              'Checkpoint87 checkout HEAD changed')
    p.command([sys.executable,'tools/recovery.py','setup','--skip-venv'],old,storage/'checkpoint87-setup.log')
    p.audit(old,BASE)
    return old


def history(storage, cache, expected, certify=False):
    old = checkpoint(storage)
    helper = load('_checkpoint87_runtime', ROOT/'decomp/experiments/validation-history-85/cache.py')
    runtime = helper.runtime(old)
    inputs = dict(schema=1, checkpoint=BASE, tree=p.tree(BASE), directory=str(old.resolve()),
                  scripts=expected, runtime=runtime, implementation=implementation())
    store = helper.store_class(old)(cache)
    identity = store.key('checkpoint87',inputs)
    hit = store.read(store.root/'entries/checkpoint87'/identity,'checkpoint87',identity,inputs)
    binary = p.load_json(BASE,'recovery/accepted.json')['binary_sha256']
    if hit is None:
        p.require(certify, 'No authenticated checkpoint87: explicitly certify once; plaintext receipts are not imported')
        def produce():
            print('checkpoint87: certifying immutable source86 once',flush=True)
            # The original unmodified source86 CLI executes all 13 obligations
            # in isolated snapshots, authenticated source78, full EXE and ledger.
            p.command([sys.executable,FRONTEND,'execute','--storage',str(storage),'--cache',str(cache)],
                      old,storage/'checkpoint87-certify.log')
            value = json.loads((old/'.local/policy80/execution.json').read_bytes())
            validate_certificate(value,expected,binary)
            p.audit(old,BASE)
            p.require(helper.runtime(old) == runtime,'Checkpoint87 runtime changed during certification')
            return value, {'execution.json.bin':p.ENC(value)}
        value,files,reused = store.get('checkpoint87',inputs,produce)
    else:
        value,files = hit
        reused = True
    validate_certificate(value,expected,binary)
    p.require(json.loads(files['execution.json.bin']) == value,'Checkpoint87 payload differs')
    p.audit(old,BASE)
    p.require(helper.runtime(old) == runtime,'Checkpoint87 runtime changed during reuse')
    return dict(mode='authenticated-checkpoint87',checkpoint=BASE,scripts=expected,reused=reused,
                execution_sha256=p.SHA(files['execution.json.bin']),cache_schema=1,
                historical_scripts_executed_this_run=not reused)


def execute(storage, cache, certify=False, maintenance=False):
    if maintenance:
        return ORIGINAL_EXECUTE(storage,cache,certify,maintenance)
    before,historical,fresh = audit()
    logs = ROOT/'.local/policy80'
    logs.mkdir(parents=True,exist_ok=True)
    historic = history(storage,cache,historical,certify)
    p.command([sys.executable,'decomp/decomp.py','mixed','build','--project','recovered'],ROOT,logs/'baseline.log')
    baseline = json.loads((ROOT/'decomp/recovered/build/report.json').read_bytes())
    p.require(baseline['whole_file_byte_exact'] and baseline['sha256'] == before['binary_sha256'],
              'Current baseline differs')
    p.command([sys.executable,'tools/recovery.py','ledger','--check'],ROOT,logs/'ledger.log')
    rows = []
    for script in fresh:
        print('checkpoint87: fresh '+script,flush=True)
        out = storage/('n-'+uuid.uuid4().hex[:8])
        p.require(out.resolve().parent == storage.resolve() and not out.exists(),'Unsafe fresh workspace')
        p.git('worktree','add','--detach',str(out),before['head'])
        p.command([sys.executable,'tools/recovery.py','setup','--skip-venv'],out,logs/(out.name+'-setup.log'))
        row = p.command([sys.executable,script],out,logs/(out.name+'.log'))
        rows.append(dict(script=script,**row))
        p.require(out.resolve().parent == storage.resolve() and
                  p.git('rev-parse','HEAD',root=out).decode().strip() == before['head'],'Workspace ownership changed')
        p.git('worktree','remove','--force',str(out))
    p.require([q['script'] for q in rows] == fresh,'Missing fresh obligations')
    p.require(audit() == (before,historical,fresh),'Inputs changed during validation')
    result = dict(passed=True,complete=True,head=before['head'],audit=before,historical=historic,
                  fresh=rows,full_EXE_sha256=baseline['sha256'],
                  checkpoint_historical_count=len(historical),fresh_count=len(fresh))
    (logs/'execution.json').write_bytes(p.ENC(result))
    print(json.dumps(dict(passed=True,historical=len(historical),fresh=len(rows),reused=historic['reused'])),flush=True)
    return result


ORIGINAL_EXECUTE = p.execute


def main():
    # Keep the official guard, receipt checks, maintenance mode and CLI intact.
    # execute/main are outside history85's immutable producer contract.
    p.execute = execute
    p.main()


if __name__ == '__main__':
    main()
