# Integrating compiled-typeinfo-tails-9-20261202

Proposal by ANONA (wave 11), 2026-12-02. Proved on the scratch ROOT `C:/Temp/anona/s` (HEAD 91d7939b2, then the source
revision game-template-bodies-XDScriptSteamAPP-20261202 frozen). Logs: `.local/wave11/ANONA/evidence/xsa/`. The
repository, Git state and coordination branch were not changed and nothing was claimed. With the record v2 row, ledger
sources and views group of the revision and this family's adapter registration emulated on scratch
(`.local/wave11/ANONA/tools/scratch_record.py`), the guarded inventory ran there (`evidence/xsa/inventory.log`).

Order: the source revision game-template-bodies-XDScriptSteamAPP-20261202 first (its INTEGRATION.md), then this
family. Without the revision this family selects 0 B. It is independent of batches 3-8 and of ANONB's even-numbered
batches (other records, other chunk).

Owner basis: decision of 2026-12-01 on the element-record witness by elType (anonymous-dynarray-typeinfo-2, v2), as
for batch 2: `.148`/`.149` are paired by the bodies' patches (version 1's rule) and held to batch 2's whole-record
rule.

## Steps

1. Copy the directory from `.local/wave11/ANONA/proposal/decomp/experiments/compiled-typeinfo-tails-9-20261202/`.
   All files are LF. There is no proof.json; the install writes it.
2. Fresh guarded inventory on the integration base (after the revision and its views):
   `python decomp/experiments/source-revision-views-20261201/inventory.py --output INV`.
   Refresh `excluded-reservations.json` from the active claims of other actors (the proposal has `[]`).
3. `python decomp/experiments/compiled-typeinfo-tails-9-20261202/tests.py` (5 tests).
4. `python decomp/experiments/compiled-typeinfo-tails-9-20261202/discover.py INV --check --workers 2`.
   Expected: `{"targets": 225, "witnesses": 52, "layers_compiled": 179, "paired": 2, "fields": 16, "bytes": 86,
   "kinds": {"tkDynArray anonymous": 86}, "layers": 1, "mismatches": [], "mismatch_count": 0}` (the target and
   layer counts move with the base; the selection must not). If it reports `Different ...`, run it without
   `--check`, review, and regenerate the pins with
   `python .local/wave10/ANONU2/tools/pins.py ROOT compiled-typeinfo-tails-9-20261202`.
5. Claim and install:

   ```
   python tools/recovery.py claim --actor NAME --task "Compiled TypeInfo batch 9: XDScriptSteamAPP .148/.149 from the XDScriptSteamAPP revision (compiled-typeinfo-tails-9-20261202)"
   python tools/recovery.py run --claim ID --batch decomp/experiments/compiled-typeinfo-tails-9-20261202/recovery-targets.json -- python decomp/experiments/compiled-typeinfo-tails-9-20261202/verify.py --install --workers 2
   ```

   Expected: `{"bytes": 86, "kinds": {"tkDynArray": 86}, "witness": {"layers": 1, "records": 2, "placements": 2,
   "element": 0}}`; one chunk rewrite under `decomp/recovered/compiled_typeinfo_tails_9_31/`.
6. `python decomp/experiments/compiled-typeinfo-tails-9-20261202/verify.py` (installed view) and
   `python tools/project_manifest.py check`.
7. Register the adapter at the very top of `storage_adapters()` in
   `decomp/experiments/native-index-audit-20261116/physical/inventory.py` (text:
   `.local/wave11/ANONA/registration-ANONA-ctt9.py.txt`; batch 8's block with `9`).
8. Fresh guarded inventory. Expected: +86 B (measured on the scratch chain, `evidence/xsa/inventory.log`).
9. Ledger: `python tools/recovery.py ledger --experiment decomp/experiments/compiled-typeinfo-tails-9-20261202/proof.json --experiment-verifier decomp/experiments/compiled-typeinfo-tails-9-20261202/proof.json=decomp/experiments/compiled-typeinfo-tails-9-20261202/verify.py`
   (data/metadata rows, not Pascal code bytes).
10. Rerun the generators of the alignment-fill families (fill next to 0x704420..0x70444A and 0x704FF8..0x705022).
11. Documentation: SOURCE_DATA.md (eliminated: XDScriptSteamAPP `.148`/`.149` now come from the compile of the
    XDScriptSteamAPP revision), PROGRESS.md, docs/RECOVERY_HISTORY.md. Full EXE checkpoint, source-edit and runtime
    stages are pending.

Reservations: ANONA's later batches are compiled-typeinfo-tails-11, -13, -15 (odd); ANONB uses the even numbers from -10.
