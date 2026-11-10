"""Historical execution cache: key the immutable producer, not today's frontend."""
import importlib.util
import hashlib
import inspect
import json
import subprocess
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
LEGACY_POLICY_SHA = '6a472ca69e4d0b75f890ba6c1d7955fcd730b0f5e4842f78c9512fa3306a542e'
PROBE = """import sys,json,importlib
from pathlib import Path
sys.path.insert(0,str(Path.cwd()/'decomp/toolchain/c3'))
import fixed_image_cached
print(json.dumps(importlib.import_module('_c3_validation54.engine').runtime(),sort_keys=True))
"""


def runtime(old):
    # New process: no current-checkout module can survive in sys.modules.
    return json.loads(subprocess.check_output([sys.executable, '-c', PROBE], cwd=old))


def store_class(old):
    # The authenticated format is read from the audited historical checkout too.
    spec = importlib.util.spec_from_file_location('_history85_store',
        old/'decomp/experiments/validation-cache-54/store.py')
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module.Store


def contract(p):
    # All policy functions reachable by this producer. Current execute/main and
    # maintenance routing cannot invalidate an old execution; proof rules can.
    names = ('checkpoint', 'audit', 'tree', 'git', 'require', 'compare_trees',
             'allowed_addition', 'metadata', 'load_json', 'command',
             'validate_history_result', 'ENC', 'SHA')
    digest = lambda value: hashlib.sha256(value).hexdigest()
    return dict(helper_sha256=digest(Path(__file__).read_bytes()),
                functions={name:digest(inspect.getsource(getattr(p, name)).encode()) for name in names},
                documents=sorted(p.DOCS), additions=sorted(p.NEW_FILES))


def key(p, old, scripts, actual_runtime):
    return dict(schema=2, checkpoint=p.BASE, tree=p.tree(p.BASE),
                directory=str(old.resolve()), scripts=scripts,
                runtime=actual_runtime, contract=contract(p))


def compatible_runtime(legacy, actual):
    # The old producer ran in this same immutable checkout, but inventoried the
    # current checkout. All actual historical implementation bytes must occur
    # unchanged in that signed inventory. Extra current files were not executed.
    if not isinstance(legacy, dict) or not isinstance(actual, dict) or set(legacy) != set(actual):
        return False
    if not isinstance(legacy.get('implementation'), dict) or not isinstance(actual.get('implementation'), dict):
        return False
    if any(legacy[k] != actual[k] for k in actual if k != 'implementation'):
        return False
    return all(legacy['implementation'].get(k) == v for k,v in actual['implementation'].items())


def legacy_certificate(p, store, expected):
    folder = store.root/'entries/history80'
    if not folder.exists():
        return None
    for entry in sorted(folder.iterdir()):
        if not entry.is_dir() or entry.is_symlink():
            continue
        try:
            inputs = json.loads((entry/'receipt.json').read_bytes())['payload']['inputs']
            if set(inputs) != {'schema','checkpoint','tree','scripts','runtime','policy_sha256'}:
                continue
            if inputs['schema'] != 1 or inputs['policy_sha256'] != LEGACY_POLICY_SHA:
                continue
            if any(inputs[k] != expected[k] for k in ('checkpoint','tree','scripts')):
                continue
            if not compatible_runtime(inputs['runtime'], expected['runtime']):
                continue
            identity = store.key('history80', inputs)
            if entry.name != identity:
                continue
            hit = store.read(entry, 'history80', identity, inputs)
            if hit is None:
                continue
            value, files = hit
            p.validate_history_result(value, expected['scripts'])
            p.require(json.loads(files['execution.json.bin']) == value, 'Legacy payload differs')
            return value, files, identity
        except (ValueError, KeyError, TypeError, OSError):
            continue
    return None


def history(p, storage, cache, scripts, certify=False):
    old = p.checkpoint(storage)
    p.command([sys.executable,'tools/recovery.py','setup','--skip-venv'], old, storage/'history-setup.log')
    actual_runtime = runtime(old)
    inputs = key(p, old, scripts, actual_runtime)
    store = store_class(old)(cache)
    identity = store.key('history85', inputs)
    hit = store.read(store.root/'entries/history85'/identity, 'history85', identity, inputs)
    promoted = None
    if hit is None:
        previous = legacy_certificate(p, store, inputs)
        p.require(previous is not None or certify,
                  'No authenticated historical certificate: explicitly use --certify for a full historical run')
        def produce():
            if previous is not None:
                value, files, _ = previous
                return value, files
            print('history85: full immutable historical execution', flush=True)
            p.command([sys.executable,'tools/recovery_flow.py','execute','--cache',str(cache),
                       '--storage',str(storage/'historical-runs'),'--workers','1','--allow-cold-history'],
                      old, storage/'history-execution.log')
            value = json.loads((old/'.local/flow63-execution.json').read_bytes())
            p.validate_history_result(value, scripts)
            p.command([sys.executable,'tools/recovery.py','ledger','--check'], old, storage/'history-ledger.log')
            p.audit(old, p.BASE)
            p.require(runtime(old) == actual_runtime, 'Historical runtime changed during execution')
            return value, {'execution.json.bin':p.ENC(value)}
        # Promotion preserves an authenticated complete execution, never a raw log.
        value, files, reused = store.get('history85', inputs, produce)
        if previous is not None:
            promoted = previous[2]
    else:
        value, files = hit
        reused = True
    p.validate_history_result(value, scripts)
    p.require(json.loads(files['execution.json.bin']) == value, 'Historical payload differs')
    p.audit(old, p.BASE)
    p.require(runtime(old) == actual_runtime, 'Historical runtime changed during reuse')
    return dict(reused=reused, promoted_from_history80=promoted, checkpoint=p.BASE,
                scripts=scripts, execution_sha256=p.SHA(files['execution.json.bin']),
                cache_schema=2, runtime_scope='immutable-checkpoint')
