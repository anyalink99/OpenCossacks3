# Integrating compiled-typeinfo-tails-20-20261202

Proposal by ANONB (wave 11), 2026-12-02. Proved on the fresh scratch ROOT `C:/Temp/anonb/r` (HEAD 9c7b5c499, ANONB's
OSWSoundFileObjects, XWorld and OSWWin32Track revisions and batches 12/14/18 installed by `tools/rebase_chain.sh`,
then the source revision game-template-bodies-OSWScreen-20261202 frozen by `tools/addendum.sh`). Logs:
`.local/wave11/ANONB/evidence/rebase/`. The repository, Git state and coordination branch were not changed and nothing
was claimed. With the record v2 rows, ledger sources and views groups of the four revisions and the batches' adapter
registrations emulated on scratch (`.local/wave11/ANONB/tools/scratch_record_r.py`), the guarded inventory ran there
(`evidence/rebase/inventory2.log`).

Order: the source revision game-template-bodies-OSWScreen-20261202 first (its INTEGRATION.md), then this family.
Without the revision this family selects 0 B. It is independent of batches 3-14 and of ANONA's odd-numbered wave-11
batches (other records, other chunks); it shares the native chunk 0x571010 with batch 18 and was installed after it.

Owner basis: decision of 2026-12-01 on the element-record witness by elType (anonymous-dynarray-typeinfo-2, v2), as
for batch 2: `.2` is paired by the bodies' patches (version 1's rule) and held to batch 2's whole-record rule.

## Steps

1. Copy the directory from `.local/wave11/ANONB/proposal/decomp/experiments/compiled-typeinfo-tails-20-20261202/`.
   All files are LF. There is no proof.json (the install writes it). selection.json, placements.json, pairings.json,
   layers.json, recovery-targets.json and inputs-sha256.json are the scratch discover's output and pins.
2. Fresh guarded inventory on the integration base (after the revision and its views):
   `python decomp/experiments/source-revision-views-20261201/inventory.py --output INV`.
   Refresh `excluded-reservations.json` from the active claims of other actors (the proposal has `[]`).
3. `python decomp/experiments/compiled-typeinfo-tails-20-20261202/tests.py` (5 tests).
4. `python decomp/experiments/compiled-typeinfo-tails-20-20261202/discover.py INV --check --workers 2` (on an
   inventory where the earlier batches are counted; rebase scratch: batches 12/14/18 masked by invmask.py).
   Expected: `{"targets": 213, "witnesses": 49, "layers_compiled": 179, "paired": 1, "fields": 8, "bytes": 34,
   "kinds": {"tkDynArray anonymous": 34}, "layers": 1, "mismatches": [], "mismatch_count": 0}` (the target and
   layer counts move with the base; the selection must not; `evidence/rebase/tails12-discover.log`).
   If it reports `Different ...`, run it without `--check`, review, and regenerate the pins with
   `python .local/wave10/ANONU2/tools/pins.py ROOT compiled-typeinfo-tails-20-20261202` (803 pins; same key set as
   batch 8; they include decomp/recovered/source-data.json, so regenerate them as well when that file moved).
5. Claim and install:

   ```
   python tools/recovery.py claim --actor NAME --task "Compiled TypeInfo batch 20: OSWScreen .2 from the OSWScreen revision (compiled-typeinfo-tails-20-20261202)"
   python tools/recovery.py run --claim ID --batch decomp/experiments/compiled-typeinfo-tails-20-20261202/recovery-targets.json -- python decomp/experiments/compiled-typeinfo-tails-20-20261202/verify.py --install --workers 2
   ```

   Expected: `{"bytes": 34, "kinds": {"tkDynArray": 34}, "witness": {"layers": 1, "records": 1, "placements": 2,
   "element": 0}}`; one chunk rewrite `decomp/recovered/compiled_typeinfo_tails_20_31/chunk_00571010.asm` (the same
   native chunk as batch 18's, rewritten on top of it: install batch 18 first, as proved).
6. `python decomp/experiments/compiled-typeinfo-tails-20-20261202/verify.py` (installed view: 8 fields, 1 chunk) and
   `python tools/project_manifest.py check`.
7. Register the adapter at the very top of `storage_adapters()` in
   `decomp/experiments/native-index-audit-20261116/physical/inventory.py` (text:
   `.local/wave11/ANONB/registration-ANONB-ctt20.py.txt`; batch 8's block with `20`).
8. Fresh guarded inventory. Expected: +34 B (rebase scratch r, HEAD 9c7b5c499 with ANONB's four revisions and batches
   12/14/18/20 emulated: 5,594,818 -> 5,594,852, `evidence/rebase/inventory2.log`).
9. Ledger: `python tools/recovery.py ledger --experiment decomp/experiments/compiled-typeinfo-tails-20-20261202/proof.json --experiment-verifier decomp/experiments/compiled-typeinfo-tails-20-20261202/proof.json=decomp/experiments/compiled-typeinfo-tails-20-20261202/verify.py`
   (data/metadata rows, not Pascal code bytes).
10. Rerun the generators of the alignment-fill families (fill next to 0x57A478..0x57A4BB).
11. Documentation: SOURCE_DATA.md (eliminated: OSWScreen `.2` now comes from the compile of the OSWScreen
    revision),
    PROGRESS.md, docs/RECOVERY_HISTORY.md. Full EXE checkpoint, source-edit and runtime stages are pending.
12. Views: a later source revision lists this family among the adapters registered after the OSWScreen revision in
    its own views group.
