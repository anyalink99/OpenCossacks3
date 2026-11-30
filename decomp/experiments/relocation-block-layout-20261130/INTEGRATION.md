# Integrating relocation-block-layout-20261130

Proposal by RELOC (wave 7), 2026-11-30. Proved on the scratch ROOT `C:/cossacks-deep/.local/wave7/RELOC/s` (HEAD
`edd9282b0`) after owned-field-relocations-2-20261130 was installed there. The repository and Git state were not
changed. Logs are in `.local/wave7/RELOC/evidence/`.

Install order: 1. owned-field-relocations-2-20261130, **2. this family**. This family derives from the chunk that
family 1 writes; the selection depends on it.

## Steps

1. Copy the directory from this proposal. All files are LF. Delete the proposal proof.json (scratch proof).
2. Use the `excluded-reservations.json` of family 1 (same content).
3. On the base that carries family 1: `cd decomp/experiments/relocation-block-layout-20261130` and run
   `python discover.py --check`. If it differs, run it without `--check` and review selection.json and
   recovery-targets.json; the printed `remaining` gives the bytes still waiting. Then regenerate
   inputs-sha256.json over this set:
   * this family's `producer.py, physical.py, selection.json, discover.py, excluded-reservations.json`;
   * `decomp/experiments/reachable-operand-relocations-20261126/producer.py`;
   * `decomp/experiments/pascal-operand-relocations-20261124/operands.py`;
   * `decomp/recovered/tools/nasm.exe`.
4. Claim and install:

   ```
   python tools/recovery.py claim --actor NAME --task "Relocation block headers and padding from declared entries (relocation-block-layout-20261130)"
   python tools/recovery.py run --claim ID --batch decomp/experiments/relocation-block-layout-20261130/recovery-targets.json -- python decomp/experiments/relocation-block-layout-20261130/verify.py --install
   ```

   This writes `decomp/recovered/relocation_block_layout_30c/chunk_0090f000.asm`, replaces the relocation row,
   writes proof.json and packs the manifest. About 40 s.
5. Register the adapter at the very top of `storage_adapters()`, above family 1's block:

   ```python
       relocation_block_layout_20261130 = 'relocation-block-layout-20261130'
       if any(r['source'].startswith('relocation_block_layout_30c/chunk_') for r in manifest['chunks']):
           adapter = load_storage_adapter(relocation_block_layout_20261130, read)
           prior = adapter.prior_manifest(read, manifest)
           for name, original in storage_adapters(prior, read):
               def composed(reader, current, blob, previous=original):
                   require(current["chunks"] == manifest["chunks"], "Different installed relocation block chunks")
                   return previous.owners(reader, dict(current, chunks=prior["chunks"]), blob)
               yield name, SimpleNamespace(owners=composed)
           yield relocation_block_layout_20261130, adapter
           return
   ```

6. Build a fresh guarded inventory. Expected in the scratch run (both families): `.reloc` unowned 12,674 B ->
   6,178 B; this family 1,059 fields, 3,288 B (page 988, block size 1,352, padding 948) with evidence
   `.../relocation-block-layout-20261130/proof.json`; family 1 3,208 B.
7. Record the ledger with `--experiment decomp/experiments/relocation-block-layout-20261130/proof.json
   --experiment-verifier decomp/experiments/relocation-block-layout-20261130/proof.json=decomp/experiments/relocation-block-layout-20261130/verify.py`.
   The metric gains +3,288 owned bytes (data/metadata row).
8. Documentation: SOURCE_DATA.md (eliminated: PageRVA of every block with a declared entry, SizeOfBlock and
   ABSOLUTE padding of every complete block are computed from the declared entries; remaining: 596 B of headers and
   padding of 208 blocks with undeclared entries, block placement still from the original directory), PROGRESS.md
   and RECOVERY_HISTORY. The checkpoint and publish go through the integrator.

## Next batches

After more code or data is installed: rerun family 1's discover.py on a fresh inventory as batch 3 (new prefix),
then this family's discover.py as its batch 2 (new prefix, `selection` re-derived from the new predecessor). The
rule stays the same; blocks complete as their last undeclared entries are declared.

## Scratch evidence

* Guarded inventory on HEAD `edd9282b0` before: numerator 5,519,425, `.reloc` unowned 12,674 B; after both
  families: 5,525,921 (+6,496 = 3,208 + 3,288), `passed: true`, `.reloc` unowned 6,178 B.
* Refusals (`.local/wave7/RELOC/tools/tests.py`, evidence/tests.txt): edited placement (pins); moved word
  re-pinned (independent catalog); poisoned image (both); padding slot declared absent and shifted block header,
  re-pinned (block walk); edited predecessor chunk (predecessor hash); one declared site moved to the next page
  (derivation: entries of one block on different pages).
* Edit test: withdrawing the first declared entry of block 0x500958 in the predecessor removes the block's derived
  padding (and size); the page field stays derivable.
* The parity-only variant (padding inferred from an odd n) was rejected by the replay at 0x500c7e and 0x537b8a,
  whose last slot is an undeclared entry; the padding slot is therefore a placement fact.
