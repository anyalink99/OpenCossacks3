# Real unit dsCompiler for one template body (source revision, no byte credit)

`dsCompiler.pas` declares the first four classes of the native unit dsCompiler (IDR segment `_Unit376`; the unit name
is the DynUnitName of its anonymous TypeInfo `.5`) in their native order, each with parent TObject and its complete
field layout: TDSCompileLoopInfo (VMT 0x52F000, size 0x10, a string at 0x0C), TDSCompileProgInfo (0x52F074, size
0x10), TDSCompilerFuncCall (0x52F0D8, size 0x14) and TDSVarsList (0x52F160, size 0x10, a dynamic array of 12-byte
items at 4, the count at 8). It implements one accepted body: TDSVarsList.sub_0052F200 (0x52F200; appends an item and
grows the array by 128). The layouts follow the native constructors and creation sites (0x52F2B8, 0x52F388, 0x534AE6)
and the accepted views (rounds 19, 40, 64, 136). Field and method names are `F<offset>`/`sub_<VA>`; the item record has
an invented name (no TypeInfo; the name does not reach the image). The list fields hold TDSList objects (VMT 0x517160,
parent: the OSW fork's TPersistentObjectList, which no installed source declares): they are typed as the nearest
declarable ancestor TPersistent (owner decision B2, 2026-12-02). The field types at 4/8 of TDSCompileLoopInfo and the
integers of the other classes are 4-byte values that the native code only stores and compares.

Anonymous TypeInfo: Delphi 7 numbers a unit's anonymous types in declaration order and every class declaration takes
one number before its fields (`.local/wave10/ANONU/tools/oracle.py`), so the four classes are `.1`..`.4` and
TDSVarsList's array is `.5` (0x52F0F0), the native record; the round-136 template declares one class and compiles `.2`.

Eliminated dependency: the borrowed view `GB0052F200.TX` for this body. Remaining: the classes' other methods
(constructors, destructors in rounds 19, 40, 64) keep their views; TDSCompiler and the rest of the unit are not
declared here. Behavior and source-edit tests: pending.

## v2 (wave 14 CLS18, 2026-12-08)

This directory is revision v2 of `pascal-game-template-bodies-dsCompiler-20261202`: the same sources with descriptive role names for F4/F8/FC/F10 of TDSCompileLoopInfo, TDSCompileProgInfo, TDSCompilerFuncCall and TDSVarsList (and the item member C) (identifier not evidenced; role from code). The renames are listed for the naturalness audit.
