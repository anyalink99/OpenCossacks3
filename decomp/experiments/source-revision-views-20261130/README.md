# Inventory and Data Checks After Source Revisions (November 30, 2026)

An owner decision on November 30 permitted **source revisions** of an accepted body on the exact same interval
([tools/recovery_source_revision.py](../../../tools/recovery_source_revision.py)). Rounds 248, 249, 250, 258, and 260
retired 270 rows (73,775 bytes) from earlier `recovered_pascal` layers and reinstalled them in new layers marked with
`source_revision`: same VA/size/offset/hash/native proof, but new `map_symbol` and `link_proof.compiled_sha256`.
Afterward, the guarded inventory [native-index-audit-20261116/physical/inventory.py](../native-index-audit-20261116/physical/inventory.py)
halted on `HEAD`: 19 frozen data adapters pin retired rows (`body_pin` in [operands.py](../pascal-operand-relocations-20261124/operands.py),
body membership in a layer, `MAP` symbol as key). Rounds 261 and 262 (`index-merge-v1`) introduced a second independent
halt in the legacy classifier [exe-inventory-20261116](../exe-inventory-20261116/inventory.py): `Indexed Pascal mismatch`.

No verification file was altered and no check was weakened: frozen code receives historically exact inputs.

## Components

| File | Purpose |
| --- | --- |
| [decomp/recovered/source-revisions.json](../../recovered/source-revisions.json) | Every retired row exactly as installed in the parent commit of its revision round, its position in the prior layer, and the SHA-256 of the original `proof.json` |
| [tools/recovery_source_revision_history.py](../../../tools/recovery_source_revision_history.py) | `pre_revision_manifest` / `pre_revision_files`: pre-revision manifest view (in-memory and as virtual `project.json`, index, and modified layers); `check_record`; CLI `build`, `check`, `history` |
| [tools/test_recovery_source_revision_history.py](../../../tools/test_recovery_source_revision_history.py) | Step-by-step reversibility and failure controls |
| [views.json](views.json) | 123 inventory-chain adapters registered before the first revision (`inventory.py` unchanged since `1b3332cdd`, parent of round 248; manifest chunks unchanged too) |
| [inventory.py](inventory.py) | Inventory v2: frozen `inventory.py` unchanged, feeding pre-revision views to adapters listed in `views.json` |
| [index_merge.py](index_merge.py) | `index-merge-v1` ledger view for the legacy classifier |
| [check_data.py](check_data.py) | v2 of [run-20261129-publication-12/check_data.py](../run-20261129-publication-12/check_data.py): same sequence, inventory v2, and pre-revision view in `project.json` per data layer |

## Pre-Revision View

`pre_revision_manifest(manifest, record, first)` undoes `revisions[first:]` from newest to oldest: each recorded row
returns to its prior layer at its recorded index, its copy in the revision layer is removed, and an emptied revision
layer is dropped (it did not exist prior to the revision). Fails if the revision layer is missing, its `source_revision`
differs from the record, the manifest holds an unrecorded revision, the row is already present, or native identity of
the recorded row differs from the installed one (same fields checked by `recovery_source_revision`: VA, size,
`indexed_bytes`, `file_offset`, `baseline_sha256`, `link_proof` `native_va`/`size`/`native_sha256`).

`check_record` additionally binds every recorded row to its original round's frozen `proof.json` (SHA-256 pinned):
`map_symbol` and `symbol`, `name`, `size`, `compiled_va`, `compiled_sha256`, native hash; and verifies that the ledger
entry for that VA cites both the original proof and the revision layer label, with ranges matching size.

`build` pulls rows from Git history (parent of each revision round, verified via v1 `retirements`) and requires each row
to match the layer row at the layer file's first appearance in first-parent history, with the layer file modified since
only in recorded revision rounds. `history` checks each partial view `pre_revision_manifest(HEAD, record, k)` against
round `k`'s parent manifest: across all five rounds, `pascal` and all parent layers match byte-for-byte as a prefix,
followed solely by later layers.

Adapters that read the manifest directly through a supplied reader (e.g., `installed()` in `installed-inherited-slots`
or `slots.py`) receive the same view as files: `project.json`, `project-manifest.json` index (with recomputed
`expanded_sha256`), and modified layers encoded via `tools/project_manifest.py`; all other paths pass through unchanged.

## index-merge-v1 and the Legacy Classifier

