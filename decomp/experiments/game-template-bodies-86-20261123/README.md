# Template round 86: hand-written game bodies from parallel agents (fifteenth wave retries and translator)

59 bodies (10,165 bytes) of game routines that earlier waves gave up on, retried with new dcc32 rules,, written by hand on
2026-11-26 by six agents working in parallel. This wave started every body
from `dlift.py` (a reader that renders native dcc32 code as pseudo-Pascal: register-propagated fields, call
arguments, x87 expression trees and conditions) and from dcc32 code generation rules derived by controlled
compiler experiments (operand order of x87 trees, Single/Extended constants, register ranking, frame layout).
Each body was checked by `tools/d7_lifter/probe.py` before packaging and is compiled fresh and proved by this
round's `build.py`, round 85's unchanged apart from names.

As in rounds 70-77, `targets.json` binds every declared `dep_<VA>` routine and global variable of the units.

    python decomp/experiments/game-template-bodies-86-20261123/verify.py

Source edits and runtime behavior are pending.



New rule behind many of these: a function whose string/record result goes through a hidden pointer, written
`X := F(..)`, makes dcc32 move register parameters into callee-saved registers; the same call written as a procedure
with a `var` parameter does not (controlled compiler experiments, 2026-11-26). Nine bodies were finished automatically by
the search translator from earlier failed drafts. `build.py` is round 85's, unchanged apart from names.
