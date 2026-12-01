# Integrating compiled-typeinfo-tails-2-20261201

Proposal by ANON3 (wave 8), 2026-12-01. Proved on two scratch ROOTs (`.local/wave8/ANON3/tools/mkscratch.py`, from
META's: manifest and `recovery/` of the committed HEAD by `git archive`, real copies of `tools/` and
`decomp/toolchain/`, junctions elsewhere). The repository, Git state and coordination branch were not changed and
nothing was claimed. Logs: `.local/wave8/ANON3/evidence/`.

* `C:/Temp/anon3/s4`, HEAD b7c9a5eed: source revision game-template-bodies-RealUnits-20261201 frozen first, then
  this family (**672 B**, the shipped outputs), then the optional library module (279 B). Every check mode passes
  after the last install (`s4-*.log`). The guarded inventory cannot run there: the revision is not in
  source-revisions.json (that record needs the round's commit) and the inventory refuses an unrecorded revision
  layer (`evidence/early-s-s2/s2-inventory-1-chain.log`). Discovery used the s3 base inventory (HEAD 31f326b82; b7c9a5eed only adds the
  72 B of interface thunk targets, no TypeInfo byte).
* `C:/Temp/anon3/s3`, HEAD 31f326b82, without the revision: this family **497 B**, guarded inventory 5,576,421 ->
  5,576,918, then the library module -> 5,577,197 (`s3-inventory-*.log`; outputs of that run in
  `evidence/s3-ctt2-outputs/`).

Order: the source revision game-template-bodies-RealUnits-20261201 first (its INTEGRATION.md: freeze, commit,
source-revisions.json, views.json), then this family. Without the revision this family still installs, with 497 B
(rerun discover without `--check` and re-pin, step 4).

Owner basis: decision of 2026-12-01 on the element-record witness by elType (anonymous-dynarray-typeinfo-2, v2),
applied here to every type reference that compiled-typeinfo-tails-20261130 models (set CompType, record field
type, array element type). Independent of the other wave-8 families: no selected byte overlaps any proposal of
META, DATAR or FRAG (checked against their recovery-targets.json files), and the ranges of compiled-interface-declarations (DATA7/DATAR),
anonymous-dynarray-typeinfo-2 (ANON2/DATAR) and anonymous-dynarray-typeinfo-3 (META) are excluded by
`deferred-ranges.json`. It composes by peeling (`prior_manifest`), like version 1.

## Steps

1. Copy the directory from `.local/wave8/ANON3/proposal/decomp/experiments/compiled-typeinfo-tails-2-20261201/`.
   All files are LF. There is no proof.json; the install writes it.
2. Fresh guarded inventory on the integration base:
   `python decomp/experiments/source-revision-views-20261130/inventory.py --output INV`.
   Refresh `excluded-reservations.json` from the active claims of other actors (sorted `[start, end)` VA ranges;
   the proposal has `[]`, as at the wave-8 start).
3. `python decomp/experiments/compiled-typeinfo-tails-2-20261201/tests.py` (5 tests, compiles pascal-commctl once).
4. `python decomp/experiments/compiled-typeinfo-tails-2-20261201/discover.py INV --check --workers 2`
   (compiles about 250 candidate layers, a few minutes; `--cache DIR` keeps the images for a rerun).
   * On s4 (with the RealUnits revision) it printed `{"targets": 305, "witnesses": 71, "layers_compiled": 253,
     "paired": 23, "fields": 142, "bytes": 672, ...}`; without the revision (s3) 18 records, 102 fields, 497 B.
   * If it reports `Different ...` because the base moved, run it without `--check` and review the summary
     (`--report FILE` lists unpaired targets, refused fields, unfaithful anonymous records and mismatches). Then
     regenerate the pins: `python .local/wave8/ANON3/tools/pins.py ROOT compiled-typeinfo-tails-2-20261201`
     (this family's files except verify.py, tests.py, README.md, INTEGRATION.md, proof.json,
     recovery-targets.json, inputs-sha256.json; version 1's plan.py and describe.py; version 1's other pins
     (editor-type-declarations producer/physical/verify, carrier compilers, DCC32, Delphi 7 library, NASM); the
     route inputs compiled-data-values-20261130/{physical,data}.py, source-data.json,
     fixed-map-bindings-127/setdown_data.py).
5. Claim and install:

   ```
   python tools/recovery.py claim --actor NAME --task "Compiled TypeInfo v2: anonymous element records (compiled-typeinfo-tails-2-20261201)"
   python tools/recovery.py run --claim ID --batch decomp/experiments/compiled-typeinfo-tails-2-20261201/recovery-targets.json -- python decomp/experiments/compiled-typeinfo-tails-2-20261201/verify.py --install --workers 2
   ```

   verify.py compiles the layers of layers.json afresh (no cache), about two minutes. Expected (s4):
   `{"bytes": 672, ..., "witness": {"layers": 6, "records": 23, "placements": 26, "element": 9}}`; eleven chunk
   rewrites under `decomp/recovered/compiled_typeinfo_tails_31/` (chunk_00421002, 00441002, 00471002, 00481002,
   0054100f, 005d1014, 005e1014, 007b1026, 007d1027, 0084102e, 00861032).
6. `python decomp/experiments/compiled-typeinfo-tails-2-20261201/verify.py` (installed view) and
   `python tools/project_manifest.py check`.
7. Register the adapter at the very top of `storage_adapters()` in
   `decomp/experiments/native-index-audit-20261116/physical/inventory.py` (text:
   `.local/wave8/ANON3/registration-ANON3.py.txt`):

   ```python
       compiled_typeinfo_tails_2_20261201 = 'compiled-typeinfo-tails-2-20261201'
       if any(r['source'].startswith('compiled_typeinfo_tails_31/chunk_') for r in manifest['chunks']):
           adapter = load_storage_adapter(compiled_typeinfo_tails_2_20261201, read)
           prior = adapter.prior_manifest(read, manifest)
           for name, original in storage_adapters(prior, read):
               def composed(reader, current, blob, previous=original):
                   require(current["chunks"] == manifest["chunks"], "Different installed compiled TypeInfo v2 chunks")
                   return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
               yield name, SimpleNamespace(owners=composed)
           yield compiled_typeinfo_tails_2_20261201, adapter
           return
   ```

8. Fresh guarded inventory. Expected: +672 B with the revision, +497 B without it (scratch s3: 5,576,421 ->
   5,576,918, `evidence/s3-inventory-1-ctt2.log`).
9. Ledger: `python tools/recovery.py ledger --experiment decomp/experiments/compiled-typeinfo-tails-2-20261201/proof.json --experiment-verifier decomp/experiments/compiled-typeinfo-tails-2-20261201/proof.json=decomp/experiments/compiled-typeinfo-tails-2-20261201/verify.py`
   (data/metadata rows, not Pascal code bytes).
10. Rerun the generators of the alignment-fill families: the code fill in front of and behind the newly owned
    records (`8b c0`, `90`, about 8 B) becomes eligible.
11. Documentation: SOURCE_DATA.md (eliminated: 10 anonymous TypeInfo records of Classes, ComCtrls, Grids, Types3DS,
    XWideTable, XCollisionMask and OSWGui and the two TCanResizeEvent records now come from the compile of installed
    layers through the element witness; remaining: see README),
    PROGRESS.md, docs/RECOVERY_HISTORY.md. Full EXE checkpoint, source-edit and runtime stages are pending.

## Optional: the library-DCU module

[compiled-typeinfo-library-elements-20261201](../compiled-typeinfo-library-elements-20261201/README.md) is a rule
candidate (owner decision needed): the same witness for anonymous records that installed layers link from the pinned
stock DCUs (Windows `.1`, SysUtils `.24`..`.54`). Install it after this family, only if the owner accepts it.
