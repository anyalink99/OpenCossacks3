unit XCastleGenerator;

{ Source revision of GB0072D1A8 (game-template-bodies-136-20261123): the cell grid reset 0x72D1A8 (IDR
  XCastleGenerator.sub_0072D1A8) of the castle generator as TXCastleGenerator.ResetCells in the real unit
  XCastleGenerator. The unit's classes in their native VMT order: the variation item and collection (VMTs 0x7282F8,
  0x728450), the castle block (0x728518), the block set and its list (0x72858C, 0x7286CC), the castle colour map
  item and collection (0x7287B8, 0x7288D0), the donjon colour and its list (0x7289A0, 0x728A0C), the donjon colour
  map item and collection (0x728AF0, 0x728C04), the pattern list item and collection (0x728CD4, 0x728DE0), the castle
  type item and collection (0x728EA8, 0x7290FC) and the generator TXCastleGenerator (VMT 0x72921C, size 0xBC, parent
  TObject; InitTable 0x72921C: strings at 8..0x18, 0x90, 0x9C and 0xB0, `.18` at 0xAC). Delphi 7 numbers a unit's
  anonymous types in declaration order, every class declaration takes one number before its fields: the fifteen
  classes `.1`..`.15`, TXCastleGenerator `.16`, then the generator's `array of array of Boolean`: its inner level `.17`
  (0x72917C, element Boolean) and its outer level `.18` (0x7291A8, element `.17`).

  The collections and the two persistent lists add no fields to their parents (class-metadata-witness-10's
  declaration); the other classes before the generator are declared as type stubs (no members; owner decision
  Q-META6-1 A). Layout of TXCastleGenerator: its constructor 0x72AB24 (round 125) initializes every field from 4 to
  0xB8 (the Integers, the strings, the Single 0x2C = 100, the three affine vectors 0x78/0x84/0xA0 and the nine owned
  objects, created through their class self pointers: the castle colour map, donjon colour map, pattern list and
  castle type collections of this unit at 0x44/0x48/0x4C/0x54, XCastleScheme's TXCastleSchemesCollection at 0x50,
  XSchemeObject's TXSchemeTowerList 0x58, TXSchemeTower 0x5C and TXSchemeDonjonList 0x74, XTrackNode's
  TXDecalTrackNodeList 0x98); this routine sizes the cell grid 0xAC from the grid width 0x6C and height 0x70. Classes
  of units not declared here are typed with their nearest declarable ancestor (owner decision B2): TCollection,
  TPersistentObjectList (OSWPersistentClasses) and TObject (TXSchemeTower's parent TXSchemeObject has parent
  TObject). Names: the owned objects are named after their classes and the grid fields after this routine; the other
  field names are arbitrary (the class has no published properties, the names do not reach the image), as is the
  routine's name (IDR gives none). }

interface

uses
  Classes, OSWPersistentClasses, OSWVectorTypes;

type
  TXVariationItem = class(TCollectionItem);
  TXVariationsCollection = class(TCollection);
  TXCastleBlock = class(TObject);
  TXCastleBlockSet = class(TPersistentObjectList);
  TXCastleBlockSetList = class(TPersistentObjectList);
  TXCastleColorMapItem = class(TCollectionItem);
  TXCastleColorMapCollection = class(TCollection);
  TXDonjonColor = class(TObject);
  TXDonjonColorList = class(TPersistentObjectList);
  TXDonjonColorMapItem = class(TCollectionItem);
  TXDonjonColorMapCollection = class(TCollection);
  TXPatternListItem = class(TCollectionItem);
  TXPatternListCollection = class(TCollection);
  TXCastleTypeItem = class(TCollectionItem);
  TXCastleTypeCollection = class(TCollection);

  TXCastleGenerator = class(TObject)
  private
    FState: Integer;                         { 04 }
    FCastleName: string;                     { 08 }
    FCastleTypeName: string;                 { 0C }
    FColorMapName: string;                   { 10 }
    FDonjonColorMapName: string;             { 14 }
    FPatternListName: string;                { 18 }
    FSeed: Integer;                          { 1C }
    FPlayer: Integer;                        { 20 }
    FTowerCount: Integer;                    { 24 }
    FDonjonCount: Integer;                   { 28 }
    FScale: Single;                          { 2C }
    FLeft: Integer;                          { 30 }
    FTop: Integer;                           { 34 }
    FRight: Integer;                         { 38 }
    FBottom: Integer;                        { 3C }
    FLevel: Integer;                         { 40 }
    FCastleColorMaps: TXCastleColorMapCollection;     { 44 }
    FDonjonColorMaps: TXDonjonColorMapCollection;     { 48 }
    FPatternLists: TXPatternListCollection;  { 4C }
    FSchemes: TCollection;                   { 50 }
    FCastleTypes: TXCastleTypeCollection;    { 54 }
    FTowers: TPersistentObjectList;          { 58 }
    FTower: TObject;                         { 5C }
    FCurrent: Integer;                       { 60 }
    FCellCount: Integer;                     { 64 }
    FCellSize: Integer;                      { 68 }
    FGridWidth: Integer;                     { 6C }
    FGridHeight: Integer;                    { 70 }
    FDonjons: TPersistentObjectList;         { 74 }
    FMin: TAffineVector;                     { 78 }
    FMax: TAffineVector;                     { 84 }
    FSchemeName: string;                     { 90 }
    FSchemeIndex: Integer;                   { 94 }
    FTrackNodes: TPersistentObjectList;      { 98 }
    FTrackName: string;                      { 9C }
    FCenter: TAffineVector;                  { A0 }
    FCells: array of array of Boolean;       { AC }
    FFileName: string;                       { B0 }
    FCellX: Integer;                         { B4 }
    FCellY: Integer;                         { B8 }
  public
    procedure ResetCells;
  end;

implementation

{ Sizes the cell grid to the grid width and height and clears every cell. }
procedure TXCastleGenerator.ResetCells;
var
  I, J: Integer;
begin
  SetLength(FCells, FGridWidth, FGridHeight);
  for I := 0 to FGridWidth - 1 do
    for J := 0 to FGridHeight - 1 do
      FCells[I][J] := False;
end;

end.
