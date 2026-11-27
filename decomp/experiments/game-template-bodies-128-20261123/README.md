# Template round 128: game routines with Variant temporaries

4 game routines (1,526 bytes) written by hand in earlier agent waves and re-proved on 2026-11-27. They pass Variant
temporaries (VarFromInt/VarFromBool/VarFromLStr, VarClr, VarToInteger/VarToLStr, FinalizeArray of Variant temps); the
units declare Variant parameters and locals of the stock Variants support, whose helpers bind by name to the native
helpers.

`build.py` is round 95's plus the TypeInfo-object rule of round 96 and a duplicate-MAP rule: using Variant links the
Variants unit, which links both SysUtils.IntToStr overloads, so that MAP name has two addresses; an ambiguous name is
removed from the name table (nothing can bind to it) and every other name keeps its single address. Every body is
compiled fresh and proved by the strict checkers and exact replay. Source edits and runtime behavior are pending.
