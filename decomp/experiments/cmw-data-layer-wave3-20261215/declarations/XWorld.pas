unit XWorld;

{ Classes of the native unit XWorld (RTTI unit name for TXCell; IDR method prefix / detached TypeInfo unit for TXWorld)
  declared by the class witness routes. }

interface

uses Classes, OSWPersistentClasses, OSWVectorLists, XPathTypes, XCollisionMask, XTrackNode, XTopology;

type
  { Eighth route (class-metadata-witness-8): a persistent object list whose one own field is a dword the installed
    constructor clears. Methods are outside this description. }
  TXCell = class(TPersistentObjectList)
  private
    FTag: Integer;
  end;

  TXWorldCells = array of array of TXCell;
  TX3DArray = array of array of array of Integer;

  TXQuadTree = record
    Priority: Integer;                           { 00 }
    Comparison: Byte;                            { 04 }
    Blocks: TX3DArray;                           { 08 }
  end;
  TXQuadTrees = array of TXQuadTree;

  TXWorld = class(TObject)
  private
    FWidth: Integer;                             { 04 }
    FHeight: Integer;                            { 08 }
    FCells: TXWorldCells;                        { 0C }
    FPathGrid: TXAStarCellArray;                 { 10 }
    FCellSize: Word;                             { 14 }
    FMaxPathCost: Integer;                       { 18 }
    FBlockSize: Integer;                         { 1C }
    FDirtyGrid: TXPathCellChangedArray;          { 20 }
    FFormationWaypoints: TAffineVectorList;      { 24 }
    FWaypointLists: array[0..5] of TAffineVectorList; { 28 }
    FPathValues: TSingleList;                    { 40 }
    FPathIndices: TIntegerList;                  { 44 }
    FRouteLists: array[0..1] of TAffineVectorList;    { 48 }
    FPathGridDirty: Boolean;                     { 50 }
    FPathPending: Boolean;                       { 51 }
    FPriorityProbe: TXCollisionInterface;        { 54 }
    FPathThread: TThread;                        { 58 }
    FTrackNodes: TXTrackNodeSet;                 { 5C }
    FTopology: TXTopology;                       { 60 }
    FPrioritiesDirty: Boolean;                   { 64 }
    FTrackPriorityChanges: Boolean;              { 65 }
    FPriorityLevels: TXQuadTrees;                { 68 }
  end;

implementation

end.
