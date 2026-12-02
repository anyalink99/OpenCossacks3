# Integrating compiled-body-trailers-3-20261202

Proposal by LITS (wave 11), 2026-12-02. Proved on the scratch ROOT `C:/Temp/lits/s`: local main **9c7b5c499**
(manifest and `recovery/` by `git archive`, real copies of the inventory experiments, inventory.py of that commit;
`.local/wave11/LITS/tools/mkscratch.py`) with, installed before it in this order, initialized-globals-7-20261202 and initialized-globals-8-20261202 (compiled-literal-pools-3 is committed). Nothing in the repository or Git state was
changed, nothing claimed. LF.

Scripts = compiled-body-trailers-2-20261201's with the substitutions `compiled_body_trailers_2_31/` -> `compiled_body_trailers_3_31/` and the module/spec-name prefix (`diff` shows only
these lines). Install order: after any LITS family (independent); the chunk
rewrites peel, so a different order only needs step 2 on the actual tree.

## Steps

1. Copy the directory from `.local/wave11/LITS/proposal/decomp/experiments/compiled-body-trailers-3-20261202/` (no proof.json).
2. If the base moved: fresh guarded inventory INV of the tree with the earlier families registered, refresh
   excluded-reservations.json (active claims of other actors, spans of other uninstalled proposals), then
   `python decomp/experiments/compiled-body-trailers-3-20261202/discover.py INV --workers 2` (`--check` reproduces the files on the proof
   tree). Proof-tree result: `{"layers_compiled": 41, "pieces": 7, "bytes": 44, "layers": 7, "mismatch_pieces": 57, "mismatch_bytes": 2926}`.
   Regenerate inputs-sha256.json: compiled-body-trailers-2-20261201's pin paths with the directory renamed, hashed on the tree
   (`.local/wave11/LITS/tools/pins_rename.py ROOT compiled-body-trailers-2-20261201 compiled-body-trailers-3-20261202`).
3. Claim and install:

   ```
   python tools/recovery.py claim --actor NAME --task "Compiled body trailers, batch 3 (compiled-body-trailers-3-20261202)"
   python tools/recovery.py run --claim ID --batch decomp/experiments/compiled-body-trailers-3-20261202/recovery-targets.json -- python decomp/experiments/compiled-body-trailers-3-20261202/verify.py --install --workers 2
   ```

   Scratch: `{"fields": 7, "groups": {"trailer": 44}, "chunks": 6}` and `{"bytes": 44, "witness": {"layers": 7, "literals": 7}}`; `tools/project_manifest.py check` passed. Rewritten chunks:
   * `compiled_pool_pointers_32/chunk_00441002.asm` -> `compiled_body_trailers_3_31/chunk_00441002.asm`
   * `class_metadata_witness_31d/chunk_00511008.asm` -> `compiled_body_trailers_3_31/chunk_00511008.asm`
   * `compiled_typeinfo_tails_9_31/chunk_0070101f.asm` -> `compiled_body_trailers_3_31/chunk_0070101f.asm`
   * `class_metadata_witness_31d/chunk_00891032.asm` -> `compiled_body_trailers_3_31/chunk_00891032.asm`
   * `class_metadata_witness_31c/chunk_008c1034.asm` -> `compiled_body_trailers_3_31/chunk_008c1034.asm`
   * `compiled_pool_pointers_32/chunk_008d1034.asm` -> `compiled_body_trailers_3_31/chunk_008d1034.asm`
4. Register the adapter at the top of `storage_adapters()` (text `.local/wave11/LITS/registration-trailers3.py.txt`):

   ```python
    compiled_body_trailers_3_20261202 = 'compiled-body-trailers-3-20261202'
    if any(r['source'].startswith('compiled_body_trailers_3_31/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(compiled_body_trailers_3_20261202, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed compiled body trailer 3 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield compiled_body_trailers_3_20261202, adapter
        return
   ```

5. Fresh guarded inventory: expected +44 B with this proof (scratch: `.local/wave11/LITS/evidence/final/chain.log`,
   the inventories around this phase). recovery-targets.json: [[4493166, 4493168], [5351862, 5351884], [7357471, 7357472], [7360503, 7360504], [8987115, 8987116], [9204970, 9204984], [9305409, 9305412]].
6. Ledger (`--experiment .../proof.json --experiment-verifier .../proof.json=.../verify.py`): +44 B.
7. Documentation as compiled-body-trailers-2-20261201 (SOURCE_DATA.md, PROGRESS.md, RECOVERY_HISTORY). Pending: full-EXE checkpoint,
   source-edit build, runtime.

Evidence: `.local/wave11/LITS/evidence/final/compiled-body-trailers-3-20261202/` (discover, check, pins, install, manifest check, proof-scratch.json,
mismatch.json).
