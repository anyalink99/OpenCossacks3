# Integrating compiled-typeinfo-tails-3-20261202

Proposal by ANONU (wave 10), 2026-12-02. Proved on the scratch ROOT `C:/Temp/anonu/s` (HEAD 87fa9ce6b with the source
revision game-template-bodies-XStateMachine-20261202 frozen first; `.local/wave10/ANONU/tools/mkscratch.py`). Logs:
`.local/wave10/ANONU/evidence/xsm-ctt3-*.log`. The repository, Git state and coordination branch were not changed and
nothing was claimed. The guarded inventory was not run on scratch (it refuses a revision layer that the Git-built
record v2 does not hold); discovery read the HEAD inventory (`C:/Temp/integ2/inv4`, 5,582,297), which the revision
does not change.

Order: the source revision game-template-bodies-XStateMachine-20261202 first (its INTEGRATION.md: freeze, commit,
record v2, views group 5), then this family. Without the revision this family selects 0 B.

Owner basis: decision of 2026-12-01 on the element-record witness by elType (anonymous-dynarray-typeinfo-2, v2), as
for batch 2 (here the record is paired by the body's patch, version 1's rule, and held to batch 2's whole-record rule).

## Steps

1. Copy the directory from `.local/wave10/ANONU/proposal/decomp/experiments/compiled-typeinfo-tails-3-20261202/`. All
   files are LF. There is no proof.json; the install writes it.
2. Fresh guarded inventory on the integration base (after the revision and its views group):
   `python decomp/experiments/source-revision-views-20261201/inventory.py --output INV`.
   Refresh `excluded-reservations.json` from the active claims of other actors (sorted `[start, end)` VA ranges;
   the proposal has `[]`).
3. `python decomp/experiments/compiled-typeinfo-tails-3-20261202/tests.py` (5 tests, compiles pascal-commctl once; 16 s).
4. `python decomp/experiments/compiled-typeinfo-tails-3-20261202/discover.py INV --check --workers 2`
   (compiles about 230 candidate layers; `--cache DIR` keeps the images for a rerun; scratch 1m42s).
   Expected: `{"targets": 264, "witnesses": 58, "layers_compiled": 232, "paired": 1, "fields": 8, "bytes": 38,
   "kinds": {"tkDynArray anonymous": 38}, "layers": 1, "mismatches": [], "mismatch_count": 0}` (the target and
   layer counts move with the base; the selection must not). Re-proved at HEAD 93ef81fe6 (after INTEG3's six
   families, INV = INTEG3's `C:/Temp/integ3/inv6`, 5,583,919): `--check` passed unchanged with `"targets": 244,
   "witnesses": 56, "layers_compiled": 182` and the same selection and pins (`evidence/rebase/ctt3-*.log`).
   * If it reports `Different ...` because the base moved, run it without `--check`, review the summary, and
     regenerate the pins: `python .local/wave10/ANONU/tools/pins.py ROOT compiled-typeinfo-tails-3-20261202`
     (ANON3's pins.py: this family's files except verify.py, tests.py, README.md, INTEGRATION.md, proof.json,
     recovery-targets.json, inputs-sha256.json; version 1's plan.py/describe.py and its other pins; the route inputs).
5. Claim and install:

   ```
   python tools/recovery.py claim --actor NAME --task "Compiled TypeInfo batch 3: XStateMachine .2 from the XStateMachine revision (compiled-typeinfo-tails-3-20261202)"
   python tools/recovery.py run --claim ID --batch decomp/experiments/compiled-typeinfo-tails-3-20261202/recovery-targets.json -- python decomp/experiments/compiled-typeinfo-tails-3-20261202/verify.py --install --workers 2
   ```

   Expected (scratch, 1m19s): `{"bytes": 38, "kinds": {"tkDynArray": 38}, "witness": {"layers": 1, "records": 1,
   "placements": 2, "element": 0}}`; one chunk rewrite `decomp/recovered/compiled_typeinfo_tails_3_31/chunk_00861032.asm`
   (it replaces batch 2's `compiled_typeinfo_tails_31/chunk_00861032.asm` in the manifest; `prior_manifest` restores it).
6. `python decomp/experiments/compiled-typeinfo-tails-3-20261202/verify.py` (installed view) and
   `python tools/project_manifest.py check`. Batch 2's own verify.py no longer runs directly after this install
   (its chunk is replaced and layer 133 changed); the guarded inventory composes both.
7. Register the adapter at the very top of `storage_adapters()` in
   `decomp/experiments/native-index-audit-20261116/physical/inventory.py` (text:
   `.local/wave10/ANONU/registration-ANONU-ctt3.py.txt`):

   ```python
       compiled_typeinfo_tails_3_20261202 = 'compiled-typeinfo-tails-3-20261202'
       if any(r['source'].startswith('compiled_typeinfo_tails_3_31/chunk_') for r in manifest['chunks']):
           adapter = load_storage_adapter(compiled_typeinfo_tails_3_20261202, read)
           prior = adapter.prior_manifest(read, manifest)
           for name, original in storage_adapters(prior, read):
               def composed(reader, current, blob, previous=original):
                   require(current["chunks"] == manifest["chunks"], "Different installed compiled TypeInfo batch 3 chunks")
                   return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
               yield name, SimpleNamespace(owners=composed)
           yield compiled_typeinfo_tails_3_20261202, adapter
           return
   ```

8. Fresh guarded inventory. Expected: +38 B (5,582,297 -> 5,582,335 on 87fa9ce6b; 5,583,919 -> 5,583,957 on 93ef81fe6).
   The scratch chain at 93ef81fe6 (deliverables 1-3, record/views/ledger emulated) ended at 5,584,289 = 5,583,919 + 370
   (`evidence/rebase/inventory.log`; record check 13 revisions, 423 rows).
9. Ledger: `python tools/recovery.py ledger --experiment decomp/experiments/compiled-typeinfo-tails-3-20261202/proof.json --experiment-verifier decomp/experiments/compiled-typeinfo-tails-3-20261202/proof.json=decomp/experiments/compiled-typeinfo-tails-3-20261202/verify.py`
   (data/metadata rows, not Pascal code bytes).
10. Rerun the generators of the alignment-fill families: the unowned bytes next to the record (0x8622E9..0x8622EB
    in front of it, 0x862312..0x862313 behind it) may become eligible.
11. Documentation: SOURCE_DATA.md (eliminated: XStateMachine `.2` now comes from the compile of the XStateMachine
    revision), PROGRESS.md, docs/RECOVERY_HISTORY.md. Full EXE checkpoint, source-edit and runtime stages are pending.
