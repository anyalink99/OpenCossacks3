# Integrating linker-alignment-fill-21-20261201

Proposal by FRAG (wave 8), 2026-12-01. Base: origin/main 88a49837a (= bd75a9cf9 + coverage map), physical
inventory `.local/coverage30p13/physical`. Proved on the scratch ROOT `C:/Temp/claude/fs` (real copies of
project.json, project-manifest*, the proposal experiments and native-index-audit-20261116/physical/inventory.py;
junctions for everything else, `.local/wave8/FRAG/mkscratch.py`). Nothing in the repository or Git state was
changed and nothing was claimed. All files are LF.

Install order of the FRAG families: **1. this batch**, 2. compiled-literal-pools-20261201,
3. linker-alignment-fill-emitted-20261201, 4. literal-pool-zero-fill-2-20261201. Each later family composes on
the manifest left by the one before it (alignment rows first, then chunk rewrites by peeling).

## Steps (integrator, under the normal claim)

1. Copy `decomp/experiments/linker-alignment-fill-21-20261201/` from the proposal (`additions.json`,
   `excluded-reservations.json`, `generate.py`, `physical.py`, `replay.py`, `verify.py`, `recovery-targets.json`,
   README.md). Delete nothing else; proof.json is written by the install.
2. If the base moved: build a fresh guarded inventory
   (`python decomp/experiments/source-revision-views-20261130/inventory.py --output INV`), refresh
   `excluded-reservations.json` from the active claims of other actors, delete additions.json and run
   `python decomp/experiments/linker-alignment-fill-21-20261201/generate.py INV`. On the proposal base it prints
   `{"chunks": 47, "fills": 375, "bytes": 785, "skipped": 841}`.
3. Claim and install:

   ```
   python tools/recovery.py claim --actor NAME --task "Alignment fill batch 21 (linker-alignment-fill-21-20261201)"
   python tools/recovery.py run --claim ID --batch decomp/experiments/linker-alignment-fill-21-20261201/recovery-targets.json -- python decomp/experiments/linker-alignment-fill-21-20261201/replay.py --install
   ```

   replay.py compiles the procedure-padding and static-string witnesses, inverts every selected gap, has the
   production emitter (`alignment_fill_install.py`) restore every chunk, runs the installer's `check()`, writes
   proof.json and packs the manifest. `python tools/project_manifest.py check` must pass.
4. Register the adapter at the top of `storage_adapters()` in
   `decomp/experiments/native-index-audit-20261116/physical/inventory.py` (later FRAG families go above it,
   newest first; the full text of all blocks is `.local/wave8/FRAG/registration.py.txt`):

   ```python
       linker_alignment_fill_21_20261201 = 'linker-alignment-fill-21-20261201'
       if any(r.get('alignment_fill21_proof') == 'linker-alignment-fill-21-20261201' for r in manifest['chunks']):
           adapter = load_storage_adapter(linker_alignment_fill_21_20261201, read)
           prior = adapter.prior_manifest(read, manifest)
           for name, original in storage_adapters(prior, read):
               def composed(reader, current, blob, previous=original):
                   require(current["chunks"] == manifest["chunks"], "Different installed chunks")
                   return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
               yield name, SimpleNamespace(owners=composed)
           yield linker_alignment_fill_21_20261201, adapter
           return
   ```

5. Build a fresh guarded inventory and run
   `python decomp/experiments/linker-alignment-fill-21-20261201/verify.py INV`. Expected `{"fills": 375, "failing": 0}`
   and 785 B with evidence `.../linker-alignment-fill-21-20261201/proof.json`.
6. Ledger: `python tools/recovery.py ledger --experiment decomp/experiments/linker-alignment-fill-21-20261201/proof.json --experiment-verifier decomp/experiments/linker-alignment-fill-21-20261201/proof.json=decomp/experiments/linker-alignment-fill-21-20261201/verify.py`.
   +785 B (data/metadata row, not Pascal code bytes).
7. Documentation (PROGRESS.md row, RECOVERY_HISTORY stage line, SOURCE_DATA.md note); checkpoint and publish
   through the integrator.

## Evidence on the scratch ROOT

See `.local/wave8/FRAG/evidence/` (replay install log, guarded inventory summary, verify.py inventory result).

## Integration on 818d9362c (INTEG, wave 8)

The base moved by rounds 327-329. Regenerated on a fresh guarded inventory of 818d9362c (numerator 5,569,295):
`{"chunks": 47, "fills": 383, "bytes": 800, "skipped": 841}`: the proposal's 375 fills unchanged plus 8 code fills
(15 B) between bodies installed by rounds 327-329. excluded-reservations.json: the round claims active at the time.
