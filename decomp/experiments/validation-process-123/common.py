"""Process123 primitives. No source checker or frozen proof is changed."""
from contextlib import contextmanager
import hashlib
import importlib.util
import json
import os
from pathlib import Path
import stat
import subprocess
import sys
import threading
import time

ROOT = Path(__file__).resolve().parents[3]
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(ROOT / 'tools'))


def load(name, path):
    spec = importlib.util.spec_from_file_location(name, path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


legacy = load('_process123_catalog122', ROOT / 'decomp/experiments/validation-catalog-122/runner.py')
p, require, sha = legacy.p, legacy.require, legacy.sha
cache_module = load('_process123_store54', ROOT / 'decomp/experiments/validation-cache-54/store.py')
cache_inputs = load('_process123_inputs54', ROOT / 'decomp/experiments/validation-cache-54/inputs.py')
ENC = lambda value: (json.dumps(value, sort_keys=True, indent=2) + '\n').encode()
GIT_LOCK = threading.RLock()


class Timings:
    def __init__(self):
        self.rows = []
        self.lock = threading.Lock()

    @contextmanager
    def span(self, phase, **metadata):
        start = time.perf_counter()
        ok = False
        try:
            yield
            ok = True
        finally:
            with self.lock:
                self.rows.append(dict(phase=phase, seconds=time.perf_counter()-start,
                                      passed=ok, **metadata))

    def write(self, path):
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_bytes(ENC(dict(schema=123, clock='wall/perf_counter',
                                 overlapping_spans_are_not_additive=True, spans=self.rows)))


def common_root(root):
    value = p.git('rev-parse', '--path-format=absolute', '--git-common-dir', root=root)
    result = Path(value.decode().strip()).resolve().parent
    Path(root).resolve().relative_to(result)
    return result


def owned_state(path, repository):
    path = Path(path).absolute()
    repository = Path(repository).resolve()
    require(path.resolve() == path and path.is_relative_to(repository / '.local'),
            'Process state must be an unlinked directory in the owned workspace .local')
    for parent in [path, *path.parents]:
        if parent.exists():
            require(not parent.is_symlink() and not (getattr(parent.lstat(), 'st_file_attributes', 0) & 0x400),
                    'Linked process state')
        if parent == repository:
            break
    expected = dict(schema=123, purpose='owned-recovery-process', repository=str(repository))
    if path.exists():
        marker = path / 'process-owner.json'
        require(marker.is_file() and json.loads(marker.read_bytes()) == expected, 'Foreign process state')
    else:
        path.mkdir(parents=True)
        (path / 'process-owner.json').write_bytes(ENC(expected))
    return path


def command(args, root, log, timings, phase):
    with timings.span(phase, command=[str(a) for a in args], cwd=str(root)):
        return legacy.original_command(args, root, log)


def environment_fingerprint():
    # Preserve the existing cache's complete environment contract. Never discard
    # extra variables merely to manufacture a hit.
    return dict(environment=cache_inputs.environment(), runtime=cache_inputs.python_runtime())


def environment_inventory():
    return {name: sha(value.encode()) for name, value in sorted(os.environ.items())
            if name != 'CODEX_TOOL_CALL_ID'}


def expanded_manifest_digest(root, head, parts, signatures, raw, verified):
    # A session can span multiple commits. The Git identity and actual SHA256
    # of every part, plus the physical generated file, delimit this reuse.
    key = (tuple(sorted(signatures)), sha(raw))
    if key not in verified:
        manifest = legacy.manifest
        disk, _ = manifest.unpack(parts.__getitem__)
        expected = manifest.canonical(disk)
        require(expected == manifest.canonical(manifest.load_git(root, head)), 'Worker bundle differs')
        require(expected == manifest.canonical(manifest.parse(raw)), 'Generated worker manifest differs')
        verified[key] = sha(expected)
    return verified[key]


def snapshot_file(root, name, checked):
    """Check every leaf and its ancestors. Directory checks expire after each scan."""
    relative = Path(name)
    require(relative.parts and not relative.anchor and '..' not in relative.parts, 'Unsafe input path')
    target = root / relative
    path = target
    while path not in checked:
        info = path.lstat()
        require(not stat.S_ISLNK(info.st_mode) and not (getattr(info, 'st_file_attributes', 0) & 0x400),
                'Linked input: ' + name)
        if path != target:
            checked.add(path)
        if path == root:
            break
        path = path.parent
    return target


def working_snapshot(root, head, tracked, timings, phase, verified=None, blob_ids=None):
    """Hash actual bytes, including compiler/libs. Do not trust size or mtime."""
    result = {}
    checked = set()
    parts = {}
    signatures = []
    prefix = 'decomp/recovered/'
    index = prefix + legacy.manifest.INDEX
    directory = prefix + legacy.manifest.DIRECTORY + '/'
    with timings.span(phase, files=len(tracked)):
        for name, identity in tracked.items():
            data = snapshot_file(root, name, checked).read_bytes()
            if name in legacy.old.DOCS:
                continue
            digest = sha(data)
            # Only a prior full Git check in this pool populates this mapping.
            # A different worker still has to reproduce the SHA-256 from fresh bytes.
            if blob_ids is None or blob_ids.get(digest) != identity:
                blob = hashlib.sha1(b'blob ' + str(len(data)).encode() + b'\0')
                blob.update(data)
                require(blob.hexdigest() == identity, 'Worker input differs from committed snapshot: ' + name)
                if blob_ids is not None:
                    blob_ids[digest] = identity
            result[name] = digest
            if name == index or name.startswith(directory):
                parts[name[len(prefix):]] = data
                signatures.append((name, identity, result[name]))
        project = root / 'decomp/recovered/project.json'
        if project.exists():
            name = 'decomp/recovered/project.json'
            raw = snapshot_file(root, name, checked).read_bytes()
            if index in tracked:
                result[name] = expanded_manifest_digest(root, head, parts, signatures, raw,
                                                       verified if verified is not None else {})
            else:
                expanded = legacy.manifest.canonical(legacy.manifest.parse(raw))
                require(name in tracked and expanded == legacy.manifest.canonical(
                        legacy.manifest.load_git(root, head)), 'Worker monolithic manifest differs')
                result[name] = sha(expanded)
        native = root / 'decomp/game/cossacks.exe'
        if native.exists():
            result['decomp/game/cossacks.exe'] = sha(native.read_bytes())
    return sha(ENC(result))


def driver_inventory():
    return {path.name: sha(path.read_bytes()) for path in sorted(HERE.glob('*.py'))}
