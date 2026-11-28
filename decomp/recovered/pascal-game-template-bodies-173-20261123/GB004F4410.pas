unit GB004F4410;
//! TOctree.InitializeTree @TOctree.InitializeTree
interface
type
TAffineVector = array[0..2] of Single;
TC004A89AC = class(TObject)
  constructor dep_004A9B84;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure Assign(Source: TObject); virtual;
end;
POctreeNode = ^TOctreeNode;
TOctreeNode = record
  MinExtent: TAffineVector;
  MaxExtent: TAffineVector;
  TriArray: array of Integer;
  ChildArray: array[0..7] of POctreeNode;
end;
TOctree = class(TObject)
  WorldMinExtent: TAffineVector;
  WorldMaxExtent: TAffineVector;
  RootNode: POctreeNode;
  F20: Integer;
  NodeCount: Integer;
  Pad0: array[0..$33-$28] of Byte;
  TriangleFiler: TC004A89AC;
  procedure dep_004F4270(ATreeDepth: Integer);
  procedure dep_004F42EC;
  procedure InitializeTree(const AWorldMinExt, AWorldMaxExt: TAffineVector; ATriList: TObject; const ATreeDepth: Integer);
end;
implementation
constructor TC004A89AC.dep_004A9B84; begin end;
procedure TC004A89AC.V0; begin end;
procedure TC004A89AC.V1; begin end;
procedure TC004A89AC.Assign(Source: TObject); begin end;
procedure TOctree.dep_004F4270(ATreeDepth: Integer); begin end;
procedure TOctree.dep_004F42EC; begin end;
procedure TOctree.InitializeTree(const AWorldMinExt, AWorldMaxExt: TAffineVector; ATriList: TObject; const ATreeDepth: Integer);
var
  n: Integer;
  newnode: POctreeNode;
begin
  Self.WorldMinExtent := AWorldMinExt;
  Self.WorldMaxExtent := AWorldMaxExt;
  if not Assigned(TriangleFiler) then
    TriangleFiler := TC004A89AC.dep_004A9B84;
  TriangleFiler.Assign(ATriList);
  New(newnode);
  newnode^.MinExtent := AWorldMinExt;
  newnode^.MaxExtent := AWorldMaxExt;
  newnode^.TriArray := nil;
  for n := 0 to 7 do newnode^.ChildArray[n] := nil;
  RootNode := newnode;
  NodeCount := 0;
  dep_004F4270(ATreeDepth);
  dep_004F42EC;
end;
end.
