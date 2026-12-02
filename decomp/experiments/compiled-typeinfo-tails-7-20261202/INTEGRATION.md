# Integrating compiled-typeinfo-tails-7-20261202

Proposal by ANONU2 (wave 10), 2026-12-02. Proved on the scratch ROOT `C:/Temp/anonu2/s` (HEAD 4db42f7f6, ANONU's four
source revisions frozen, then the source revision game-template-bodies-OSWWin32Context-20261202 frozen). Logs:
`.local/wave10/ANONU2/evidence/oswwin32/`. The repository, Git state and coordination branch were not changed and
nothing was claimed. With the record v2 rows, ledger sources and views group of the five revisions and this family's
adapter registration emulated on scratch (`.local/wave10/ANONU2/tools/scratch_record2.py`), the guarded inventory ran
there (`evidence/oswwin32/inventory.log`).

Order: the source revision game-template-bodies-OSWWin32Context-20261202 first (its INTEGRATION.md), then this family.
Without the revision this family selects 0 B. It is independent of ANONU's batches 3-6 (other records, other chunk).

Owner basis: decision of 2026-12-01 on the element-record witness by elType (anonymous-dynarray-typeinfo-2, v2), as
for batch 2: `.2`/`.3`/`.4` are paired by the bodies' patches (version 1's rule) and held to batch 2's whole-record
rule. The revision itself uses V5 (2026-12-02, second round) for the layout-only field at 0x44.

## Steps

1. Copy the directory from `.local/wave10/ANONU2/proposal/decomp/experiments/compiled-typeinfo-tails-7-20261202/`.
   All files are LF. There is no proof.json; the install writes it.
2. Fresh guarded inventory on the integration base (after the revision and its views):
   `python decomp/experiments/source-revision-views-20261201/inventory.py --output INV`.
   Refresh `excluded-reservations.json` from the active claims of other actors (the proposal has `[]`).
3. `python decomp/experiments/compiled-typeinfo-tails-7-20261202/tests.py` (5 tests).
4. `python decomp/experiments/compiled-typeinfo-tails-7-20261202/discover.py INV --check --workers 2`.
   Expected: `{"targets": 229, "witnesses": 52, "layers_compiled": 179, "paired": 3, "fields": 24, "bytes": 120,
   "kinds": {"tkDynArray anonymous": 120}, "layers": 1, "mismatches": [], "mismatch_count": 0}` (the target and
   layer counts move with the base; the selection must not). If it reports `Different ...`, run it without
   `--check`, review, and regenerate the pins with
   `python .local/wave10/ANONU2/tools/pins.py ROOT compiled-typeinfo-tails-7-20261202`.
5. Claim and install:

   ```
   python tools/recovery.py claim --actor NAME --task "Compiled TypeInfo batch 7: OSWWin32Context .2/.3/.4 from the OSWWin32Context revision (compiled-typeinfo-tails-7-20261202)"
   python tools/recovery.py run --claim ID --batch decomp/experiments/compiled-typeinfo-tails-7-20261202/recovery-targets.json -- python decomp/experiments/compiled-typeinfo-tails-7-20261202/verify.py --install --workers 2
   ```

   Expected: `{"bytes": 120, "kinds": {"tkDynArray": 120}, "witness": {"layers": 1, "records": 3, "placements": 5,
   "element": 0}}`; one chunk rewrite `decomp/recovered/compiled_typeinfo_tails_7_31/chunk_00571010.asm`.
6. `python decomp/experiments/compiled-typeinfo-tails-7-20261202/verify.py` (installed view) and
   `python tools/project_manifest.py check`.
7. Register the adapter at the very top of `storage_adapters()` in
   `decomp/experiments/native-index-audit-20261116/physical/inventory.py` (text:
   `.local/wave10/ANONU2/registration-ANONU2-ctt7.py.txt`; batch 6's block with `7`).
8. Fresh guarded inventory. Expected: +120 B (5,588,862 -> 5,588,982 on 4db42f7f6 with the five revisions emulated; measured on the scratch chain, `evidence/oswwin32/inventory.log`).
9. Ledger: `python tools/recovery.py ledger --experiment decomp/experiments/compiled-typeinfo-tails-7-20261202/proof.json --experiment-verifier decomp/experiments/compiled-typeinfo-tails-7-20261202/proof.json=decomp/experiments/compiled-typeinfo-tails-7-20261202/verify.py`
   (data/metadata rows, not Pascal code bytes).
10. Rerun the generators of the alignment-fill families (fill next to 0x577A10..0x577A87).
11. Documentation: SOURCE_DATA.md (eliminated: OSWWin32Context `.2`/`.3`/`.4` now come from the compile of the
    OSWWin32Context revision), PROGRESS.md, docs/RECOVERY_HISTORY.md. Full EXE checkpoint, source-edit and runtime
    stages are pending.
