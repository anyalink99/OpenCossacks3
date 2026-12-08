# Real unit XSpacePartition for one template body (source revision v2: role names, no byte credit)

`XSpacePartition.pas` declares the unit's three classes in their native order, TXSpaceChild (VMT 0x81ECA4) as a type
stub, TXSpaceSector (0x81ED00, parent TPersistentObjectList, size 0x60) and TXSpacePartition (0x81EE2C, parent
TOSWBaseSceneObject, size 0x1E0) with their complete field layouts, and implements one accepted body: the
partition's sector-grid builder 0x8214D8 (round 241) as TXSpacePartition.BuildSectors. The layout evidence (the
constructors, Assign, Clear, the culling and render routines of the accepted rounds 12, 71, 94, 112, 143, 190, 241
and the child routines of pascal-script-services-91) is listed in the unit header. Names: GLScene's for the inherited
parts and the GLScene types; the others are descriptive (they do not reach the image). Lab check: InstanceSize
TXSpaceSector 0x60, TXSpacePartition 0x1E0; BuildSectors 78 instructions, 0 diffs.

Anonymous TypeInfo: one number per class declaration, in declaration order: TXSpaceChild `.1`, TXSpaceSector `.2`,
TXSpacePartition `.3`, then the sectors field's two levels, inner first: `.4` (0x81ED94) and `.5` (0x81EDBC), unit
XSpacePartition, element type TXSpaceSector, measured in the compiled image. BuildSectors' SetLength references `.5`;
a compiled-typeinfo-tails batch then owns both records (the inner level through the element witness).

Companion units:
* `OSWScene.pas`: the XDecal revision's (TOSWBaseSceneObject with its complete layout, BuildList at slot 36) with
  GLScene's TDirectRenderEvent added (TypeInfo 0x4C7864: Sender: TObject; var rci: TRenderContextInfo).
* `OSWTexture.pas`, `OSWState.pas`, `OSWMisc.pas`, `OSWVectorTypes.pas`, `OSWCollection.pas`,
  `OSWPersistentClasses.pas`: unchanged copies of the XDecal revision's (TRenderContextInfo for the render event).
* `OSWGeometry.pas`: PMatrix, the frustum and clipping-info records (OSWTexture's field types) and the Ceil placeholder.
* `OSWVectorLists.pas`: the OSWOctree revision's (TBaseList, TIntegerList) with GLScene's TSingleList as a type stub
  (TypeInfo 0x4A8ECC names OSWVectorLists).

Boundaries (owner decision V1): TXSpaceSector's constructor 0x820600, TXSpacePartition's Clear 0x8215C8 and 0x822338,
OSWGeometry's Ceil 0x4A6A6C. The class reference of TXSpaceSector binds under its real name (builder rule
vmt-real-name-v1, Q-ANONJ2-2). Eliminated dependencies: round 241's views TPersistentObject/TPersistentObjectList/
TXSpaceSector/TC0081ECB4/TOSWBaseSceneObject/TXSpacePartition for this body. Remaining: the unit's other routines,
TXSpaceChild's members, the published interfaces. Behavior and source-edit tests: pending.

Source revision v2 (CLS22, wave 14): the placeholder-shaped field names of v1 (FFlag28, FValueA0, FAxis148, FPool1A0,
FItem1C4, ...) are replaced by descriptive role names (coordinator decisions 2026-12-08 Q-ANON17-W60 option 1 and
01:56 (1)); each name carries "identifier not evidenced; role from code" and the routines that show the role. The
three method pointers 168/170/180 have no call site and are named FUnknownEvent<OFF> with "role not evidenced". No
layout, type, declaration-order or statement change; the compiled bytes are v1's. Purpose: the class witness routes
refuse placeholder-shaped member names, so with role names the unit's complete layouts of TXSpaceSector and
TXSpacePartition can serve as accepted-layer witnesses. Names are listed for the post-100% naturalness audit.
