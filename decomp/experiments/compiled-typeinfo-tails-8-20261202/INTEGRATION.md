# Integrating compiled-typeinfo-tails-8-20261202

Proposal by ANONU2 (wave 10), 2026-12-02. Proved on the scratch ROOT `C:/Temp/anonu2/s` (HEAD 4db42f7f6, ANONU's four
source revisions, the OSWWin32Context revision and compiled-typeinfo-tails-7-20261202 installed, then the source revision
game-template-bodies-XStretchGroupCollection-20261202 frozen). Logs:
`.local/wave10/ANONU2/evidence/xsgc/`. The repository, Git state and coordination branch were not changed and
nothing was claimed. With the record v2 rows, ledger sources and views groups of the six revisions and this family's
adapter registration emulated on scratch (`.local/wave10/ANONU2/tools/scratch_record3.py`), the guarded inventory ran
there (`evidence/xsgc/inventory.log`).

Order: the source revision game-template-bodies-XStretchGroupCollection-20261202 first (its INTEGRATION.md), then this family.
Without the revision this family selects 0 B. It is independent of batches 3-7 (other record, other chunk).

Owner basis: decision of 2026-12-01 on the element-record witness by elType (anonymous-dynarray-typeinfo-2, v2), as
for batch 2: `.6` is paired by the bodies' patches (version 1's rule) and held to batch 2's whole-record
rule. The revision itself uses V1 (the declared OSWPersistentClasses) and V5 (2026-12-02, second
round) for the layout-only field at 0x40.

## Steps

1. Copy the directory from `.local/wave10/ANONU2/proposal/decomp/experiments/compiled-typeinfo-tails-8-20261202/`.
   All files are LF. There is no proof.json; the install writes it.
2. Fresh guarded inventory on the integration base (after the revision and its views):
   `python decomp/experiments/source-revision-views-20261201/inventory.py --output INV`.
   Refresh `excluded-reservations.json` from the active claims of other actors (the proposal has `[]`).
3. `python decomp/experiments/compiled-typeinfo-tails-8-20261202/tests.py` (5 tests).
4. `python decomp/experiments/compiled-typeinfo-tails-8-20261202/discover.py INV --check --workers 2`.
   Expected: `{"targets": 226, "witnesses": 52, "layers_compiled": 180, "paired": 1, "fields": 8, "bytes": 38,
   "kinds": {"tkDynArray anonymous": 38}, "layers": 1, "mismatches": [], "mismatch_count": 0}` (the target and
   layer counts move with the base; the selection must not). If it reports `Different ...`, run it without
   `--check`, review, and regenerate the pins with
   `python .local/wave10/ANONU2/tools/pins.py ROOT compiled-typeinfo-tails-8-20261202`.
5. Claim and install:

   ```
   python tools/recovery.py claim --actor NAME --task "Compiled TypeInfo batch 8: XStretchBrush .6 from the XStretchGroupCollection revision (compiled-typeinfo-tails-8-20261202)"
   python tools/recovery.py run --claim ID --batch decomp/experiments/compiled-typeinfo-tails-8-20261202/recovery-targets.json -- python decomp/experiments/compiled-typeinfo-tails-8-20261202/verify.py --install --workers 2
   ```

   Expected: `{"bytes": 38, "kinds": {"tkDynArray": 38}, "witness": {"layers": 1, "records": 1, "placements": 2,
   "element": 0}}`; one chunk rewrite `decomp/recovered/compiled_typeinfo_tails_8_31/chunk_00791026.asm`.
6. `python decomp/experiments/compiled-typeinfo-tails-8-20261202/verify.py` (installed view) and
   `python tools/project_manifest.py check`.
7. Register the adapter at the very top of `storage_adapters()` in
   `decomp/experiments/native-index-audit-20261116/physical/inventory.py` (text:
   `.local/wave10/ANONU2/registration-ANONU2-ctt8.py.txt`; batch 7's block with `8`).
8. Fresh guarded inventory. Expected: +38 B (5,588,982 -> 5,589,020 on 4db42f7f6 with the six revisions and batch 7 emulated; measured on the scratch chain, `evidence/xsgc/inventory.log`).
9. Ledger: `python tools/recovery.py ledger --experiment decomp/experiments/compiled-typeinfo-tails-8-20261202/proof.json --experiment-verifier decomp/experiments/compiled-typeinfo-tails-8-20261202/proof.json=decomp/experiments/compiled-typeinfo-tails-8-20261202/verify.py`
   (data/metadata rows, not Pascal code bytes).
10. Rerun the generators of the alignment-fill families (fill next to 0x791334..0x791359).
11. Documentation: SOURCE_DATA.md (eliminated: XStretchBrush `.6` now comes from the compile of the
    XStretchGroupCollection revision), PROGRESS.md, docs/RECOVERY_HISTORY.md. Full EXE checkpoint, source-edit and runtime
    stages are pending.
