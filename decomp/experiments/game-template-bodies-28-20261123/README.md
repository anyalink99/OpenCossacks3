# Results set in both branches, round 28

6 game and OSW routines (287 bytes, all indexed). A function whose last statement is an
`if ... else` that leaves a value in `eax` on both paths (`call F; jmp L; xor eax, eax; L:`)
returns it from each branch: `if X <> nil then Result := F(X) else Result := 0`. Mostly
`stdcall` helpers with stack parameters. The generators are those of
[round 27](../game-template-bodies-27-20261123/README.md), with this case added to `gen_br.py`.

Every body is compiled fresh and proved by the strict `prove_body` and exact replay.

    python decomp/experiments/game-template-bodies-28-20261123/verify.py

Source edits and runtime behavior are pending.
