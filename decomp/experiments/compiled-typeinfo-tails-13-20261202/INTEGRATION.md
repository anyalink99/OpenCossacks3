# Integrating compiled-typeinfo-tails-13-20261202

Proposal by ANONA (wave 11), 2026-12-02. Proved on the scratch ROOT `C:/Temp/anona/s` (HEAD 91d7939b2, ANONA's deliverables 1 and 2 installed, then the source revision game-template-bodies-XMapGenerator-20261202 frozen). Logs: `.local/wave11/ANONA/evidence/chain/` (tools/chain.sh). The
repository, Git state and coordination branch were not changed and nothing was claimed. With the record v2 row, ledger
sources and views group of the revision and this family's adapter registration emulated on scratch
(`.local/wave11/ANONA/tools/scratch_record.py`), the guarded inventory ran there (`evidence/chain/inventory.log`).

Order: the source revision game-template-bodies-XMapGenerator-20261202 first (its INTEGRATION.md), then this
family. Without the revision this family selects 0 B. It is independent of batches 3-11 and of ANONB's even-numbered
batches (other records, other chunk).

Owner basis: decision of 2026-12-01 on the element-record witness by elType (anonymous-dynarray-typeinfo-2, v2), as
for batch 2: TXHeightMap, TXTileMap and the outer levels are paired by the destructor's patches (version 1's
rule), the inner levels through their element types (element witness), both held to batch 2's whole-record rule. The revision uses B2 and V5 (its README). XTileSmooth `.1` belongs to ANONB's half of the split; announced in `.local/wave11/ANONA/SPLIT.txt`.

## Steps

1. Copy the directory from `.local/wave11/ANONA/proposal/decomp/experiments/compiled-typeinfo-tails-13-20261202/`.
   All files are LF. There is no proof.json; the install writes it.
2. Fresh guarded inventory on the integration base (after the revision and its views):
   `python decomp/experiments/source-revision-views-20261201/inventory.py --output INV`.
   Refresh `excluded-reservations.json` from the active claims of other actors (the proposal has `[]`).
3. `python decomp/experiments/compiled-typeinfo-tails-13-20261202/tests.py` (5 tests).
4. `python decomp/experiments/compiled-typeinfo-tails-13-20261202/discover.py INV --check --workers 2`.
   Expected: `{"targets": 221, "witnesses": 51, "layers_compiled": 175, "paired": 12, "fields": 84, "bytes": 416, "kinds": {"tkDynArray anonymous": 382, "tkDynArray": 34}, "layers": 1, "mismatches": [], "mismatch_count": 0}`
   (the target and layer counts move with the base; the selection must not). If it reports `Different ...`, run it without
   `--check`, review, and regenerate the pins with
   `python .local/wave10/ANONU2/tools/pins.py ROOT compiled-typeinfo-tails-13-20261202`.
5. Claim and install:

   ```
   python tools/recovery.py claim --actor NAME --task "Compiled TypeInfo batch 13: XMapGenerator .1/.4/.5/.8-.13, TXHeightMap, XTileSmooth .1 and TXTileMap from the XMapGenerator revision (compiled-typeinfo-tails-13-20261202)"
   python tools/recovery.py run --claim ID --batch decomp/experiments/compiled-typeinfo-tails-13-20261202/recovery-targets.json -- python decomp/experiments/compiled-typeinfo-tails-13-20261202/verify.py --install --workers 2
   ```

   Expected: `{"bytes": 416, "kinds": {"tkDynArray": 416}, "witness": {"layers": 1, "records": 12, "placements": 16, "element": 6}}`
6. `python decomp/experiments/compiled-typeinfo-tails-13-20261202/verify.py` (installed view) and
   `python tools/project_manifest.py check`.
7. Register the adapter at the very top of `storage_adapters()` in
   `decomp/experiments/native-index-audit-20261116/physical/inventory.py` (text:
   `.local/wave11/ANONA/registration-ANONA-ctt13.py.txt`; batch 9's block with `13`).
8. Fresh guarded inventory. Expected: +416 B (measured on the scratch chain, `evidence/chain/inventory.log`).
9. Ledger: `python tools/recovery.py ledger --experiment decomp/experiments/compiled-typeinfo-tails-13-20261202/proof.json --experiment-verifier decomp/experiments/compiled-typeinfo-tails-13-20261202/proof.json=decomp/experiments/compiled-typeinfo-tails-13-20261202/verify.py`
   (data/metadata rows, not Pascal code bytes).
10. Rerun the generators of the alignment-fill families (fill next to the records 0x71C08C..0x71C740 and 0x72D628..0x72D670).
11. Documentation: SOURCE_DATA.md (eliminated: XMapGenerator `.1`, `.4`, `.5`, `.8`..`.13`, XTileSmooth `.1` and the
    element/unit fields of TXHeightMap and TXTileMap now come from the compile of the XMapGenerator revision), PROGRESS.md, docs/RECOVERY_HISTORY.md. Full EXE checkpoint, source-edit and runtime
    stages are pending.

Reservations: ANONA's later batch is compiled-typeinfo-tails-15 (odd); ANONB uses the even numbers from -10.
