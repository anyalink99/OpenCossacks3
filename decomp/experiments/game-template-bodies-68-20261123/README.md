# Template round 68: locals kept on the stack

4 bodies (398 bytes; 3 entries of the fixed index), lifted by `tools/d7_lifter` on 2026-11-24 and
compiled fresh and proved by this round's `build.py`, round 67's unchanged apart from names.

Each keeps a local in a stack slot (`push ecx` / `[esp + N]`) while a register would have been free
for it in the compiled unit. The local is declared as a one-element array (`S0: array[0..0] of T`,
used as `S0[0]`), which the compiler never assigns to a register, so its stack slot and the
registers of the other variables come out as in the native code.

    python decomp/experiments/game-template-bodies-68-20261123/verify.py

Source edits and runtime behavior are pending.
