"""Run the existing whole-image checkpoint for the installed October pilot bodies.

Reuses the session publication runner unchanged and supplies this batch's reviewed
tooling inventory (before = accepted main, after = this checkpoint): the preflight
rule that admits reuse labels for accepted entries, and its test.
    python decomp/experiments/pilot-publication-20261122/runner.py validate --claim UUID --storage PATH --cache PATH --workers 4
"""
import importlib.util
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
PRIOR = HERE.parent / 'session-publication-20261122' / 'runner.py'
sys.path.insert(0, str(PRIOR.parent))
spec = importlib.util.spec_from_file_location('_pilot_prior_publication', PRIOR)
prior = importlib.util.module_from_spec(spec)
spec.loader.exec_module(prior)
process, legacy = prior.process, prior.legacy
prior.prior.prior.growth.tooling.INVENTORY = HERE / 'reviewed-inputs.json'
process.SCRIPT = legacy.old.SCRIPT = (HERE / 'runner.py').relative_to(prior.prior.ROOT).as_posix()

if __name__ == '__main__':
    process.main()
