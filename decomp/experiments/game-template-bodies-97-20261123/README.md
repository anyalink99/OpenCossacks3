# Template round 97: indexed game routines (wave 23) and giant bodies

31 game routines (18,161 bytes) written by hand on 2026-11-26 from the fixed index: the last 163 routines no wave had
attempted, and three giant routines (4.2-5.4 KB: 005D4604, 0073C330, 00808580). Rows whose pool size stopped before
their try/finally handler tail are extended to the real epilogue; the extent is fixed by the exact compiled body.

`build.py` is round 95's plus the TypeInfo-object rule of round 96
([d7_typeinfo_objects](../../toolchain/c3/d7_typeinfo_objects.py), bindings in `typeinfo_object_bindings`). Every body
is compiled fresh and proved by the strict checkers and exact replay. Source edits and runtime behavior are pending.
