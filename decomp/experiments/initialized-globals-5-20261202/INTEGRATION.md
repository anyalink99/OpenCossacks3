# Integrating initialized-globals-5-20261202

Proposal by IG5 (wave 10), 2026-12-02. Proved on the scratch ROOT `C:/Temp/ig5/s`: manifest and `recovery/` of
local-main commit **bc8ad985a** ("Class metadata witnesses 6"), expanded by `git archive`, real copies of the
mutable files, junctions to tracked entries elsewhere; `decomp/reference` a real directory whose changed file
(`native_index_recovery_overlay_v2.json`) is the base's (`.local/wave10/IG5/tools/mkscratch.py`, `base.sh`,
`discover.sh`, `chain.sh`). Nothing in the repository, Git state or coordination branch was changed and nothing
was claimed. Logs: `.local/wave10/IG5/evidence/final/`.

**Why bc8ad985a and not HEAD**: on 42b5f267c (and on every commit after bc8ad985a) the guarded inventory v4
(`source-revision-views-20261201/inventory.py`) refuses on the repository itself:
`ValueError: Unrecorded or missing source revision layers: game-template-bodies-248-20261123, ...,
game-template-bodies-XStateMachine-20261202, -XTopology-, -XStretchBrush-, -dsCompiler-20261202`
(`.local/wave10/IG5/evidence/inventory-repo-head.log`, raised in `recovery_source_revision_history.py` through the
`installed-ansi-literals-20261124` pre-revision view). The four source revisions after bc8ad985a touch only
template layers, not the DATA objects of this batch; rerun step 3 on the install base once its inventory passes.

## What it adds (scratch)

See "Expected bytes and evidence" below. All rows are new DATA chunk rows `initialized_globals_5_01/<va>.asm`; no
existing chunk is rewritten. Independent of compiled-pool-pointers-20261202 (CODE rows) and of
initialized-globals-1..4; composes with every committed family by removing its own rows (`prior_manifest`).

## Steps (integrator, under the normal claim)

1. Copy `decomp/experiments/initialized-globals-5-20261202/` from `.local/wave10/IG5/proposal/` (LF). Do not copy a
   proof.json (none is in the proposal).
2. Fresh guarded inventory INV:
   `python decomp/experiments/source-revision-views-20261201/inventory.py --output INV`
   (it must pass; see above). Refresh `excluded-reservations.json` from active claims of other actors if any.
3. Selection (reuses images with `--cache`; uncached it compiles the reader-layer cover, about 15 minutes with 3
   workers):

   ```
   set C3_TMP=<short scratch dir>
   python decomp/experiments/initialized-globals-5-20261202/discover.py INV --cache <dir> --workers 2 --check
   ```

   On the proof base this reproduces selection.json, placements.json, pairings.json, layers.json and
   recovery-targets.json byte for byte. If the base moved, run it without `--check`, review the diff (objects
   and owner records should not change unless DATA ownership or the reader layers changed) and rewrite
   inputs-sha256.json with `.local/wave10/IG5/tools/pins.py <repo root>` (this family's inputs, the
   compiled-typeinfo-tails modules, carriers, NASM, every compiler/library of layers.json, every file of
   tools/Delphi7/lib, and the evidence proof of every owner record in placements.json).
4. Claim and install (fresh DCC32 compile of every layer of layers.json):

   ```
   python tools/recovery.py claim --actor NAME --task "Initialized DATA globals, batch 5: named objects from their declaring layers (initialized-globals-5-20261202)"
   python tools/recovery.py run --claim ID --batch decomp/experiments/initialized-globals-5-20261202/recovery-targets.json -- python decomp/experiments/initialized-globals-5-20261202/verify.py --install --inventory INV --workers 2
   ```

   Then `python decomp/experiments/initialized-globals-5-20261202/verify.py` and
   `python tools/project_manifest.py check`.
