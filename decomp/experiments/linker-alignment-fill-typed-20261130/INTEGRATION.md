# Integrating linker-alignment-fill-typed-20261130

Proposal by MIDX (wave 5), 2026-11-30. Proved on the scratch ROOT `C:/Temp/midx/s`, after
literal-pool-zero-fill-20261130 was installed there. The repository and Git state were not changed.
Logs are in `.local/wave5/MIDX/evidence/`.

Install order: 1. literal-pool-zero-fill-20261130, **2. this family**, 3. class-typeinfo-counts-20261130.

The rows extend `source_alignment_fill` of existing chunk rows. Each addition records the prior row
hash, which already includes the earlier family's chunk source. If DB's linker-alignment-fill-19
installs first, regenerate (step 3); the two batches select disjoint gaps. DB's generator never
takes a gap whose next item is not a manifest item.

## Steps

1. Copy the directory from this proposal. All files are LF.
   Delete the proposal proof.json, which is the scratch proof. The install writes the proof for the
   integration base, and the chunk-row hashes inside it change whenever the base has moved.
2. Build a fresh guarded inventory:
   `python decomp/experiments/source-revision-views-20261130/inventory.py --output INV`.
   Refresh `excluded-reservations.json` from `tools/recovery.py status`, as for the other families.
3. Run `python decomp/experiments/linker-alignment-fill-typed-20261130/generate.py INV` on the base
   that already carries family 1. It rewrites additions.json and recovery-targets.json; review the
   diff. Then regenerate inputs-sha256.json over this set:
   * this family's files, except verify.py, README.md, INTEGRATION.md, proof.json,
     recovery-targets.json and inputs-sha256.json;
   * `decomp/toolchain/c3/alignment_fill_install.py`;
   * `installed-pascal-alignment-20261124/{verify.py,AlignmentFixture.dpr}`;
   * DCC32.EXE and every file of `decomp/recovered/tools/Delphi7/lib/`.
4. Claim and install:

   ```
   python tools/recovery.py claim --actor NAME --task "Alignment fill before type information (linker-alignment-fill-typed-20261130)"
   python tools/recovery.py run --claim ID --batch decomp/experiments/linker-alignment-fill-typed-20261130/recovery-targets.json -- python decomp/experiments/linker-alignment-fill-typed-20261130/verify.py --install
   ```

   This writes the rows (tag `alignment_fill_typed_proof`) and proof.json, and packs the manifest.
   Takes about 1.5 minutes.
5. Register the adapter at the top of `storage_adapters()`, above family 1's block:

   ```python
       linker_alignment_fill_typed_20261130 = 'linker-alignment-fill-typed-20261130'
       if any(r.get('alignment_fill_typed_proof') == 'linker-alignment-fill-typed-20261130' for r in manifest['chunks']):
           adapter = load_storage_adapter(linker_alignment_fill_typed_20261130, read)
           prior = adapter.prior_manifest(read, manifest)
           for name, original in storage_adapters(prior, read):
               def composed(reader, current, blob, previous=original):
                   require(current["chunks"] == manifest["chunks"], "Different installed chunks")
                   return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
               yield name, SimpleNamespace(owners=composed)
           yield linker_alignment_fill_typed_20261130, adapter
           return
   ```

6. Build a fresh guarded inventory and run `verify.py --inventory INV`. Expected: 528 fills,
   0 failing, and 1,059 B with this proof as evidence.
7. Record the ledger with `--experiment .../proof.json --experiment-verifier .../proof.json=.../verify.py`.
   The metric gains +1,059 owned bytes (data row).
8. Documentation:
   * a SOURCE_DATA.md line: the fill before typed-producer RTTI records is emitted from the rule;
   * the PROGRESS.md row and the RECOVERY_HISTORY stage line.

   The checkpoint and publish go through the integrator.
