# Integrating compiled-typeinfo-tails-11-20261202

Proposal by ANONA (wave 11), 2026-12-02. Proved on the scratch ROOT `C:/Temp/anona/s` (HEAD 91d7939b2, ANONA's
deliverable 1 installed, then the source revision game-template-bodies-XGameObjectsGrid-20261202 frozen). Logs:
`.local/wave11/ANONA/evidence/xgog/` (first run) and `evidence/chain/` (the re-proof chain, tools/chain.sh). The
repository, Git state and coordination branch were not changed and nothing was claimed. With the record v2 row, ledger
sources and views group of the revision and this family's adapter registration emulated on scratch
(`.local/wave11/ANONA/tools/scratch_record.py`), the guarded inventory ran there (`evidence/chain/inventory.log`).

Order: the source revision game-template-bodies-XGameObjectsGrid-20261202 first (its INTEGRATION.md), then this
family. Without the revision this family selects 0 B. It is independent of batches 3-9 and of ANONB's even-numbered
batches (other records, other chunk).

Owner basis: decision of 2026-12-01 on the element-record witness by elType (anonymous-dynarray-typeinfo-2, v2), as
for batch 2: TXGridGameObjectMap is paired by Normalize's patch (version 1's rule) and `.1` through its element
type (element witness), both held to batch 2's whole-record rule. The revision uses B2 and V5 (its README).

## Steps

1. Copy the directory from `.local/wave11/ANONA/proposal/decomp/experiments/compiled-typeinfo-tails-11-20261202/`.
   All files are LF. There is no proof.json; the install writes it.
2. Fresh guarded inventory on the integration base (after the revision and its views):
   `python decomp/experiments/source-revision-views-20261201/inventory.py --output INV`.
   Refresh `excluded-reservations.json` from the active claims of other actors (the proposal has `[]`).
3. `python decomp/experiments/compiled-typeinfo-tails-11-20261202/tests.py` (5 tests).
4. `python decomp/experiments/compiled-typeinfo-tails-11-20261202/discover.py INV --check --workers 2`.
   Expected: `{"targets": 223, "witnesses": 52, "layers_compiled": 179, "paired": 2, "fields": 10, "bytes": 62,
   "kinds": {"tkDynArray anonymous": 41, "tkDynArray": 21}, "layers": 1, "mismatches": [], "mismatch_count": 0}` (the target and
   layer counts move with the base; the selection must not). If it reports `Different ...`, run it without
   `--check`, review, and regenerate the pins with
   `python .local/wave10/ANONU2/tools/pins.py ROOT compiled-typeinfo-tails-11-20261202`.
5. Claim and install:

   ```
   python tools/recovery.py claim --actor NAME --task "Compiled TypeInfo batch 11: XGameObjectsGrid .1 and TXGridGameObjectMap from the XGameObjectsGrid revision (compiled-typeinfo-tails-11-20261202)"
   python tools/recovery.py run --claim ID --batch decomp/experiments/compiled-typeinfo-tails-11-20261202/recovery-targets.json -- python decomp/experiments/compiled-typeinfo-tails-11-20261202/verify.py --install --workers 2
   ```

   Expected: `{"bytes": 62, "kinds": {"tkDynArray": 62}, "witness": {"layers": 1, "records": 2, "placements": 3,
   "element": 1}}`; one chunk rewrite under `decomp/recovered/compiled_typeinfo_tails_11_31/`.
6. `python decomp/experiments/compiled-typeinfo-tails-11-20261202/verify.py` (installed view) and
   `python tools/project_manifest.py check`.
7. Register the adapter at the very top of `storage_adapters()` in
   `decomp/experiments/native-index-audit-20261116/physical/inventory.py` (text:
   `.local/wave11/ANONA/registration-ANONA-ctt11.py.txt`; batch 9's block with `11`).
8. Fresh guarded inventory. Expected: +62 B (measured on the scratch chain, `evidence/chain/inventory.log`).
9. Ledger: `python tools/recovery.py ledger --experiment decomp/experiments/compiled-typeinfo-tails-11-20261202/proof.json --experiment-verifier decomp/experiments/compiled-typeinfo-tails-11-20261202/proof.json=decomp/experiments/compiled-typeinfo-tails-11-20261202/verify.py`
   (data/metadata rows, not Pascal code bytes).
10. Rerun the generators of the alignment-fill families (fill next to 0x7C032C..0x7C0354 and 0x7C0358..0x7C0391).
11. Documentation: SOURCE_DATA.md (eliminated: XGameObjectsGrid `.1` and TXGridGameObjectMap's element/unit fields now
    come from the compile of the XGameObjectsGrid revision), PROGRESS.md, docs/RECOVERY_HISTORY.md. Full EXE checkpoint, source-edit and runtime
    stages are pending.

Reservations: ANONA's later batches are compiled-typeinfo-tails-13, -15 (odd); ANONB uses the even numbers from -10.
