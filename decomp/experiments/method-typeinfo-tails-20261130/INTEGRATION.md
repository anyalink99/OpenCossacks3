# Integrating method-typeinfo-tails-20261130

Proposal by MIDX (wave 5), 2026-11-30. Proved on the scratch ROOT `C:/Temp/midx/s` after families 1-3 were
installed there. The repository and Git state were not changed. Logs are in `.local/wave5/MIDX/evidence/`.

Install order: 1. literal-pool-zero-fill-20261130, 2. linker-alignment-fill-typed-20261130,
3. class-typeinfo-counts-20261130, **4. this family**. It pins and reuses family 3's
`placements-v2.json` (TObject), so family 3 must be integrated first.

## Steps

1. Copy the directory from this proposal. All files are LF.
   Delete the proposal proof.json, which is the scratch proof. The install writes the proof for the
   integration base, and the chunk-row hashes inside it change whenever the base has moved.
2. Build a fresh guarded inventory on the base that carries families 1-3:
   `python decomp/experiments/source-revision-views-20261130/inventory.py --output INV`.
   Refresh `excluded-reservations.json`.
3. Run `python decomp/experiments/method-typeinfo-tails-20261130/discover.py INV --check`.
   `mismatches` must be empty. If the result differs, run it without `--check`, review, and regenerate
   inputs-sha256.json over this set:
   * this family's files, except verify.py, README.md, INTEGRATION.md, proof.json,
     recovery-targets.json and inputs-sha256.json;
   * `editor-typeinfo-signatures-20261128/{types,selection,bindings}.json`;
   * the placements of editor-type-declarations-20261126, detached-class-type-headers-20261128 and
     class-typeinfo-counts-20261130 (`placements-v2.json`);
   * `editor-type-declarations-20261126/{producer,physical,verify}.py`;
   * DCC32.EXE, every file of `tools/Delphi7/lib/`, and nasm.exe.
4. Claim and install:

   ```
   python tools/recovery.py claim --actor NAME --task "tkMethod TypeInfo tails (method-typeinfo-tails-20261130)"
   python tools/recovery.py run --claim ID --batch decomp/experiments/method-typeinfo-tails-20261130/recovery-targets.json -- python decomp/experiments/method-typeinfo-tails-20261130/verify.py --install
   ```

5. Register the adapter at the very top of `storage_adapters()`, above the three other MIDX blocks.
   The full newest-first stack is in `.local/wave5/MIDX/registration-all.py.txt`.

   ```python
       method_typeinfo_tails_20261130 = 'method-typeinfo-tails-20261130'
       if any(r['source'].startswith('method_typeinfo_tails_30/chunk_') for r in manifest['chunks']):
           adapter = load_storage_adapter(method_typeinfo_tails_20261130, read)
           prior = adapter.prior_manifest(read, manifest)
           for name, original in storage_adapters(prior, read):
               def composed(reader, current, blob, previous=original):
                   require(current["chunks"] == manifest["chunks"], "Different installed method tail chunks")
                   return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
               yield name, SimpleNamespace(owners=composed)
           yield method_typeinfo_tails_20261130, adapter
           return
   ```

6. Build a fresh guarded inventory. Expected: 62 rows, 203 B with this proof as evidence.
7. Record the ledger with `--experiment .../proof.json --experiment-verifier .../proof.json=.../verify.py`.
   The metric gains +203 owned bytes (metadata row).
8. Documentation: a SOURCE_DATA.md line, PROGRESS.md and RECOVERY_HISTORY. The checkpoint and publish
   go through the integrator.
