# Integrating compiled-body-heads-20261201

Proposal by FRAG (wave 8), 2026-12-01. Base origin/main 88a49837a; proved on the scratch ROOT `C:/Temp/claude/fs`
after the five other FRAG families. Nothing in the repository or Git state was changed. All files are LF.

Install order: 1. linker-alignment-fill-21-20261201, 2. compiled-literal-pools-20261201,
3. linker-alignment-fill-emitted-20261201, 4. literal-pool-zero-fill-2-20261201, 5. compiled-body-trailers-20261201,
**6. this family** (its pieces are the runs still unowned after 1-5).

## Steps

1. Copy the directory from the proposal.
2. Fresh guarded inventory of the base that carries families 1-5 (registered), refresh
   `excluded-reservations.json`, then
   `python decomp/experiments/compiled-body-heads-20261201/discover.py INV --check --workers 2`. Expected
   `{"layers_compiled": 145, "pieces": 47, "bytes": 633, "layers": 38, "mismatch_pieces": 256, "mismatch_bytes": 8199}`.
   If the base moved, run without `--check`, review, and regenerate inputs-sha256.json (set of
   compiled-literal-operands-20261130 step 3).
3. Claim and install:

   ```
   python tools/recovery.py run --claim ID --batch decomp/experiments/compiled-body-heads-20261201/recovery-targets.json -- python decomp/experiments/compiled-body-heads-20261201/verify.py --install --workers 2
   ```

4. Register the adapter at the very top of `storage_adapters()` (first block of
   `.local/wave8/FRAG/registration-all.py.txt`).
5. Fresh guarded inventory: +633 B with this proof as evidence. Ledger and documentation as for
   compiled-literal-operands-20261130.

Evidence: `.local/wave8/FRAG/evidence/`.
