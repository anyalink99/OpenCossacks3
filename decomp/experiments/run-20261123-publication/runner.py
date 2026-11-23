"""Checkpoint for the 2026-11-23 run (JPEG C layer, template rounds 7-20): the standing route plus reviewed tooling.

Tooling changes: the BCC32 5.6 C-layer producer (decomp/toolchain/c3/combined_source_install.py),
preflight acceptance of recovered_c layers, the class-layout oracle and new knowledge-bank lessons; all are listed in reviewed-inputs.json.
    python decomp/experiments/run-20261123-publication/runner.py validate --claim UUID --storage PATH --cache PATH --workers 4
"""
import importlib.util
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
PRIOR = HERE.parent / 'checkpoint-route-20261122' / 'runner.py'
sys.path.insert(0, str(PRIOR.parent))
spec = importlib.util.spec_from_file_location('_run_20261123_route', PRIOR)
route = importlib.util.module_from_spec(spec)
spec.loader.exec_module(route)
process, legacy = route.process, route.legacy
route.prior.checkpoint.growth.tooling.INVENTORY = HERE / 'reviewed-inputs.json'
process.SCRIPT = legacy.old.SCRIPT = (HERE / 'runner.py').relative_to(route.prior.prior.prior.ROOT).as_posix()

if __name__ == '__main__':
    process.main()
