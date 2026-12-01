# Integrating initialized-globals-4-20261201

Proposal by RSTR (wave 8), 2026-12-01. Proved on the scratch ROOT `C:/Temp/rstr/s`: manifest and `recovery/` of
local-main commit 8579ae8d0 ("Index-split ledger view v2 and inventory v3"), expanded by `git archive`, real copies of the mutable files, junctions to HEAD-tracked entries elsewhere
(`.local/wave8/RSTR/tools/mkscratch.py`, chain `.local/wave8/RSTR/tools/chain_ig4.sh`). Nothing in the repository,
Git state or coordination branch was changed and nothing was claimed. Logs: `.local/wave8/RSTR/evidence/final/`.

**Owner question first**: the binding is the approved AnsiString-literal content binding applied to owned
resourcestring descriptors (README "Binding rule"). The MAP-at-patch rule reaches none of these cells. Install
only if the owner accepts this extension.

## What it adds (scratch)

77 objects, **308 B** of DATA, all `relocation:Pointer` single cells (proof `pointer_cells`: `resstr_CODE` 308):
56 x `@SysConst.S...` (month/day names, error messages), 21 x `@Consts.S...` (dialog captions/buttons, key names).
Guarded inventory on the scratch: 5,577,948 -> 5,578,256 (+308 B `source_owned_data`, evidence this proof).

None of these bytes lies on a mixed-build route producer: the census removes EPSILON2 (0x8F4BD8+4) and
ComCtrls.DownMessage (0x8F39F0+8) from the pool (`census.route_producers`), `verify.ownership` refuses any row
over them, and the inventory adapter `physical.py` refuses any installed row over a producer
(`route_producers(read, manifest)`, same rule as compiled-data-values-20261130/physical.py).

## Independence

Own chunk prefix `initialized_globals_4_01/globals_`, own unit `InitializedGlobals4.pas`, own adapter. Disjoint from
batch 3 (initialized-globals-3-20261201, DATAR): batch 3 leaves exactly these cells as `pointer_target_undeclared`
and batch 4 keeps only objects with a resourcestring cell (`batch3_rules` in remaining.json is batch 3's
selection). The two can be installed in either order; if another family installed first takes some of these
bytes, rerun step 3 (verify refuses an object already produced by any chunk, Pascal body, ledger range or
route producer). The descriptor owners (linked-resource-descriptors-20261128) are read from the inventory at
install; their proof is a pinned input.

## Steps (integrator, under the normal claim)

1. Copy `decomp/experiments/initialized-globals-4-20261201/` and
   `decomp/recovered/source-initialized-data/InitializedGlobals4.pas` from
   `.local/wave8/RSTR/proposal/` (LF). Do not copy a proof.json; the install writes it. `inputs-sha256.json` in the
   proposal is the scratch preview; step 4 rewrites it.
2. Fresh guarded inventory INV:
   `python decomp/experiments/source-revision-views-20261130/inventory.py --output INV`.
3. Reservations and selection:

   ```
   python decomp/experiments/initialized-globals-4-20261201/reservations.py STATUS_JSON --own <this claim>
   set C3_TMP=<short scratch dir>
   python decomp/experiments/initialized-globals-4-20261201/discover.py --inventory INV --reservations decomp/experiments/initialized-globals-4-20261201/excluded-reservations.json --cache <dir>
   python decomp/experiments/initialized-globals-4-20261201/generate.py --unit decomp/recovered/source-initialized-data/InitializedGlobals4.pas
   ```

   discover also runs batch 3's MAP rule (about 25 layer compiles without a cache, 1-2 minutes); only the
   resourcestring objects are selected. On the proof base this reproduces the proposal's selection.json,
   remaining.json, recovery-targets.json, summary.json and unit byte for byte (`chain.log` has no "differs" line).
   If the base moved, review the diff (selected objects and names should not change unless the descriptor owners
   or DATA ownership changed).
