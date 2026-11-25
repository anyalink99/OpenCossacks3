# Template round 70: hand-written Pascal from parallel agents

93 bodies (25,884 bytes) of mid-size game routines (256-380 bytes), written by hand on 2026-11-25 by
five agents working in parallel from the native disassembly (a 40-function pilot and four 40-function
pools), each body checked by `tools/d7_lifter/probe.py` before packaging and compiled fresh and proved by
this round's `build.py`, round 69's apart from names and one change: like `probe.py`, the typed-constant
binding skips a compiled operand that lies in the zero-fill tail of a section (a variable, not a
constant) instead of failing; the operand is then bound by the other rules and the full body proof.

Units follow the lifter's conventions (view classes with `Pad` arrays at native offsets, `dep_<VA>`
callees, `TC<slot>` class references, `GC<key>` companion units for imported cells). Entries whose
index row stopped at a try/finally `ret` are extended over their handler tail
(`jmp @HandleFinally; jmp <finally>; pops; ret`), as in `gen_try` TRYTAIL; the extent is fixed by the
exact compiled body. Agent briefs and the shape lessons they recorded are kept outside the repository
(`.local/agents`); the units themselves are the source.

    python decomp/experiments/game-template-bodies-70-20261123/verify.py

`targets.json` binds every declared `dep_<VA>` routine and global variable of the units, as `probe.py`
binds every such MAP symbol (agents named their view classes freely, which `pack.py`'s class-name
pattern does not cover). Five agent bodies that read imported cells through companion units are left
for a later round: this build binds those cells differently from the probe.

Source edits and runtime behavior are pending.
