# Integrating compiled-literal-operands-2-20261202

Proposal by LITS (wave 11), 2026-12-02. Proved on the scratch ROOT `C:/Temp/lits/s`: local main **9c7b5c499**
(manifest and `recovery/` by `git archive`, real copies of the inventory experiments, inventory.py of that commit;
`.local/wave11/LITS/tools/mkscratch.py`) with, installed before it in this order, initialized-globals-7-20261202 and initialized-globals-8-20261202 (compiled-literal-pools-3 is committed) and compiled-body-trailers-3-20261202, compiled-body-heads-2-20261202. Nothing in the repository or Git state was
changed, nothing claimed. LF.

Scripts = compiled-literal-operands-20261130's with the substitutions `compiled_literal_operands_30/` -> `compiled_literal_operands_2_30/` and the module/spec-name prefix (`diff` shows only
these lines). Install order: after compiled-body-trailers-3-20261202, compiled-body-heads-2-20261202; the chunk
rewrites peel, so a different order only needs step 2 on the actual tree.

## Steps

1. Copy the directory from `.local/wave11/LITS/proposal/decomp/experiments/compiled-literal-operands-2-20261202/` (no proof.json).
2. If the base moved: fresh guarded inventory INV of the tree with the earlier families registered, refresh
   excluded-reservations.json (active claims of other actors, spans of other uninstalled proposals, and the spans of compiled-body-trailers-3-20261202, compiled-body-heads-2-20261202), then
   `python decomp/experiments/compiled-literal-operands-2-20261202/discover.py INV --workers 2` (`--check` reproduces the files on the proof
   tree). Proof-tree result: `{"layers_compiled": 6, "literals": 1, "bytes": 4, "by_width": {"4": 4}, "layers": 1, "mismatch_bytes": 6}`.
   Regenerate inputs-sha256.json: compiled-literal-operands-20261130's pin paths with the directory renamed, hashed on the tree
   (`.local/wave11/LITS/tools/pins_rename.py ROOT compiled-literal-operands-20261130 compiled-literal-operands-2-20261202`).
3. Claim and install:

   ```
   python tools/recovery.py claim --actor NAME --task "Compiled literal operands, batch 2 (compiled-literal-operands-2-20261202)"
   python tools/recovery.py run --claim ID --batch decomp/experiments/compiled-literal-operands-2-20261202/recovery-targets.json -- python decomp/experiments/compiled-literal-operands-2-20261202/verify.py --install --workers 2
   ```

   Scratch: `{"fields": 1, "groups": {"literal": 4}, "chunks": 1}` and `{"bytes": 4, "witness": {"layers": 1, "literals": 1}}`; `tools/project_manifest.py check` passed. Rewritten chunks:
   * `compiled_literal_pools_3_31/chunk_0053100d.asm` -> `compiled_literal_operands_2_30/chunk_0053100d.asm`
4. Register the adapter at the top of `storage_adapters()` (text `.local/wave11/LITS/registration-operands2.py.txt`):

   ```python
    compiled_literal_operands_2_20261202 = 'compiled-literal-operands-2-20261202'
    if any(r['source'].startswith('compiled_literal_operands_2_30/chunk_') for r in manifest['chunks']):
        adapter = load_storage_adapter(compiled_literal_operands_2_20261202, read)
        prior = adapter.prior_manifest(read, manifest)
        for name, original in storage_adapters(prior, read):
            def composed(reader, current, blob, previous=original):
                require(current["chunks"] == manifest["chunks"], "Different installed compiled literal-operand 2 chunks")
                return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
            yield name, SimpleNamespace(owners=composed)
        yield compiled_literal_operands_2_20261202, adapter
        return
   ```

5. Fresh guarded inventory: expected +4 B with this proof (scratch: `.local/wave11/LITS/evidence/final/chain.log`,
   the inventories around this phase). recovery-targets.json: [[5461648, 5461652]].
6. Ledger (`--experiment .../proof.json --experiment-verifier .../proof.json=.../verify.py`): +4 B.
7. Documentation as compiled-literal-operands-20261130 (SOURCE_DATA.md, PROGRESS.md, RECOVERY_HISTORY). Pending: full-EXE checkpoint,
   source-edit build, runtime.

Evidence: `.local/wave11/LITS/evidence/final/compiled-literal-operands-2-20261202/` (discover, check, pins, install, manifest check, proof-scratch.json,
mismatch.json).
