"""Checkpoint for the game template bodies: the standing route plus this batch's reviewed tooling.

The only tooling change is the new discovery-only scanner entry
tools/recovery_scan_candidates.py; it is listed in reviewed-inputs.json.
    python decomp/experiments/template-publication-20261123/runner.py validate --claim UUID --storage PATH --cache PATH --workers 4
"""
import importlib.util
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
PRIOR = HERE.parent / 'checkpoint-route-20261122' / 'runner.py'
sys.path.insert(0, str(PRIOR.parent))
spec = importlib.util.spec_from_file_location('_template_route', PRIOR)
route = importlib.util.module_from_spec(spec)
spec.loader.exec_module(route)
process, legacy = route.process, route.legacy
route.prior.checkpoint.growth.tooling.INVENTORY = HERE / 'reviewed-inputs.json'
process.SCRIPT = legacy.old.SCRIPT = (HERE / 'runner.py').relative_to(route.prior.prior.prior.ROOT).as_posix()

if __name__ == '__main__':
    process.main()
