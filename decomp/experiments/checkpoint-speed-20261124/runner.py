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


def command(args, root, log, timings, phase):
    args = list(args)
    if phase == 'coverage_map_build' and '--physical' not in args:
        physical = prepared_physical(root)
        if physical is not None:
            args += ['--physical', str(physical)]
    return original_command(args, root, log, timings, phase)


process.command = command

if __name__ == '__main__':
    process.main()
