# Integrating compiled-typeinfo-tails-18-20261202

Proposal by ANONB (wave 11), 2026-12-02. Proved on the scratch ROOT `C:/Temp/anonb/s` (HEAD 6b67789af, ANONB's XPath,
OSWSoundFileObjects, XWorld and OSWPak revisions and batches 10-16 installed, then the source revision
game-template-bodies-OSWWin32Track-20261202 frozen). Logs: `.local/wave11/ANONB/evidence/track/`. The repository, Git
state and coordination branch were not changed and nothing was claimed. With the record v2 row, ledger sources and
views group of the revision and this family's adapter registration emulated on scratch
(`.local/wave11/ANONB/tools/scratch_record.py`), the guarded inventory ran there (`evidence/track/inventory.log`).

Order: the source revision game-template-bodies-OSWWin32Track-20261202 first (its INTEGRATION.md), then this family.
Without the revision this family selects 0 B. It is independent of batches 3-16 and of ANONA's odd-numbered wave-11
batches (other records, other chunk).

Owner basis: decision of 2026-12-01 on the element-record witness by elType (anonymous-dynarray-typeinfo-2, v2), as
for batch 2: `.6` and `.7` are paired by the body's patches (version 1's rule) and held to batch 2's whole-record
rule. The revision repeats the OSWWin32Context revision's declarations (B3, B2, V5).

## Steps

1. Copy the directory from `.local/wave11/ANONB/proposal/decomp/experiments/compiled-typeinfo-tails-18-20261202/`.
   All files are LF. There is no proof.json (the install writes it). selection.json, placements.json, pairings.json,
   layers.json, recovery-targets.json and inputs-sha256.json are the scratch discover's output and pins.
2. Fresh guarded inventory on the integration base (after the revision and its views):
   `python decomp/experiments/source-revision-views-20261201/inventory.py --output INV`.
   Refresh `excluded-reservations.json` from the active claims of other actors (the proposal has `[]`).
3. `python decomp/experiments/compiled-typeinfo-tails-18-20261202/tests.py` (5 tests).
4. `python decomp/experiments/compiled-typeinfo-tails-18-20261202/discover.py INV --check --workers 2` (on an
   inventory where the earlier batches are counted; rebase scratch: batches 12/14 masked by invmask.py).
   Expected: `{"targets": 215, "witnesses": 49, "layers_compiled": 180, "paired": 2, "fields": 16, "bytes": 80,
   "kinds": {"tkDynArray anonymous": 80}, "layers": 1, "mismatches": [], "mismatch_count": 0}` (the target and
   layer counts move with the base; the selection must not; `evidence/track/tails12-discover.log`).
   If it reports `Different ...`, run it without `--check`, review, and regenerate the pins with
   `python .local/wave10/ANONU2/tools/pins.py ROOT compiled-typeinfo-tails-18-20261202` (803 pins; same key set as
   batch 8; they include decomp/recovered/source-data.json, so regenerate them as well when that file moved).
5. Claim and install:

   ```
   python tools/recovery.py claim --actor NAME --task "Compiled TypeInfo batch 18: OSWWin32Context .6/.7 from the OSWWin32Track revision (compiled-typeinfo-tails-18-20261202)"
   python tools/recovery.py run --claim ID --batch decomp/experiments/compiled-typeinfo-tails-18-20261202/recovery-targets.json -- python decomp/experiments/compiled-typeinfo-tails-18-20261202/verify.py --install --workers 2
   ```

   Expected: `{"bytes": 80, "kinds": {"tkDynArray": 80}, "witness": {"layers": 1, "records": 2, "placements": 4,
   "element": 0}}`; one chunk rewrite `decomp/recovered/compiled_typeinfo_tails_18_31/chunk_00571010.asm`.
6. `python decomp/experiments/compiled-typeinfo-tails-18-20261202/verify.py` (installed view: 16 fields, 1 chunk) and
   `python tools/project_manifest.py check`.
7. Register the adapter at the very top of `storage_adapters()` in
   `decomp/experiments/native-index-audit-20261116/physical/inventory.py` (text:
   `.local/wave11/ANONB/registration-ANONB-ctt18.py.txt`; batch 8's block with `18`).
8. Fresh guarded inventory. Expected: +80 B. Measured once after the three ANONB batches 12, 14 and 18 on the
   rebase scratch r (HEAD 9c7b5c499, revisions and batches 12/14/18 emulated): 5,594,581 -> 5,594,818 = +237 =
   88 + 69 + 80 (`evidence/rebase/inventory.log`).
9. Ledger: `python tools/recovery.py ledger --experiment decomp/experiments/compiled-typeinfo-tails-18-20261202/proof.json --experiment-verifier decomp/experiments/compiled-typeinfo-tails-18-20261202/proof.json=decomp/experiments/compiled-typeinfo-tails-18-20261202/verify.py`
   (data/metadata rows, not Pascal code bytes).
10. Rerun the generators of the alignment-fill families (fill next to 0x577B5C..0x577BAB).
11. Documentation: SOURCE_DATA.md (eliminated: OSWWin32Context `.6`/`.7` now come from the compile of the
    OSWWin32Track revision),
    PROGRESS.md, docs/RECOVERY_HISTORY.md. Full EXE checkpoint, source-edit and runtime stages are pending.
12. Views: a later source revision lists this family among the adapters registered after the OSWWin32Track revision
    in its own views group.
