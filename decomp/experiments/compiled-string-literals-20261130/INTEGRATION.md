# Integrating compiled-string-literals-20261130

Proposal by DATA8 (wave 7), 2026-11-30. Proved on the scratch ROOT `C:/Temp/d8/s`. Its manifest and `recovery/` are
the committed HEAD d80890d93 (Round 318), expanded by `git archive`. Before this family, the scratch carries:
* DATA6's three wave-6 families;
* initialized-globals-2-20261130.

Nothing in the repository, Git state or coordination branch was changed, and nothing was claimed. Logs are in
`.local/wave7/DATA8/evidence/`.

## Install order

1. compiled-typeinfo-tails-20261130 (DATA6);
2. compiled-data-values-20261130 (DATA6);
3. compiled-literal-operands-20261130 (DATA6);
4. initialized-globals-2-20261130 (DATA8);
5. **this family**.

This family pins and imports compiled-typeinfo-tails-20261130's plan.py and describe.py, so that family must be
in first. It does not depend on families 2-4; it was proved after them, and its selection is computed on the
inventory that includes them. Like the wave-6 rewrite families, it rewrites installed chunks by peeling
(`prior_manifest`) and needs no other change.

## Steps

1. Copy the directory from the proposal. All files are LF. There is no proof.json in the proposal; the install
   writes it.
2. Build a fresh guarded inventory on the integration base:
   `python decomp/experiments/source-revision-views-20261130/inventory.py --output INV`.
   Refresh `excluded-reservations.json` from the current active claims of other actors. The proposal file is
   the 7,916 intervals of the coordination snapshot that wave-7 RELOC took at 21:14.
3. Run `python decomp/experiments/compiled-string-literals-20261130/discover.py INV --check --workers 3`.
   It compiles 24 reader layers; `--cache DIR` keeps the images. If it reports `Different ...` because the base
   moved, run it without `--check` and review the summary (`--report FILE` lists mismatches). Then regenerate
   inputs-sha256.json over the same key set as compiled-literal-operands-20261130's pins, with that family's
   own paths mapped to this family (`.local/wave7/DATA8/tools/pins_strings.py ROOT` writes it).
4. Claim and install:

   ```
   python tools/recovery.py claim --actor NAME --task "Compiled AnsiString literals (compiled-string-literals-20261130)"
   python tools/recovery.py run --claim ID --batch decomp/experiments/compiled-string-literals-20261130/recovery-targets.json -- python decomp/experiments/compiled-string-literals-20261130/verify.py --install --workers 3
   ```

5. Register the adapter at the very top of `storage_adapters()`, above the initialized-globals-2 block. The text
   is also in `.local/wave7/DATA8/registration-STR.py.txt`:

   ```python
       compiled_string_literals_20261130 = 'compiled-string-literals-20261130'
       if any(r['source'].startswith('compiled_string_literals_30/chunk_') for r in manifest['chunks']):
           adapter = load_storage_adapter(compiled_string_literals_20261130, read)
           prior = adapter.prior_manifest(read, manifest)
           for name, original in storage_adapters(prior, read):
               def composed(reader, current, blob, previous=original):
                   require(current["chunks"] == manifest["chunks"], "Different installed compiled string chunks")
                   return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
               yield name, SimpleNamespace(owners=composed)
           yield compiled_string_literals_20261130, adapter
           return
   ```

6. Build a fresh guarded inventory. Expected: 105 literals, 1,598 B with this proof as evidence
   (`evidence/inventory-STR.log`).
7. Record the ledger (`--experiment .../proof.json --experiment-verifier .../proof.json=.../verify.py`). The
   metric gains +1,598 owned bytes.
8. Documentation: a SOURCE_DATA.md line, PROGRESS.md and RECOVERY_HISTORY. The checkpoint and the publish go
   through the integrator.
