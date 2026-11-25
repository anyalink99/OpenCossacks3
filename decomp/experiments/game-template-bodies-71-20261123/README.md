# Template round 71: hand-written Pascal from parallel agents, second wave

125 bodies (41,246 bytes) of mid-size game routines (256-380 bytes), written by hand on 2026-11-25 by
agents working in parallel (120 from the six-agent second wave, and five first-wave bodies held back
from round 70) from the native disassembly, each body checked by `tools/d7_lifter/probe.py`
before packaging and compiled fresh and proved by this round's `build.py`, round 70's unchanged
apart from names (including its typed-constant rule for zero-fill operands).

As in round 70, `targets.json` binds every declared `dep_<VA>` routine and global variable of the
units (`targets_from_units.py`). Entries whose index row stopped at a try/finally `ret` are extended
over their handler tail, as in `gen_try` TRYTAIL; the extent is fixed by the exact compiled body.
The units' global variables include several declared on one line (`var dep_A: T; dep_B: U;`); all of
them are bound, which is what kept the five round-70 bodies back.

    python decomp/experiments/game-template-bodies-71-20261123/verify.py

Source edits and runtime behavior are pending.
