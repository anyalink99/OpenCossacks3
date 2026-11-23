"""Checkpoint for template rounds 2-6 and the coverage page metrics: the standing route plus reviewed tooling.

The only tooling change is the progress-metrics table of the coverage map
(decomp/experiments/semantic-coverage-map/build.py and map.html); both are listed in reviewed-inputs.json.
    python decomp/experiments/coverage-metrics-publication-20261123/runner.py validate --claim UUID --storage PATH --cache PATH --workers 4
"""
import importlib.util
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
PRIOR = HERE.parent / 'checkpoint-route-20261122' / 'runner.py'
sys.path.insert(0, str(PRIOR.parent))
spec = importlib.util.spec_from_file_location('_coverage_metrics_route', PRIOR)
route = importlib.util.module_from_spec(spec)
spec.loader.exec_module(route)
process, legacy = route.process, route.legacy
route.prior.checkpoint.growth.tooling.INVENTORY = HERE / 'reviewed-inputs.json'
process.SCRIPT = legacy.old.SCRIPT = (HERE / 'runner.py').relative_to(route.prior.prior.prior.ROOT).as_posix()

if __name__ == '__main__':
    process.main()
