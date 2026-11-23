# Imported-data cells, round 30

41 game routines (1,834 bytes, all indexed). 36 of them read another unit's variable through an
imported-data cell (`{$G+}`, the Delphi 7 default): `mov r, [C]; mov r, [r]`, or `call r` for a
procedure variable (see [imported-data-cells-20261123](../imported-data-cells-20261123/README.md)).
Each such variable is declared in a companion unit `GC<key>`, and the body's unit is compiled
`{$G+}`, so the compiler emits the cell again. A class-typed view of the variable is an `absolute`
alias in the body's unit. The other 5 bodies read or write byte globals, which the lifter now
declares as `Byte`. The lifters are `tools/d7_lifter` with `cells.py`; their copies here are the
frozen generator inputs.

`build.py` adds one binding to those of [round 29](../game-template-bodies-29-20261123/README.md).
A compiled cell operand is bound to the native cell operand in the same field only when both
cells are relocated DATA dwords. Their relocated values must also be a variable pair bound from
`targets.json`, that is, a compiled `GC<key>.dep_V` and the native `V`. The report lists every
cell binding. Every body is compiled fresh and proved by the strict `prove_body` and exact replay.

    python decomp/experiments/game-template-bodies-30-20261123/verify.py

Source edits and runtime behavior are pending.
