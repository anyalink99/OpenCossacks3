# Source revision: TDSVarsList.sub_0052F200 in its real unit dsCompiler

No byte credit. The accepted row 0x52F200 (round 136, 101 B) moves into one revision layer whose unit is the real
dsCompiler with its first four classes (see [the unit README](../../recovered/pascal-game-template-bodies-dsCompiler-20261202/README.md)).
The builder is round 133's (the same as round 136's) with the names changed; verify.py is the RealUnits revision's with
COUNT/BYTES 1/101.

Purpose: the revision's compile emits the unit's anonymous dynamic-array TypeInfo `.5` (0x52F0F0, TDSVarsList's
array of 12-byte items) with the native name and unit, which compiled-typeinfo-tails-6-20261202 then owns through the
body's patch. Round 136's template declares only one class and compiles `.2` under `GB0052F200`.

Owner decision used: B2 of 2026-12-02 for the TDSList fields of TDSCompileProgInfo and TDSCompilerFuncCall.
