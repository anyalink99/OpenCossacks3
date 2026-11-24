"""Publication of the 2026-11-24 day run (template rounds 39 and later).

The checkpoint-speed-2-20261124 runner, unchanged, with this batch's reviewed inventory and script
path. Prepare and run it as described in checkpoint-speed-20261124/README.md:

    python tools/checkpoint_prepare.py --runner decomp/experiments/run-20261124-publication/runner.py --refresh-inventory --gates-only
    python tools/checkpoint_prepare.py --runner decomp/experiments/run-20261124-publication/runner.py
    python decomp/experiments/run-20261124-publication/runner.py validate --claim UUID --cache .local/cache310 --workers 4
"""
import importlib.util
from pathlib import Path

HERE = Path(__file__).resolve().parent
BASE = HERE.parent / 'checkpoint-speed-2-20261124' / 'runner.py'
spec = importlib.util.spec_from_file_location('_checkpoint_speed_round2', BASE)
round2 = importlib.util.module_from_spec(spec)
spec.loader.exec_module(round2)
base = round2.base
base.route.prior.checkpoint.growth.tooling.INVENTORY = HERE / 'reviewed-inputs.json'
base.process.SCRIPT = base.legacy.old.SCRIPT = (HERE / 'runner.py').relative_to(base.ROOT).as_posix()

if __name__ == '__main__':
    base.process.main()
