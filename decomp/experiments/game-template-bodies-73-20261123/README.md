# Template round 73: hand-written Pascal from parallel agents, fourth wave

96 bodies (55,715 bytes) of game routines (495-711 bytes), written by hand on 2026-11-25 by
six agents working in parallel (fourth wave) from the native disassembly, each body checked by `tools/d7_lifter/probe.py`
before packaging and compiled fresh and proved by this round's `build.py`, round 72's unchanged
apart from names (including its typed-constant rule for zero-fill operands).

As in round 70, `targets.json` binds every declared `dep_<VA>` routine and global variable of the
units (`targets_from_units.py`). Entries whose index row stopped at a try/finally `ret` are extended
over their handler tail, as in `gen_try` TRYTAIL; the extent is fixed by the exact compiled body.

    python decomp/experiments/game-template-bodies-73-20261123/verify.py

Source edits and runtime behavior are pending.
