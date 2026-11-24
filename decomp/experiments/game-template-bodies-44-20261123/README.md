# Template round 44: locals the original did not have

72 bodies (5,086 bytes; 58 entries of the fixed index, 14 outside it), found by
`tools/d7_lifter/permute.py --mode inline` on 2026-11-24 and compiled fresh and proved by this round's
`build.py`, round 43's unchanged apart from names.

The lifter gives a value a local when it is kept in a callee-saved register. Where the native code
saves one register fewer than the compiled lift, the original source read the expression again
instead: a local assigned once from a pure expression (fields, globals, parameters, arithmetic, no
calls) is replaced by that expression at every use. One routine also needed its remaining locals
declared in another order (`--mode order`).

Out-of-index routines are working-index deferred and VMT-slot candidates; the exactly reproduced
compiled body fixes the extent.

    python decomp/experiments/game-template-bodies-44-20261123/verify.py

Source edits and runtime behavior are pending.
