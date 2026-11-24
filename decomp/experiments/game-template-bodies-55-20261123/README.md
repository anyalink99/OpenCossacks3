# Template round 55: view casts and object arguments

7 entries of the fixed index (455 bytes), lifted by `tools/d7_lifter` on 2026-11-24 and compiled fresh
and proved by this round's `build.py`, round 54's unchanged apart from names (two of them read typed
constants bound by round 54's `tconst_bindings`).

The lifter now casts an object stored into a field or local of another view type, types arguments on
object paths as objects, and gives the results of one static routine one view whatever the receiver.
Some bodies come from the lifter variant matrix.

    python decomp/experiments/game-template-bodies-55-20261123/verify.py

Source edits and runtime behavior are pending.
