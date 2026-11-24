"""Compiled RTTI and inherited virtual slots checkpoint on the accepted checkpoint-speed-2 route."""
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

import sys
sys.path.insert(0, str(HERE))
from data_transition import transition

previous_metadata = base.process.p.metadata


def metadata(old, new, old_ledger, ledger):
    if old["chunks"] != new["chunks"]:
        transition(old, new)
        old = dict(old, chunks=new["chunks"])
    return previous_metadata(old, new, old_ledger, ledger)


def command(args, root, log, timings, phase):
    if phase == "tooling_test" and Path(str(args[-1])).as_posix().endswith(round2.TRANSITION):
        script = HERE / "checkpoint_transition_test.py"
        return base.command([args[0], str(round2.TEST_SPEED), str(script)], root, log, timings, phase)
    return round2.command(args, root, log, timings, phase)


base.process.p.metadata = metadata
base.process.command = command

if __name__ == '__main__':
    base.process.main()
