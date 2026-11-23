# And-chains with loads, round 32

2 game routines (113 bytes, all indexed). The branch-aware lifter now accepts pure register loads
between the tests of an `and` chain (`(I >= 0) and (I <= List.Count)`), which the compiler emits
before the second compare. `build.py` is [round 31](../game-template-bodies-31-20261123/README.md)'s
(cell and float-constant bindings) unchanged apart from names. Every body is compiled fresh and
proved by the strict `prove_body` and exact replay.

    python decomp/experiments/game-template-bodies-32-20261123/verify.py

Source edits and runtime behavior are pending.
