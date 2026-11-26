# Template round 101: giant game routines (wave 25)

4 game routines (13,283 bytes) written by hand on 2026-11-26 with generators over the native instruction stream:
00742EC8 and 0059A32C (esp frames, vector math, OpenGL calls), 0081C6C0 (XShadowMap) and 007926D0 (XStretchBrush).

`build.py` is round 95's plus the TypeInfo-object rule of round 96 and the large-body bounds fallback of round 100
([d7_large_bounds](../../toolchain/c3/d7_large_bounds.py)). Every body is compiled fresh and proved by the strict
checkers and exact replay. Source edits and runtime behavior are pending.
