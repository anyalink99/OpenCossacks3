# Integrating compiled-literal-pools-20261201

Proposal by FRAG (wave 8), 2026-12-01. Base: origin/main 88a49837a, inventory `.local/coverage30p13/physical`.
Proved on the scratch ROOT `C:/Temp/claude/fs` after linker-alignment-fill-21-20261201 was installed there.
Nothing in the repository or Git state was changed and nothing was claimed. All files are LF.

Install order: 1. linker-alignment-fill-21-20261201, **2. this family**, 3. linker-alignment-fill-emitted-20261201,
4. literal-pool-zero-fill-2-20261201. It pins and imports compiled-typeinfo-tails-20261130's plan.py and
describe.py and reuses the accepted editor-type-declarations-20261126 emitter, exactly like
compiled-literal-operands-20261130 (same row format; chunk rewrites by peeling).

## Steps

1. Copy the directory from the proposal. Delete nothing; proof.json is written by the install.
2. If the base moved: build a fresh guarded inventory, refresh `excluded-reservations.json` from the active claims
   of other actors, and run
   `python decomp/experiments/compiled-literal-pools-20261201/discover.py INV --workers 2` (about 51 layers are
   compiled, 3 minutes uncached). On the proposal base it prints
   `{"layers_compiled": 51, "pieces": 167, "bytes": 3261, "layers": 44, "mismatch_pieces": 17, "mismatch_bytes": 2620, "code_piece_bytes": 0}`.
   Then regenerate inputs-sha256.json over the same set as compiled-literal-operands-20261130 (helper:
   `.local/wave5/MIDX/tools/pins.py ROOT compiled-literal-pools-20261201 <extras>`, extras listed in that family's
   INTEGRATION.md step 3).
3. Claim and install:

   ```
   python tools/recovery.py claim --actor NAME --task "Compiled literal pools (compiled-literal-pools-20261201)"
   python tools/recovery.py run --claim ID --batch decomp/experiments/compiled-literal-pools-20261201/recovery-targets.json -- python decomp/experiments/compiled-literal-pools-20261201/verify.py --install --workers 2
   ```

   Expected output: `{"fields": 167, "groups": {"literal": 3261}, "chunks": 30}` and
   `{"bytes": 3261, "witness": {"layers": 44, "literals": 167}}`. `python tools/project_manifest.py check` must pass.
4. Register the adapter at the very top of `storage_adapters()` (above batch 21; text in
   `.local/wave8/FRAG/registration.py.txt`):

   ```python
       compiled_literal_pools_20261201 = 'compiled-literal-pools-20261201'
       if any(r['source'].startswith('compiled_literal_pools_31/chunk_') for r in manifest['chunks']):
           adapter = load_storage_adapter(compiled_literal_pools_20261201, read)
           prior = adapter.prior_manifest(read, manifest)
           for name, original in storage_adapters(prior, read):
               def composed(reader, current, blob, previous=original):
                   require(current["chunks"] == manifest["chunks"], "Different installed compiled literal-pool chunks")
                   return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
               yield name, SimpleNamespace(owners=composed)
           yield compiled_literal_pools_20261201, adapter
           return
   ```

5. Build a fresh guarded inventory. Expected: 167 rows, 3,261 B with this proof as evidence.
6. Ledger (`--experiment .../proof.json --experiment-verifier .../proof.json=.../verify.py`): +3,261 B.
7. Documentation: SOURCE_DATA.md (eliminated: these pool bytes no longer come from the original image; remaining:
   the 2,620 B pointer tables; pending: full EXE checkpoint, source-edit build, runtime), PROGRESS.md, RECOVERY_HISTORY.

## Evidence on the scratch ROOT

`.local/wave8/FRAG/evidence/`.
