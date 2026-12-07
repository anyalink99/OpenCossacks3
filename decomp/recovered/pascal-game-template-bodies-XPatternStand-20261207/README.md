# Real unit XPattern: the pattern stamp routine (source revision, no byte credit)

`XPattern.pas` declares the native unit's classes in their VMT order with the XPattern revision's layouts
(pascal-game-template-bodies-XPattern-20261203: TXPatternObject, TXPatternDecal, TXPatternWater, TXPattern) and
TXPatternCollection (VMT 0x7545D4, size 0x2C) as a member-less type stub (owner decision Q-META6-1 A), and implements
the accepted body of round 100 `GB00755F30.TX.Stand` (0x755F30, 25,191 B) as `TXPattern.Stand`. The routines of
TXPattern that Stand calls are dep_<VA> static methods of TXPattern; the two data cells it reads (dep_008FC428,
dep_008FC6BC) are declared in the implementation section (a cell of another unit would be read through an imported
data cell, which the native code does not do).

Reconciled types (each checked by the exact compile of the body):
* FMask is `array of array of Boolean` and FPatternMaskStand/FPatternMaskReverceStand are Boolean: Delphi 7 compiles
  `FPatternMaskStand and Mask` (two plain Boolean operands) as the byte `and` of the native code and `not Mask` as
  `xor 1` (lab oracle), so the template's Byte arithmetic is not needed.
* The tile cell is TXPatternTileCell (the template's TRec24: four tile bytes read as Tiles[0..1, 0..1]); the cliff
  cell is the 13-byte TXPatternCliffCell, refined: byte 10 is the signed Level that Stand compares with -1 (the
  XPattern revision's Tail bytes 8..12 become Flags, Level, Extra); the 16-byte cell is a 2x2 array of 4-byte
  sub-cell records (TXPatternSubCell): Stand passes one by value to 0x75505C, which stores it at 0x1C of the
  terrain's sub-cell object, and the caller loads and pushes it as a record (a Single would be pushed from memory).
  The XPattern revision's Single typing of that cell was not evidenced.
* The object, decal and water lists hold TXPatternObject, TXPatternDecal and TXPatternWater (the template's TPR,
  TPR2, TPR3; e.g. the decal's TexOffset/TexScale are Singles and its LibMaterialName is the string passed to the
  material view); vectors are OSWVectorTypes' TAffineVector/TVector.
* The owner at 0x04 stays typed TObject (owner decision B2); Stand reads it through the view GB00755F30.TD4.

Anonymous TypeInfo (DCC32 numbering): TXPatternObject `.1`, TXPatternDecal `.2`, TXPatternWater `.3`, TXPattern `.4`,
its five two-level grids `.5`-`.14` (inner level first), TXPatternCollection `.15`, the implementation section
`.16`, Stand's local `array of array of Boolean` `.17` (inner, element size 1) / `.18` (outer, element size 4) with
unit name XPattern: the native records 0x755EE8 / 0x755F0C. No other anonymous type precedes Stand's local.

Companion unit GB00755F30: round 100's borrowed views of other units (the scene object chain, the terrain, the game
object and decal factories, the vector routines) with the vectors as TAffineVector/TVector and the decal-copy fields
of the decal view as Singles/Booleans. Other units: OSWVectorTypes, XSeasonType and OSWPersistentClasses copied
unchanged from the XPattern revision. Eliminated dependency: round 100's views TX, TPR, TPR2, TPR3 and the template
records TRec13/TRec16/TRec24/TQuad/TVec3. Remaining: the unit's other routines stay with their layers.
Behavior and source-edit tests: pending.
