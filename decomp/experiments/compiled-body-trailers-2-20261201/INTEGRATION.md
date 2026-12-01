# Integrating compiled-body-trailers-2-20261201

Proposal by FOLLOW (wave 9), 2026-12-01. Base 60005bf87, inventory `.local/coverage30p15/physical`. Proved on the
scratch ROOT `C:/Temp/claude/ffs` after linker-alignment-fill-22-20261201 and compiled-literal-pools-2-20261201 were
installed there. Nothing in the repository or Git state changed, nothing claimed. LF.

Install order: 1. linker-alignment-fill-22, 2. compiled-literal-pools-2, **3. this family**.
Scripts = batch 1's with `compiled_body_trailers_31/` -> `compiled_body_trailers_2_31/`, module name
`compiled-body-trailers-2-20261201`, spec names `..trailers31_..` -> `..trailers2_31_..`.

## Steps

1. Copy `.local/wave9/FOLLOW/proposal/decomp/experiments/compiled-body-trailers-2-20261201/`.
2. If the base moved: fresh guarded inventory INV, refresh excluded-reservations.json, run
   `python decomp/experiments/compiled-body-trailers-2-20261201/discover.py INV --workers 2`. On 60005bf87:
   `{"layers_compiled": 44, "pieces": 2, "bytes": 6, "layers": 2, "mismatch_pieces": 69, "mismatch_bytes": 4876}`.
   inputs-sha256.json: batch 1's 795 paths with the directory renamed, hashed on the tree.
3. Claim and install:

   ```
   python tools/recovery.py claim --actor NAME --task "Compiled body trailers batch 2 (compiled-body-trailers-2-20261201)"
   python tools/recovery.py run --claim ID --batch decomp/experiments/compiled-body-trailers-2-20261201/recovery-targets.json -- python decomp/experiments/compiled-body-trailers-2-20261201/verify.py --install --workers 2
   ```

   On scratch: `{"fields": 2, "groups": {"trailer": 6}, "chunks": 2}` and `{"bytes": 6, "witness": {"layers": 2, "literals": 2}}`;
   `tools/project_manifest.py check` passed (expanded_sha256 4fe17ce3... with all three FOLLOW families installed).
4. Register at the top of `storage_adapters()` (above compiled-literal-pools-2):

   ```python
       compiled_body_trailers_2_20261201 = 'compiled-body-trailers-2-20261201'
       if any(r['source'].startswith('compiled_body_trailers_2_31/chunk_') for r in manifest['chunks']):
           adapter = load_storage_adapter(compiled_body_trailers_2_20261201, read)
           prior = adapter.prior_manifest(read, manifest)
           for name, original in storage_adapters(prior, read):
               def composed(reader, current, blob, previous=original):
                   require(current["chunks"] == manifest["chunks"], "Different installed compiled body-trailer chunks")
                   return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
               yield name, SimpleNamespace(owners=composed)
           yield compiled_body_trailers_2_20261201, adapter
           return
   ```

5. Fresh guarded inventory: 2 rows, 6 B with this proof (not run by FOLLOW). 6. Ledger: +6 B. 7. Docs as batch 1.
