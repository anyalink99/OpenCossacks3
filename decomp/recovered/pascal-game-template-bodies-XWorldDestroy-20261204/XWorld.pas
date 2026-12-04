unit XWorld;

{ Source revision of TPool.Destroy (save-replay-34-lifetime, pascal-pool-lifecycle/C3PoolLifetime.pas, 0x7D73C0): the
  world destructor in the real unit XWorld as TXWorld.Destroy. The unit's types and their complete layouts are the
  XWorld revision's (game-template-bodies-XWorld-20261202), unchanged except for the collision interface at 0x54: the
  grid cell TXCell (VMT 0x7D6F48, size 0x20, parent the OSW fork's TPersistentObjectList, its own label at 0x1C), the
  cell grid TXWorldCells (TypeInfo 0x7D6FE0), the level grid TX3DArray (TypeInfo 0x7D704C), the quad tree record
  TXQuadTree (TypeInfo 0x7D7074) and its array TXQuadTrees (TypeInfo 0x7D7094) and the world TXWorld (VMT 0x7D7108,
  size 0x6C, parent TObject; InitTable: 0x0C TXWorldCells, 0x10 TXAStarCellArray, 0x20 TXPathCellChangedArray,
  0x68 TXQuadTrees). TXCell is `.1`, TXWorldCells' inner level `.2`, TX3DArray's levels `.3`/`.4` (0x7D6FC0,
  0x7D700C, 0x7D702C, unit XWorld), TXWorld `.5`. This body clears the three grids, so it reads TXWorldCells (element
  `.2`), XPathTypes' TXAStarCellArray (element `.1`) and TXPathCellChangedArray (element `.2`).

  The collision interface at 0x54 is now its real class XCollisionMask.TXCollisionInterface (declared from the unit's
  RTTI, see XCollisionMask.pas): the destructor frees the interface and then the mask the interface held (its field
  0x08, TXCollisionMask). The other objects of classes that no installed source declares keep the XWorld revision's
  nearest declarable ancestors (owner decision B2): the fork's vector and number lists as TPersistentObject, the
  track node set as TPersistentObjectList, the path worker at 0x58 and the topology as TObject.

  Boundaries (dep_<VA>): TXWorld.dep_007D74D4, the installed method 0x7D74D4 of the same pool layer that stops and
  frees the path worker (C3PoolLifetime TPool.DisposeWorker), and TPersistentObjectList.dep_0089E1B4 of the
  XHeightField revision's OSWPersistentClasses copy (the installed list method 0x89E1B4 that frees the track nodes).
  The cells are destroyed through their virtual destructor (TXCell has no Destroy of its own). Of TXWorld's other
  methods none is needed here and none is declared. }

interface

uses
  OSWPersistentClasses, XPathTypes, XCollisionMask;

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
    FCollision: TXCollisionInterface;         { 54 }
    FThread: TObject;                         { 58 }
    FNodes: TPersistentObjectList;            { 5C }
    FTopology: TObject;                       { 60 }
    FNeedsUpdate, FUpdateProfiles: Boolean;   { 64 }
    FQuadTrees: TXQuadTrees;                  { 68 }
    destructor Destroy; override;
    procedure dep_007D74D4;
  end;

implementation

procedure TXWorld.dep_007D74D4; begin end;

destructor TXWorld.Destroy;
var
  I, J: Integer;
  Mask: TXCollisionMask;
begin
  dep_007D74D4;
  for I := 0 to FHeight - 1 do
    for J := 0 to FWidth - 1 do
      FCells[I, J].Destroy;
  FCells := nil;
  FPaths := nil;
  FBlocks := nil;
  F24.Free;
  F28.Free;
  F2C.Free;
  F30.Free;
  F34.Free;
  F38.Free;
  F3C.Free;
  FSingles.Free;
  F48.Free;
  F4C.Free;
  FIntegers.Free;
  Mask := FCollision.FMask;
  FCollision.Free;
  Mask.Free;
  FNodes.dep_0089E1B4;
  FTopology.Free;
  inherited Destroy;
end;

end.
