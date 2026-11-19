"""Bounded audit control on raw tracked Git blobs, without a proof or EXE build."""
import argparse
import ast
from collections import defaultdict
from concurrent.futures import ThreadPoolExecutor
import json
from pathlib import Path
from statistics import median
import subprocess
import sys
import tempfile
from threading import Barrier, Lock
from time import perf_counter

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path.insert(0, str(HERE.parent / 'recovery-iteration-126'))
from runner import process
import common
from timing import Timings

TREE = '2ad313820c6337c0f5df3462cf016f669645cc33'
BASELINE = 'bdee61f3'
COMMON = 'decomp/experiments/validation-process-123/common.py'


def previous_snapshot():
    raw = subprocess.check_output(['git', 'show', BASELINE + ':' + COMMON], cwd=ROOT)
    module = ast.parse(raw)
    module.body = [node for node in module.body if isinstance(node, ast.FunctionDef)
                   and node.name == 'working_snapshot']
    scope = dict(vars(common))
    exec(compile(module, '<archived working_snapshot>', 'exec'), scope)
    return scope['working_snapshot']


def fixture(parent, copies):
    tracked = process.p.tree(TREE, ROOT)
    roots = [parent / str(i) for i in range(copies)]
    # All names belong to the trusted pinned tree. Write regular independent
    # files; later mutation tests must not propagate to sibling workers.
    dirs = {Path(name).parent for name in tracked}
    for root in roots:
        for directory in dirs:
            (root / directory).mkdir(parents=True, exist_ok=True)
    total = 0
    with subprocess.Popen(['git', 'cat-file', '--batch'], cwd=ROOT, stdin=subprocess.PIPE,
                          stdout=subprocess.PIPE) as git:
        for name, oid in tracked.items():
            git.stdin.write((oid + '\n').encode())
            git.stdin.flush()
            actual, kind, size = git.stdout.readline().split()
            if actual.decode() != oid or kind != b'blob':
                raise ValueError('Bad fixture object: ' + name)
            data = git.stdout.read(int(size))
            if len(data) != int(size) or git.stdout.read(1) != b'\n':
                raise ValueError('Truncated fixture object')
            for root in roots:
                (root / name).write_bytes(data)
            total += len(data)
        git.stdin.close()
    if git.returncode:
        raise ValueError('Fixture setup failed')
    manifest = process.legacy.manifest
    expanded = manifest.encode(manifest.load_git(ROOT, TREE))
    native = (roots[0] / 'decomp/recovered/build/cossacks.exe').read_bytes()
    for root in roots:
        (root / 'decomp/recovered/project.json').write_bytes(expanded)
        game = root / 'decomp/game'
        game.mkdir(exist_ok=True)
        (game / 'cossacks.exe').write_bytes(native)
    return roots, tracked, total


def profile_scan(fn, root, tracked, optimized):
    # Instrument one warm scan separately. Exclude nested calls from the parent
    # category. Full-command A/B samples below run without these wrappers.
    from unittest.mock import patch
    from contextlib import ExitStack
    import hashlib
    from types import FunctionType, SimpleNamespace
    totals = defaultdict(float)
    calls = defaultdict(int)
    nested = []
    def instrument(key, original):
        def measured(*args, **kwargs):
            t = perf_counter()
            calls[key] += 1
            nested.append(0.0)
            try:
                return original(*args, **kwargs)
            finally:
                elapsed = perf_counter() - t
                totals[key] += elapsed - nested.pop()
                if nested:
                    nested[-1] += elapsed
        return measured
    ns = dict(fn.__globals__)
    scan = FunctionType(fn.__code__, ns, fn.__name__, fn.__defaults__)
    caches = ({}, {}) if optimized else ({},)
    scan(root, TREE, tracked, Timings(), 'warm', *caches)
    with ExitStack() as stack:
        if optimized:
            ns['snapshot_file'] = instrument('path_validation', ns['snapshot_file'])
        else:
            stack.enter_context(patch.object(common.legacy.old, 'safe_file',
                                         instrument('path_validation', common.legacy.old.safe_file)))
        stack.enter_context(patch.object(Path, 'read_bytes', instrument('open_read_close', Path.read_bytes)))
        stack.enter_context(patch.dict(ns, dict(hashlib=SimpleNamespace(sha1=instrument('git_sha1', hashlib.sha1)),
            sha=instrument('sha256', ns['sha']),
            expanded_manifest_digest=instrument('manifest', ns['expanded_manifest_digest']))))
        start = perf_counter()
        signature = scan(root, TREE, tracked, Timings(), 'profile', *caches)
        wall = perf_counter() - start
    return dict(wall_s=wall, seconds=dict(totals), calls=dict(calls),
                other_s=wall-sum(totals.values()), signature=signature)


