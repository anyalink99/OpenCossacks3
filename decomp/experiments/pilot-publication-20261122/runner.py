"""Run the existing whole-image checkpoint for the installed October pilot bodies.

Reuses the session publication runner unchanged and supplies this batch's reviewed
tooling inventory (before = accepted main, after = this checkpoint): the preflight
rule that admits reuse labels for accepted entries, the versioned catalog
generator that admits the same labels on audited historical owners, and tests.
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
checkpoint = prior.prior.prior
checkpoint.growth.tooling.INVENTORY = HERE / 'reviewed-inputs.json'
process.SCRIPT = legacy.old.SCRIPT = (HERE / 'runner.py').relative_to(prior.prior.ROOT).as_posix()

CATALOG = HERE.parent / 'native-index-integration-20261122'
catalog_spec = importlib.util.spec_from_file_location('_pilot_catalog_v2', CATALOG / 'catalog.py')
catalog = importlib.util.module_from_spec(catalog_spec)
catalog_spec.loader.exec_module(catalog)
legacy.verify_catalog = catalog.extend_verify(legacy.verify_catalog, process.p)
checkpoint.EARLY = (*checkpoint.EARLY, (CATALOG / 'test_generate.py').relative_to(prior.prior.ROOT).as_posix(),
                    'tools/test_recovery_preflight_reuse.py')

if __name__ == '__main__':
    process.main()
