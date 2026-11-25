# Template round 76: hand-written Pascal from parallel agents, sixth wave

56 bodies (33,782 bytes) of game routines (291-1929 bytes), written by hand on 2026-11-25 by four agents
working in parallel from the native disassembly: 19 earlier give-ups whose only blocker was a `movsd` record
copy inside a constructor or try frame (proved since `d7_frames_bounds_v2`), five of the largest remaining
routines, and 32 routines earlier waves never opened. Each body was checked by `tools/d7_lifter/probe.py`
before packaging and is compiled fresh and proved by this round's `build.py`, round 75's unchanged apart from
names (bounds by `d7_frames_bounds_v2`).

As in rounds 70-75, `targets.json` binds every declared `dep_<VA>` routine and global variable of the
units (`targets_from_units.py`).

    python decomp/experiments/game-template-bodies-76-20261123/verify.py

Source edits and runtime behavior are pending.
