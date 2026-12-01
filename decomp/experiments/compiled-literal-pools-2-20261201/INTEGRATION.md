# Integrating compiled-literal-pools-2-20261201

Proposal by FOLLOW (wave 9), 2026-12-01. Base origin/main 60005bf87, inventory `.local/coverage30p15/physical`
(project.json of the base). Proved on the scratch ROOT `C:/Temp/claude/ffs` after linker-alignment-fill-22-20261201
was installed there. Nothing in the repository or Git state was changed, nothing claimed. LF.

Install order: 1. linker-alignment-fill-22-20261201, **2. this family** (chunk rewrites by peeling, like batch 1).
Scripts = batch 1's with substitutions `compiled_literal_pools_31/` -> `compiled_literal_pools_2_31/`,
`compiled-literal-pools-20261201` -> `compiled-literal-pools-2-20261201`, spec names `..literal31_..` -> `..literal2_31_..`.

## Steps

1. Copy the directory from `.local/wave9/FOLLOW/proposal/decomp/experiments/compiled-literal-pools-2-20261201/`.
2. If the base moved: fresh guarded inventory INV (`source-revision-views-20261201/inventory.py`), refresh
   excluded-reservations.json (active claims of other actors + spans of other uninstalled proposals), run
   `python decomp/experiments/compiled-literal-pools-2-20261201/discover.py INV --workers 2`. On 60005bf87:
   `{"layers_compiled": 13, "pieces": 8, "bytes": 132, "layers": 2, "mismatch_pieces": 16, "mismatch_bytes": 2192, "code_piece_bytes": 0}`
   (selection.json SHA-256 9308965b...). Regenerate inputs-sha256.json: the same 795 paths as batch 1's
   inputs-sha256.json with the directory name replaced, hashed on the tree.
3. Claim and install:

   ```
   python tools/recovery.py claim --actor NAME --task "Compiled literal pools batch 2 (compiled-literal-pools-2-20261201)"
   python tools/recovery.py run --claim ID --batch decomp/experiments/compiled-literal-pools-2-20261201/recovery-targets.json -- python decomp/experiments/compiled-literal-pools-2-20261201/verify.py --install --workers 2
   ```

   On scratch: `{"fields": 8, "groups": {"literal": 132}, "chunks": 2}` and
   `{"bytes": 132, "witness": {"layers": 2, "literals": 8}}`; `tools/project_manifest.py check` passed. Rewritten
   chunks: class_metadata_witness_31b/chunk_0053100d.asm and compiled_subtable_placement_30/chunk_0055100f.asm.
4. Register the adapter at the top of `storage_adapters()` (above batch 22 of the alignment fill):

   ```python
       compiled_literal_pools_2_20261201 = 'compiled-literal-pools-2-20261201'
       if any(r['source'].startswith('compiled_literal_pools_2_31/chunk_') for r in manifest['chunks']):
           adapter = load_storage_adapter(compiled_literal_pools_2_20261201, read)
           prior = adapter.prior_manifest(read, manifest)
           for name, original in storage_adapters(prior, read):
               def composed(reader, current, blob, previous=original):
                   require(current["chunks"] == manifest["chunks"], "Different installed compiled literal-pool chunks")
                   return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
               yield name, SimpleNamespace(owners=composed)
           yield compiled_literal_pools_2_20261201, adapter
           return
   ```

5. Fresh guarded inventory: expected 8 rows, 132 B with this proof (not run by FOLLOW: deadline).
6. Ledger (`--experiment .../proof.json --experiment-verifier .../proof.json=.../verify.py`): +132 B.
7. Documentation as batch 1 (SOURCE_DATA.md, PROGRESS.md, RECOVERY_HISTORY).
