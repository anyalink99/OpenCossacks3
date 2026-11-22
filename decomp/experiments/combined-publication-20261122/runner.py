"""Run the existing whole-image checkpoint for the combined recovery batch."""
import importlib.util
import json
from pathlib import Path
import sys

from transition import ROOT, verify_chunks


HERE = Path(__file__).resolve().parent
PRIOR = HERE.parent / 'recovery-iteration-126' / 'runner.py'
sys.path.insert(0, str(PRIOR.parent))
spec = importlib.util.spec_from_file_location('_combined_prior_checkpoint', PRIOR)
prior = importlib.util.module_from_spec(spec)
spec.loader.exec_module(prior)
process, legacy = prior.process, prior.legacy
prior.growth.tooling.INVENTORY = HERE / 'reviewed-inputs.json'
prior.DATA_TRANSITION = HERE
process.SCRIPT = legacy.old.SCRIPT = (HERE / 'runner.py').relative_to(ROOT).as_posix()

original_pins = legacy.old.pins
programs = json.loads((HERE / 'proof-inputs.json').read_bytes())


def pins(root, script, tracked, checked=None):
    if script not in programs:
        return original_pins(root, script, tracked, checked)
    inventory = programs[script]
    process.require(inventory in tracked and script in tracked, 'Uncommitted verifier input inventory: ' + script)
    raw = legacy.old.safe_file(root, inventory, checked).read_bytes()
    entries = json.loads(raw)
    if inventory.endswith('/proof.json'):
        entries = entries['inputs']
    process.require(isinstance(entries, dict) and script in entries, 'Missing verifier input: ' + script)
    for name, digest in entries.items():
        process.require(name in tracked and process.sha(legacy.old.safe_file(root, name, checked).read_bytes()) == digest,
                        'Proof pin mismatch: ' + name)
    return dict(manifest=inventory, sha256=process.sha(raw), count=len(entries))


def metadata(old, new, old_ledger, ledger):
    from recovery_unicode_transition import normalize_unicode_previous

    if old['chunks'] != new['chunks']:
        verify_chunks(old['chunks'], new['chunks'])
        old = dict(old, chunks=new['chunks'])
    return prior.checkpoint_metadata(normalize_unicode_previous(old, new), new, old_ledger, ledger)


legacy.old.pins = pins
process.p.metadata = metadata

if __name__ == '__main__':
    from recovery_coordination import Refusal
    try:
        process.main()
    except Refusal as error:
        if error.code == 'validation_failed' and str(error).endswith(' (logs preserved)'):
            worktree = Path(str(error).removesuffix(' (logs preserved)'))
            replacement = worktree / '.local/coverage-map/update/index.html'
            if replacement.is_file():
                raise SystemExit(prior.coverage_map.update_message(replacement)) from error
        raise
