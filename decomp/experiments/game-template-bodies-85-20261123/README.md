# Template round 85: large game bodies with try/except and nested frames

12 game routines (4,378 bytes) with explicit `try ... except` or nested `try ... finally` frames, written by hand on
2026-11-26 by agents of wave 14 (large routines that no earlier wave attempted). Every row is proved by the accepted
exception profile `d7-except-complete-multiframe-v1` ([d7_except_link](../../toolchain/c3/d7_except_link.py)) over the
whole extent, handlers included; the receipt is the row's link proof, which the production builder replays through
`d7_except_install`. `build.py` is round 84's, unchanged apart from names. Source edits and runtime behavior are pending.
