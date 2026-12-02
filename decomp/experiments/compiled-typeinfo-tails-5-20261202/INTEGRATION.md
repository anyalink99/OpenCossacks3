# Integrating compiled-typeinfo-tails-5-20261202

Proposal by ANONU (wave 10), 2026-12-02. Proved on the scratch ROOT `C:/Temp/anonu/s` (HEAD 87fa9ce6b, deliverables 1
and 2 installed, then the source revision game-template-bodies-XStretchBrush-20261202 frozen;
`.local/wave10/ANONU/tools/mkscratch.py`). Logs: `.local/wave10/ANONU/evidence/xsb-ctt5-*.log`. The repository, Git
state and coordination branch were not changed and nothing was claimed. The guarded inventory was not run on scratch
(it refuses revision layers that the Git-built record v2 does not hold); discovery read the HEAD inventory with
batches 3 and 4 marked owned (`C:/Temp/anonu/inv4c`, `tools/invmask.py`).

Order: the source revision game-template-bodies-XStretchBrush-20261202 first (its INTEGRATION.md), then this family.
Without the revision this family selects 0 B. It is independent of batches 3 and 4 (other records, other chunk).

Owner basis: decision of 2026-12-01 on the element-record witness by elType (anonymous-dynarray-typeinfo-2, v2), as
for batch 2: `.3` is paired by the body's patch (version 1's rule), `.2` as its element record, both held to batch 2's
whole-record rule.

## Steps

1. Copy the directory from `.local/wave10/ANONU/proposal/decomp/experiments/compiled-typeinfo-tails-5-20261202/`. All
   files are LF. There is no proof.json; the install writes it.
2. Fresh guarded inventory on the integration base (after the revision and its views):
   `python decomp/experiments/source-revision-views-20261201/inventory.py --output INV`.
   Refresh `excluded-reservations.json` from the active claims of other actors (the proposal has `[]`).
3. `python decomp/experiments/compiled-typeinfo-tails-5-20261202/tests.py` (5 tests).
4. `python decomp/experiments/compiled-typeinfo-tails-5-20261202/discover.py INV --check --workers 2`.
   Expected: `{"targets": 255, "witnesses": 55, "layers_compiled": 229, "paired": 2, "fields": 16, "bytes": 76,
   "kinds": {"tkDynArray anonymous": 76}, "layers": 1, "mismatches": [], "mismatch_count": 0}` (the target and layer
   counts move with the base; the selection must not; at HEAD 93ef81fe6 after deliverables 1 and 2 it passed unchanged
   with `"targets": 235, "witnesses": 53, "layers_compiled": 179`, `evidence/rebase/ctt5-*.log`). If it reports `Different ...`, run it without `--check`,
   review, and regenerate the pins with `python .local/wave10/ANONU/tools/pins.py ROOT compiled-typeinfo-tails-5-20261202`.
5. Claim and install:

   ```
   python tools/recovery.py claim --actor NAME --task "Compiled TypeInfo batch 5: XStretchBrush .2/.3 from the XStretchBrush revision (compiled-typeinfo-tails-5-20261202)"
   python tools/recovery.py run --claim ID --batch decomp/experiments/compiled-typeinfo-tails-5-20261202/recovery-targets.json -- python decomp/experiments/compiled-typeinfo-tails-5-20261202/verify.py --install --workers 2
   ```

   Expected (scratch, 2m24s under load): `{"bytes": 76, "kinds": {"tkDynArray": 76}, "witness": {"layers": 1,
   "records": 2, "placements": 3, "element": 1}}`; one chunk rewrite
   `decomp/recovered/compiled_typeinfo_tails_5_31/chunk_00791026.asm`.
6. `python decomp/experiments/compiled-typeinfo-tails-5-20261202/verify.py` (installed view) and
   `python tools/project_manifest.py check`.
7. Register the adapter at the very top of `storage_adapters()` in
   `decomp/experiments/native-index-audit-20261116/physical/inventory.py` (text:
   `.local/wave10/ANONU/registration-ANONU-ctt5.py.txt`; batch 3's block with `5`).
8. Fresh guarded inventory. Expected: +76 B (5,584,213 -> 5,584,289 after deliverables 1 and 2 on 93ef81fe6; measured
   on the scratch chain, `evidence/rebase/inventory.log`).
9. Ledger: `python tools/recovery.py ledger --experiment decomp/experiments/compiled-typeinfo-tails-5-20261202/proof.json --experiment-verifier decomp/experiments/compiled-typeinfo-tails-5-20261202/proof.json=decomp/experiments/compiled-typeinfo-tails-5-20261202/verify.py`
   (data/metadata rows, not Pascal code bytes).
10. Rerun the generators of the alignment-fill families (fill around 0x791184..0x7911D2).
11. Documentation: SOURCE_DATA.md (eliminated: XStretchBrush `.2`/`.3` now come from the compile of the XStretchBrush
    revision), PROGRESS.md, docs/RECOVERY_HISTORY.md. Full EXE checkpoint, source-edit and runtime stages are pending.
