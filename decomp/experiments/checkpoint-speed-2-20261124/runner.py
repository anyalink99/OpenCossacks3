"""Checkpoint runner, round 2: the published checkpoint-speed-20261124 runner with build_speed.py v3.

Round 2 adds two in-process memos to the canonical build, found by profiling the cache-hit build:
`Path.resolve` for existing paths (about 980,000 calls per build) and `address_link.load_pe` for
immutable image bytes. The standalone cache-hit build went from 255 s to 184 s. Everything else,
including every route check, is the published runner's.

    python decomp/experiments/checkpoint-speed-2-20261124/runner.py validate --claim UUID --cache PATH --workers 4
"""
import importlib.util
from pathlib import Path

HERE = Path(__file__).resolve().parent
BASE = HERE.parent / 'checkpoint-speed-20261124' / 'runner.py'
spec = importlib.util.spec_from_file_location('_checkpoint_speed_round1', BASE)
base = importlib.util.module_from_spec(spec)
spec.loader.exec_module(base)
base.route.prior.checkpoint.growth.tooling.INVENTORY = HERE / 'reviewed-inputs.json'
base.process.SCRIPT = base.legacy.old.SCRIPT = (HERE / 'runner.py').relative_to(base.ROOT).as_posix()
base.BUILD_SPEED = HERE / 'build_speed.py'

if __name__ == '__main__':
    base.process.main()
