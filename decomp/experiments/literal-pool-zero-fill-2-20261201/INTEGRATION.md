# Integrating literal-pool-zero-fill-2-20261201

Proposal by FRAG (wave 8), 2026-12-01. Base origin/main 88a49837a; proved on the scratch ROOT `C:/Temp/claude/fs`
after families 1-3 below. Nothing in the repository or Git state was changed. All files are LF.

Install order: 1. linker-alignment-fill-21-20261201, 2. compiled-literal-pools-20261201,
3. linker-alignment-fill-emitted-20261201, **4. this batch** (it needs the pools of family 2 owned: its selection
is taken from an inventory of the tree that carries families 1-3).

## Steps

1. Copy the directory from the proposal.
2. Build a fresh guarded inventory of the base that carries families 1-3 with their registrations, refresh
   `excluded-reservations.json`, then run
   `python decomp/experiments/literal-pool-zero-fill-2-20261201/discover.py INV --check` (without `--check` if the
   base moved; review the diff). Expected `{"gaps": 87, "bytes": 212, "native_mismatch": 0, "readers": 87}`.
   Regenerate inputs-sha256.json if anything moved: this family's files except verify.py, README.md,
   INTEGRATION.md, proof.json, recovery-targets.json and inputs-sha256.json;
   `editor-type-declarations-20261126/{producer,physical,verify}.py`; DCC32.EXE, every file of
   `decomp/recovered/tools/Delphi7/lib/`, nasm.exe (helper `.local/wave5/MIDX/tools/pins.py`).
3. Claim and install:

   ```
   python tools/recovery.py run --claim ID --batch decomp/experiments/literal-pool-zero-fill-2-20261201/recovery-targets.json -- python decomp/experiments/literal-pool-zero-fill-2-20261201/verify.py --install
   ```

   The witness prints `{"pool_tails": [0, 1, 2, 3], "code_fills": [1, 2, 3], "routines": 9}`.
4. Register the adapter at the very top of `storage_adapters()` (first block of
   `.local/wave8/FRAG/registration-all.py.txt`).
5. Fresh guarded inventory; `verify.py --inventory INV` must report `failing: 0`; +212 B with this proof as evidence.
6. Ledger and documentation as for literal-pool-zero-fill-20261130.

Evidence: `.local/wave8/FRAG/evidence/`.
