# Source revision: xglPopState, xglMapTexCoordMask and the finalization in their real unit OSWXOpenGL

No byte credit. The accepted rows 0x4BE960 (round 139, 136 B, `GB004BE960.sub_004BE960`), 0x4BEEA8 (opengl-loader-57,
164 B, `C3XOpenGL.xglMapTexCoordMask`) and 0x4BEFD4 (round 94, 101 B, `GB004BEFD4.Finalization`) move into one revision
layer whose unit is the real OSWXOpenGL, the OSW fork of GLScene's XOpenGL, with the fork's mode names typed constant
(see [the unit README](../../recovered/pascal-game-template-bodies-OSWXOpenGL-20261204/README.md)). The builder is
round 315's (as in the OSWOctree revision) with the names changed; verify.py is that revision's verifier with
COUNT/BYTES 3/401.

Purpose: the revision's compile emits the unit's anonymous dynamic-array TypeInfo `.3` (0x4BDE3C, vStateStack), `.4`
(0x4BDE60, vComplexMapping) and `.5` (0x4BEE84, xglMapTexCoordMask's local units) with the native names and unit; a
compiled-typeinfo-tails batch then owns them through the bodies' patches. The names constant takes its place in the
unit (DATA 0x8F4CE8, bound by its MAP symbol, owner decision 2026-12-01); without it the compile numbers the arrays
`.2`..`.4` (the 2011 RW/XIII unit). The finalization is now the compiler's own for the real declarations.

Bindings and boundaries: targets.json (the three variables by MAP symbol; five mapping routines as `dep_<VA>`).
Owner decisions used: V1 (C3GLTypes copied unchanged), 2026-12-01 (variables by MAP symbol), Q-DATA8-1
(catalog generator v3 for the audited row 0x4BEEA8: native-index-integration-20261203/generate.py after the record
v2 build; v2 refuses the label swap). Behavior and source-edit tests: pending.
