# Template round 50: the esp local at offset 0

6 bodies (1,909 bytes), lifted by `tools/d7_lifter` on 2026-11-24 and compiled fresh and proved by
this round's `build.py`, round 49's unchanged apart from names.

In frameless routines with esp locals the slot at offset 0 is addressed without a displacement:
`fstp dword ptr [esp]` stores a Single into it and `mov r, esp` takes its address. Both are now the
esp local at offset 0 (while no argument push is pending).

    python decomp/experiments/game-template-bodies-50-20261123/verify.py

Source edits and runtime behavior are pending.
