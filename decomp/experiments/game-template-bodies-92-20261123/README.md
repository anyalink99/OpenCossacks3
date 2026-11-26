# Template round 92: nested procedures and their parents (wave 20)

55 game routines (13,612 bytes) written by hand on 2026-11-26 by agents of wave 20: nested routines (native `push ebp; mov ebp,esp`
reading the parent frame through `[ebp+8]`) and parents that call them (`push ebp; call X; pop ecx`), a class every
earlier wave skipped. A nested target is compiled inside a parent written with the native frame layout; its MAP name is
`<unit>.<name>` without a class, and nested callees are `dep_<VA>` routines declared inside the parent and bound by
`targets_from_units.py` (indented declarations). `build.py` is round 91's, unchanged apart from names. Every body is
compiled fresh and proved by the strict checkers and exact replay. Source edits and runtime behavior are pending.
