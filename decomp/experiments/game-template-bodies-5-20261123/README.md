# Game routines from shape templates, round 5: guards over string fields

24 game routines (960 bytes, all indexed): the 17 "two-field guards" that
[round 1](../game-template-bodies-20261123/README.md) could not reproduce (`XGui`) and seven
`XQueryMachine` guards that failed in [round 4](../game-template-bodies-4-20261123/README.md).

The original tests a field in memory (`cmp dword ptr [ebx+N], 0`), reads it again for the
call and keeps Self in `ebx`. Every pointer or class field form makes Delphi 7 load the
field once and reuse the register. The fields are `AnsiString`: the compiler does not
cache managed fields in registers, so `FS <> ''` compiles to the in-memory compare and
the argument is re-read.

| Routines | Source form |
|---|---|
| 17 `XGui` methods | `if (FS <> '') and (FO <> nil) then begin FO.M(FS); N; end` with `FO` a borrowed object view |
| 7 `XQueryMachine` methods | `if FS <> '' then M(FS, K)` with the constant kind `K` |

The method and field names are placeholders (`dep_<VA>`, `FS`, `FO`); the types reproduce
the code exactly. Calls into unrecovered code are declared boundaries in `targets.json`;
they get no credit and are not installed. Class views are borrowed: never allocate or
free through them. `generator.py` keeps the variants tried for these and the earlier
singleton shapes.

    python decomp/experiments/game-template-bodies-5-20261123/verify.py

Source edits and runtime behavior are pending.
