# Template round 72: hand-written Pascal from parallel agents, third wave

133 bodies (52,404 bytes) of mid-size game routines (256-494 bytes), written by hand on 2026-11-25 by
eight agents working in parallel (third wave) from the native disassembly, each body checked by `tools/d7_lifter/probe.py`
before packaging and compiled fresh and proved by this round's `build.py`, round 71's unchanged
apart from names (including its typed-constant rule for zero-fill operands).

As in round 70, `targets.json` binds every declared `dep_<VA>` routine and global variable of the
units (`targets_from_units.py`). Entries whose index row stopped at a try/finally `ret` are extended
over their handler tail, as in `gen_try` TRYTAIL; the extent is fixed by the exact compiled body.
One proved agent body that modelled a single native record as two overlapping globals is left out:
the source would misdescribe the data. Two bodies whose units use `Classes` are left for a later
round (the stock unit links both `System.AddModuleUnloadProc` overloads, and this build requires
unique MAP names).

    python decomp/experiments/game-template-bodies-72-20261123/verify.py

Source edits and runtime behavior are pending.
