# Template round 82: hand-written game bodies from parallel agents (thirteenth wave and translator)

472 bodies (36,161 bytes) of small game routines (40-260 bytes), written by hand on
2026-11-26 by six agents working in parallel. This wave started every body
from `dlift.py` (a reader that renders native dcc32 code as pseudo-Pascal: register-propagated fields, call
arguments, x87 expression trees and conditions) and from dcc32 code generation rules derived by controlled
compiler experiments (operand order of x87 trees, Single/Extended constants, register ranking, frame layout).
Each body was checked by `tools/d7_lifter/probe.py` before packaging and is compiled fresh and proved by this
round's `build.py`, round 81's unchanged apart from names.

As in rounds 70-77, `targets.json` binds every declared `dep_<VA>` routine and global variable of the units.

    python decomp/experiments/game-template-bodies-82-20261123/verify.py

Source edits and runtime behavior are pending.

Eleven of these bodies were finished automatically from earlier agents' failed drafts by a search over meaning-preserving
source changes (register levers `X := X;`, declaration order, merged locals, swapped statements), with the compiler as
oracle; each proved draft was re-checked by the unmodified probe before packaging.
