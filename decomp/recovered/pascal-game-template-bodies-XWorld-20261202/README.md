# Real unit XWorld for one template body (source revision, no byte credit)

`XWorld.pas` declares the unit's types in their native order, each with its complete layout: the grid cell TXCell
(VMT 0x7D6F48, size 0x20, parent the OSW fork's TPersistentObjectList, label at 0x1C), the grids TXWorldCells and
TX3DArray, the quad tree record TXQuadTree and its array TXQuadTrees, and the world TXWorld (VMT 0x7D7108, size 0x6C,
parent TObject), and implements one accepted body: TXWorld.sub_007D9A98 (0x7D9A98, round 133), which sizes a quad
tree's level grid. `XPathTypes.pas` declares the grid types TXWorld's fields use (TXAStarCellArray,
TXPathCellChangedArray, unit XPathTypes); `OSWPersistentClasses.pas` is META4's declaration, copied unchanged as in
the XStretchGroupCollection and XPath revisions (owner decision V1).

Field names and types follow the native constructor 0x7D719C, TXWorld's InitTable and the accepted C3 views of the
pool (pascal-pool-collision TPool/TCell/TPath/TBlock/TProfile, pascal-pool-lifecycle TPool). Objects of classes that no
installed source declares are typed as their nearest declarable ancestors (owner decision B2): the fork's vector and
number lists as TPersistentObject, the track node set as TPersistentObjectList, the collision interface and the
topology as TObject; the path worker at 0x58, whose parent is not established, as TObject. The records without
TypeInfo (the A* and changed cells) have invented names that do not reach the image.

Anonymous TypeInfo: one number per class declaration and per dynamic-array level, in declaration order (measured,
`.local/wave10/ANONU/tools/oracle.py`): TXCell `.1`, TXWorldCells' inner level `.2`, TX3DArray's innermost and middle
levels `.3`/`.4`, TXWorld `.5` (native 0x7D6FC0, 0x7D700C, 0x7D702C, unit XWorld); XPathTypes' inner levels `.1`/`.2`
(0x54175C, 0x5417B4, unit XPathTypes). The body reads `.3` and `.4`.

Remaining boundaries: the fork's vector geometry routines 0x4A6D18, 0x4A63D4, 0x4A648C and 0x4A6A5C (IDR _Unit87) as
the round's `dep_<VA>` functions; Math.Ceil is the stock routine. Eliminated dependency: the borrowed view
`GB007D9A98.TX` (gap array and pointer-to-array view of the quad trees). Remaining: TXWorld's other routines stay in
the C3 pool layers and template rounds; XWorld `.2` and XPathTypes `.1`/`.2` have no reader in a revisable layer
(their readers are the C3 pool views of save-replay-33-collision/save-replay-34-lifetime, whose module names differ
from their experiment directories, so the revision record cannot take them). Behavior and source-edit tests: pending.
