# Integrating linker-alignment-fill-25-20261202

Proposal by LITS (wave 11), 2026-12-02. Proved on the scratch ROOT `C:/Temp/lits/s`: local main 91d7939b2 with the
LITS families compiled-literal-pools-3, initialized-globals-7, compiled-body-trailers-3, compiled-body-heads-2,
compiled-literal-operands-2, literal-pool-zero-fill-3 and compiled-system-literal-pools installed and registered,
guarded inventory of that tree (inv4). Nothing in the repository or Git state was changed, nothing claimed. LF.

Scripts = batch 24's (generate.py, physical.py, replay.py, verify.py) with the substitutions `alignment_fill24_proof`
-> `alignment_fill25_proof`, `twenty-fourth` -> `twenty-fifth`, module name. **The batch number must be the next free
one at integration**: if INTEG4 already used 25, rename (same substitutions) before installing.

Depends on compiled-literal-operands-2-20261202 (the gap's following item 0x535690 is that family's literal; without
it generate.py does not select the gap).

## Steps

1. Copy the directory from `.local/wave11/LITS/proposal/decomp/experiments/linker-alignment-fill-25-20261202/`.
2. After compiled-literal-operands-2 is installed and registered: fresh guarded inventory INV, then
   `python decomp/experiments/linker-alignment-fill-25-20261202/generate.py INV` (final proof tree 9c7b5c499 + LITS:
   `{"chunks": 2, "fills": 2, "bytes": 5, "skipped": 524}`, additions.json SHA-256
   c13e3dad3b84475038201ad25f18bc3b550300a6038682dded806335b4002eab; first proof on 91d7939b2: 1 fill / 3 B).
3. Claim and install (as batch 24, INTEG4's inst_f.sh):

   ```
   python tools/recovery.py run --claim ID --batch decomp/experiments/linker-alignment-fill-25-20261202/recovery-targets.json -- python decomp/experiments/linker-alignment-fill-25-20261202/replay.py --install
   python decomp/experiments/linker-alignment-fill-25-20261202/replay.py
   python tools/project_manifest.py check
   ```

4. Register the adapter at the top of `storage_adapters()` (text `.local/wave11/LITS/registration-align25.py.txt`,
   batch 24's block with 25).
5. Fresh guarded inventory: +5 B; `python decomp/experiments/linker-alignment-fill-25-20261202/verify.py INV2`
   must pass (scratch: `.local/wave11/LITS/evidence/chain.log`, `evidence/linker-alignment-fill-25-20261202/`).
6. Ledger and documentation as batch 24.

## Final re-proof (14:51, local main 9c7b5c499)

Fresh scratch on 9c7b5c499 with the uncommitted LITS families re-derived and installed (`.local/wave11/LITS/tools/chain6.sh`,
`chain7.sh`), guarded inventory finv1 5,594,891: generate selected 2 fills / 5 B (0x53568D+3 zero, 0x85BBAA+2 code),
replay --install, view and manifest check passed; installed view `verify.py finv2`: `.local/wave11/LITS/evidence/final/chain.log`.
