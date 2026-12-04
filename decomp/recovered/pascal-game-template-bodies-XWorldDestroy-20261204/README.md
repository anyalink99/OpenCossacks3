# Real unit XWorld for the world destructor (source revision, no byte credit)

`XWorld.pas` repeats the XWorld revision's declarations (game-template-bodies-XWorld-20261202: TXCell, TXWorldCells,
TX3DArray, TXQuadTree, TXQuadTrees and TXWorld with their complete layouts) with one change, the collision interface
at TXWorld 0x54, now typed as its real class XCollisionMask.TXCollisionInterface instead of TObject, and implements
one accepted body: the world destructor 0x7D73C0 as TXWorld.Destroy (an override: TXWorld's VMT has it in its
vmtDestroy slot). The row was installed by save-replay-34-lifetime as the C3 pool view `TPool.Destroy`
(pascal-pool-lifecycle/C3PoolLifetime.pas); that source stays as it is (source revision v1 moves only the installed
row).

`XCollisionMask.pas` declares the real unit XCollisionMask (IDR _Unit332) as far as TXWorld needs it: its six option
enumerations and three sets and its two classes TXCollisionMask (VMT 0x849970, size 0x20) and TXCollisionInterface
(VMT 0x849A98, size 0x50), both with their complete field layouts. Names and types: the unit's RTTI (option TypeInfo
0x8495DC..0x849860; class TypeInfo 0x849998 and 0x849AB4 with the published properties and their field offsets,
identical in the C3 game, the C3 editor and the RW, XIII and MotBW builds), fields named after the properties with the
F prefix. TXCollisionInterface's private fields 0x38..0x4D (no RTTI) are the position and settings 0x84A548 saves
before it writes the mask: integer X/Y (0x84D080 adds them to integer coordinates), the scale factor (Single, fmul),
the rotation (Integer, fild) and copies of the six options (0x84D080 tests tmoScale/tmoRotate in the saved transform
options); their names are invented. 0x2C..0x2F and 0x14..0x17 (TXCollisionMask) are compiler alignment of the 8-byte
method pointers OnFailed/OnChange, 0x4E..0x4F the instance-size rounding. The properties and methods of both classes
are not needed here and are not declared.

`XPath.pas` repeats the XPath revision's declarations of TXAStarList and TXPath (game-template-bodies-XPath-20261202)
without that revision's body TXPath.Destroy (XCollisionMask's TXCollisionInterface.FPath is a TXPath).
`XPathTypes.pas` is the XWorld revision's copy, `OSWPersistentClasses.pas` the XHeightField revision's copy of META4's
declaration with the boundary dep_0089E1B4 (owner decision V1), both unchanged.

Anonymous TypeInfo: XWorld's TXCell `.1`, TXWorldCells' inner level `.2`, TX3DArray's `.3`/`.4`, TXWorld `.5`;
XPathTypes' `.1`/`.2`; XCollisionMask's TXCollisionMask `.1`, its grid's levels `.2`/`.3` (native 0x8498D8,
0x849900), TXCollisionInterface `.4` (measured with DCC32; this body links none of XCollisionMask's records). The
destructor clears TXWorldCells, TXAStarCellArray and TXPathCellChangedArray, so the compile emits these three named
records with their elements XWorld `.2` and XPathTypes `.1`/`.2`.

Boundaries: TXWorld.dep_007D74D4 (0x7D74D4, the pool layer's DisposeWorker, which stops and frees the path worker)
and TPersistentObjectList.dep_0089E1B4 (0x89E1B4, the list method that frees the track node set). Eliminated
dependency: the C3 view `TPool`/`TCollision`/`TMask` (gap fields, view classes) for this body. Remaining: TXWorld's
other routines stay in the C3 pool layers and template rounds; TXWorld.sub_007D9A98 is in the XWorld revision; the
collision classes' own routines (0x849FCC..0x84E2C0) stay in their template rounds. Behavior and source-edit tests:
pending (the C3 layer's CPU fixtures still exercise its own source of this routine).
