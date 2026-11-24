# Template round 69: byte parameters kept in ebx

12 bodies (652 bytes; 10 entries of the fixed index), lifted by `tools/d7_lifter` on 2026-11-24 and
compiled fresh and proved by this round's `build.py`, round 68's unchanged apart from names.

Each copies a register parameter into `ebx` at entry. `ebx` is the only callee-saved register with
a byte part, and the compiler gives it to byte-sized variables first: declared `Integer`, the
parameter goes to `esi`, `edi` or `ebp` instead and the registers no longer match. Declared
`Byte` (lifter variant `BYTEP`), it takes `ebx` as in the native code.

    python decomp/experiments/game-template-bodies-69-20261123/verify.py

Source edits and runtime behavior are pending.
