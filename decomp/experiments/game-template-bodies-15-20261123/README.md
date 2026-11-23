# Straight-line methods, round 15

37 more branch-free routines (1,479 bytes, all indexed) from the symbolic lifter of
[round 14](../game-template-bodies-14-20261123/README.md), extended with:

- addresses of fields (`lea`, `add reg, imm` on an object) passed as `var` parameters;
- string literals as arguments, and `AnsiString` field assignment and clearing
  (`@LStrAsg`, `@LStrClr`) with `const` string parameters;
- pushed extra arguments of register calls, and `stdcall` calls whose arguments are
  all pushed (declared as `stdcall` boundaries).

Every body is compiled fresh and proved by the strict `prove_body` and exact replay;
literals are bound only after both literal records are checked byte for byte.

    python decomp/experiments/game-template-bodies-15-20261123/verify.py

Source edits and runtime behavior are pending.
