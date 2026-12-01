# Integrating linker-alignment-fill-emitted-20261201

Proposal by FRAG (wave 8), 2026-12-01. Base origin/main 88a49837a; proved on the scratch ROOT `C:/Temp/claude/fs`
after linker-alignment-fill-21-20261201 and compiled-literal-pools-20261201. Nothing in the repository or Git state
was changed. All files are LF.

Install order: 1. linker-alignment-fill-21-20261201, 2. compiled-literal-pools-20261201, **3. this family**,
4. literal-pool-zero-fill-2-20261201. The selection is disjoint from batch 21 by construction (chunk rows without
a `source_strings` route only) and depends only on installed bodies, so it is stable under families 1-2.

## Steps

1. Copy the directory from the proposal.
2. If the base moved: fresh guarded inventory, refresh `excluded-reservations.json`, run
   `python decomp/experiments/linker-alignment-fill-emitted-20261201/discover.py INV` and review; regenerate
   inputs-sha256.json (same set as literal-pool-zero-fill-20261130: this family's files except verify.py,
   README.md, INTEGRATION.md, proof.json, recovery-targets.json, inputs-sha256.json;
   `editor-type-declarations-20261126/{producer,physical,verify}.py`; DCC32.EXE, `tools/Delphi7/lib/*`, nasm.exe).
   Expected `{"gaps": 147, "bytes": 281, "native_mismatch": 0}`.
3. Claim and install:

   ```
   python tools/recovery.py run --claim ID --batch decomp/experiments/linker-alignment-fill-emitted-20261201/recovery-targets.json -- python decomp/experiments/linker-alignment-fill-emitted-20261201/verify.py --install
   ```

   Expected `{"fields": 147, "groups": {"code_fill": 281}, "chunks": 5}` and the witness
   `{"code_fills": [1, 2, 3], "routines": 10}`.
4. Register the adapter at the top of `storage_adapters()` (second block of `.local/wave8/FRAG/registration-all.py.txt`).
5. Fresh guarded inventory; `verify.py --inventory INV` must report `failing: 0`; +281 B with this proof as evidence.
6. Ledger and documentation as for the other emitter families.

Evidence: `.local/wave8/FRAG/evidence/`.
