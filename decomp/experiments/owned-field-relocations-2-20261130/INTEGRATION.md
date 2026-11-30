# Integrating owned-field-relocations-2-20261130

Proposal by RELOC (wave 7), 2026-11-30. Proved on the scratch ROOT `C:/cossacks-deep/.local/wave7/RELOC/s`, a copy
of HEAD `edd9282b0` (project-manifest and recovery/ restored from Git, project.json materialized from them). The
repository and Git state were not changed. Logs are in `.local/wave7/RELOC/evidence/`.

Install order: **1. this family**, 2. relocation-block-layout-20261130. Both rewrite the single relocation chunk
row (`.reloc`, file offset 0x500800); family 2 derives from the chunk this family writes.

## Steps

1. Copy the directory from this proposal. All files are LF. Delete the proposal proof.json, which is the scratch
   proof: the chunk-row hashes inside it change whenever the base has moved.
2. Build a fresh guarded inventory of the integration base:
   `python decomp/experiments/source-revision-views-20261130/inventory.py --output INV`.
   Refresh `excluded-reservations.json` (sorted `[lo, hi)` VA pairs): every target range of every active claim of
   another actor, plus the `.reloc` part (0x90f000-0x94ca00) of every active claim. Use the stricter list (all
   active claims) if the integrator's own hold-until-main claims must also exclude fields; the scratch run then
   selects 347 words (694 B).
3. `cd decomp/experiments/owned-field-relocations-2-20261130` and run `python discover.py INV --check`.
   If it differs, run it without `--check` and review selection.json, placement.json and recovery-targets.json
   (every new or moved relocation pair batch since HEAD `edd9282b0` can add or remove words). Then regenerate
   inputs-sha256.json over this set:
   * this family's `producer.py, physical.py, selection.json, placement.json, discover.py, excluded-reservations.json`;
   * `decomp/experiments/reachable-operand-relocations-20261126/producer.py`;
   * `decomp/experiments/pascal-operand-relocations-20261124/operands.py`;
   * `decomp/recovered/tools/nasm.exe`.
4. Claim and install (the targets are the selected `.reloc` words):

   ```
   python tools/recovery.py claim --actor NAME --task "Relocation words of owned fields, batch 2 (owned-field-relocations-2-20261130)"
   python tools/recovery.py run --claim ID --batch decomp/experiments/owned-field-relocations-2-20261130/recovery-targets.json -- python decomp/experiments/owned-field-relocations-2-20261130/verify.py --install
   ```

   With a long range list use `.local/wave5/claim_file.py TASK OWNERSHIP recovery-targets.json` for the claim.
   This writes `decomp/recovered/owned_field_relocations_30b/chunk_0090f000.asm`, replaces the relocation row,
   writes proof.json and packs the manifest. About 70 s.
5. Register the adapter at the very top of `storage_adapters()` in
   `decomp/experiments/native-index-audit-20261116/physical/inventory.py`:

   ```python
       owned_field_relocations_2_20261130 = 'owned-field-relocations-2-20261130'
       if any(r['source'].startswith('owned_field_relocations_30b/chunk_') for r in manifest['chunks']):
           adapter = load_storage_adapter(owned_field_relocations_2_20261130, read)
           prior = adapter.prior_manifest(read, manifest)
           for name, original in storage_adapters(prior, read):
               def composed(reader, current, blob, previous=original):
                   require(current["chunks"] == manifest["chunks"], "Different installed owned-field relocation chunks")
                   return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
               yield name, SimpleNamespace(owners=composed)
           yield owned_field_relocations_2_20261130, adapter
           return
   ```

6. Continue with family 2 before the inventory, or build a fresh guarded inventory now. Expected for this family
   alone: 1,604 words, 3,208 B with evidence `.../owned-field-relocations-2-20261130/proof.json`.
7. Record the ledger with `--experiment decomp/experiments/owned-field-relocations-2-20261130/proof.json
   --experiment-verifier decomp/experiments/owned-field-relocations-2-20261130/proof.json=decomp/experiments/owned-field-relocations-2-20261130/verify.py`.
   The metric gains +3,208 owned bytes (data/metadata row).
8. Documentation: SOURCE_DATA.md (eliminated: relocation words of 1,604 owned fields are emitted from the field
   address; remaining: words of fields in unowned CODE/DATA, NASM-translated bodies, retained VMT metadata),
   PROGRESS.md and RECOVERY_HISTORY. The checkpoint and publish go through the integrator.
