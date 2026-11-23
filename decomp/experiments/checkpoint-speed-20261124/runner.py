"""Faster standing checkpoint: the run-20261123b route with a prepared physical inventory.

One stage changes how it runs, not what it checks:
- coverage_map_build gets `--physical DIR` when tools/checkpoint_prepare.py built the physical
  inventory for exactly this HEAD and every input hash it recorded matches this worktree (build.py
  checks the hashes again and refuses a stale inventory). Otherwise the map builds its own.

Copy this directory's runner and reviewed-inputs.json for a new batch, refresh the inventory with
`python tools/checkpoint_prepare.py --runner ... --refresh-inventory`, then:
    python decomp/experiments/checkpoint-speed-20261124/runner.py validate --claim UUID --cache PATH --workers 4
"""
import hashlib
import importlib.util
import json
import subprocess
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
BASE = HERE.parent / 'run-20261123b-publication' / 'runner.py'
spec = importlib.util.spec_from_file_location('_checkpoint_speed_base', BASE)
base = importlib.util.module_from_spec(spec)
spec.loader.exec_module(base)
route, process, legacy = base.route, base.process, base.legacy
route.prior.checkpoint.growth.tooling.INVENTORY = HERE / 'reviewed-inputs.json'
ROOT = Path(route.prior.prior.prior.ROOT)
process.SCRIPT = legacy.old.SCRIPT = (HERE / 'runner.py').relative_to(ROOT).as_posix()


def common_root(root):
    """The main checkout that owns this (possibly detached validator) worktree."""
    git = subprocess.run(['git', 'rev-parse', '--path-format=absolute', '--git-common-dir'], cwd=root,
                         capture_output=True, text=True, check=True).stdout.strip()
    return Path(git).parent


def prepared_physical(root):
    head = subprocess.run(['git', 'rev-parse', 'HEAD'], cwd=root, capture_output=True, text=True, check=True).stdout.strip()
    directory = common_root(root) / '.local/checkpoint-prepare' / head / 'physical'
    summary = directory / 'summary.json'
    if not summary.is_file():
        return None
    inputs = json.loads(summary.read_bytes())['input_sha256']
    for path, digest in inputs.items():
        target = Path(root) / path
        if not target.is_file() or hashlib.sha256(target.read_bytes()).hexdigest() != digest:
            return None
    return directory


original_command = process.command

# --- timeline: every subprocess.run of the parent and the validator child, with durations -------
import os
import time
import threading
import concurrent.futures

# One file per process, never an environment variable: the cache keys hash the whole environment.
TIMELINE = common_root(ROOT) / '.local/checkpoint-timeline' / (time.strftime('%Y%m%d-%H%M%S-') + str(os.getpid()) + '.jsonl')
TIMELINE.parent.mkdir(parents=True, exist_ok=True)
_timeline_lock = threading.Lock()


def mark(event, **fields):
    row = dict(t=time.time(), pid=os.getpid(), event=event, **fields)
    with _timeline_lock, open(TIMELINE, 'a', encoding='utf-8') as out:
        out.write(json.dumps(row) + chr(10))


mark('process_start', argv=sys.argv[1:4], cwd=str(Path.cwd()))
_run = subprocess.run


def timed_run(args, *a, **k):
    head = [str(x) for x in (args if isinstance(args, (list, tuple)) else [args])]
    label = ' '.join(Path(x).name if i == 0 else x for i, x in enumerate(head[:4]))[:160]
    start = time.time()
    try:
        return _run(args, *a, **k)
    finally:
        mark('run', label=label, seconds=round(time.time() - start, 3))


subprocess.run = timed_run
import atexit
atexit.register(lambda: mark('process_exit'))

# --- test lanes: two long suites with their own log names run on their own threads ---------------
# The route runs its late suites one after another on one thread. These two (about 65 s each) start
# with the late batch on their own threads; when the sequential lane reaches them it waits for and
# returns their result (same command, log file, timings span and return value or exception).
# Suites sharing a log name (two test_transition.py) stay in the lane.
HEAVY = ('tools/test_diagnostics_workflow.py', 'tools/test_recovery_coordination.py')
_lanes = {}
_lanes_lock = threading.Lock()


def _early():
    # The route loads its iteration-126 runner without registering it in sys.modules.
    if 'early' not in _lanes:
        import gc
        import types
        found = None
        for module in gc.get_objects():
            if isinstance(module, types.ModuleType) and hasattr(module, 'EARLY'):
                f = (getattr(module, '__file__', '') or '').replace(chr(92), '/')
                if f.endswith('recovery-iteration-126/runner.py'):
                    found = set(module.EARLY)
                    break
        _lanes['early'] = found
    return _lanes['early']


def lane_command(args, root, log, timings, phase):
    script = str(args[-1]).replace(chr(92), '/')
    early = _early()
    if phase != 'tooling_test' or early is None or script in early:
        return None
    with _lanes_lock:
        if 'pool' not in _lanes:
            pool = concurrent.futures.ThreadPoolExecutor(max_workers=len(HEAVY))
            _lanes['pool'] = pool
            for heavy in HEAVY:
                heavy_args = [*args[:-1], heavy]
                _lanes[heavy] = pool.submit(original_command, heavy_args, root, Path(log).with_name(Path(heavy).stem + '.log'),
                                            timings, phase)
        return _lanes.get(script)


def command(args, root, log, timings, phase):
    args = list(args)
    start = time.time()
    try:
        lane = lane_command(args, root, log, timings, phase) if os.environ.get('CHECKPOINT_LANES', '1') == '1' else None
        if lane is not None:
            return lane.result()
        return _command(args, root, log, timings, phase)
    finally:
        mark('phase', phase=phase, label=Path(str(args[-1])).name if phase == 'tooling_test' else phase,
             seconds=round(time.time() - start, 3))


BUILD_SPEED = HERE / 'build_speed.py'
MAP_SPEED = HERE / 'map_speed.py'
PROFILE = 'decomp/experiments/recovery-iteration-126/profile_baseline.py'


def _command(args, root, log, timings, phase):
    if (phase == 'canonical_whole_exe' and os.environ.get('CHECKPOINT_FAST_BUILD', '1') == '1' and len(args) > 1
            and Path(str(args[1])).as_posix().endswith(PROFILE)):
        args[1] = str(BUILD_SPEED)  # same profile_baseline.py, with cheaper input walks (build_speed.py)
    elif phase == 'coverage_map_build':
        if os.environ.get('CHECKPOINT_FAST_MAP', '1') == '1' and len(args) > 1 and Path(str(args[1])).name == 'build.py':
            args[1] = str(MAP_SPEED)  # same build.py, Git blob reads batched (map_speed.py)
        if '--physical' not in args:
            physical = prepared_physical(root)
            if physical is not None:
                args += ['--physical', str(physical)]
    return original_command(args, root, log, timings, phase)


process.command = command

if __name__ == '__main__':
    process.main()
