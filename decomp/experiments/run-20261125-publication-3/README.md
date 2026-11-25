# Third FG publication of 2026-11-25

One authenticated snapshot on the 8b94c33f base with the route of
[niotid-coverage-20261125](../niotid-coverage-20261125/README.md) (audit, fresh round verifiers through the
DCC path transport, data checks, catalog, canonical EXE, ledger, coverage map):

- template rounds 73 and 74: 99 hand-written agent bodies (56,667 bytes);
- [pascal-operand-relocations-3-20261125](../pascal-operand-relocations-3-20261125/README.md) and
  [linker-alignment-fill-3-20261125](../linker-alignment-fill-3-20261125/README.md): 11,899 bytes of rule-derived
  data; the chunk transition peels exactly these two overlays (`batch.json`), and
  [rules_check.py](rules_check.py) checks both against a fresh physical inventory.

The only changed historical input is the physical inventory's adapter chain (`reviewed-inputs.json`).

    python decomp/experiments/run-20261125-publication-3/runner.py validate --claim UUID --cache CACHE

Installed source bytes: 3,466,191 / 5,768,048. Source edits and runtime behavior are pending.
