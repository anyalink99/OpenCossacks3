# Unit finalizations from source, round 10

89 compiler-generated `Finalization` routines (4,150 bytes, all indexed) of game and OSW units.
Delphi 7 emits one per unit that has an initialization section. These have nothing to finalize,
or only clear the unit's `AnsiString` globals. The Pascal is a unit with empty
`initialization`/`finalization` sections, plus the string globals where the original clears
them. The globals are declared in ascending address order: Delphi finalizes them in reverse
declaration order.

The only address field outside the body besides the globals is the unit's private init counter
(`inc dword ptr [counter]`). `build.py` binds it under one narrow rule: only inside a
`*.Finalization` body, and only that instruction pair, and only when the native target lies in
a data section. The counter is a declared native boundary, like the `dep_<VA>` globals, and gets
no credit.

Units with other finalization code (freeing objects, finalizing arrays, explicit
`finalization` statements) are not covered yet.

    python decomp/experiments/game-template-bodies-10-20261123/verify.py

Source edits and runtime behavior are pending.
