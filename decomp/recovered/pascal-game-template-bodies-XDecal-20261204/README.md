# Real unit XDecal for one template body (source revision, no byte credit)

`XDecal.pas` declares the unit's four classes in their native order, TXDecal (VMT 0x809788, parent OSWScene's
TOSWCustomSceneObject, size 0x158) with its complete field layout and TXDecalItem (0x809BC0), TXDecalCollection
(0x809CB0) and TXDecalManager (0x809DF0) as type stubs, and implements one accepted body: the decal's mesh builder
0x80A66C (round 260) as TXDecal.BuildList, the override of GLScene's BuildList at virtual slot 36. The layout
evidence (the class TypeInfo's published properties, the constructor, Destroy, Assign, the roll-angle setter and the
body itself) is listed in the unit header. Names: published property names for fields that have one; the others
(FTexOffset, FScale, FTexScale, FCenter, FTexRollSin/Cos, FSelectionColor, FSamplingScaleX/Y, FManager,
FTriangleCount, FReserved150) and the virtual slot's GLScene name are descriptive (they do not reach the image). The
eight bytes at 0x150 are layout-only (owner decision V5).

Anonymous TypeInfo: one number per class declaration, in declaration order: TXDecal `.1`, TXDecalItem `.2`,
TXDecalCollection `.3`, TXDecalManager `.4`, the implementation section `.5`, then BuildList's three two-level
arrays, inner level first: positions `.6`/`.7` (0x80A5B0/0x80A5D0), normals `.8`/`.9` (0x80A5F0/0x80A610), texture
points `.10`/`.11` (0x80A630/0x80A650), measured in the compiled image (unit XDecal, element sizes 12/4, 12/4, 8/4).
The body's SetLength calls and its local finalization reference `.7`, `.9` and `.11`; a compiled-typeinfo-tails batch
then owns all six records (the inner levels through the element witness).

Companion units:
* `OSWScene.pas`: the OSWLensFlare revision's (TOSWBaseSceneObject with its fields and virtual slot placeholders,
  TOSWCustomSceneObject), with slot 36 declared as GLScene's `BuildList(var rci: TRenderContextInfo)` (native body
  0x4C9A0C is an empty `ret`) and GLScene's public `Position` (read of FPosition; the class publishes nothing).
* `OSWTexture.pas` (new): GLScene's TRenderContextInfo with the OSW port's two fields, TGLSize and TDrawState
  (GLScene 2004 declares them in GLTexture; layout as the accepted views of rounds 315/332/356).
* `OSWState.pas` (new): TOSWStateCache (VMT 0x88ED88, size 0x194) with its complete field layout from the unit's own
  routines (unit evidence: the segment's TPolygonMode TypeInfo names OSWState, Q-META12-1) and the two placeholders
  InvertGLFrontFace 0x88F970 / ResetGLFrontFace 0x88F99C.
* `OSWGeometry.pas` (new for this layer): PMatrix, TFrustum, TRenderContextClippingInfo, GLScene's typed constant
  YVector (read through its imported-data cell, typed-const-cell-v1) and the placeholders Floor 0x4A6AA0,
  AffineVectorMake 0x4A2144, NormalizeVector 0x4A328C.
* `XHeightField.pas`: the XHeightField revision's, with GLScene's public `OnGetHeight` (read of FOnGetHeight).
* `OSWMisc.pas`, `OSWVectorTypes.pas`, `OSWCollection.pas`, `OSWPersistentClasses.pas`: unchanged copies (OSWLensFlare
  / XHeightField revisions).

Boundaries: TexRollAngle's getter 0x80A2D4 (accepted, round 7), the OSWGeometry and OSWState placeholders above and
the opengl32 import thunks 0x4AFC6C..0x4AFE9C of the OpenGL unit (IDR _Unit97; no TypeInfo in its segment, so its
name is not established and the thunks are declared in XDecal's implementation, as the installed OSWAtmosphere
revision declares an _Unit87 routine) as dep_<VA> placeholders (targets.json). Eliminated dependencies: round 260's
borrowed views TX0080A66C (the decal), THF (the height field), TPo (the coordinates), TGs (the state cache), TRCI
(the render context) and the pointer variable dep_008FC6BC for this body. Remaining: the unit's other routines (their
rounds), the published interfaces of the four classes, the members of the three stub classes. Behavior and
source-edit tests: pending.
