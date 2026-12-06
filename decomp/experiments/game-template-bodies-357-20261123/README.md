# Template round 357: wave13 MD2 export TOSWOSMVectorFile.SaveToStream (delphi70)

Routine written by hand in wave 13 (FUNCA draft, RACOMP register-allocation analysis, 2026-12-06): natural Pascal for
the OSW (GLScene-derived) vector file exporter; the mesh, face-group and vector-list classes are borrowed views at their
native offsets, the called OSW routines are explicit native boundaries.

00553F4C `TOSWOSMVectorFile.SaveToStream` (unit GB00553F4C_B1, 1,079 B, IDR `OSWFileOSM.sub_00553F4C`, VMT slot 10 of
TOSWOSMVectorFile): finds the owner mesh's first morphable mesh object (class TC004F6368) with at least one morph target
and its first index/texcoord face group (class TC004F68EC); if both exist it writes an MD2 file ('IDP2', version 8):
the header (offsets from the counts), one skin name of 64 ':' characters, the texture coordinates (t negated), the
triangles with reversed vertex order, one 'FRAME 000' record per frame (FramesPerTarget frames per morph target, each
vertex with its index) and, when the mesh has one colour per vertex, the vertex colours as affine vectors.

Native boundaries: the static calls bind by name to the native routines (`binds`): TVectorFile.Owner 005091FC,
TMeshObjectList.GetMeshObject 004FB2F0, TMeshMorphTargetList.GetMeshMorphTarget 004FB73C, TFaceGroups.GetFaceGroup
00509074, TAffineVectorList.Get 004A9D98, TIntegerList.Get 004AA618, TVectorList.Get 004AA220; the two SetVector
overloads are dep_004A21A0/dep_004A21B4; the frame name literal is the typed constant dep_008F6214 (DATA 0x8F6214);
`is` tests use the TC<VMT> stand-ins bound to the native VMTs; the virtual slots on the views are dep_<VA> slot stubs as
in the other accepted OSW mesh rounds (e.g. 236, 220).

Register allocation note (RACOMP findings, ADDENDUM): the native pairs the skins-loop row pointer with EAX and the
element pointer with EDX. DCC32 7.0/7.1 produce that colouring when the element pointer's weight is not among the three
heaviest candidates. The source writes the body after the face-group search as `if fg <> nil then begin ... end`
(compiles to the same jumps as `if fg = nil then Exit`, but halves the reference weights of the block) and reuses `i`
for the texture-coordinate loop; together these give 338/338 equal instructions under both compilers. No dummy
variable, dead store or empty statement is used.

`build.py` is round 246's. The body is compiled fresh and proved by the strict checkers and exact replay (ordinary
walk, no rules profile). Source edits and runtime behavior are pending.
