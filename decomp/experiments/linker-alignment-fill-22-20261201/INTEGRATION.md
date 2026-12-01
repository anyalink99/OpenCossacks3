# Integrating linker-alignment-fill-22-20261201

Proposal by FOLLOW (wave 9), 2026-12-01. Base: origin/main 60005bf87; candidates from the physical inventory
`.local/coverage30p15/physical` (project.json SHA-256 3f3ed406... = the base's). Proved on the scratch ROOT
`C:/Temp/claude/ffs` (`.local/wave9/FOLLOW/tools/mkscratch.py`: real copies of project.json/project-manifest and
this experiment, junctions for the rest). Nothing in the repository or Git state was changed, nothing claimed. LF.

The scripts are batch 21's with three textual substitutions (`linker-alignment-fill-21-20261201` ->
`...-22-...`, `alignment_fill21_proof` -> `alignment_fill22_proof`, "twenty-first" -> "twenty-second").

## Steps (integrator, under the normal claim)

1. Copy the directory from `.local/wave9/FOLLOW/proposal/decomp/experiments/linker-alignment-fill-22-20261201/`
   (all files except proof.json, which the install writes).
2. If the base moved (or other proposals of this wave are installed first): build a fresh guarded inventory
   (`python decomp/experiments/source-revision-views-20261201/inventory.py --output INV`), refresh
   `excluded-reservations.json` from the active claims of other actors (proposal: `[]`), delete additions.json and
   run `python decomp/experiments/linker-alignment-fill-22-20261201/generate.py INV`. On 60005bf87 it prints
   `{"chunks": 12, "fills": 17, "bytes": 32, "skipped": 567}` (additions.json SHA-256 0e0c8663...).
3. Claim and install:

   ```
   python tools/recovery.py claim --actor NAME --task "Alignment fill batch 22 (linker-alignment-fill-22-20261201)"
   python tools/recovery.py run --claim ID --batch decomp/experiments/linker-alignment-fill-22-20261201/recovery-targets.json -- python decomp/experiments/linker-alignment-fill-22-20261201/replay.py --install
   ```

   On the scratch ROOT: proof.json `{"chunks": 12, "fills": 17, "physical_bytes": 32, "additions_sha256":
   "0e0c8663...", "installer_sha256": "f819a83a..."}` (1 min 14 s); `python tools/project_manifest.py check` passed.
4. Register the adapter at the top of `storage_adapters()` in
   `decomp/experiments/native-index-audit-20261116/physical/inventory.py`, directly above batch 21's block (same
   block with 21 -> 22):

   ```python
       linker_alignment_fill_22_20261201 = 'linker-alignment-fill-22-20261201'
       if any(r.get('alignment_fill22_proof') == 'linker-alignment-fill-22-20261201' for r in manifest['chunks']):
           adapter = load_storage_adapter(linker_alignment_fill_22_20261201, read)
           prior = adapter.prior_manifest(read, manifest)
           for name, original in storage_adapters(prior, read):
               def composed(reader, current, blob, previous=original):
                   require(current["chunks"] == manifest["chunks"], "Different installed chunks")
                   return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
               yield name, SimpleNamespace(owners=composed)
           yield linker_alignment_fill_22_20261201, adapter
           return
   ```

   (If the inventory is SHA-pinned by a route, follow the integrator's usual registration route for new families.)
5. Fresh guarded inventory, then `python decomp/experiments/linker-alignment-fill-22-20261201/verify.py INV`.
   Expected `{"fills": 17, "failing": 0}` and +32 B with evidence `.../linker-alignment-fill-22-20261201/proof.json`.
   (Not run by FOLLOW: no time before the deadline; step 3 and the manifest check were run.)
6. Ledger: `python tools/recovery.py ledger --experiment decomp/experiments/linker-alignment-fill-22-20261201/proof.json --experiment-verifier decomp/experiments/linker-alignment-fill-22-20261201/proof.json=decomp/experiments/linker-alignment-fill-22-20261201/verify.py`.
   +32 B (data/metadata row).
7. Documentation and checkpoint through the integrator.

Install order w.r.t. other FOLLOW proposals: this batch first (alignment rows), then the chunk-rewriting families.
