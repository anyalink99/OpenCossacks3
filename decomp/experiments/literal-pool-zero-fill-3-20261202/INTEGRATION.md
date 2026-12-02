# Integrating literal-pool-zero-fill-3-20261202

Proposal by LITS (wave 11), 2026-12-02. Proved on the scratch ROOT `C:/Temp/lits/s`: local main 91d7939b2 with,
installed before it in this order, compiled-literal-pools-3, initialized-globals-7, compiled-body-trailers-3,
compiled-body-heads-2 and compiled-literal-operands-2 (all LITS, all registered), guarded inventory of that tree
(inv2). Nothing in the repository or Git state was changed, nothing claimed. LF.

Scripts = batch 2's with the substitutions `literal_pool_fill_2_31/` -> `literal_pool_fill_3_31/`,
`'literal_pool31_'` -> `'literal_pool3_31_'`, module name; rule.py and witness.py byte-identical.
Independent of the other LITS families: the item before the gap (0x535734, 62 B,
`DS_SyntaxCompilationError_0053573C`) is owned by the committed ds-diagnostic-storage-20261126, the routine after
it (ParseStatement, round 339) is installed on the base. On the proof tree it rewrote
`compiled_literal_operands_2_30/chunk_0053100d.asm` -> `literal_pool_fill_3_31/chunk_0053100d.asm` (peeling: on
another tree the current row of that chunk).

## Steps

1. Copy the directory from `.local/wave11/LITS/proposal/decomp/experiments/literal-pool-zero-fill-3-20261202/`.
2. Fresh guarded inventory INV of the tree with the earlier families registered; refresh excluded-reservations.json;
   `python decomp/experiments/literal-pool-zero-fill-3-20261202/discover.py INV --check` (without `--check` if the
   base moved). Proof tree: `{"gaps": 1, "bytes": 2, "native_mismatch": 0, "readers": 1}`.
   Regenerate inputs-sha256.json: batch 2's pin paths renamed
   (`.local/wave11/LITS/tools/pins_rename.py ROOT literal-pool-zero-fill-2-20261201 literal-pool-zero-fill-3-20261202`).
3. Claim and install:

   ```
   python tools/recovery.py claim --actor NAME --task "Literal-pool tail fill, batch 3 (literal-pool-zero-fill-3-20261202)"
   python tools/recovery.py run --claim ID --batch decomp/experiments/literal-pool-zero-fill-3-20261202/recovery-targets.json -- python decomp/experiments/literal-pool-zero-fill-3-20261202/verify.py --install
   ```

   Scratch: `{"fields": 1, "groups": {"pool_tail_zero": 2}, "chunks": 1}` and the witness
   `{"pool_tails": [0, 1, 2, 3], "code_fills": [1, 2, 3], "routines": 9}`; manifest check passed.
4. Register the adapter at the top of `storage_adapters()` (text `.local/wave11/LITS/registration-zerofill3.py.txt`,
   same block as batch 2 with `literal_pool_fill_3_31/chunk_`).
5. Fresh guarded inventory: +2 B; `verify.py --inventory INV` must report `failing: 0` (scratch: see
   `.local/wave11/LITS/evidence/chain.log`, `evidence/literal-pool-zero-fill-3-20261202/verify-inv3.log`).
6. Ledger and documentation as batch 2.

## Final re-proof (14:40-14:47, local main 9c7b5c499)

Fresh scratch on 9c7b5c499 (after round 348, compiled TypeInfo 9/10 and the XDScriptSteamAPP/XPath revisions), with
initialized-globals-7/-8, compiled-body-trailers-3, compiled-body-heads-2 and compiled-literal-operands-2 installed
before it (`.local/wave11/LITS/tools/chain6.sh`, `chain7.sh`; discover on finv0 5,594,577): the same selection as
above was re-derived, pins regenerated, `--check` passed, install and manifest check passed. Guarded inventory after
all eight families: 5,594,577 -> 5,594,891 (+314 = 40 + 125 + 44 + 4 + 4 + 2 + 13 + 82); installed views in
`.local/wave11/LITS/evidence/final/chain.log`.
