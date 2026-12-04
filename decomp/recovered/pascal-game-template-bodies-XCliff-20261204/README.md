# Real unit XCliff for one template body (source revision, no byte credit)

`XCliff.pas` declares the unit's first two classes in their native order, TXCliffBlock (VMT 0x84E308, size 0x10C,
parent TOSWBaseSceneObject) and TXCliffBlockSet (VMT 0x84E5DC, size 0x440, parent TObject), with their complete field
layouts, the unit's typed constant of the 113 block kind names (0x8FA8C4), and implements one accepted body:
TXCliffBlockSet.Init (0x84FCE4, round 239). The layout evidence (published properties, constructor, Assign, setters,
loaders and Init) is listed in the unit header. Invented names (no RTTI): FMeshScale, FMeshPosition, FHeights,
FHeightsDelta, FOwnerObject and FMarginX/Y/Z of the block; FFileName, FModified, FOwnerObject and FBlockCounts of the
set (FFileName and FModified are layout-only fields, owner decision V5).

Companion units: the OSWLensFlare revision's declarations (OSWCollection, OSWPersistentClasses, OSWVectorTypes,
OSWMisc unchanged, owner decision V1) and its OSWScene with two additions: AddChild's slot 29 placeholder takes its
child parameter, and TOSWBaseSceneObject declares GLScene's overrides of the four TComponent dynamic methods its native
dynamic table holds (GetChildren -3, SetParentComponent -8, GetParentComponent -14, HasParent -15; 0x4C9D30,
0x4CB7B0, 0x4CACA0, 0x4CACA4; placeholders bound to the native bodies, owner decision V2), so that the class
reference `TXCliffBlock` binds by its real name and shape (d7-data-refs-v1 compares the dynamic table's nil-ness
through the parent chain).

Anonymous TypeInfo: one number per class declaration, in declaration order: TXCliffBlock `.1`, TXCliffBlockSet `.2`,
then `array[0..112] of array of TXCliffBlock` (inner `.3` = native 0x84E528, outer static `.4`) and
`array[0..112] of array of TList` (inner `.5` = native 0x84E55C, outer `.6`); measured in the compiled image (unit
XCliff, element classes TXCliffBlock and TList). The body's SetLength calls reference `.3` and `.5`; a
compiled-typeinfo-tails batch then owns them.

Boundaries: TXCliffBlock.Create (0x84F2C4, the override Init calls) and the names table 0x8FA8C4 (data-section-20261122
owns the bytes) by name in targets.json; AddChild through the VMT (slot 29); TList.Create is the stock constructor.
Eliminated dependencies: round 239's gap-array views (TXCliffBlock FFieldsA8/FFields100, TXCliffBlockSet FFields394,
the class-of variables for the VMT cells of TXCliffBlock and TList). Remaining: TXCliffBlockSetLibrary, TXCliffProxy
and TXWaterProxy and the unit's other routines (their rounds). Behavior and source-edit tests: pending.