def control(roots, tracked, snapshot, optimized):
    timings = Timings()
    manifests = {}
    lock = Lock()
    gate = Barrier(4)
    waits = []
    class MeasuredLock:
        def __enter__(self):
            start = perf_counter()
            lock.acquire()
            waits.append(perf_counter()-start)
        def __exit__(self, *exc):
            lock.release()
    pool = process.Workers.__new__(process.Workers)
    pool.snapshot_lock = MeasuredLock()
    pool.timings = timings
    pool.verified_manifests = manifests
    pool.verified_blob_ids = {}
    def scan(root, phase):
        if optimized:
            return pool.snapshot(root, TREE, tracked, phase)
        with pool.snapshot_lock:
            return snapshot(root, TREE, tracked, timings, phase, manifests)
    def lane(root):
        gate.wait()
        for phase in ('worker_inputs_before', 'worker_inputs_after'):
            if scan(root, phase) != parent:
                raise ValueError('Worker audit digest differs')
    start = perf_counter()
    parent = scan(roots[0], 'parent_snapshot_hash')
    with ThreadPoolExecutor(max_workers=4) as workers:
        list(workers.map(lane, roots[1:]))
    if scan(roots[0], 'parent_snapshot_after') != parent:
        raise ValueError('Parent audit digest differs')
    return dict(wall_s=perf_counter()-start, signature=parent, scans=len(waits), sum_lock_wait_s=sum(waits),
                sum_scan_s=sum(r['seconds'] for r in timings.rows))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--profile', choices=['before', 'after'], nargs='?', const='before')
    parser.add_argument('--output', type=Path, required=True)
    args = parser.parse_args()
    old = previous_snapshot()
    scratch = (ROOT / '.local').resolve()
    with tempfile.TemporaryDirectory(prefix='snapshot-audit-', dir=scratch) as tmp:
        directory = Path(tmp).resolve()
        if directory.parent != scratch:
            raise ValueError('Unexpected fixture location')
        roots, tracked, size = fixture(directory, 1 if args.profile else 5)
        report = dict(tree=TREE, files=len(tracked), tracked_bytes=size, baseline=BASELINE)
        if args.profile:
            optimized = args.profile == 'after'
            scan = common.working_snapshot if optimized else old
            report['variant'] = args.profile
            report['profile'] = profile_scan(scan, roots[0], tracked, optimized)
        else:
            report['pairs'] = []
            for index in range(3):
                pair = {}
                for variant in (('before', 'after') if index % 2 == 0 else ('after', 'before')):
                    print(f'Pair {index+1}: {variant}', flush=True)
                    pair[variant] = control(roots, tracked, old if variant == 'before' else common.working_snapshot,
                                            variant == 'after')
                    print(round(pair[variant]['wall_s'], 3), flush=True)
                if pair['before']['signature'] != pair['after']['signature']:
                    raise ValueError('Incompatible audit digest')
                report['pairs'].append(pair)
            report['median_wall_s'] = {v:median(p[v]['wall_s'] for p in report['pairs'])
                                       for v in ('before','after')}
        args.output.write_text(json.dumps(report, indent=2) + '\n', encoding='utf-8')


if __name__ == '__main__':
    main()
