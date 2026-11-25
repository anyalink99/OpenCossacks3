# Template round 74: hand-written try/except bodies from parallel agents

3 bodies (952 bytes) of game routines with a complete try/except frame, written by hand on 2026-11-25
by the parallel agents of rounds 70-73 and proved by `tools/d7_lifter/probe.py` under the
`d7-except-complete-multiframe-v1` profile. Rows with a proof profile need a round of their own;
this round's `build.py` is round 73's unchanged apart from names, and `targets.json` binds every
declared `dep_<VA>` routine and global variable of the units (`targets_from_units.py`).

    python decomp/experiments/game-template-bodies-74-20261123/verify.py

Source edits and runtime behavior are pending.