4. Claim and install (fresh DCC32 compile of the unit, two private mixed builds; about 2 minutes):

   ```
   python tools/recovery.py claim --actor NAME --task "Initialized DATA globals, batch 4: pointers to owned resourcestring descriptors (initialized-globals-4-20261201)"
   python tools/recovery.py run --claim ID --batch decomp/experiments/initialized-globals-4-20261201/recovery-targets.json -- python decomp/experiments/initialized-globals-4-20261201/verify.py --install --inventory INV
   ```

   Then write `inputs-sha256.json` from the frozen proof:
   `python -c "import json;p=json.load(open('decomp/experiments/initialized-globals-4-20261201/proof.json'));open('decomp/experiments/initialized-globals-4-20261201/inputs-sha256.json','wb').write((json.dumps(p['inputs'],indent=2,sort_keys=True)+chr(10)).encode())"`,
   then the installed view `python decomp/experiments/initialized-globals-4-20261201/verify.py` and
   `python tools/project_manifest.py check`.
5. Register the adapter at the top of `storage_adapters()` in
   `decomp/experiments/native-index-audit-20261116/physical/inventory.py` (above every block installed earlier;
   text in `.local/wave8/RSTR/registration-RSTR.py.txt`):

   ```python
       initialized_globals_4_20261201 = 'initialized-globals-4-20261201'
       if any(r['source'].startswith('initialized_globals_4_01/globals_') for r in manifest['chunks']):
           adapter = load_storage_adapter(initialized_globals_4_20261201, read)
           prior = adapter.prior_manifest(read, manifest)
           for name, original in storage_adapters(prior, read):
               def composed(reader, current, blob, previous=original):
                   require(current["chunks"] == manifest["chunks"], "Different installed initialized-globals-4 chunks")
                   return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
               yield name, SimpleNamespace(owners=composed)
           yield initialized_globals_4_20261201, adapter
           return
   ```

6. Fresh guarded inventory: +308 B `source_owned_data` (symbols `InitializedGlobals4.G<VA>`), evidence this proof.
7. Ledger: `--experiment .../proof.json --experiment-verifier .../proof.json=.../verify.py` (DATA rows).
8. Documentation: SOURCE_DATA.md next to batches 1-3 (new description: DATA tables of resourcestring pointers;
   eliminated: 77 DATA objects no longer read from the original image; remaining: README.md), PROGRESS.md,
   RECOVERY_HISTORY. The `.reloc` entries of the 77 newly owned cells can then be taken by the relocation route.

## Expected bytes and evidence (scratch)

| Check | Result | Log |
|---|---|---|
| discover | 77 objects / 308 B selected; 31 descriptors refused (24 not owned, 6 Indy layer unit, 1 ambiguous name) | `final/discover.log` |
| install (`verify.py --install`) | 308 inverted bytes restored exactly; edit G008FB9F8 changes 2 file offsets (`94ad` -> `ecab`) | `final/install.log` |
| installed view, manifest check | pass | `final/recheck.log`, `final/pm-check.log` |
| guarded inventory before -> after | 5,577,948 -> 5,578,256 (+308 `source_owned_data`) | `final/inventory-A.log`, `final/inventory-B.log` |
| negative tests | 9 tampered inputs refused (retarget, text, owners, name swap, unselected name, wrong name, unowned descriptor, row under a route producer, changed chunk row); unmodified adapter yields 77 rows | `final/tests.txt` |

Note on the base: HEAD 248844c81 (rounds 333-335 on top of 8579ae8d0) fails the guarded inventory on its own
(`00405B18 overlaps index entries outside index-merge-v1`; the integrator's inventory change was uncommitted at
the time), so the proof base is 8579ae8d0. The family touches only 77 DATA cells inside 0x8FB9F8..0x8FCDF4; rerun step 3
on the install base and expect the same selection.

## Pending

Full EXE checkpoint, source-edit build of the game, runtime.
