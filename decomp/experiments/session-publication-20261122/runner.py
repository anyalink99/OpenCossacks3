"""Run the existing whole-image checkpoint for the session's Variants, DCU and GLScene batches.

Reuses the combined publication runner unchanged and supplies this batch's reviewed
tooling inventory (before = accepted main, after = this checkpoint).
    python decomp/experiments/session-publication-20261122/runner.py validate --claim UUID --storage PATH --cache PATH --workers 4
"""
import importlib.util
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
PRIOR = HERE.parent / 'combined-publication-20261122' / 'runner.py'
sys.path.insert(0, str(PRIOR.parent))
spec = importlib.util.spec_from_file_location('_session_prior_publication', PRIOR)
prior = importlib.util.module_from_spec(spec)
spec.loader.exec_module(prior)
process, legacy = prior.process, prior.legacy
prior.prior.growth.tooling.INVENTORY = HERE / 'reviewed-inputs.json'
prior.prior.DATA_TRANSITION = HERE
process.SCRIPT = legacy.old.SCRIPT = (HERE / 'runner.py').relative_to(prior.ROOT).as_posix()

import json  # noqa: E402

previous_pins = legacy.old.pins
programs = json.loads((HERE / 'proof-inputs.json').read_bytes())


def pins(root, script, tracked, checked=None):
    """This batch's verifiers pin repository-relative inputs (including tools/) in inputs-sha256.json."""
    if script not in programs:
        return previous_pins(root, script, tracked, checked)
    inventory = programs[script]
    process.require(inventory in tracked and script in tracked, 'Uncommitted verifier input inventory: ' + script)
    raw = legacy.old.safe_file(root, inventory, checked).read_bytes()
    entries = json.loads(raw)
    process.require(isinstance(entries, dict) and script in entries, 'Missing verifier input: ' + script)
    for name, digest in entries.items():
        process.require(name in tracked and process.sha(legacy.old.safe_file(root, name, checked).read_bytes()) == digest,
                        'Proof pin mismatch: ' + name)
    return dict(manifest=inventory, sha256=process.sha(raw), count=len(entries))


legacy.old.pins = pins

if __name__ == '__main__':
    process.main()
