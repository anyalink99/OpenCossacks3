# Real unit OSWOctree for one template body (source revision, no byte credit)

`OSWOctree.pas` declares the unit's types in their native order, each with its complete layout: the node record
TOctreeNode (TypeInfo 0x4F336C, size 0x3C: MinExtent 00, MaxExtent 0C, TriArray 18, ChildArray 1C) and the tree
TOctree (VMT 0x4F33D8, size 0x38, parent TObject, no InitTable), and implements one accepted body:
TOctree.InitializeTree (0x4F4410, round 173), which creates the root node. `OSWVectorTypes.pas`, `OSWVectorLists.pas`
and `OSWPersistentClasses.pas` are the XGlobalMap revision's declarations, copied unchanged (owner decision V1).

Field names follow GLScene GLOctree where the fork keeps its layout. Evidence for TOctree's fields: InitializeTree
itself (04, 10, 1C, 24, 34), the accepted Refine body 0x4F44D8 (round 131: MaxOlap at 20 compared with the level,
NodeCount at 24 incremented), the accepted CutMesh body 0x4F42EC (round 81: RootNode 1C, TriCountMesh 28,
TriCountOctree 2C, TriangleFiler 34). MeshCount at 30 is read by no accepted code (layout-only field, owner decision
V5); its GLScene name and type are kept. The fork has no ResultArray field: its CutMesh collects the leaves in a
global list (0x902ED4).

Anonymous TypeInfo: one number per class declaration and per anonymous dynamic-array level, in declaration order
(measured by ANONU/ANONB, wave 10/11). Nothing precedes TOctreeNode, so TriArray's type is `.1` (native 0x4F3344, unit
OSWOctree; the compile emits it at the same name, element Integer, unit OSWOctree, measured). The static ChildArray
and TOctree take the next numbers; neither has TypeInfo in the image.

Remaining boundaries: CreateTree 0x4F4270 and CutMesh 0x4F42EC as `dep_<VA>` methods of TOctree,
TAffineVectorList.Create 0x4A9B84 (OSWVectorLists). Eliminated dependency: the class view `GB004F4410.TC004A89AC`
(TriangleFiler is now the real TAffineVectorList) and the gap array of round 173's TOctree. Remaining: the unit's
other routines stay in their template rounds and asset-resources-88. Behavior and source-edit tests: pending.
