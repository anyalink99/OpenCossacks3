# Template round 56: routine addresses

18 bodies (1,969 bytes; 15 entries of the fixed index), lifted by `tools/d7_lifter` on 2026-11-24 and
compiled fresh and proved by this round's `build.py`, round 55's unchanged apart from names.

Fourteen of them take the address of a routine (`@Proc`): an immediate that is a known routine entry
is written as `@dep_<VA>` for a stub bound to that entry through `targets.json`, like any called
routine. Where the address is stored into a field next to `Self`, the code is assigning a method
pointer field by field (`Obj.F30 := @Handler; Obj.F34 := Self`), and the field is typed Pointer.
Four bodies come from the `with` search over single member reads (`permute.py --mode with`,
`WITH_MIN=1`).

    python decomp/experiments/game-template-bodies-56-20261123/verify.py

Source edits and runtime behavior are pending.
