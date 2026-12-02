unit XWorld;

{ Source revision of GB007D9A98 (game-template-bodies-133-20261123): the real unit XWorld with its types in their
  native order: the grid cell TXCell (VMT 0x7D6F48, size 0x20, parent the OSW fork's TPersistentObjectList, its own
  label at 0x1C), the cell grid TXWorldCells (TypeInfo 0x7D6FE0), the level grid TX3DArray (TypeInfo 0x7D704C), the
  quad tree record TXQuadTree (TypeInfo 0x7D7074, size 0x0C, the levels at 8), its array TXQuadTrees (TypeInfo
  0x7D7094) and the world TXWorld (VMT 0x7D7108, size 0x6C, parent TObject; InitTable: 0x0C TXWorldCells,
  0x10 TXAStarCellArray, 0x20 TXPathCellChangedArray, 0x68 TXQuadTrees). Delphi 7 numbers a unit's anonymous types in
  declaration order, every class declaration takes one number before its fields and every dynamic-array level one:
  TXCell is `.1`, TXWorldCells' inner level `.2`, TX3DArray's innermost and middle levels `.3`/`.4` (0x7D6FC0,
  0x7D700C, 0x7D702C, unit XWorld), TXWorld `.5`; this body sizes the levels, so it reads `.3` and `.4`.

  Layout: the native constructor 0x7D719C and the accepted C3 views of the pool (pascal-pool-collision TPool/TCell,
  pascal-pool-lifecycle TPool/TWorker), whose names it follows with an F prefix. The objects of classes that no
  installed source declares are typed as their nearest declarable ancestors (owner decision B2, 2026-12-02): the
  fork's vector and number lists (OSWVectorLists, TBaseList <- TPersistentObject) as TPersistentObject, the track node
  set (XTrackNode.TXTrackNodeSet, a TPersistentObjectList descendant of size 0x20) as TPersistentObjectList, the
  collision interface (TXCollisionInterface, _Unit332) and the topology (XTopology.TXTopology) as TObject, their
  parent. The path worker at 0x58 (its methods are in _Unit332, e.g. 0x84E1D0; its VMT is not among the parsed
  classes, so its parent is not established) is typed TObject. OSWPersistentClasses is META4's declaration, copied
  unchanged (owner decision V1).

  The routines of the fork's vector geometry this body calls (0x4A6D18, 0x4A63D4, 0x4A648C, 0x4A6A5C, unit _Unit87 in
  IDR) stay the round's `dep_<VA>` boundaries; Math.Ceil is the stock routine. }

interface

uses
  Math, OSWPersistentClasses, XPathTypes;

type
  TXCell = class(TPersistentObjectList)
  private
    FLabel: Integer;                          { 1C }
  end;
  TXWorldCells = array of array of TXCell;

  TX3DArray = array of array of array of Integer;

  TXQuadTree = record
    FLimit: Integer;                          { 00 }
    FMode: Boolean;                           { 04 }
    FLevels: TX3DArray;                       { 08 }
  end;
  TXQuadTrees = array of TXQuadTree;

  TXWorld = class(TObject)
    FWidth, FHeight: Integer;                 { 04 }
    FCells: TXWorldCells;                     { 0C }
    FPaths: TXAStarCellArray;                 { 10 }
    FScale: Word;                             { 14 }
    FLimit, FTileSize: Integer;               { 18 }
    FBlocks: TXPathCellChangedArray;          { 20 }
    F24, F28, F2C, F30, F34, F38, F3C: TPersistentObject; { 24 }
    FSingles: TPersistentObject;              { 40 }
    FIntegers: TPersistentObject;             { 44 }
    F48, F4C: TPersistentObject;              { 48 }
    FEnabled, FMode: Boolean;                 { 50 }
    FCollision: TObject;                      { 54 }
    FThread: TObject;                         { 58 }
    FNodes: TPersistentObjectList;            { 5C }
    FTopology: TObject;                       { 60 }
    FNeedsUpdate, FUpdateProfiles: Boolean;   { 64 }
    FQuadTrees: TXQuadTrees;                  { 68 }
    procedure sub_007D9A98(A, B, C: Integer);
  end;

function dep_004A6D18(A, B: Integer): Integer;
function dep_004A63D4(X: Single): Single;
function dep_004A648C(I: Integer; E: Single): Single;
function dep_004A6A5C(X: Single): Integer;

implementation

function dep_004A6D18(A, B: Integer): Integer; begin Result := 0; end;
function dep_004A63D4(X: Single): Single; begin Result := 0; end;
function dep_004A648C(I: Integer; E: Single): Single; begin Result := 0; end;
function dep_004A6A5C(X: Single): Integer; begin Result := 0; end;

procedure TXWorld.sub_007D9A98(A, B, C: Integer);
var N, I, J, D: Integer;
begin
  N := Ceil(dep_004A63D4(dep_004A6D18(B, C)));
  SetLength(FQuadTrees[A].FLevels, N);
  for I := 0 to N - 1 do
  begin
    D := dep_004A6A5C(dep_004A648C(I + 1, 2));
    N := dep_004A6D18(Ceil(C / D), 1);
    SetLength(FQuadTrees[A].FLevels[I], N);
    for J := 0 to High(FQuadTrees[A].FLevels[I]) do
    begin
      N := dep_004A6D18(Ceil(B / D), 1);
      SetLength(FQuadTrees[A].FLevels[I][J], N);
    end;
  end;
end;

end.