The ledger generator ([source_coverage.py](../../toolchain/c3/source_coverage.py)) counts as indexed only chunks of the
index entry at the row's own VA. Rows in rounds 261/262 also absorb adjacent index entries (`merges` in `selection.json`);
their `proof.json` counts those bytes in `indexed_bytes` (806 of 862 in round 262), while the ledger does not.
The legacy classifier counts every proven byte inside the index as indexed, causing a 617-byte (12-row) mismatch with
the ledger. [index_merge.py](index_merge.py) constructs the `index-merge-v1` ledger view strictly from verified facts:
the set of foreign index entries inside a row equals its `merges`, every entry lies wholly inside proven ranges, no
entry has its own accepted VA, and the new `indexed_ranges` size equals the row's `indexed_bytes` in the round's
`proof.json`. Only those rows' `indexed_ranges` and derived totals change (`indexed_bytes` +617, `outside_index_bytes`
−617); VA, `ranges`, `proof_sources`, and `full_proved_bytes` stay identical. Without merge rows, the view matches the
file (identical on round 260's ledger). Inventory v2 passes this view to frozen code as `recovery/accepted.json`;
`--raw-ledger` reproduces the original failure. The ledger file itself is untouched pending a v2 ledger generator
supporting merges (integrator decision).

## Usage in a Publication Route

1. Manifest transition: as before, `recovery_source_revision.normalize_previous` in preflight permits row retirement by
   declared revisions (`old → new`). The history record is separate, for frozen derivatives:
   `python tools/recovery_source_revision_history.py check` (on the route tree, no Git required).
2. Inventory: wherever a route called `native-index-audit-20261116/physical/inventory.py` (data checks,
   `checkpoint_prepare.py --refresh-inventory`, map `--physical`), call
   `decomp/experiments/source-revision-views-20261130/inventory.py --output DIR`. Same report (`summary.json`,
   `owners.json`, `physical-ranges.csv`) plus `source-revision-views.json` recording facts for both views.
3. Data checks: point the route's `batch.json` at its own `check_data.py` calling `main(HERE / 'batch.json')` from this
   module (`data_overlays`, `layer_checks`, `source_bytes` of the current tree).
4. `reviewed-inputs`: new files in `tools/` (`recovery_source_revision_history.py`, test) and this directory.
5. New revision round: run `build`, then `history`; the record appends in commit order. If new adapters were registered
   in the inventory chain after `views.json` and a new revision is then recorded, inventory v2 fails until a new group
   with that revision's `first_revision` is added to `views.json` (views file v3).

```powershell
& ".\.local\recovery-venv\Scripts\python.exe" tools/recovery_source_revision_history.py check
& ".\.local\recovery-venv\Scripts\python.exe" -m unittest tools/test_recovery_source_revision_history.py
& ".\.local\recovery-venv\Scripts\python.exe" decomp/experiments/source-revision-views-20261130/inventory.py --output .local/source-revision-views/physical
& ".\.local\recovery-venv\Scripts\python.exe" decomp/experiments/source-revision-views-20261130/check_data.py --batch BATCH.json
```

## Result at ba72c8496 (Round 262)

- Without views, the frozen chain fails in 19 adapters (`pascal-operand-relocations-4..10` and `-13`,
  `installed-ansi-literals-3/5/7`, `compiled-pascal-string-storage`, `inherited-method-pointers(-2)`,
  `declared-method-pointers`, `vmt-method-slots-2/3/4/6`); legacy classifier fails with `Indexed Pascal mismatch`.
- Record: 5 revisions, 270 rows, 73,775 bytes, 52 original proofs; `history` confirms all five views equal their round
  parents' manifests (layer prefix and `pascal`).
- Inventory v2: `passed`, all 123 adapters on pre-revision views, `index-merge-v1` covering 12 rows / 617 bytes.
  Numerator **5,457,078** = 5,456,132 (D2 census before rounds 261/262) + 84 + 862; `installed_pascal` 3,744,853
  (= ledger `full_proved_bytes`), `source_owned_data` 1,712,225.
- `check_data` v2 with publication 12's overlays and `layer_checks` and `source_bytes` 5,457,078: all 12 data layers
  passed (5 undone revisions per view), `project.json` restored byte-for-byte; 9 min 36 s.
- Full EXE, catalog `--check`, and `ledger --check` were not run (outside this task's scope).