5. Register the adapter at the top of `storage_adapters()` in
   `decomp/experiments/native-index-audit-20261116/physical/inventory.py` (above every block installed earlier;
   text in `.local/wave10/IG5/registration-IG5.py.txt`):

   ```python
       initialized_globals_5_20261202 = 'initialized-globals-5-20261202'
       if any(r['source'].startswith('initialized_globals_5_01/') for r in manifest['chunks']):
           adapter = load_storage_adapter(initialized_globals_5_20261202, read)
           prior = adapter.prior_manifest(read, manifest)
           for name, original in storage_adapters(prior, read):
               def composed(reader, current, blob, previous=original):
                   require(current["chunks"] == manifest["chunks"], "Different installed initialized-globals-5 chunks")
                   return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
               yield name, SimpleNamespace(owners=composed)
           yield initialized_globals_5_20261202, adapter
           return
   ```

   If compiled-pool-pointers-20261202 is registered in the same integration, keep newest-first order (each block
   above the ones installed before it); the two families are disjoint (CODE vs DATA rows).
6. Fresh guarded inventory: the expected `source_owned_data` delta below, evidence this proof.
   `python decomp/experiments/initialized-globals-5-20261202/verify.py --inventory INV2` must pass with it.
7. Ledger: `--experiment .../proof.json --experiment-verifier .../proof.json=.../verify.py` (DATA rows).
8. Documentation: SOURCE_DATA.md next to batches 1-4 (description: DATA typed constants of their declaring units,
   values from the reader layer's compile, pointer cells through owned objects/classes; eliminated: these objects
   are no longer read from the original image; remaining: README.md "What remains"), PROGRESS.md,
   RECOVERY_HISTORY.

## Expected bytes and evidence (scratch base bc8ad985a)

116 B in 6 new chunk rows (`initialized_globals_5_01/008f3888.asm`, `008f3894`, `008f3a44`, `008f3a4c` (96 B),
`008f3af0`, `008f3e58`), 29 pointer cells: `class` 16 B (TConversion x2, TThemeServices, TDockTree), `object`
100 B (ThemeDataNames 96, StdCtrls.Empty 4). recovery-targets.json: 0x8F3888+4, 0x8F3894+4, 0x8F3A44+4,
0x8F3A4C+96, 0x8F3AF0+4, 0x8F3E58+4. Native bytes (= emitted values):
`68e54400` | `68e54400` | `c0094600` | `080a4600 180a4600 ... 8c0b4600` (24 cells into 0x460A08..0x460B8C) |
`14924600` | `f0844800`.

| Check | Result | Log (`.local/wave10/IG5/evidence/final/`) |
|---|---|---|
| discover (165 reader layers, cached images) | 6 objects / 29 fields / 116 B from 4 layers; 2 cells refused (`'rtf'`/`'txt'`) | `discover.log`, `refused.json` |
| discover --check | selection, placements, pairings, layers, targets reproduced byte for byte | `discover-check.log` |
| install (`verify.py --install --inventory inv0`, fresh DCC32 compile of the 4 layers) | 116 inverted bytes restored by the NASM chunks; owner records in inv0 and re-derived with all its owners | `install.log` |
| manifest check | pass | `pm-check.log` |
| guarded inventory before -> after (registration on top) | 5,589,135 -> 5,589,251 (+116 `source_owned_data`) | `inventory-0.log`, `inventory-1.log` |
| installed view `verify.py --inventory inv1` (fresh compiles) | pass | `recheck-inv1.log` |
| negative tests | 12 tampered inputs refused (owner size, shifted target, shadowing inventory owner, class owner unit, class evidence, absent class owner, `dep_` public, retargeted cell, row over DownMessage, row over a CDV chunk, unpinned evidence, changed assembly); unmodified adapter yields 29 rows; files unchanged after the tests | `negtests.txt`, `hashes-*.txt` |

## Pending

Full EXE checkpoint, source-edit build of the game, runtime. Owner check of the two new pointer rules (`object`
through a proved family's owned object placed by a same-layer anchor; `class` through class-metadata-witness
owners): they extend the "owned objects" correspondences of compiled-pool-pointers-20261202 / IG3 to anchors at
an object's end and to class references.
