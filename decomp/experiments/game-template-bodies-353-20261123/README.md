# Template round 353: wave13 source absorption (OSWVectorFileObjects TFGVertexIndexList.TriangleCount, delphi70)

One whole routine proved by a wave 13 worker (2026-12-04) in its real unit, replacing a fragment row of an earlier
template round through source absorption v1 (tools/recovery_source_absorption.py, owner decision Q-EXECC-1 of
2026-12-04).

00506734 `TFGVertexIndexList.TriangleCount` (unit OSWVectorFileObjects, 87 B, out of the fixed index, profile
d7-guarded-dense-case-v1): GLScene's TFGVertexIndexList.TriangleCount with the fgmmQuads branch of the later GLScene
versions, in the OSW fork's unit OSWVectorFileObjects (RTTI unit name). It is the virtual slot $4C of the VMTs of
TFGVertexIndexList (0x4F6708, InstanceSize $24) and its descendants TFGVertexNormalTexIndexList (0x4F6818) and
TFGIndexTexCoordList (0x4F6938); TFaceGroup (0x4F65F4, InstanceSize $1C) has _AbstractError there. The body reads
FMode (+20h, a byte, five-entry jump table at 0x506747) and FVertexIndices (+1Ch) and its Count (+8h). The class
shapes are the real ones: TFaceGroup with GLScene's fields FOwner 08 (stored by the installed CreateOwned 0x5060A0),
FMaterialName 0C, FMaterialCache 10, FLightMapIndex 14 (set to -1 there), FRenderGroupID 18; TFGVertexIndexList adds
FVertexIndices 1C and FMode 20. Companion units: OSWVectorLists (TBaseList with class-metadata-witness-8's fields,
TIntegerList) and OSWPersistentClasses (the accepted XHeightField/OSWAtmosphere revision's unit, copied unchanged).

Absorbed: GB0050675B.TX.sub_0050675B (round 168, 0x50675B, 15 B), which is not a routine but the Triangles/
FlatTriangles branch of this case statement (the first jump-table target), written with gap-array view classes.
absorbs.json records the row exactly as installed; the install drops it from round 168's layer (the layer keeps its
slot and its other rows) after checking that its baseline hash is the SHA-256 of bytes 27h..35h of this body; the
ledger retires its entry into 00506734's (credit only for the 72 new bytes). The fill bytes around the routine
(0x506732, 2 B; 0x50678B, 1 B) are left to alignment batches.

`build.py` is round 246's; `verify.py` is round 246's with pack v3's absorption edits (tools/d7_lifter/pack_v3.py).
Every body is compiled fresh and proved by the strict checkers and exact replay. Source edits and runtime behavior are
pending.
