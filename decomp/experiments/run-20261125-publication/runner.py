"""Publication of 2026-11-25: rule-derived source data (alignment fill, relocation words, enumeration type information, read-only literals) on top of origin a081764d.

The delphi-wave2-checkpoint-20261124 runner, unchanged (its data-producer transition and transition
test included), with this batch's reviewed inventory and script path:

    python tools/checkpoint_prepare.py --runner decomp/experiments/run-20261125-publication/runner.py --refresh-inventory --gates-only
    python tools/checkpoint_prepare.py --runner decomp/experiments/run-20261125-publication/runner.py --fast-build
    python decomp/experiments/run-20261125-publication/runner.py validate --claim UUID --cache .local/cache310 --workers 4
"""
import importlib.util
from pathlib import Path

HERE = Path(__file__).resolve().parent
WAVE2 = HERE.parent / 'delphi-wave2-checkpoint-20261124' / 'runner.py'
spec = importlib.util.spec_from_file_location('_delphi_wave2_route', WAVE2)
wave2 = importlib.util.module_from_spec(spec)
spec.loader.exec_module(wave2)
base = wave2.base
base.route.prior.checkpoint.growth.tooling.INVENTORY = HERE / 'reviewed-inputs.json'
base.process.SCRIPT = base.legacy.old.SCRIPT = (HERE / 'runner.py').relative_to(base.ROOT).as_posix()

if __name__ == '__main__':
    base.process.main()
