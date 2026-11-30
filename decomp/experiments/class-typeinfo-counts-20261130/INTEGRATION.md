# Integrating class-typeinfo-counts-20261130

Proposal by MIDX (wave 5), 2026-11-30. Proved on the scratch ROOT `C:/Temp/midx/s` after
literal-pool-zero-fill-20261130 and linker-alignment-fill-typed-20261130 were installed there.
The repository and Git state were not changed. Logs are in `.local/wave5/MIDX/evidence/`.

Install order: 1. literal-pool-zero-fill-20261130, 2. linker-alignment-fill-typed-20261130,
**3. this family**. The selected fields are disjoint from the other two families. The order only
fixes which chunk source each family's proof records.

## Steps

1. Copy the directory from this proposal. All files are LF.
   Delete the proposal proof.json, which is the scratch proof. The install writes the proof for the
   integration base, and the chunk-row hashes inside it change whenever the base has moved.
2. Build a fresh guarded inventory on the base that carries families 1 and 2:
   `python decomp/experiments/source-revision-views-20261130/inventory.py --output INV`.
   Refresh `excluded-reservations.json` from `tools/recovery.py status`.
3. Run `python decomp/experiments/class-typeinfo-counts-20261130/discover.py INV --check`.
   If the result differs, run it without `--check` and review selection.json and recovery-targets.json.
   Any `mismatches` other than 0 means a declaration is wrong: stop. Then regenerate
   inputs-sha256.json over this set:
   * this family's files, except verify.py, README.md, INTEGRATION.md, proof.json,
     recovery-targets.json and inputs-sha256.json;
   * `editor-type-declarations-20261126/{types.json,placements.json,kinds.json,model.py,producer.py,physical.py,verify.py}`;
   * `detached-class-type-headers-20261128/{types.json,placements.json}`;
   * `decomp/reference/delphi7/Source/Rtl/Sys/System.pas`;
   * `decomp/recovered/tools/nasm.exe`.
4. Claim and install:

   ```
   python tools/recovery.py claim --actor NAME --task "TypeInfo PropCount and ParentInfo (class-typeinfo-counts-20261130)"
   python tools/recovery.py run --claim ID --batch decomp/experiments/class-typeinfo-counts-20261130/recovery-targets.json -- python decomp/experiments/class-typeinfo-counts-20261130/verify.py --install
   ```

   This writes `decomp/recovered/class_typeinfo_counts_30/chunk_*.asm` (54 chunks), the rows and
   proof.json, and packs the manifest. Takes about 4 minutes.
5. Register the adapter at the very top of `storage_adapters()`, above families 2 and 1:

   ```python
       class_typeinfo_counts_20261130 = 'class-typeinfo-counts-20261130'
       if any(r['source'].startswith('class_typeinfo_counts_30/chunk_') for r in manifest['chunks']):
           adapter = load_storage_adapter(class_typeinfo_counts_20261130, read)
           prior = adapter.prior_manifest(read, manifest)
           for name, original in storage_adapters(prior, read):
               def composed(reader, current, blob, previous=original):
                   require(current["chunks"] == manifest["chunks"], "Different installed TypeInfo count chunks")
                   return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
               yield name, SimpleNamespace(owners=composed)
           yield class_typeinfo_counts_20261130, adapter
           return
   ```

6. Build a fresh guarded inventory. Expected: 634 rows, 1,472 B with evidence
   `.../class-typeinfo-counts-20261130/proof.json`. In the scratch run the three MIDX families
   together added 6,368 B: 3,837 + 1,059 + 1,472.
7. Record the ledger with `--experiment .../proof.json --experiment-verifier .../proof.json=.../verify.py`.
   The metric gains +1,472 owned bytes (data/metadata row).
8. Documentation:
   * SOURCE_DATA.md, **eliminated:** PropCount of 533 classes, ParentInfo of 95 and the TObject header
     are computed from declarations;
   * **remaining:** classes under undeclared VCL ancestors and redeclaring classes;
   * PROGRESS.md and RECOVERY_HISTORY.

   The checkpoint and publish go through the integrator.
