unit XWorld;
{$I oc3.inc}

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
    FField0582: TXAStarCellArray;                 { 10 }
    FCellSize: Word;                             { 14 }
    FMaxPathCost: Integer;                       { 18 }
    FBlockSize: Integer;                         { 1C }
    FField0229: TXPathCellChangedArray;          { 20 }
    FField0309: TAffineVectorList;      { 24 }
    FField1017: array[0..5] of TAffineVectorList; { 28 }
    FField0587: TSingleList;                    { 40 }
    FField0583: TIntegerList;                  { 44 }
    FField0713: array[0..1] of TAffineVectorList;    { 48 }
    FPathGridDirty: Boolean;                     { 50 }
    FField0585: Boolean;                       { 51 }
    FField0642: TXCollisionInterface;        { 54 }
    FField0586: TThread;                        { 58 }
    FTrackNodes: TXTrackNodeSet;                 { 5C }
    FTopology: TXTopology;                       { 60 }
    FField0640: Boolean;                   { 64 }
    FField0954: Boolean;              { 65 }
    FField0641: TXQuadTrees;                { 68 }
  end;

implementation

end.
