# Integrating literal-pool-zero-fill-20261130

Proposal by MIDX (wave 5), 2026-11-30. All proofs ran on a scratch ROOT (`C:/Temp/midx/s`). That
ROOT held copies of project.json and project-manifest*, real copies of the experiment directories it
had to execute, and junctions to the read-only trees. The repository, Git state and coordination
branch were not changed. Base: HEAD 0766d2c44, plus the inventory `.local/inv-final` for neighbours.
Logs are in `.local/wave5/MIDX/evidence/`.

Install order of the MIDX families: **1. this family**, then 2. linker-alignment-fill-typed-20261130,
then 3. class-typeinfo-counts-20261130. Each later family composes on the manifest left by the one
before it. This family has no dependency on DB's wave-5 batches (literal 6, ANSI 14, VMT 11,
relocations 18, fill 19). DB's batches take other bytes. A batch installed later sees this family's
chunk sources and composes normally. Gaps whose preceding literal only DB's batch owns are
picked up by a re-run of `discover.py` after that batch.

## Steps (integrator, under the normal claim)

1. Copy `decomp/experiments/literal-pool-zero-fill-20261130/` from this proposal. All files are LF.
   Delete the proposal proof.json, which is the scratch proof. The install writes the proof for the
   integration base, and the chunk-row hashes inside it change whenever the base has moved.
2. Build a fresh guarded inventory of the integration base:
   `python decomp/experiments/source-revision-views-20261130/inventory.py --output INV`.
3. Refresh the active claims: `python tools/recovery.py status > STATUS.json`, then rewrite
   `excluded-reservations.json` as in initialized-globals-20261130/reservations.py, excluding the
   integrator's own claim.
4. Run `python decomp/experiments/literal-pool-zero-fill-20261130/discover.py INV --check`. If the
   base, inventory or reservations moved, run it without `--check` and review the diff of
   selection.json and recovery-targets.json. Then regenerate inputs-sha256.json over the same set:
   * this family's files, except verify.py, README.md, INTEGRATION.md, proof.json,
     recovery-targets.json and inputs-sha256.json itself;
   * `editor-type-declarations-20261126/{producer,physical,verify}.py`;
   * `decomp/recovered/tools/Delphi7/bin/DCC32.EXE`, every file in `decomp/recovered/tools/Delphi7/lib/`,
     and `decomp/recovered/tools/nasm.exe`.

   The helper `.local/wave5/MIDX/tools/pins.py ROOT literal-pool-zero-fill-20261130 ...` writes exactly
   this set.
5. Claim and install. Use the guarded run, which materializes project.json:

   ```
   python tools/recovery.py claim --actor NAME --task "Literal-pool tail fill (literal-pool-zero-fill-20261130)"
   python tools/recovery.py run --claim ID --batch decomp/experiments/literal-pool-zero-fill-20261130/recovery-targets.json -- python decomp/experiments/literal-pool-zero-fill-20261130/verify.py --install
   ```

   The run compiles the witness fixture, checks the rule for every gap, inverts every selected byte
   and reassembles each affected chunk. It writes `decomp/recovered/literal_pool_fill_30/chunk_*.asm`
   (74 chunks), the manifest rows and proof.json, and packs the manifest. Takes about 4.5 minutes.
   `python tools/project_manifest.py check` must pass.
6. Register the adapter at the top of `storage_adapters()` in
   `decomp/experiments/native-index-audit-20261116/physical/inventory.py`. If the later MIDX families
   are installed, their blocks go above this one: newest first.

   ```python
       literal_pool_zero_fill_20261130 = 'literal-pool-zero-fill-20261130'
       if any(r['source'].startswith('literal_pool_fill_30/chunk_') for r in manifest['chunks']):
           adapter = load_storage_adapter(literal_pool_zero_fill_20261130, read)
           prior = adapter.prior_manifest(read, manifest)
           for name, original in storage_adapters(prior, read):
               def composed(reader, current, blob, previous=original):
                   require(current["chunks"] == manifest["chunks"], "Different installed literal-pool chunks")
                   return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
               yield name, SimpleNamespace(owners=composed)
           yield literal_pool_zero_fill_20261130, adapter
           return
   ```

7. Build a fresh guarded inventory, then run
   `python decomp/experiments/literal-pool-zero-fill-20261130/verify.py --inventory INV`.
   Expected: `failing: 0`, and 3,837 B with evidence `.../literal-pool-zero-fill-20261130/proof.json`.
8. Record the ledger:
   `python tools/recovery.py ledger --experiment decomp/experiments/literal-pool-zero-fill-20261130/proof.json --experiment-verifier decomp/experiments/literal-pool-zero-fill-20261130/proof.json=decomp/experiments/literal-pool-zero-fill-20261130/verify.py`.
   The metric gains +3,837 owned bytes on the DRM-free axis. This is a data/metadata row, not Pascal
   code bytes and not indexed bytes.
9. Documentation:
   * a PROGRESS.md row and a docs/RECOVERY_HISTORY.md stage line;
   * a short section in decomp/recovered/SOURCE_DATA.md:
     * **eliminated:** the pool-tail zero bytes no longer come from the original image;
     * **remaining:** the literal pools themselves keep their current owners;
     * **pending:** the full EXE checkpoint, the source-edit build and runtime.
10. One integrator checkpoint and guarded publish as usual.

## Review points

* **Value provenance.** Every byte is `0`, taken from the rule. The native image is only compared.
  The rule's two preconditions are checked from the manifest: the next item is an installed routine,
  and the gap follows a literal read by the immediately preceding routine at the round-DLL distance.
  A fresh compile witnesses the rule itself.
* **No change to the installer or builder.** Emission goes through the accepted chunk emitter (new
  prefix). The alignment installer still refuses zero before code for its own rows.
* **Cost.** The adapter parses project.json once to rebuild the gaps, about 10 s in the inventory.
