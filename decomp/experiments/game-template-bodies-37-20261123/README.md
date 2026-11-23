# IDR-named routines outside the fixed index, round 37

159 game routines (6,697 bytes, all outside the fixed index) from the working index's deferred
candidates (`native_index_v2.json`, `ownership_status: deferred`) that IDR names as routines of
game units, with one candidate range ending in `ret`/`jmp` and nobody's claim or accepted body on
them. The index left them deferred because a decoder CFG closure alone does not establish
ownership; here the name gives the entry and the exactly reproduced compiled body fixes the extent.
The lifters are `tools/d7_lifter` (as in [round 36](../game-template-bodies-36-20261123/README.md));
`build.py` is round 36's unchanged apart from names. The shared claim covers each routine as an
explicit range with an ownership note. Every body is compiled fresh and proved by the strict
checkers and exact replay.

    python decomp/experiments/game-template-bodies-37-20261123/verify.py

Source edits and runtime behavior are pending.
