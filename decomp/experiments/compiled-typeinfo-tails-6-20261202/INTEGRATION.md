# Integrating compiled-typeinfo-tails-6-20261202

Proposal by ANONU (wave 10), 2026-12-02. Proved on the scratch ROOT `C:/Temp/anonu/s2` (HEAD 93ef81fe6, deliverables
1-3 installed, then the source revision game-template-bodies-dsCompiler-20261202 frozen). Logs:
`.local/wave10/ANONU/evidence/dsc/`. The repository, Git state and coordination branch were not changed and nothing
was claimed. With the record v2 rows, ledger sources, views groups and adapter registrations of all four revisions
emulated on scratch (`tools/scratch_record.py`), the guarded inventory ran there (`evidence/dsc/inventory.log`).

Order: the source revision game-template-bodies-dsCompiler-20261202 first (its INTEGRATION.md), then this family.
Without the revision this family selects 0 B. It is independent of batches 3-5 (other record, other chunk).

Owner basis: decision of 2026-12-01 on the element-record witness by elType (anonymous-dynarray-typeinfo-2, v2), as
for batch 2: `.5` is paired by the body's patch (version 1's rule) and held to batch 2's whole-record rule.

## Steps

1. Copy the directory from `.local/wave10/ANONU/proposal/decomp/experiments/compiled-typeinfo-tails-6-20261202/`. All
   files are LF. There is no proof.json; the install writes it.
2. Fresh guarded inventory on the integration base (after the revision and its views):
   `python decomp/experiments/source-revision-views-20261201/inventory.py --output INV`.
   Refresh `excluded-reservations.json` from the active claims of other actors (the proposal has `[]`).
3. `python decomp/experiments/compiled-typeinfo-tails-6-20261202/tests.py` (5 tests).
4. `python decomp/experiments/compiled-typeinfo-tails-6-20261202/discover.py INV --check --workers 2`.
   Expected: `{"targets": 233, "witnesses": 52, "layers_compiled": 179, "paired": 1, "fields": 8, "bytes": 35,
   "kinds": {"tkDynArray anonymous": 35}, "layers": 1, "mismatches": [], "mismatch_count": 0}` (the target and layer
   counts move with the base; the selection must not). If it reports `Different ...`, run it without `--check`,
   review, and regenerate the pins with `python .local/wave10/ANONU/tools/pins.py ROOT compiled-typeinfo-tails-6-20261202`.
5. Claim and install:

   ```
   python tools/recovery.py claim --actor NAME --task "Compiled TypeInfo batch 6: dsCompiler .5 from the dsCompiler revision (compiled-typeinfo-tails-6-20261202)"
   python tools/recovery.py run --claim ID --batch decomp/experiments/compiled-typeinfo-tails-6-20261202/recovery-targets.json -- python decomp/experiments/compiled-typeinfo-tails-6-20261202/verify.py --install --workers 2
   ```

   Expected: `{"bytes": 35, "kinds": {"tkDynArray": 35}, "witness": {"layers": 1, "records": 1, "placements": 1,
   "element": 0}}`; one chunk rewrite `decomp/recovered/compiled_typeinfo_tails_6_31/chunk_00521009.asm`.
6. `python decomp/experiments/compiled-typeinfo-tails-6-20261202/verify.py` (installed view) and
   `python tools/project_manifest.py check`.
7. Register the adapter at the very top of `storage_adapters()` in
   `decomp/experiments/native-index-audit-20261116/physical/inventory.py` (text:
   `.local/wave10/ANONU/registration-ANONU-ctt6.py.txt`; batch 3's block with `6`).
8. Fresh guarded inventory. Expected: +35 B (5,584,289 -> 5,584,324 after deliverables 1-3 on 93ef81fe6; measured on
   the scratch chain, `evidence/dsc/inventory.log`).
9. Ledger: `python tools/recovery.py ledger --experiment decomp/experiments/compiled-typeinfo-tails-6-20261202/proof.json --experiment-verifier decomp/experiments/compiled-typeinfo-tails-6-20261202/proof.json=decomp/experiments/compiled-typeinfo-tails-6-20261202/verify.py`
   (data/metadata rows, not Pascal code bytes).
10. Rerun the generators of the alignment-fill families (fill next to 0x52F0F0..0x52F113).
11. Documentation: SOURCE_DATA.md (eliminated: dsCompiler `.5` now comes from the compile of the dsCompiler revision),
    PROGRESS.md, docs/RECOVERY_HISTORY.md. Full EXE checkpoint, source-edit and runtime stages are pending.
