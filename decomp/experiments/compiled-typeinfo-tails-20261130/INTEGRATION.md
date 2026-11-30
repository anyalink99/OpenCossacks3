# Integrating compiled-typeinfo-tails-20261130

Proposal by DATA6 (wave 6), 2026-11-30. Proved on the scratch ROOT `C:/Temp/d6/s`, whose manifest is the
committed HEAD 948c63512 (Round 301) (expanded by `git archive`, not the working tree). The repository, Git state and
coordination branch were not changed and nothing was claimed. Logs are in `.local/wave6/DATA6/evidence/`.

Install order (wave 6 data): **1. this family**, 2. compiled-data-values-20261130, 3.
compiled-literal-operands-20261130 (both pin this family's plan.py and describe.py). It composes on top of every committed wave-5 family. Like method-typeinfo-tails and
class-typeinfo-counts, it rewrites the installed chunks by peeling (`prior_manifest`), so it needs no other
change.

Scope note: local anonymous `.NN` types are excluded (discover.py skips every target whose name starts with
`.`). They belong to wave-6 ANON. A reference to an anonymous type (for example an element type) is only
placed; its bytes are not owned here.

## Steps

1. Copy the directory from the proposal. All files are LF. Delete the proposal proof.json, which is the scratch
   proof. The install writes the proof for the integration base.
2. Build a fresh guarded inventory on the integration base:
   `python decomp/experiments/source-revision-views-20261130/inventory.py --output INV`.
   Refresh `excluded-reservations.json` from the current active claims of other actors (the proposal uses the
   committed method-typeinfo-tails-20261130 snapshot).
3. Run `python decomp/experiments/compiled-typeinfo-tails-20261130/discover.py INV --check --workers 3`
   (it compiles about 250 candidate layers, 15-20 minutes uncached with 3 workers; `--cache DIR` keeps the images
   for a rerun). If it
   reports `Different ...` because the base moved, run it without `--check`, review the printed summary
   (`--report FILE` lists unpaired targets, refused fields and mismatches), then regenerate inputs-sha256.json
   over this set:
   * this family's files, except verify.py, README.md, INTEGRATION.md, proof.json, recovery-targets.json and
     inputs-sha256.json;
   * `editor-type-declarations-20261126/{producer,physical,verify}.py`;
   * `tools/recovery_carriers.py`, `decomp/toolchain/c3/fixed_image.py`,
     `decomp/experiments/save-replay-38/carrier_compile.py`;
   * DCC32.EXE, every file of `tools/Delphi7/lib/`, and nasm.exe.
   (`.local/wave6/DATA6/tools/pins.py ROOT compiled-typeinfo-tails-20261130 <those paths>` writes it.)
4. Claim and install:

   ```
   python tools/recovery.py claim --actor NAME --task "Compiled TypeInfo and class data (compiled-typeinfo-tails-20261130)"
   python tools/recovery.py run --claim ID --batch decomp/experiments/compiled-typeinfo-tails-20261130/recovery-targets.json -- python decomp/experiments/compiled-typeinfo-tails-20261130/verify.py --install --workers 3
   ```

   verify.py compiles the 41 layers of layers.json afresh (no cache): about 2 minutes with 3 workers.
5. Register the adapter at the very top of `storage_adapters()` in
   `decomp/experiments/native-index-audit-20261116/physical/inventory.py`, above the method-typeinfo-tails block
   (text in `.local/wave6/DATA6/registration-A.py.txt`):

   ```python
       compiled_typeinfo_tails_20261130 = 'compiled-typeinfo-tails-20261130'
       if any(r['source'].startswith('compiled_typeinfo_tails_30/chunk_') for r in manifest['chunks']):
           adapter = load_storage_adapter(compiled_typeinfo_tails_20261130, read)
           prior = adapter.prior_manifest(read, manifest)
           for name, original in storage_adapters(prior, read):
               def composed(reader, current, blob, previous=original):
                   require(current["chunks"] == manifest["chunks"], "Different installed compiled TypeInfo chunks")
                   return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
               yield name, SimpleNamespace(owners=composed)
           yield compiled_typeinfo_tails_20261130, adapter
           return
   ```

6. Build a fresh guarded inventory. Expected: 1,339 rows, 6,041 B with this proof as evidence (scratch:
   `evidence/inventory-final.log`).
7. Record the ledger with `--experiment .../proof.json --experiment-verifier .../proof.json=.../verify.py`.
   The metric gains +6,041 owned bytes (metadata rows).
8. Documentation: a SOURCE_DATA.md line, PROGRESS.md and RECOVERY_HISTORY. The checkpoint and publish go through
   the integrator. After installation, rerun linker-alignment-fill-typed's generator: code fills next to the newly
   owned tails become eligible.
