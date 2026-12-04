unit XCastleCollection;

{ Source revision of GB0074B6C0 (game-template-bodies-94-20261123): the destructor 0x74B6C0 (IDR
  XCastleCollection.TXCastleWall.Destroy) in the real unit XCastleCollection. The unit's classes in their native
  order up to the castle wall: the block variation item and collection (VMTs 0x7485F0, 0x748708), the wall block item
  and collection (0x7487D8, 0x748970), the main wall block item and collection (0x748A38, 0x748CF4), the castle item
  and collection (0x748DC4, 0x748F48), the wall cell TXCastleWallCell (VMT 0x749008, size 0x20, parent TObject) and the
  wall TXCastleWall (VMT 0x7490F4, size 0x30, parent TObject; InitTable 0x7490F8: the dynamic array at 0x0C). Delphi 7
  numbers a unit's anonymous types in declaration order; named types (the enumeration TXBlockType) take none, every
  class declaration takes one before its fields: the eight collection classes `.1`..`.8`, TXCastleWallCell `.9`,
  TXCastleWall `.10`, then the wall's `array of array of TXCastleWallCell`: its inner level `.11` (0x749054, element
  type TXCastleWallCell) and its outer level `.12` (0x749080, element type `.11`). The unit's other declarations are
  outside this description.

  The collections add no fields to TCollection (class-metadata-witness-10's declaration); the items and the wall cell
  are declared as type stubs (no members; owner decision Q-META6-1 A). Layout of TXCastleWall (every field is read or
  written by a routine of the unit): the cell width 4 and height 8 (Singles, set to 0.25 by the constructor 0x74B02C),
  the cells 0x0C (the grid builder 0x74B1A8, round 277, lays them out with SetLength; this destructor frees them), the
  main wall block item 0x10 (0x74B1A8 reads its game object name), the start 0x14 and finish 0x20 points (affine
  vectors: 0x74B1A8 swaps them, 0x74B0C8 reads both) and the occupied cell count 0x2C (the wall cell's object setter
  0x74B78C decrements and increments it through the cell's wall at 0x1C). Names are invented (the class has no
  published properties).

  Boundaries (placeholders bound to the native bodies, owner decision V1; targets.json): the column count 0x74B05C
  and the row count 0x74B068 of the wall. TObject.Free and TObject.Destroy are the stock methods. }

interface

uses
  Classes, OSWVectorTypes;

type
  TXBlockVariationItem = class(TCollectionItem);
  TXBlockVariationCollection = class(TCollection);
  TXWallBlockItem = class(TCollectionItem);
  TXWallBlockCollection = class(TCollection);
  TXMainWallBlockItem = class(TXWallBlockItem);
  TXMainWallBlockCollection = class(TXWallBlockCollection);
  TXCastleItem = class(TCollectionItem);
  TXCastleCollection = class(TCollection);

  TXCastleWallCell = class(TObject);

  TXCastleWall = class(TObject)
  private
    FCellWidth: Single;                      { 04 }
    FCellHeight: Single;                     { 08 }
    FCells: array of array of TXCastleWallCell; { 0C }
    FBlock: TXMainWallBlockItem;             { 10 }
    FStart: TAffineVector;                   { 14 }
    FFinish: TAffineVector;                  { 20 }
    FOccupiedCount: Integer;                 { 2C }
  public
    function dep_0074B05C: Integer;          { the column count }
    function dep_0074B068: Integer;          { the row count }
    destructor Destroy; override;
  end;

implementation

function TXCastleWall.dep_0074B05C: Integer; begin Result := 0; end;
function TXCastleWall.dep_0074B068: Integer; begin Result := 0; end;

{ Frees every cell inside the grid's current bounds (columns and rows counted down), then the grid. }
destructor TXCastleWall.Destroy;
var
  I, J: Integer;
begin
  for I := dep_0074B05C - 1 downto 0 do
    for J := dep_0074B068 - 1 downto 0 do
      if (I < Length(FCells)) and (J < Length(FCells[I])) then
        FCells[I][J].Free;
  FCells := nil;
  inherited Destroy;
end;

end.
