# Integrating compiled-subtable-placement-20261130 (rule module 1, optional)

> Wave 8 (META, 2026-12-01): rebased on origin/main bd75a9cf9 and re-proved on the scratch ROOT `C:/Temp/w8m/s`; the
> current steps, order, pins tools and expected bytes are in `.local/wave8/META/proposal/INTEGRATION.md`. The
> owner approved this family on 2026-12-01; the scratch numbers below are DATA7's (base d80890d93).

Install only if the owner accepts placement rule v1 (README.md). Proposal by DATA7 (wave 7), proved on the scratch
ROOT `C:/Temp/d7/s` only (HEAD d80890d93; DATA6 A/B/C, class-metadata-witness-3 and
compiled-interface-declarations installed first). Nothing in the repository was changed; nothing was claimed.

## What it adds (scratch)

7 ClassName ShortStrings placed by the native vmtClassName pointer, **124 B**: TBaseVectorList, TOSWGLSLHandle,
TOSWShaderHandle, TOSWVertexShaderHandle, TOSWFragmentShaderHandle, TVectorFile, TStaticImposter (4 layers, 4
chunks under `decomp/recovered/compiled_subtable_placement_30/`). Inventory `inventory-I.log` 5,541,355 ->
`inventory-S.log` 5,541,479 (+124). The installed view and `discover.py --check` reproduce the selection
(`stp-view.log`, `stp-discover-check.log`); scratch proof `proof-stp-scratch.json`. No InitTable or DynamicTable row is selected: in
the measurement run on the older base (dev scratch, `.local/wave7/DATA7/tools` debug) the moved InitTables were
already owned (308 B) and 21 moved DynamicTable rows were refused for `sub-table shape` (the compiled declaration
has another dynamic-method count).

## Steps (integrator, under the normal claim, only after the owner's decision)

1. DATA6 family 1 (compiled-typeinfo-tails-20261130) must be installed (this module imports its plan.py and
   describe.py). Copy the directory (LF; no proof.json).
2. Fresh guarded inventory INV.
3. `python decomp/experiments/compiled-subtable-placement-20261130/tests.py` (5 tests, no compile), then
   `python decomp/experiments/compiled-subtable-placement-20261130/discover.py INV --check --cache DIR --workers 6`.
   The cache must be a fresh directory for this base: an image cache keyed by the layer settings does not see a
   change of a `unit_directories` tree (on scratch an older cache gave `Pairing not reproduced` for family 1). If
   the base moved, run without `--check`, review (`--report FILE`), and regenerate the pins with
   `python .local/wave7/DATA7/tools/pins_rule.py ROOT compiled-subtable-placement-20261130`.
4. Claim and install:

   ```
   python tools/recovery.py claim --actor NAME --task "VMT sub-table placement rule v1 (compiled-subtable-placement-20261130)"
   python tools/recovery.py run --claim ID --batch decomp/experiments/compiled-subtable-placement-20261130/recovery-targets.json -- python decomp/experiments/compiled-subtable-placement-20261130/verify.py --install --workers 6
   ```

5. Register the adapter above the interface block (`.local/wave7/DATA7/registration-DATA7.py.txt`, prefix
   `compiled_subtable_placement_30/chunk_`).
6. Fresh guarded inventory: +124 B (scratch `inventory-I.log` -> `inventory-S.log`).
7. Ledger and documentation as for compiled-typeinfo-tails (SOURCE_DATA.md: the rule and its soundness argument).

## Scratch evidence

`stp-tests.log`, `stp-discover.log`, `stp-pins.log`, `stp-install.log`, `stp-view.log`, `stp-discover-check.log`,
`inventory-S.log` in `.local/wave7/DATA7/evidence/`. The family was peeled off and reinstalled once from the shipped
files (targets narrowed to VMTs with unowned rule sub-table bytes; same 7 rows as the first run in `run1-rules/`).
