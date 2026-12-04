# Source revision: TXDecal.BuildList in its real unit XDecal

No byte credit. The accepted row 0x80A66C (round 260, 2,552 B, `GB0080A66Cs.TX0080A66C.sub_0080A66C`, the decal's
mesh builder on the borrowed views TX0080A66C/THF/TPo/TGs/TRCI) moves into one revision layer whose unit is the real
XDecal with TXDecal (complete layout), TXDecalItem, TXDecalCollection and TXDecalManager (see
[the unit README](../../recovered/pascal-game-template-bodies-XDecal-20261204/README.md)). The builder is the
OSWImposter revision's (round 315's with typed-const-cell-v1, Q-ANONJ-1) with the names changed and TYPED_CONSTANTS
listing GLScene's YVector of the companion OSWGeometry (12 bytes; read through its imported-data cell, native 0x8FC6BC
-> 0x8F4A74, bound like a round-30 GC variable with its compiled bytes 00000000 0000803F 00000000 compared to the
native ones). verify.py is the OSWImposter revision's verifier with COUNT/BYTES 1/2552.

Purpose: the revision's compile emits the unit's anonymous dynamic-array TypeInfo `.6`..`.11` (0x80A5B0..0x80A66C:
BuildList's positions, normals and texture points, `array of array of TAffineVector` twice and `array of array of
TTexPoint`) with the native names, element types and unit; the routine's SetLength calls and local finalization
reference `.7`, `.9` and `.11`. A compiled-typeinfo-tails batch then owns the six records.

Bindings (targets.json): TexRollAngle's getter 0x80A2D4 (XDecal), OSWGeometry's Floor 0x4A6AA0, AffineVectorMake
0x4A2144 and NormalizeVector 0x4A328C, OSWState's InvertGLFrontFace 0x88F970 and ResetGLFrontFace 0x88F99C and the
13 opengl32 import thunks 0x4AFC6C..0x4AFE9C as dep_<VA> placeholders, YVector 0x8F4A74 (typed-const-cell-v1); the
System helpers by name; the 0.5/1/90 literals by round 31's float rule. Dry build: `0x80a66c 2552 ordinary
full_pascal_exact` (native boundaries 20, runtime 4, TypeInfo objects 3, literal objects 1, floats 4, cell 1).

Owner decisions used: V1 (dep_<VA> placeholders), V5 (the layout-only eight bytes at TXDecal+0x150), B2 (classes of
other units typed with their nearest declarable ancestor: TOSWSamplingScale, TOSWMaterialLibrary, TOSWShader), B3
(GLScene names and declaration units in the OSW fork: BuildList, Position, OnGetHeight, TRenderContextInfo in
OSWTexture, the clipping records and YVector in OSWGeometry, TOSWStateCache's GLScene fields), Q-META6-1 A
(TXDecalItem, TXDecalCollection, TXDecalManager as type stubs), Q-META12-1 (OSWState from its segment's TypeInfo),
Q-ANONJ-1 (typed-const-cell-v1, approved by the coordinator 2026-12-04). Behavior and source-edit tests: pending.
