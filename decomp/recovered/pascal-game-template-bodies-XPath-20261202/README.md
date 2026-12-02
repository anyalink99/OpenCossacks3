# Real unit XPath for one template body (source revision, no byte credit)

`XPath.pas` declares the unit's two classes in their native order, each with its complete field layout: the A* node
list TXAStarList (VMT 0x85BAB8, size 0x1C, parent the OSW fork's TPersistentObjectList, no fields of its own) and the
path finder TXPath (VMT 0x85BBF8, size 0x38, parent TObject), and implements one accepted body: TXPath.Destroy
(0x85BE98, the class's vmtDestroy slot). `OSWPersistentClasses.pas` is the declaration of class-metadata-witness-7
(META4), copied unchanged as in the XStretchGroupCollection revision (owner decision V1), so that TXAStarList can be
declared with its real parent.

Field names are descriptive; the types follow the native constructor 0x85BE1C (clears 4, 8, 0x0C, 0x10..0x1C and
creates the two lists at 0x2C/0x30), the destructor and the accepted views of the unit's routines (rounds 80, 92, 118,
131, 133, 140): 0x04 the world and 0x08 the collision interface are objects of classes that no installed source
declares (XWorld.TXWorld and TXCollisionInterface, both TObject descendants: typed TObject, owner decision B2), 0x0C
the path length, 0x10/0x18 the start and goal cells, 0x20 the cell array, 0x24 the two list arrays, 0x34 the path.
The cell record (two integers; no TypeInfo) has an invented name, TXPathCell, which does not reach the image.

Anonymous TypeInfo: Delphi 7 numbers a unit's anonymous types in declaration order, every class declaration takes
one number before its fields, and a static array with a managed element type takes one after its element (measured
with DCC32 7.0, `.local/wave10/ANONU/tools/oracle.py`, ANONU2's static-array finding). Hence TXAStarList is `.1`,
TXPath `.2`, the cell array `.3`, the list arrays' element `.4` and their static array `.5`, the path `.6`: the native
records 0x85BB38, 0x85BB58, 0x85BB78 and 0x85BB8C.

Eliminated dependency: the borrowed view `GB0085BE98.TX` (with its parent stand-in and gap array) for this body.
Remaining: the constructor (round 81), the A* search (round 162) and the other routines of the unit stay in their
template rounds with their views. Behavior and source-edit tests: pending.
