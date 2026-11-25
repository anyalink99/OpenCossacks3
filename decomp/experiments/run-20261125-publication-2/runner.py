"""Second publication of 2026-11-25: the second agent's rtl-vcl-scan batch on top of origin b92643d2.

The delphi-wave2-checkpoint-20261124 runner, unchanged (its data-producer transition and transition
test included), with this batch's reviewed inventory and script path:

    python tools/checkpoint_prepare.py --runner decomp/experiments/run-20261125-publication-2/runner.py --refresh-inventory --gates-only
    python tools/checkpoint_prepare.py --runner decomp/experiments/run-20261125-publication-2/runner.py --fast-build
    python decomp/experiments/run-20261125-publication-2/runner.py validate --claim UUID --cache .local/cache310 --workers 4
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

# Chunk rows change only through the composed branch string fields (niotid-chunk-fields, on top of
# the published overlays) and by appending the branch's initial-state chunks, whose producers the
# inventory recognises by prefix. Peeling the overlays and dropping exactly those appended rows must
# give the previous rows; the wave-2 metadata check then runs unchanged on the result.
BRANCH_PREFIXES = ('asm/delphi_resource_array_', 'asm/delphi_rtl_initial_array_', 'asm/delphi_sysutils_numeric_',
                   'asm/delphi_sysutils_state_', 'asm/delphi_vcl_initial_', 'asm/delphi_ui_ord_',
                   'asm/delphi_hint_window_class')
OVERLAYS = ('niotid-chunk-fields-20261124',)


def peel(manifest):
    read = lambda path: (base.ROOT / path).read_bytes()
    for name in OVERLAYS:
        spec = importlib.util.spec_from_file_location('_overlay_' + name.replace('-', '_'),
                                                      HERE.parent / name / 'physical.py')
        module = importlib.util.module_from_spec(spec)
        spec.loader.exec_module(module)
        manifest = module.prior_manifest(read, manifest)
    return manifest


def predecessor(old, new):
    peeled = peel(new)
    known = {row['file_offset'] for row in old['chunks']}
    added = [row for row in peeled['chunks'] if row['file_offset'] not in known]
    if not all(row['source'].startswith(BRANCH_PREFIXES) for row in added):
        raise ValueError('Appended chunk outside the reviewed branch producers')
    return dict(peeled, chunks=[row for row in peeled['chunks'] if row['file_offset'] in known])


wave2_metadata = base.process.p.metadata


def metadata(old, new, old_ledger, ledger):
    if old['chunks'] != new['chunks']:
        if predecessor(old, new)['chunks'] != old['chunks']:
            raise ValueError('Unreviewed chunk replacement outside the reviewed overlays and branch chunks')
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

# The branch's verifiers pin repository-relative inputs (verify.py included): in inputs-sha256.json,
# or for the data experiments in proof.json `inputs`. Same contract as session-publication-20261122.
import json  # noqa: E402

previous_pins = base.legacy.old.pins
programs = json.loads((HERE / 'proof-inputs.json').read_bytes())


def pins(root, script, tracked, checked=None):
    if script not in programs:
        return previous_pins(root, script, tracked, checked)
    inventory = programs[script]
    base.process.require(inventory in tracked and script in tracked, 'Uncommitted verifier input inventory: ' + script)
    raw = base.legacy.old.safe_file(root, inventory, checked).read_bytes()
    entries = json.loads(raw)
    if inventory.endswith('/proof.json'):
        entries = entries['inputs']
    base.process.require(isinstance(entries, dict) and script in entries, 'Missing verifier input: ' + script)
    for name, digest in entries.items():
        base.process.require(name in tracked and base.process.sha(base.legacy.old.safe_file(root, name, checked).read_bytes()) == digest,
                             'Proof pin mismatch: ' + name)
    return dict(manifest=inventory, sha256=base.process.sha(raw), count=len(entries))


base.legacy.old.pins = pins

if __name__ == '__main__':
    base.process.main()
