# Template round 75: hand-written Pascal from parallel agents, fifth wave

60 bodies (53,165 bytes) of large game routines (712-1629 bytes, plus three earlier ones of 379-439 bytes),
written by hand on 2026-11-25 by six agents working in parallel from the native disassembly, each body
checked by `tools/d7_lifter/probe.py` before packaging and compiled fresh and proved by this round's
`build.py`.

`build.py` is round 74's apart from names and one change: it bounds bodies with
[d7_frames_bounds_v2](../../toolchain/c3/d7_frames_bounds_v2.py) (profile `d7-frames-bounds-v2`), which
differs from version 1 only in not taking the implicit `es:` destination of an unprefixed `movsd` /
`rep movsd` record copy for a segment reference. Version 1 refused such copies inside constructor and try
frames; three earlier agent bodies (006C949C, 008021F8, 0088ED9C) prove with it and are included here.
Version 1 stays unchanged for the proofs that pin it.

As in rounds 70-74, `targets.json` binds every declared `dep_<VA>` routine and global variable of the
units (`targets_from_units.py`). In 0085A2A0 an eleven-string table read with constant indices is declared
as eleven separate, non-overlapping globals (the array form leaves the element addresses unbound).

    python decomp/experiments/game-template-bodies-75-20261123/verify.py

Source edits and runtime behavior are pending.
