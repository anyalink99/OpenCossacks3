# Third FG publication of 2026-11-25

One authenticated snapshot on the 8b94c33f base with the route of
[niotid-coverage-20261125](../niotid-coverage-20261125/README.md) (audit, fresh round verifiers through the
DCC path transport, data checks, catalog, canonical EXE, ledger, coverage map):

- template rounds 73-76: 215 hand-written agent bodies (143,614 bytes); rounds 75-76 bound bodies with
  [d7_frames_bounds_v2](../../toolchain/c3/d7_frames_bounds_v2.py) (movsd record copies in constructor and try frames);
- [pascal-operand-relocations-3-20261125](../pascal-operand-relocations-3-20261125/README.md) and
  [linker-alignment-fill-3-20261125](../linker-alignment-fill-3-20261125/README.md): 14,662 bytes of rule-derived
  data; the chunk transition peels exactly these two overlays (`batch.json`), and
  [rules_check.py](rules_check.py) checks both against a fresh physical inventory.

Changed historical inputs (`reviewed-inputs.json`): the physical inventory's adapter chain, and the lifter probe, which now
bounds bodies with `d7_frames_bounds_v2`.

    python decomp/experiments/run-20261125-publication-3/runner.py validate --claim UUID --cache CACHE

Installed source bytes: 3,555,901 / 5,768,048. Source edits and runtime behavior are pending.
