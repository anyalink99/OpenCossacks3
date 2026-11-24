# Template round 62: methods without padding parameters

9 bodies (3,161 bytes; 7 entries of the fixed index), lifted by `tools/d7_lifter` on 2026-11-24 and compiled fresh and proved by
this round's `build.py`, round 61's unchanged apart from names.

A method with an `ebp` frame and no stack parameters declares only the register parameters it
reads. Declaring an unused second parameter (`B: Integer`) occupies `ecx`: the compiler then clears
string locals with `push 0` instead of `xor ecx, ecx; push ecx` and assigns callee-saved registers
differently. Most of them clear string locals in the try/finally the compiler adds for them. One more is a
`for I := Obj.Count - 1 downto 0` loop written without a separate bound variable.

    python decomp/experiments/game-template-bodies-62-20261123/verify.py

Source edits and runtime behavior are pending.
