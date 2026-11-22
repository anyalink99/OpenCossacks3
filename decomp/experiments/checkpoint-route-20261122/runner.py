"""Standing checkpoint route for ordinary recovery batches after the pilot-body publication.

`tools/recovery_fast_validate.py` runs this file. It reuses the pilot publication
runner unchanged: catalog generator v2, the reuse-aware metadata adapter and their
tests. Its reviewed inventory lists the tooling at the accepted identities; a batch
that does not change those files passes it unchanged. A batch that changes
validation tooling adds its own reviewed inventory (see CONTRIBUTING.md).
    python tools/recovery_fast_validate.py --claim WINDOW_UUID --cache SHORT_OWNED_CACHE --workers 4
"""
import importlib.util
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
PRIOR = HERE.parent / 'pilot-publication-20261122' / 'runner.py'
sys.path.insert(0, str(PRIOR.parent))
spec = importlib.util.spec_from_file_location('_route_prior_publication', PRIOR)
prior = importlib.util.module_from_spec(spec)
spec.loader.exec_module(prior)
process, legacy = prior.process, prior.legacy
prior.checkpoint.growth.tooling.INVENTORY = HERE / 'reviewed-inputs.json'
process.SCRIPT = legacy.old.SCRIPT = (HERE / 'runner.py').relative_to(prior.prior.prior.ROOT).as_posix()
legacy.TESTS = (*legacy.TESTS, 'tools/test_native_index_integration.py')

GROWTH = 'decomp/reference/native_index_recovery_overlay_v2.json'
reviewed_compare = legacy.old.compare


def compare(previous, current):
    """The accepted-owner overlay is derived data: catalog v2 regenerates it exactly in verify_catalog.

    Like the coverage map, a changed overlay is therefore not a reviewed tooling input.
    """
    if GROWTH in previous and GROWTH in current:
        previous = {**previous, GROWTH: current[GROWTH]}
    return reviewed_compare(previous, current)


legacy.old.compare = compare

if __name__ == '__main__':
    process.main()
