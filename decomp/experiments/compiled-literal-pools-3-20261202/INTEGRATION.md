# Integrating compiled-literal-pools-3-20261202

Proposal by LITS (wave 11), 2026-12-02. Base local main b9b849314 (route 16), inventory
`.local/recovery/validation-6be79a71-db4c-4e82-b64e-f526c4f3bf46/.local/coverage30p16/physical` (its project.json
input = b9b849314's). Proved on the scratch ROOT `C:/Temp/lits/s` (HEAD manifest via git archive, real copies of the
inventory experiments). Nothing in the repository or Git state was changed, nothing claimed. LF.

Scripts = batch 2's with the substitutions `compiled_literal_pools_2_31/` -> `compiled_literal_pools_3_31/`,
`compiled-literal-pools-2-20261201` -> `compiled-literal-pools-3-20261202`, spec names `..literal2_31_..` ->
`..literal3_31_..` (no other change; `diff` against batch 2 shows only these lines).

Independent of owned-field-relocations-6 (.reloc only). It rewrites 3 CODE chunks by peeling:
`compiled_literal_pools_2_31/chunk_0053100d.asm`, `class_metadata_witness_31b/chunk_00601017.asm`,
`pe_linker_30/chunk_008f1034.asm`. No byte overlaps linker-alignment-fill-24-20261202 (checked against its
recovery-targets.json); if batch 24 (or any other family rewriting these chunks) is installed first, rerun step 2
on that tree: the install peels whatever chunk row is current.

## Steps

1. Copy the directory from `.local/wave11/LITS/proposal/decomp/experiments/compiled-literal-pools-3-20261202/`.
2. If the base moved: fresh guarded inventory INV, refresh excluded-reservations.json (active claims of other actors
   + spans of other uninstalled proposals), then
   `python decomp/experiments/compiled-literal-pools-3-20261202/discover.py INV --workers 2`. On b9b849314:
   `{"layers_compiled": 9, "pieces": 14, "bytes": 530, "layers": 4, "mismatch_pieces": 5, "mismatch_bytes": 50, "code_piece_bytes": 0}`
   (selection.json SHA-256 78a90c41d787950066d4fc83ca4d597c4303362987c1429140eceb0c6e3f4fc4), `--check` passes.
   Regenerate inputs-sha256.json: batch 2's 795 paths with the directory name replaced, hashed on the tree
   (`.local/wave11/LITS/tools/pins_rename.py ROOT compiled-literal-pools-2-20261201 compiled-literal-pools-3-20261202`).
3. Claim and install:

   ```
   python tools/recovery.py claim --actor NAME --task "Compiled literal pools batch 3 (compiled-literal-pools-3-20261202)"
   python tools/recovery.py run --claim ID --batch decomp/experiments/compiled-literal-pools-3-20261202/recovery-targets.json -- python decomp/experiments/compiled-literal-pools-3-20261202/verify.py --install --workers 2
   ```

   On scratch: `{"fields": 14, "groups": {"literal": 530}, "chunks": 3}` and
   `{"bytes": 530, "witness": {"layers": 4, "literals": 14}}`; `tools/project_manifest.py check` passed.
4. Register the adapter at the top of `storage_adapters()` (text: `.local/wave11/LITS/registration-pools3.py.txt`):

   ```python
       compiled_literal_pools_3_20261202 = 'compiled-literal-pools-3-20261202'
       if any(r['source'].startswith('compiled_literal_pools_3_31/chunk_') for r in manifest['chunks']):
           adapter = load_storage_adapter(compiled_literal_pools_3_20261202, read)
           prior = adapter.prior_manifest(read, manifest)
           for name, original in storage_adapters(prior, read):
               def composed(reader, current, blob, previous=original):
                   require(current["chunks"] == manifest["chunks"], "Different installed compiled literal-pool 3 chunks")
                   return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
               yield name, SimpleNamespace(owners=composed)
           yield compiled_literal_pools_3_20261202, adapter
           return
   ```

5. Fresh guarded inventory: expected +530 B (14 rows) with this proof (scratch result in
   `.local/wave11/LITS/evidence/pools3/`).
6. Ledger (`--experiment .../proof.json --experiment-verifier .../proof.json=.../verify.py`): +530 B.
7. Documentation as batches 1/2 (SOURCE_DATA.md; PROGRESS.md; RECOVERY_HISTORY). Eliminated: the program block's
   literal tail no longer comes from the original image (the cossacks.dpr carrier compiles it). Remaining: the 5
   mismatching pieces (50 B). Pending: full-EXE checkpoint, source-edit build, runtime.

The 1 B nop at 008F0B1F (before the program Finalization) is already owned by compiled-body-trailers-20261201
(`trailer@008f0b1f.sub_008F0AD4`), nothing to propose.
