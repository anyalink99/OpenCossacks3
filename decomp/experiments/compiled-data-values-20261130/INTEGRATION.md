# Integrating compiled-data-values-20261130

Proposal by DATA6 (wave 6), 2026-11-30. Proved on the scratch ROOT `C:/Temp/d6/s` (manifest = committed HEAD
948c63512 (Round 301)) after compiled-typeinfo-tails-20261130 was installed there. Nothing in the repository or Git state was
changed and nothing was claimed. Logs are in `.local/wave6/DATA6/evidence/`.

Install order: 1. compiled-typeinfo-tails-20261130, **2. this family**. It pins and imports that family's
plan.py and describe.py, so that family must be integrated first. Its rows are new DATA chunk rows: it rewrites
no existing chunk, and it composes with every committed family by removing its own rows (`prior_manifest`).

## Steps

1. Copy the directory from the proposal. All files are LF. Delete the proposal proof.json.
2. Build a fresh guarded inventory on the base that carries family 1 (and its registration). Refresh
   `excluded-reservations.json` from the current active claims of other actors.
3. Run `python decomp/experiments/compiled-data-values-20261130/discover.py INV --check --workers 3`
   (it compiles about 170 candidate reader layers, about 15 minutes uncached; `--cache DIR` keeps images and
   MAPs; verify.py compiles only the 27 layers of layers.json, about 1 minute).
   If the base moved, run it without `--check`, review, and regenerate inputs-sha256.json over:
   * this family's files, except verify.py, README.md, INTEGRATION.md, proof.json, recovery-targets.json and
     inputs-sha256.json;
   * `compiled-typeinfo-tails-20261130/{plan,describe}.py`;
   * `tools/recovery_carriers.py`, `decomp/toolchain/c3/fixed_image.py`,
     `decomp/experiments/save-replay-38/carrier_compile.py`;
   * DCC32.EXE, every file of `tools/Delphi7/lib/`, and nasm.exe.
4. Claim and install:

   ```
   python tools/recovery.py claim --actor NAME --task "Compiled DATA initial values (compiled-data-values-20261130)"
   python tools/recovery.py run --claim ID --batch decomp/experiments/compiled-data-values-20261130/recovery-targets.json -- python decomp/experiments/compiled-data-values-20261130/verify.py --install --workers 3
   ```

5. Register the adapter at the very top of `storage_adapters()`, above the compiled-typeinfo-tails block
   (full newest-first text of both blocks: `.local/wave6/DATA6/registration-all.py.txt`):

   ```python
       compiled_data_values_20261130 = 'compiled-data-values-20261130'
       if any(r['source'].startswith('compiled_data_values_30/') for r in manifest['chunks']):
           adapter = load_storage_adapter(compiled_data_values_20261130, read)
           prior = adapter.prior_manifest(read, manifest)
           for name, original in storage_adapters(prior, read):
               def composed(reader, current, blob, previous=original):
                   require(current["chunks"] == manifest["chunks"], "Different installed compiled DATA chunks")
                   return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
               yield name, SimpleNamespace(owners=composed)
           yield compiled_data_values_20261130, adapter
           return
   ```

6. Build a fresh guarded inventory. Expected: 61 rows, 1,285 B with this proof as evidence.
7. Record the ledger (`--experiment .../proof.json --experiment-verifier .../proof.json=.../verify.py`); +1,285
   owned bytes (DATA rows).
8. Documentation: SOURCE_DATA.md, PROGRESS.md and RECOVERY_HISTORY. Checkpoint and publish go through the
   integrator.
