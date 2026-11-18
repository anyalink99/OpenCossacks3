"""Bounded reporting-tool migration over the unchanged Process123 checkpoint."""
import importlib.util
from functools import lru_cache
import hashlib
import io
import json
from pathlib import Path
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[3]
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(ROOT / 'decomp/experiments/validation-process-123'))
spec = importlib.util.spec_from_file_location('_tooling124_process',
    ROOT / 'decomp/experiments/validation-process-123/runner.py')
process = importlib.util.module_from_spec(spec)
spec.loader.exec_module(process)
legacy = process.legacy
p, require, sha = process.p, process.require, process.sha
SCRIPT = HERE.relative_to(ROOT).as_posix() + '/runner.py'
INVENTORY = HERE / 'reviewed-inputs.json'
ACTION = 'decomp/experiments/action-dispatch-20261117/validate.py'
ACTION_PINS = 'decomp/experiments/action-dispatch-20261117/validation-inputs.json'
original_compare = legacy.original_compare
original_pins = legacy.old.pins
original_audit = legacy.audit


@lru_cache(maxsize=2)
def historical_pin_paths(root, objects):
    """Read immutable committed pin inventories once per set of Git blob IDs."""
    if not objects:
        return {}
    request = ''.join(oid+'\n' for oid in objects).encode('ascii')
    result = subprocess.run(['git', 'cat-file', '--batch'], cwd=root, input=request,
                            capture_output=True, check=True)
    stream = io.BytesIO(result.stdout)
    pins = {}
    for oid in objects:
        header = stream.readline().split()
        require(len(header) == 3 and header[:2] == [oid.encode('ascii'), b'blob']
                and header[2].isdigit(), 'Invalid historical Git blob header: ' + oid)
        raw = stream.read(int(header[2]))
        require(len(raw) == int(header[2]) and stream.read(1) == b'\n',
                'Truncated historical pin inventory: ' + oid)
        require(hashlib.sha1(b'blob '+header[2]+b'\0'+raw).hexdigest() == oid,
                'Historical pin blob identity changed: ' + oid)
        entries = json.loads(raw)
        require(isinstance(entries, dict), 'Unsupported historical pin inventory: ' + oid)
        pins[oid] = frozenset(entries) | frozenset('decomp/' + key for key in entries)
    require(not stream.read(1), 'Unexpected trailing historical pin data')
    return pins


def reviewed(previous, current, entries):
    """Accept only the reviewed before/after identities, never a path exemption."""
    for name, row in entries.items():
        require(current.get(name) == row['after'], 'Unreviewed tooling input: ' + name)
        require(previous.get(name) in (row['before'], row['after']),
                'Unexpected tooling base: ' + name)
    keep = lambda mapping: {k: v for k, v in mapping.items() if k not in entries}
    original_compare(keep(previous), keep(current))


def compare(previous, current):
    entries = json.loads(INVENTORY.read_bytes())['files']
    # Catalog122 already handles its own migration paths. Validate their exact
    # identities in audit(), and remove only entries visible at this inner layer.
    reviewed(previous, current, {k: v for k, v in entries.items()
                                if k in previous or k in current})


def root_pins(root, script, tracked, checked=None):
    if script != ACTION:
        return original_pins(root, script, tracked, checked)
    require(ACTION_PINS in tracked, 'Uncommitted root pin inventory')
    raw = legacy.old.safe_file(root, ACTION_PINS, checked).read_bytes()
    entries = json.loads(raw)
    require(isinstance(entries, dict) and entries and script in entries,
            'Incomplete root pin inventory')
    for name, digest in entries.items():
        if name == 'decomp/game/cossacks.exe':
            # setup materializes this one copy from the committed baseline.
            source = 'decomp/recovered/build/cossacks.exe'
            require(source in tracked and 'recovery/accepted.json' in tracked,
                    'Missing committed reference provenance')
            ledger = json.loads(legacy.old.safe_file(root, 'recovery/accepted.json', checked).read_bytes())
            require(digest == ledger['binary_sha256'] ==
                    sha(legacy.old.safe_file(root, source, checked).read_bytes()),
                    'Materialized reference differs from committed baseline')
        else:
            require(name in tracked, 'Uncommitted pinned input: ' + name)
        require(sha(legacy.old.safe_file(root, name, checked).read_bytes()) == digest,
                'Proof pin mismatch: ' + name)
    initial = json.loads(legacy.old.safe_file(root,
        str(Path(script).parent / 'inputs-sha256.json'), checked).read_bytes())
    require(all(entries.get(name) == digest for name, digest in initial.items()),
            'Original proof pins not preserved')
    return dict(manifest=ACTION_PINS, sha256=sha(raw), count=len(entries))


def audit(root, base, head):
    inventory = json.loads(INVENTORY.read_bytes())
    previous, current = p.tree(base, root), p.tree(head, root)
    for name, row in inventory['files'].items():
        require(current.get(name) == row['after'] and
                previous.get(name) in (row['before'], row['after']),
                'Unreviewed tooling transition: ' + name)
    changed = {name for name in inventory['files']
               if name in previous and previous[name] != current[name]}
    # A migration cannot silently invalidate a historical pinned proof input.
    manifests = [name for name in previous if name.endswith('/inputs-sha256.json')
                 or name.endswith('/validation-inputs.json')]
    pinned = historical_pin_paths(root, tuple(sorted({previous[name] for name in manifests})))
    for name in manifests:
        require(not changed & pinned[previous[name]], 'Migration changes historical proof pins: ' + name)
    result = original_audit(root, base, head)
    result['tooling_migration'] = dict(schema=124,
        inventory_sha256=sha(INVENTORY.read_bytes()),
        reviewed_files=len(inventory['files']), historical_pin_manifests=len(manifests))
    return result


legacy.original_compare = compare
legacy.old.pins = root_pins
legacy.audit = audit
legacy.TESTS = (*legacy.TESTS,
    'tools/test_candidate_evidence.py', 'tools/test_native_catalog_cli.py',
    'tools/test_proof_diagnostics.py', 'tools/test_recovery_attempt.py',
    'tools/test_recovery_investigation.py',
    'decomp/experiments/recovery-measurement-20261117/test_recovery_measure.py',
    'decomp/experiments/validation-tooling-124/test_migration.py')
process.SCRIPT = legacy.old.SCRIPT = SCRIPT

if __name__ == '__main__':
    process.main()
