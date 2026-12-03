unit OSWOctree;

{ Source revision of GB004F4410 (game-template-bodies-173-20261123): TOctree.InitializeTree in the real unit
  OSWOctree, the OSW fork of GLScene's GLOctree. The unit's types in their native order: the node record
  TOctreeNode (TypeInfo 0x4F336C, size 0x3C; its only managed field TriArray at 0x18) and the tree TOctree (VMT
  0x4F33D8, size 0x38, parent TObject, no InitTable). Delphi 7 numbers a unit's anonymous types in declaration
  order; nothing precedes the node record, so TriArray's dynamic array is `.1` (0x4F3344, unit OSWOctree), which
  this body clears in the new root node.

  Field names follow GLScene GLOctree where the fork keeps its layout: WorldMinExtent 04, WorldMaxExtent 10,
  RootNode 1C, MaxOlap 20 (an Integer depth: the accepted Refine body 0x4F44D8 compares it with the level),
  NodeCount 24 (Refine increments it), TriCountMesh 28 and TriCountOctree 2C (the accepted CutMesh body 0x4F42EC),
  MeshCount 30 (no accepted code reads it: layout-only field, owner decision V5) and TriangleFiler 34. The fork has
  no ResultArray field: its CutMesh collects the leaves in a global list (0x902ED4).

  The tree's own methods this body calls stay the round's `dep_<VA>` boundaries (CreateTree 0x4F4270,
  CutMesh 0x4F42EC); TAffineVectorList.Create is OSWVectorLists' boundary 0x4A9B84 (the XGlobalMap revision's
  declaration, copied unchanged, owner decision V1); Assign is the stock TPersistent virtual. }

interface

uses
  OSWVectorTypes, OSWVectorLists;

type
  POctreeNode = ^TOctreeNode;
  TOctreeNode = record
    MinExtent: TAffineVector;                 { 00 }
    MaxExtent: TAffineVector;                 { 0C }
    TriArray: array of Integer;               { 18 }
    ChildArray: array[0..7] of POctreeNode;   { 1C }
  end;

  TOctree = class(TObject)
  public
    WorldMinExtent: TAffineVector;            { 04 }
    WorldMaxExtent: TAffineVector;            { 10 }
    RootNode: POctreeNode;                    { 1C }
    MaxOlap: Integer;                         { 20 }
    NodeCount: Integer;                       { 24 }
    TriCountMesh: Integer;                    { 28 }
    TriCountOctree: Integer;                  { 2C }
    MeshCount: Integer;                       { 30 }
    TriangleFiler: TAffineVectorList;         { 34 }
    procedure dep_004F4270(ATreeDepth: Integer);       { CreateTree }
    procedure dep_004F42EC;                            { CutMesh }
    procedure InitializeTree(const AWorldMinExt, AWorldMaxExt: TAffineVector; ATriList: TAffineVectorList;
      const ATreeDepth: Integer);
  end;

implementation

procedure TOctree.dep_004F4270(ATreeDepth: Integer); begin end;
procedure TOctree.dep_004F42EC; begin end;

procedure TOctree.InitializeTree(const AWorldMinExt, AWorldMaxExt: TAffineVector; ATriList: TAffineVectorList;
  const ATreeDepth: Integer);
var
  n: Integer;
  newnode: POctreeNode;
begin
  Self.WorldMinExtent := AWorldMinExt;
  Self.WorldMaxExtent := AWorldMaxExt;
  if not Assigned(TriangleFiler) then
    TriangleFiler := TAffineVectorList.dep_004A9B84;
  TriangleFiler.Assign(ATriList);
  New(newnode);
  newnode^.MinExtent := AWorldMinExt;
  newnode^.MaxExtent := AWorldMaxExt;
  newnode^.TriArray := nil;
  for n := 0 to 7 do
    newnode^.ChildArray[n] := nil;
  RootNode := newnode;
  NodeCount := 0;
  dep_004F4270(ATreeDepth);
  dep_004F42EC;
end;

end.
