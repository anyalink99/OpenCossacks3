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

# This batch changes chunk rows only through five composed source-data overlays. Peeling them from
# the new manifest, outermost first, must give exactly the previous rows; the wave-2 metadata check
# then runs unchanged on the result.
OVERLAYS = ('pascal-literal-constants-20261125', 'enum-typeinfo-20261125', 'linker-alignment-fill-2-20261125',
            'linker-alignment-fill-20261125', 'pascal-operand-relocations-2-20261125')


def peel(manifest):
    read = lambda path: (base.ROOT / path).read_bytes()
    for name in OVERLAYS:
        spec = importlib.util.spec_from_file_location('_overlay_' + name.replace('-', '_'),
                                                      HERE.parent / name / 'physical.py')
        module = importlib.util.module_from_spec(spec)
        spec.loader.exec_module(module)
        manifest = module.prior_manifest(read, manifest)
    return manifest


wave2_metadata = base.process.p.metadata


def metadata(old, new, old_ledger, ledger):
    if old['chunks'] != new['chunks']:
        if peel(new)['chunks'] != old['chunks']:
            raise ValueError('Unreviewed chunk replacement outside the 2026-11-25 source data overlays')
        old = dict(old, chunks=new['chunks'])
    return wave2_metadata(old, new, old_ledger, ledger)


base.process.p.metadata = metadata

wave2_command = base.process.command


def command(args, root, log, timings, phase):
    # The wave-2 transition test reviews the predecessor state; run it there, plus this batch's checks.
    if phase == 'tooling_test' and Path(str(args[-1])).as_posix().endswith(wave2.round2.TRANSITION):
        script = HERE / 'transition_test.py'
        return base.command([args[0], str(wave2.round2.TEST_SPEED), str(script)], root, log, timings, phase)
    return wave2_command(args, root, log, timings, phase)


base.process.command = command

if __name__ == '__main__':
    base.process.main()
