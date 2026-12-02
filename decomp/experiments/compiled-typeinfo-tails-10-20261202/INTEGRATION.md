# Integrating compiled-typeinfo-tails-10-20261202

Proposal by ANONB (wave 11), 2026-12-02. Proved on the scratch ROOT `C:/Temp/anonb/s` (HEAD 6b67789af, then the
source revision game-template-bodies-XPath-20261202 frozen). Logs: `.local/wave11/ANONB/evidence/xpath/`. The
repository, Git state and coordination branch were not changed and nothing was claimed. With the record v2 row, ledger
sources and views group of the revision and this family's adapter registration emulated on scratch
(`.local/wave11/ANONB/tools/scratch_record.py`), the guarded inventory ran there (`evidence/xpath/inventory.log`).

Order: the source revision game-template-bodies-XPath-20261202 first (its INTEGRATION.md), then this family. Without
the revision this family selects 0 B. It is independent of batches 3-8 and of ANONA's odd-numbered wave-11 batches
(other records, other chunk).

Owner basis: decision of 2026-12-01 on the element-record witness by elType (anonymous-dynarray-typeinfo-2, v2), as
for batch 2: `.3`, `.4` and `.6` are paired by the body's patches (version 1's rule) and held to batch 2's
whole-record rule. The revision itself uses V1 (the declared OSWPersistentClasses) and B2.

## Steps

1. Copy the directory from `.local/wave11/ANONB/proposal/decomp/experiments/compiled-typeinfo-tails-10-20261202/`.
   All files are LF. There is no proof.json (the install writes it). selection.json, placements.json, pairings.json,
   layers.json, recovery-targets.json and inputs-sha256.json are the scratch discover's output and pins.
2. Fresh guarded inventory on the integration base (after the revision and its views):
   `python decomp/experiments/source-revision-views-20261201/inventory.py --output INV`.
   Refresh `excluded-reservations.json` from the active claims of other actors (the proposal has `[]`).
3. `python decomp/experiments/compiled-typeinfo-tails-10-20261202/tests.py` (5 tests).
4. `python decomp/experiments/compiled-typeinfo-tails-10-20261202/discover.py INV --check --workers 2`.
   Expected: `{"targets": 225, "witnesses": 52, "layers_compiled": 180, "paired": 3, "fields": 24, "bytes": 90,
   "kinds": {"tkDynArray anonymous": 90}, "layers": 1, "mismatches": [], "mismatch_count": 0}` (the target and
   layer counts move with the base; the selection must not; scratch: 2 min 36 s, `evidence/xpath/tails10-discover.log`).
   If it reports `Different ...`, run it without `--check`, review, and regenerate the pins with
   `python .local/wave10/ANONU2/tools/pins.py ROOT compiled-typeinfo-tails-10-20261202` (803 pins; same key set as
   batch 8; they include decomp/recovered/source-data.json, so regenerate them as well when that file moved).
5. Claim and install:

   ```
   python tools/recovery.py claim --actor NAME --task "Compiled TypeInfo batch 10: XPath .3/.4/.6 from the XPath revision (compiled-typeinfo-tails-10-20261202)"
   python tools/recovery.py run --claim ID --batch decomp/experiments/compiled-typeinfo-tails-10-20261202/recovery-targets.json -- python decomp/experiments/compiled-typeinfo-tails-10-20261202/verify.py --install --workers 2
   ```

   Expected: `{"bytes": 90, "kinds": {"tkDynArray": 90}, "witness": {"layers": 1, "records": 3, "placements": 3,
   "element": 0}}`; one chunk rewrite `decomp/recovered/compiled_typeinfo_tails_10_31/chunk_00851032.asm`.
6. `python decomp/experiments/compiled-typeinfo-tails-10-20261202/verify.py` (installed view: 24 fields, 1 chunk) and
   `python tools/project_manifest.py check`.
7. Register the adapter at the very top of `storage_adapters()` in
   `decomp/experiments/native-index-audit-20261116/physical/inventory.py` (text:
   `.local/wave11/ANONB/registration-ANONB-ctt10.py.txt`; batch 8's block with `10`).
8. Fresh guarded inventory. Expected: +90 B (see `evidence/xpath/inventory.log`: 5,593,135 -> 5,593,225 on
   6b67789af with the revision emulated).
9. Ledger: `python tools/recovery.py ledger --experiment decomp/experiments/compiled-typeinfo-tails-10-20261202/proof.json --experiment-verifier decomp/experiments/compiled-typeinfo-tails-10-20261202/proof.json=decomp/experiments/compiled-typeinfo-tails-10-20261202/verify.py`
   (data/metadata rows, not Pascal code bytes).
10. Rerun the generators of the alignment-fill families (fill next to 0x85BB38..0x85BBAE).
11. Documentation: SOURCE_DATA.md (eliminated: XPath `.3`/`.4`/`.6` now come from the compile of the XPath
    revision), PROGRESS.md, docs/RECOVERY_HISTORY.md. Full EXE checkpoint, source-edit and runtime stages are pending.
12. Views: a later source revision (for example ANONB's XTopZone revision) lists this family among the adapters
    registered after the XPath revision in its own views group.
