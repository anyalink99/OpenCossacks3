# Template round 83: hand-written game bodies from parallel agents (fourteenth wave, large bodies)

11 bodies (4,514 bytes) of large game routines (260-1500 bytes), written by hand on
2026-11-26 by six agents working in parallel. This wave started every body
from `dlift.py` (a reader that renders native dcc32 code as pseudo-Pascal: register-propagated fields, call
arguments, x87 expression trees and conditions) and from dcc32 code generation rules derived by controlled
compiler experiments (operand order of x87 trees, Single/Extended constants, register ranking, frame layout).
Each body was checked by `tools/d7_lifter/probe.py` before packaging and is compiled fresh and proved by this
round's `build.py`, round 82's unchanged apart from names.

As in rounds 70-77, `targets.json` binds every declared `dep_<VA>` routine and global variable of the units.

    python decomp/experiments/game-template-bodies-83-20261123/verify.py

Source edits and runtime behavior are pending.


`build.py` adds one rule to round 82's: a multi-chunk row may run past its last index chunk over a finally tail, checked by
`handler_gaps` (every gap is `jmp @HandleFinally; jmp`) and then `handler_tail` (the tail after the last chunk).
