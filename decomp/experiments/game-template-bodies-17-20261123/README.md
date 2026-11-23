# Branches, arithmetic and stack parameters from the lifter, round 17

67 game and OSW routines (2,176 bytes, all indexed). The lifter of
[round 16](../game-template-bodies-16-20261123/README.md) now also handles:

- parameters used through `dl`/`cl` as `Byte`, and values kept in callee-saved registers
  after the prologue as local variables (`L0 := FX; if L0 <> nil then ...`);
- integer arithmetic on registers (`+ - * and or xor shl shr`, `inc`, `dec`, `neg`, `not`)
  and read-modify-write on fields (`F := F + 1`);
- routines with an `ebp` frame and stack parameters, in two conventions: register
  (Self, A, B, then the stack parameters pushed left to right) and `stdcall` plain routines
  (all parameters pushed right to left), with zero-argument global getters;
- functions returning the final `eax` value (`Result := ...`).

Variants that cannot be told apart from the code (whether the routine's own parameter is
passed on unchanged, whether a stored parameter is read back from its field, the calling
convention, procedure or function) are tried in turn; the first that proves is kept.
Every body is compiled fresh and proved by the strict `prove_body` and exact replay.

    python decomp/experiments/game-template-bodies-17-20261123/verify.py

Source edits and runtime behavior are pending.
