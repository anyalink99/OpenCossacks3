# Template round 91: game routines from parallel agents (wave 17)

103 game routines (32,008 bytes) written by hand on 2026-11-26 by agents of waves 17 (retries of earlier give-ups with the new dcc32
rules), 18 (larger out-of-index routines from the working index) and 19 (small fresh routines of the fixed index that no
earlier wave attempted). Out-of-index rows are claimed as explicit ranges with an ownership note; their extent is fixed by
the exact compiled body. `build.py` is round 90's, unchanged apart from names. Every body is compiled fresh and proved by
the strict checkers and exact replay. Source edits and runtime behavior are pending.

Five bodies are nested routines (`push ebp; call; pop ecx` callers and callees reading the parent frame). Each is written
inside its parent procedure; a nested callee is a `dep_<VA>` routine declared inside the parent, whose MAP name is
`<unit>.dep_<VA>` without a class, so `targets_from_units.py` now also binds indented `dep_` declarations.
