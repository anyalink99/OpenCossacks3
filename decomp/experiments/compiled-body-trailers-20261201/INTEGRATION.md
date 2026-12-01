# Integrating compiled-body-trailers-20261201

Proposal by FRAG (wave 8), 2026-12-01. Base origin/main 88a49837a; proved on the scratch ROOT `C:/Temp/claude/fs`
after the four other FRAG families. Nothing in the repository or Git state was changed. All files are LF.

Install order: 1. linker-alignment-fill-21-20261201, 2. compiled-literal-pools-20261201,
3. linker-alignment-fill-emitted-20261201, 4. literal-pool-zero-fill-2-20261201, **5. this family** (its pieces
are the runs still unowned after 1-4; it pins and imports compiled-typeinfo-tails-20261130's plan.py/describe.py
and reuses the editor-type-declarations-20261126 emitter, as compiled-literal-operands-20261130).

Owner choice: 633 B of the 1,053 B are the dead end-RET/epilogue tails after BASM bodies (rule candidate
`d7-basm-dead-end-ret`, wave 6 SMALL P6). Installing this family owns them as compiled data; the alternative is
the prover route (re-extend the accepted rows), which needs an accepted-row extension mode in pack.py.

## Steps

1. Copy the directory from the proposal.
2. Fresh guarded inventory of the base that carries families 1-4 (registered), refresh
   `excluded-reservations.json`, then
   `python decomp/experiments/compiled-body-trailers-20261201/discover.py INV --check --workers 2`
   (about 115 layers compiled; without `--check` if the base moved, then regenerate inputs-sha256.json over the
   set of compiled-literal-operands-20261130 step 3). Expected
   `{"layers_compiled": 115, "pieces": 301, "bytes": 1053, "layers": 82, "mismatch_pieces": 73, "mismatch_bytes": 5484}`.
3. Claim and install:

   ```
   python tools/recovery.py run --claim ID --batch decomp/experiments/compiled-body-trailers-20261201/recovery-targets.json -- python decomp/experiments/compiled-body-trailers-20261201/verify.py --install --workers 2
   ```

   Expected `{"fields": 301, "groups": {"trailer": 1053}, "chunks": 31}` and
   `{"bytes": 1053, "witness": {"layers": 82, "literals": 301}}`.
4. Register the adapter at the very top of `storage_adapters()` (first block of
   `.local/wave8/FRAG/registration-all.py.txt`).
5. Fresh guarded inventory: +1,053 B with this proof as evidence. Ledger and documentation as for
   compiled-literal-operands-20261130.

Evidence: `.local/wave8/FRAG/evidence/`.

## Integration on 7b61dc692 (INTEG, wave 8)

Regenerated on the fresh guarded inventory of 7b61dc692 (818d9362c + FRAG families 1-4):
`{"layers_compiled": 113, "pieces": 299, "bytes": 1058, "layers": 80, "mismatch_pieces": 73, "mismatch_bytes": 5484}`.
Against the proposal: three fill pieces (4 B, after 0x4CC288, 0x53F6D4, 0x593E5C) are now owned by
linker-alignment-fill-21-20261201 (its regenerated batch took the code fills next to the bodies of rounds 327-329),
and one new 9 B trailer after round 327's RayCastIntersect (0x811183, zero fill and constant) is added. The 182 dead
end-RET/epilogue tails (633 B, including the 112 IdWinSock2 stub RETs) are unchanged; lead decision 2026-12-01: this
family keeps them (RULES4 round 1, the source-extension alternative, is not installed).
