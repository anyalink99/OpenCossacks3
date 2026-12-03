# Source revision: TOctree.InitializeTree in its real unit OSWOctree

No byte credit. The accepted row 0x4F4410 (round 173, 198 B, `GB004F4410.TOctree.InitializeTree`) moves into one
revision layer whose unit is the real OSWOctree (the OSW fork of GLScene's GLOctree) with the node record
TOctreeNode and the tree TOctree (see [the unit README](../../recovered/pascal-game-template-bodies-OSWOctree-20261203/README.md)).
The builder is round 315's (as in the XMapGenerator and XGlobalMap revisions) with the names changed; verify.py is the
XGlobalMap revision's verifier with COUNT/BYTES 1/198.

Purpose: the revision's compile emits the unit's anonymous dynamic-array TypeInfo `.1` (0x4F3344: TOctreeNode's
TriArray, `array of Integer`) with the native name and unit; the body's `newnode^.TriArray := nil` references it. A
compiled-typeinfo-tails batch then owns it. Round 173 compiled the record under the GB unit with a class view before
it, so its anonymous number differed.

Bindings: CreateTree 0x4F4270 and CutMesh 0x4F42EC (the tree's own methods) and TAffineVectorList.Create 0x4A9B84
are dep_<VA> boundaries (targets.json); New/the record finalization bind to the TOctreeNode TypeInfo 0x4F336C by the
builder's TypeInfo object identities; Assign is the stock TPersistent virtual.

Owner decisions used: V1 (OSWVectorTypes, OSWVectorLists and OSWPersistentClasses copied unchanged from the XGlobalMap
revision), V5 (MeshCount at 0x30: no accepted code reads it). Behavior and source-edit tests: pending.
