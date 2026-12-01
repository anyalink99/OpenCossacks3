# Integrating initialized-globals-3-20261201

Proposal by DATAR (wave 8), 2026-12-01. Proved on the scratch ROOT `C:/Temp/datar/s`: manifest and `recovery/` of
the committed HEAD f0dc7da75 (origin/main bd75a9cf9 + coverage map, rounds 327-329, alignment fill batch 21, compiled literal pools), with the four DATA7 families
installed first (`.local/wave8/DATAR/tools/chain_d7.sh`, then `chain_ig3.sh`). Nothing in the repository, Git
state or coordination branch was changed and nothing was claimed. Logs: `.local/wave8/DATAR/evidence/`
(`chain-ig3.log`, `ig3-*.log`, `inventory-T.log`, `inventory-G.log`, `ig3-tests.txt`, `ig3-proof-scratch.json`).

## What it adds (scratch)

37 objects, **384 B** of DATA (proof `pointer_cells`: literal 284, map_BSS 92, map_DATA 8):

| Rule | Objects | Bytes | Examples |
|---|---:|---:|---|
| content binding | 12 | 284 | register names `'ES'..'GS'` and `'MMX0'..'MMX7'` (two copies each), month and day names (two copies), seasons, base-64 and digit alphabets |
| MAP symbol | 25 | 100 | `@@UxTheme.OpenThemeData` and 10 more UxTheme procedural variables, `@@MultiMon.*`, `@@FlatSB.*`, `@@FMod.*`, `@TypInfo.DotSep`, `@Classes.WakeMainThread`, `@VorbisDispatch.Entry_ov_read`, `@C3RegisterFilesBindings.V00904484` |

Guarded inventory: 5,574,052 (`inventory-T.log`, after the DATA7 families) -> **5,574,436** (`inventory-G.log`),
+384 B `source_owned_data`. None of these bytes lies on a mixed-build route producer: the census removes EPSILON2
(0x8F4BD8+4) and ComCtrls.DownMessage (0x8F39F0+8) from the pool (`census.route_producers`), and
`verify.ownership` refuses any row over them.

Scratch checks: install (one fresh compile of the 8 binding units' layers and of the unit, two private mixed
builds: all 384 inverted bytes restored, the literal swap changes exactly its 2 bytes), installed-view
`verify.py`, `project_manifest.py check`, guarded inventory, negative tests (`ig3-tests.txt`).

## Steps (integrator, under the normal claim)

1. Install the DATA7 families first if accepted (they do not touch DATA; this family does not depend on them, but
   the scratch numbers assume them). Copy `decomp/experiments/initialized-globals-3-20261201/` and
   `decomp/recovered/source-initialized-data/InitializedGlobals3.pas` from the proposal (LF). Do not copy a
   proof.json; the install writes it.
2. Fresh guarded inventory INV:
   `python decomp/experiments/source-revision-views-20261130/inventory.py --output INV`.
3. Reservations and selection:

   ```
   python decomp/experiments/initialized-globals-3-20261201/reservations.py STATUS_JSON --own <this claim>
   set C3_TMP=<short scratch dir>
   python decomp/experiments/initialized-globals-3-20261201/discover.py --inventory INV --reservations decomp/experiments/initialized-globals-3-20261201/excluded-reservations.json --cache <dir>
   python decomp/experiments/initialized-globals-3-20261201/generate.py --unit decomp/recovered/source-initialized-data/InitializedGlobals3.pas
   ```

   discover compiles every layer whose accepted patches reach a candidate DATA/BSS target (about 25 layers, about
   1 minute; the cache is for discovery only). On the proof base this gives the proposal's selection.json,
   remaining.json, recovery-targets.json, summary.json and unit. If the base moved, review the diff.
4. Claim and install (verify recompiles every binding layer and the unit afresh, no cache, and runs two private
   mixed builds; about 6 minutes on the scratch):

   ```
   python tools/recovery.py claim --actor NAME --task "Initialized DATA globals, batch 3: owned AnsiString literals and MAP-bound variables (initialized-globals-3-20261201)"
   python tools/recovery.py run --claim ID --batch decomp/experiments/initialized-globals-3-20261201/recovery-targets.json -- python decomp/experiments/initialized-globals-3-20261201/verify.py --install --inventory INV
   ```

   Then write `inputs-sha256.json` from the frozen proof (as for batch 2):
   `python -c "import json;p=json.load(open('decomp/experiments/initialized-globals-3-20261201/proof.json'));open('decomp/experiments/initialized-globals-3-20261201/inputs-sha256.json','wb').write((json.dumps(p['inputs'],indent=2,sort_keys=True)+chr(10)).encode())"`,
   then the installed view `python decomp/experiments/initialized-globals-3-20261201/verify.py` and
   `python tools/project_manifest.py check`.
5. Register the adapter at the top of `storage_adapters()` in
   `decomp/experiments/native-index-audit-20261116/physical/inventory.py` (above the DATA7 blocks if those are
   installed; text in `.local/wave8/DATAR/registration-DATAR.py.txt`):

   ```python
       initialized_globals_3_20261201 = 'initialized-globals-3-20261201'
       if any(r['source'].startswith('initialized_globals_3_01/globals_') for r in manifest['chunks']):
           adapter = load_storage_adapter(initialized_globals_3_20261201, read)
           prior = adapter.prior_manifest(read, manifest)
           for name, original in storage_adapters(prior, read):
               def composed(reader, current, blob, previous=original):
                   require(current["chunks"] == manifest["chunks"], "Different installed initialized-globals-3 chunks")
                   return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
               yield name, SimpleNamespace(owners=composed)
           yield initialized_globals_3_20261201, adapter
           return
   ```

6. Fresh guarded inventory: +384 B `source_owned_data`, evidence this proof.
7. Ledger: `--experiment .../proof.json --experiment-verifier .../proof.json=.../verify.py` (DATA rows).
8. Documentation: SOURCE_DATA.md next to batches 1 and 2 (new description: AnsiString tables and MAP-bound
   pointers; eliminated: 37 DATA objects no longer read from the original image; remaining: README.md),
   PROGRESS.md, RECOVERY_HISTORY. The `.reloc` entries of the 96 newly owned cells can then be taken by the
   relocation route.

## Composition and review notes

* Independent of batches 1 and 2 (own prefix `initialized_globals_3_01/globals_`, own unit). It reads the
  literals' owners from the inventory at install only; the evidence proofs of those owners are pinned inputs.
* If a family installed before this one takes some of these bytes, rerun step 3; `verify.py` refuses an object
  already produced by any chunk, Pascal body, ledger range or build-route producer.
* `C3RegisterFilesBindings.V00904484` is the name the accepted script-gameplay-59 layer itself declares for that
  BSS variable (a VA-derived name in an accepted unit, like the `dep_<VA>` companions); the rule does not invent it.
* Pending: full EXE checkpoint, source-edit build of the game, runtime.
