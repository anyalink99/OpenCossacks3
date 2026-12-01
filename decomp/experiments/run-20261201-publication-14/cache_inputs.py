"""Iteration-149 TRANSPORT entry of route 14: the rules-wave-4 replay inputs in the cache context, then transport v2.

build.py binds iteration-149 baseline's TRANSPORT to this file (route 13 bound it to its compiler_paths_v2.py).
iteration-149 baseline.py main() has just set `backend.inputs.implementation` to its `implementation(root)` closure,
`{**prior(root), **added_inputs}`, and runs TRANSPORT in-process with sys.argv = [TRANSPORT, BASELINE, ...].

Rules wave 4 (RULES4) adds two link profiles whose replays the installer head loads (d7_case_record_copy_install
_RULES_WAVE): decomp/toolchain/c3/d7_basm_dead_end_ret.py and d7_basm_indirect_dead_end_ret.py. The RULES4 tooling
commit listed them in that file's `added_inputs` tuple; that edit is reverted (route 13 pinned the file, and the audit
keeps historical pins frozen), and this entry adds the same two entries to the same `added_inputs` dict instead, so the
cache context and the admission check (`LeafStore.eligible` leaves `added_inputs` out of the producer inventory) are
exactly as with the edit, plus one entry for this file (the context names the code that added them, as v2 names
itself). Each replay file must match this route's inputs-sha256.json pin; the closure must be iteration-149
baseline.py's own `implementation` and must not hold the entries yet. Then route 13's compiler_paths_v2.py runs
unchanged, in-process, with the same arguments (its cache-context case for validation-manifest-121 included).
"""
import hashlib
import json
from pathlib import Path
import runpy
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
V2 = HERE.parent / 'run-20261130-publication-13/compiler_paths_v2.py'
ITERATION149 = HERE.parent / 'recovery-iteration-149-20261127/baseline.py'
REPLAYS = ('decomp/toolchain/c3/d7_basm_dead_end_ret.py', 'decomp/toolchain/c3/d7_basm_indirect_dead_end_ret.py')
OWN = Path(__file__).resolve().relative_to(ROOT).as_posix()


def require(condition, message):
    if not condition:
        raise ValueError(message)


def sha(data):
    return hashlib.sha256(data).hexdigest()


def added_inputs(implementation):
    """The `added_inputs` dict of iteration-149 baseline.py's `implementation` closure."""
    code = getattr(implementation, '__code__', None)
    require(code is not None and code.co_name == 'implementation'
            and Path(code.co_filename).resolve() == ITERATION149.resolve(), 'Not the iteration-149 implementation inventory')
    cells = dict(zip(code.co_freevars, implementation.__closure__ or ()))
    require('added_inputs' in cells and isinstance(cells['added_inputs'].cell_contents, dict),
            'iteration-149 implementation inventory without added_inputs')
    return cells['added_inputs'].cell_contents


def add_replay_inputs(implementation, root=ROOT, pins=None):
    """Add REPLAYS (pinned) and this file to iteration-149's added_inputs; returns the added entries."""
    if pins is None:
        pins = json.loads((HERE / 'inputs-sha256.json').read_bytes())
    added = added_inputs(implementation)
    entries = {}
    for name in REPLAYS:
        digest = sha((Path(root) / name).read_bytes())
        require(pins.get(name) == digest, 'Replay input differs from the route pin: ' + name)
        entries[name] = digest
    entries[OWN] = sha((Path(root) / OWN).read_bytes())
    require(not set(entries) & set(added), 'Cache context already holds the replay inputs')
    added.update(entries)
    return entries


def main():
    require(not sys.flags.optimize and len(sys.argv) >= 2, 'Enabled assertions and target script required')
    if str(ROOT / 'decomp/toolchain/c3') not in sys.path:
        sys.path.insert(0, str(ROOT / 'decomp/toolchain/c3'))
    import fixed_image_cached
    add_replay_inputs(fixed_image_cached.backend.inputs.implementation)
    runpy.run_path(str(V2), run_name='__main__')


if __name__ == '__main__':
    main()
