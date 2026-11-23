"""Coverage map build with batched Git blob reads: the unchanged semantic-coverage-map/build.py.

    python decomp/experiments/checkpoint-speed-20261124/map_speed.py OUTPUT [build.py arguments ...]

The daily history (docs/recovery-progress-history/collect.py) reads every manifest part at every
snapshot with `git show REV:PATH`, one process each: about 1,900 processes and 75 s of a 94 s map
build. This wrapper answers `git show REV:PATH` from one `git cat-file --batch` process when the object
is a blob: the same bytes `git show` prints for a blob, since no textconv applies without --textconv.
Anything else (trees, missing objects, other commands) runs the original subprocess, so output and
errors are unchanged.

Snapshot cache. `collect.History.snapshot(commit)` is a pure function of the commit's objects and the
collector code. Its result (a flat dict of counts and formatted percentages) is stored under the
commit hash and the SHA-256 of collect.py and tools/project_manifest.py in the main checkout's
.local/map-snapshots, so the prepare step computes the HEAD snapshot once and the checkpoint reads it.
Past days already come from the committed daily.csv rows, which the collector reuses by commit.
"""
import hashlib
import importlib.util
import json
import os
import runpy
import subprocess
import sys
import threading
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
BUILD = ROOT / 'decomp/experiments/semantic-coverage-map/build.py'
STATS = dict(batched=0, fallback=0, snapshot_hits=0, snapshot_misses=0)
VERSION = 'map-snapshot-cache-v1'


class CatFile:
    def __init__(self, cwd):
        self.proc = subprocess.Popen(['git', 'cat-file', '--batch'], cwd=cwd, stdin=subprocess.PIPE,
                                     stdout=subprocess.PIPE)
        self.lock = threading.Lock()

    def blob(self, spec):
        if '\n' in spec:
            return None
        with self.lock:
            self.proc.stdin.write(spec.encode('utf-8') + b'\n')
            self.proc.stdin.flush()
            header = self.proc.stdout.readline().rstrip(b'\n').split(b' ')
            if len(header) != 3:  # "<spec> missing" or ambiguous
                return None
            _, kind, size = header
            data = self.proc.stdout.read(int(size))
            self.proc.stdout.read(1)  # trailing LF
        return data if kind == b'blob' else None


_original = subprocess.check_output
_readers = {}


def check_output(args, *a, **k):
    if (isinstance(args, (list, tuple)) and len(args) == 3 and args[0] == 'git' and args[1] == 'show'
            and ':' in str(args[2]) and not a and set(k) <= {'cwd'}):
        cwd = str(Path(k.get('cwd') or '.').resolve())
        reader = _readers.get(cwd) or _readers.setdefault(cwd, CatFile(cwd))
        data = reader.blob(str(args[2]))
        if data is not None:
            STATS['batched'] += 1
            return data
    STATS['fallback'] += 1
    return _original(args, *a, **k)


def snapshot_store():
    common = _original(['git', 'rev-parse', '--path-format=absolute', '--git-common-dir'], cwd=str(ROOT)).decode().strip()
    folder = Path(common).parent / '.local/map-snapshots'
    folder.mkdir(parents=True, exist_ok=True)
    # line endings normalized: checkouts differ in CRLF/LF, the code does not
    code = hashlib.sha256(b''.join((ROOT / p).read_bytes().replace(b'\r\n', b'\n') for p in (
        'docs/recovery-progress-history/collect.py', 'tools/project_manifest.py'))).hexdigest()
    return folder, code


def cache_snapshots(module):
    folder, code = snapshot_store()
    original = module.History.snapshot
    if getattr(original, 'map_speed', None):
        return

    def snapshot(self, commit):
        commit = str(commit)
        if len(commit) != 40 or not all(c in '0123456789abcdef' for c in commit):
            return original(self, commit)  # only full commit hashes name an immutable input
        path = folder / f'{commit}-{code[:16]}.json'
        if path.is_file():
            stored = json.loads(path.read_text(encoding='utf-8'))
            if stored.get('version') == VERSION and stored.get('commit') == commit and stored.get('code') == code:
                STATS['snapshot_hits'] += 1
                return stored['snapshot']
        value = original(self, commit)
        STATS['snapshot_misses'] += 1
        tmp = path.with_suffix('.tmp%d' % os.getpid())
        tmp.write_text(json.dumps(dict(version=VERSION, commit=commit, code=code, snapshot=value)), encoding='utf-8')
        os.replace(tmp, path)
        return value
    snapshot.map_speed = True
    module.History.snapshot = snapshot


_spec_from_file_location = importlib.util.spec_from_file_location


def spec_from_file_location(name, location, *a, **k):
    spec = _spec_from_file_location(name, location, *a, **k)
    if spec is not None and Path(str(location)).resolve() == (ROOT / 'docs/recovery-progress-history/collect.py').resolve():
        loader = spec.loader
        exec_module = loader.exec_module

        def exec_and_cache(module):
            exec_module(module)
            cache_snapshots(module)
        loader.exec_module = exec_and_cache
    return spec


def main():
    subprocess.check_output = check_output
    importlib.util.spec_from_file_location = spec_from_file_location
    sys.argv = [str(BUILD), *sys.argv[1:]]
    sys.path.insert(0, str(BUILD.parent))  # as when Python runs build.py directly
    try:
        runpy.run_path(str(BUILD), run_name='__main__')
    finally:
        for reader in _readers.values():
            reader.proc.stdin.close()
            reader.proc.wait()
        print('map_speed', STATS, flush=True)


if __name__ == '__main__':
    main()
