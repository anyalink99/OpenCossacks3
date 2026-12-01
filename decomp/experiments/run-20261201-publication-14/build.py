"""Whole-EXE build of route 14: route 13's build.py with this route's chain pins and cache-context entry.

    python decomp/experiments/run-20261201-publication-14/build.py --cache PATH --workers 1 --nonce N

Route 13's build.py (decomp/experiments/run-20261130-publication-13/build.py, unchanged, SHA-pinned in this route's
inputs-sha256.json) runs the checkpoint-speed-3-20261127 entry and the iteration-149 chain each through its own
main(), refuses to start unless every chain file matches the pins next to it, and binds iteration-149 baseline's
TRANSPORT (v1) to another entry. Two names of that module are rebound here:
- HERE: the chain pins are this route's inputs-sha256.json (prepare.py writes them from HEAD);
- TRANSPORT: cache_inputs.py instead of route 13's compiler_paths_v2.py. It adds the two rules-wave-4 replay modules
  (d7_basm_dead_end_ret.py, d7_basm_indirect_dead_end_ret.py, pinned here) and itself to iteration-149's
  `added_inputs`, as the RULES4 edit of recovery-iteration-149-20261127/baseline.py did (that edit is reverted to the
  bytes route 13 pinned), then runs route 13's transport v2 unchanged.
The dispatchers, transport v2 (Delphi 7.0 and the pinned Delphi 7.1 Update compiler, both transport files in the cache
context), cache keys, compilers, installers, replays, the whole-image comparison and the canonical receipt are route
13's and the chain's own.
"""
import importlib.util
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROUTE13 = HERE.parent / 'run-20261130-publication-13/build.py'

_spec = importlib.util.spec_from_file_location('_route14_route13_build', ROUTE13)
build13 = importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(build13)
build13.HERE = HERE  # check_pins() reads HERE / 'inputs-sha256.json'
build13.TRANSPORT = HERE / 'cache_inputs.py'  # run_baseline() binds iteration-149's TRANSPORT to it

CHAIN, TRANSPORT, check_pins = build13.CHAIN, build13.TRANSPORT, build13.check_pins


def main():
    build13.main()


if __name__ == '__main__':
    main()
