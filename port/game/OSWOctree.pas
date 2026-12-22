unit OSWOctree;
{$I oc3.inc}

{ Octree over a triangle list (a fork of the GLScene octree): tree build, triangle/ray/sphere walks to the leaves,
  ray cast and sphere sweep against the stored triangles. Ported from this repository's decomp/ recovery and the
  game binary (0x4F33E0..0x4F4F8D). Float types (Single locals, Double where the binary keeps qwords) and the order
  of evaluation follow the binary. }

interface

uses
  Classes, OSWVectorTypes, OSWGeometry, OSWVectorLists;

type
  POctreeTriangleInfo = ^TOctreeTriangleInfo;
  TOctreeTriangleInfo = record
    Index: Integer;                           { 00 }
    Vertex: array[0..2] of TAffineVector;     { 04 }
  end;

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
    MaxLevel: Integer;                        { 20 }
    NodeCount: Integer;                       { 24 }
    TriCountMesh: Integer;                    { 28 }
    TriCountOctree: Integer;                  { 2C }
    FUnknown30: Integer;                      { 30 no access in any build }
    TriangleFiler: TAffineVectorList;         { 34 }
    destructor Destroy; override;                                                  { 0x4F41E4 }
    procedure Sub_004F4248;                                                        { DisposeTree }
    procedure Sub_004F4270(ADepth: Integer);                                       { CreateTree }
    procedure Sub_004F4280(AIndex: Integer);                                       { add the triangle to the result nodes }
    procedure Sub_004F42EC;                                                        { CutMesh }
    function Sub_004F4354(AMin, AMax: Single): Single;                             { GetMidPoint }
    function Sub_004F437C(const AFlags: array of Byte; AParent: POctreeNode): TAffineVector; { GetExtent }
    procedure Sub_004F4410(const AWorldMinExt, AWorldMaxExt: TAffineVector; ATriList: TAffineVectorList;
      const ATreeDepth: Integer);                                                  { InitializeTree }
    procedure Sub_004F44D8(ANode: POctreeNode; ADepth: Integer);                   { Refine }
    function Sub_004F45EC(const AMin, AMax, APoint: TAffineVector): Boolean;       { PointInNode }
    function Sub_004F463C(const AMinExtent, AMaxExtent: TAffineVector; const C: TVector;
      ARadius: Single): Boolean;                                                   { SphereInNode }
    procedure Sub_004F46C4(ANode: POctreeNode; const P: TVector; ARadius: Single); { WalkSphereToLeaf }
    procedure Sub_004F46F4(ANode: POctreeNode; const P: TVector; ARadius: Single); { WalkSphereToLeafx }
    procedure Sub_004F4750(ANode: POctreeNode; const P, V: TVector);               { WalkRayToLeaf }
    procedure Sub_004F4780(ANode: POctreeNode; const P, V: TVector);               { WalkRayToLeafx }
    function Sub_004F47E0(const AMinExtent, AMaxExtent, V1, V2, V3: TAffineVector): Boolean; { TriIntersectNode }
    procedure Sub_004F48F0(ANode: POctreeNode; const V1, V2, V3: TAffineVector);   { WalkTriToLeaf }
    procedure Sub_004F4924(ANode: POctreeNode; const V1, V2, V3: TAffineVector);   { WalkTriToLeafx }
    function Sub_004F49C4(const ARayStart, ARayVector: TVector; AIntersectPoint, AIntersectNormal: PVector;
      ATriangleInfo: POctreeTriangleInfo): Boolean;                                { RayCastIntersect }
    function Sub_004F4B74(const ARayStart, ARayVector: TVector; const AVelocity, ARadius: Single;
      AIntersectPoint, AIntersectNormal: PVector): Boolean;                        { SphereSweepIntersect }
  end;

function Sub_004F33E0(Point, A, B, C: TAffineVector): Boolean;                     { CheckPointInTriangle }
function Sub_004F34E8(const A, B, P: TAffineVector): TAffineVector;               { ClosestPointOnLine }
function Sub_004F35AC(const A, B, C, P: TAffineVector): TAffineVector;            { ClosestPointOnTriangleEdge }
function Sub_004F3698(const MinB, MaxB: TAffineVector; const Origin, Dir: TVector;
  var Coord: TVector): Boolean;                                                    { HitBoundingBox }
function Sub_004F3C14(const N, V0, V1, V2, U0, U1, U2: TAffineVector): Integer;    { coplanar triangles test }
function Sub_004F3E98(const V0, V1, V2, U0, U1, U2: TAffineVector): Integer;       { triangle/triangle test }

var
  { 0x902ED4: the nodes found by the last walk }
  vOctreeResultNodes: TList;

implementation

uses
  D7Compare;

const
  { 0x8F5BE4 / 0x8F5BFC / 0x8F5C14: 0 = min, 1 = mid, 2 = max }
  cOctreeFlagMax: array[0..7] of array[0..2] of Byte = (
    (1, 2, 2), (2, 2, 2), (1, 2, 1), (2, 2, 1), (1, 1, 2), (2, 1, 2), (1, 1, 1), (2, 1, 1));
  cOctreeFlagMin: array[0..7] of array[0..2] of Byte = (
    (0, 1, 1), (1, 1, 1), (0, 1, 0), (1, 1, 0), (0, 0, 1), (1, 0, 1), (0, 0, 0), (1, 0, 0));
  cOctreeFlagFaces: array[0..23] of array[0..2] of Byte = (
    (0, 2, 2), (2, 2, 2), (2, 0, 2), (0, 0, 2),
    (0, 2, 0), (2, 2, 0), (2, 0, 0), (0, 0, 0),
    (0, 2, 2), (2, 2, 2), (2, 2, 0), (0, 2, 0),
    (0, 0, 2), (2, 0, 2), (2, 0, 0), (0, 0, 0),
    (0, 2, 2), (0, 0, 2), (0, 0, 0), (0, 2, 0),
    (2, 0, 2), (2, 2, 2), (2, 2, 0), (2, 0, 0));
  { 0x8F5C5C / 0x8F5C60: +Inf as Single bits; 0x8F5C64: sweep epsilon }
  cOctreeInfBits: LongWord = $7F800000;
  cOctreeSweepEpsilon: Single = 0.05;
  cOctreeTwoPi: Extended = 6.283185307179586477;    { 0x4F34D0 }
  cOctreeAngleEpsilon: Extended = 0.005;            { 0x4F34DC }
  cOctreeTriEpsilon: Extended = 0.000001;           { 0x4F41D4 }

var
  vRayMinDistance: Single;     { 0x8F5C5C }
  vSweepMinDistance: Single;   { 0x8F5C60 }

{ ---------------------------------------------------------------------------------------------------------------- }

function Sub_004F33E0(Point, A, B, C: TAffineVector): Boolean;
var
  TotalAngles: Single;
  V1, V2, V3: TAffineVector;
begin
  TotalAngles := 0;
  V1 := Sub_004A2504(Point, A);
  V2 := Sub_004A2504(Point, B);
  V3 := Sub_004A2504(Point, C);
  Sub_004A328C(V1);
  Sub_004A328C(V2);
  Sub_004A328C(V3);
  TotalAngles := TotalAngles + Sub_004A67B8(Sub_004A29D0(V1, V2));
  TotalAngles := TotalAngles + Sub_004A67B8(Sub_004A29D0(V2, V3));
  TotalAngles := TotalAngles + Sub_004A67B8(Sub_004A29D0(V3, V1));
  Result := Abs(TotalAngles - cOctreeTwoPi) <= cOctreeAngleEpsilon;
end;

function Sub_004F34E8(const A, B, P: TAffineVector): TAffineVector;
var
  D, T: Double;
  C, V: TAffineVector;
begin
  Sub_004A2520(P, A, C);
  Sub_004A2520(B, A, V);
  D := Sub_004A31FC(V);
  Sub_004A328C(V);
  T := Sub_004A29D0(V, C);
  if T < 0.0 then
    Result := A
  else if T > D then
    Result := B
  else
  begin
    V[0] := V[0] * T;
    V[1] := V[1] * T;
    V[2] := V[2] * T;
    Result := Sub_004A2338(A, V);
  end;
end;

function Sub_004F35AC(const A, B, C, P: TAffineVector): TAffineVector;
var
  DAB, DBC, DCA: Single;
  RAB, RBC, RCA: TAffineVector;
begin
  RAB := Sub_004F34E8(A, B, P);
  RBC := Sub_004F34E8(B, C, P);
  RCA := Sub_004F34E8(C, A, P);
  DAB := Sub_004A3950(P, RAB);
  DBC := Sub_004A3950(P, RBC);
  DCA := Sub_004A3950(P, RCA);
  if DBC < DAB then
  begin
    if DCA < DBC then
      Result := RCA
    else
      Result := RBC;
  end
  else if DCA < DAB then
    Result := RCA
  else
    Result := RAB;
end;

function Sub_004F3698(const MinB, MaxB: TAffineVector; const Origin, Dir: TVector;
  var Coord: TVector): Boolean;
const
  cRight = 0;
  cLeft = 1;
  cMiddle = 2;
var
  I, WhichPlane: Integer;
  Inside: Boolean;
  Quadrant: array[0..2] of Byte;
  MaxT: array[0..2] of Double;
  CandidatePlane: array[0..2] of Double;
begin
  Inside := True;
  for I := 0 to 2 do
    if Origin[I] < MinB[I] then
    begin
      Quadrant[I] := cLeft;
      CandidatePlane[I] := MinB[I];
      Inside := False;
    end
    else if Origin[I] > MaxB[I] then
    begin
      Quadrant[I] := cRight;
      CandidatePlane[I] := MaxB[I];
      Inside := False;
    end
    else
      Quadrant[I] := cMiddle;
  if Inside then
  begin
    Sub_004A229C(Coord, Origin);
    Result := True;
    Exit;
  end;
  for I := 0 to 2 do
    if (Quadrant[I] <> cMiddle) and (Dir[I] <> 0) then
      MaxT[I] := (CandidatePlane[I] - Origin[I]) / Dir[I]
    else
      MaxT[I] := -1;
  WhichPlane := 0;
  for I := 1 to 2 do
    if MaxT[WhichPlane] < MaxT[I] then
      WhichPlane := I;
  if MaxT[WhichPlane] < 0 then
  begin
    Result := False;
    Exit;
  end;
  for I := 0 to 2 do
    if WhichPlane <> I then
    begin
      Coord[I] := Origin[I] + MaxT[WhichPlane] * Dir[I];
      if (Coord[I] < MinB[I]) or (Coord[I] > MaxB[I]) then
      begin
        Result := False;
        Exit;
      end;
    end
    else
      Coord[I] := CandidatePlane[I];
  Result := True;
end;

function Sub_004F3C14(const N, V0, V1, V2, U0, U1, U2: TAffineVector): Integer;
var
  A: TAffineVector;
  I0, I1: ShortInt;

  { 0x4F39F8 }
  function EdgeAgainstTriEdges(const V0, V1, U0, U1, U2: TAffineVector): Integer;
  var
    Ax, Ay, Bx, By, Cx, Cy, E, D, F: Single;

    { 0x4F382C }
    function EdgeEdgeTest(const V0, U0, U1: TAffineVector): Integer;
    begin
      Result := 0;
      Bx := U0[I0] - U1[I0];
      By := U0[I1] - U1[I1];
      Cx := V0[I0] - U0[I0];
      Cy := V0[I1] - U0[I1];
      F := Ay * Bx - Ax * By;
      D := By * Cx - Bx * Cy;
      if ((F > 0) and (D >= 0) and (D <= F)) or ((F < 0) and (D <= 0) and (D >= F)) then
      begin
        E := Ax * Cy - Ay * Cx;
        if F > 0 then
        begin
          if (E >= 0) and (E <= F) then
            Result := 1;
        end
        else if (E <= 0) and (E >= F) then
          Result := 1;
      end;
    end;

  begin
    Ax := V1[I0] - V0[I0];
    Ay := V1[I1] - V0[I1];
    Result := EdgeEdgeTest(V0, U0, U1);
    if Result = 1 then
      Exit;
    Result := EdgeEdgeTest(V0, U1, U2);
    if Result = 1 then
      Exit;
    Result := EdgeEdgeTest(V0, U2, U0);
  end;

  { 0x4F3A6C }
  function PointInTri(const V0, U0, U1, U2: TAffineVector): Integer;
  var
    A, B, C, D0, D1, D2: Single;
  begin
    Result := 0;
    A := U1[I1] - U0[I1];
    B := -(U1[I0] - U0[I0]);
    C := -A * U0[I0] - B * U0[I1];
    D0 := A * V0[I0] + B * V0[I1] + C;
    A := U2[I1] - U1[I1];
    B := -(U2[I0] - U1[I0]);
    C := -A * U1[I0] - B * U1[I1];
    D1 := A * V0[I0] + B * V0[I1] + C;
    A := U0[I1] - U2[I1];
    B := -(U0[I0] - U2[I0]);
    C := -A * U2[I0] - B * U2[I1];
    D2 := A * V0[I0] + B * V0[I1] + C;
    if D0 * D1 > 0.0 then
      if D0 * D2 > 0.0 then
        Result := 1;
  end;

begin
  A[0] := Abs(N[0]);
  A[1] := Abs(N[1]);
  A[2] := Abs(N[2]);
  if A[0] > A[1] then
  begin
    if A[0] > A[2] then
    begin
      I0 := 1;
      I1 := 2;
    end
    else
    begin
      I0 := 0;
      I1 := 1;
    end;
  end
  else if A[2] > A[1] then
  begin
    I0 := 0;
    I1 := 1;
  end
  else
  begin
    I0 := 0;
    I1 := 2;
  end;
  Result := EdgeAgainstTriEdges(V0, V1, U0, U1, U2);
  if Result = 1 then
    Exit;
  Result := EdgeAgainstTriEdges(V1, V2, U0, U1, U2);
  if Result = 1 then
    Exit;
  Result := EdgeAgainstTriEdges(V2, V0, U0, U1, U2);
  if Result = 1 then
    Exit;
  Result := PointInTri(V0, U0, U1, U2);
  if Result = 1 then
    Exit;
  Result := PointInTri(U0, V0, V1, V2);
end;

function Sub_004F3E98(const V0, V1, V2, U0, U1, U2: TAffineVector): Integer;
var
  E1, E2, N1, N2, D: TAffineVector;
  D1, D2: Single;
  Du0, Du1, Du2, Dv0, Dv1, Dv2: Single;
  Isect1: array[0..1] of Single;
  Isect2: array[0..1] of Single;
  Du0du1, Du0du2, Dv0dv1, Dv0dv2: Single;
  Index: ShortInt;
  Vp0, Vp1, Vp2, Up0, Up1, Up2: Single;
  B, C, Max: Single;

  { 0x4F3D0C }
  procedure Isect(VV0, VV1, VV2, D0, D1, D2: Single; var Isect0, Isect1: Single);
  begin
    Isect0 := VV0 + (VV1 - VV0) * D0 / (D0 - D1);
    Isect1 := VV0 + (VV2 - VV0) * D0 / (D0 - D2);
  end;

  { 0x4F3D44 }
  function ComputeIntervals(VV0, VV1, VV2, D0, D1, D2, D0D1, D0D2: Single; var Isect0, Isect1: Single): Integer;
  begin
    Result := 0;
    if D0D1 > 0.0 then
      Isect(VV2, VV0, VV1, D2, D0, D1, Isect0, Isect1)
    else if D0D2 > 0.0 then
      Isect(VV1, VV0, VV2, D1, D0, D2, Isect0, Isect1)
    else if (D1 * D2 > 0.0) or (D0 <> 0.0) then
      Isect(VV0, VV1, VV2, D0, D1, D2, Isect0, Isect1)
    else if D1 <> 0.0 then
      Isect(VV1, VV0, VV2, D1, D0, D2, Isect0, Isect1)
    else if D2 <> 0.0 then
      Isect(VV2, VV0, VV1, D2, D0, D1, Isect0, Isect1)
    else
      Result := Sub_004F3C14(N1, V0, V1, V2, U0, U1, U2);
  end;

  { 0x4F3E78 }
  procedure Sort(var A: Single; var B: Single);
  var
    C: Single;
  begin
    if A > B then
    begin
      C := A;
      A := B;
      B := C;
    end;
  end;

begin
  E1 := Sub_004A2504(V1, V0);
  E2 := Sub_004A2504(V2, V0);
  N1 := Sub_004A2A60(E1, E2);
  D1 := -Sub_004A29D0(N1, V0);
  Du0 := Sub_004A29D0(N1, U0) + D1;
  Du1 := Sub_004A29D0(N1, U1) + D1;
  Du2 := Sub_004A29D0(N1, U2) + D1;
  if Abs(Du0) < cOctreeTriEpsilon then
    Du0 := 0.0;
  if Abs(Du1) < cOctreeTriEpsilon then
    Du1 := 0.0;
  if Abs(Du2) < cOctreeTriEpsilon then
    Du2 := 0.0;
  Du0du1 := Du0 * Du1;
  Du0du2 := Du0 * Du2;
  if (Du0du1 > 0.0) and (Du0du2 > 0.0) then
  begin
    Result := 0;
    Exit;
  end;
  E1 := Sub_004A2504(U1, U0);
  E2 := Sub_004A2504(U2, U0);
  N2 := Sub_004A2A60(E1, E2);
  D2 := -Sub_004A29D0(N2, U0);
  Dv0 := Sub_004A29D0(N2, V0) + D2;
  Dv1 := Sub_004A29D0(N2, V1) + D2;
  Dv2 := Sub_004A29D0(N2, V2) + D2;
  if Abs(Dv0) < cOctreeTriEpsilon then
    Dv0 := 0.0;
  if Abs(Dv1) < cOctreeTriEpsilon then
    Dv1 := 0.0;
  if Abs(Dv2) < cOctreeTriEpsilon then
    Dv2 := 0.0;
  Dv0dv1 := Dv0 * Dv1;
  Dv0dv2 := Dv0 * Dv2;
  if (Dv0dv1 > 0.0) and (Dv0dv2 > 0.0) then
  begin
    Result := 0;
    Exit;
  end;
  D := Sub_004A2A60(N1, N2);
  Max := Abs(D[0]);
  Index := 0;
  B := Abs(D[1]);
  C := Abs(D[2]);
  if B > Max then
  begin
    Max := B;
    Index := 1;
  end;
  if C > Max then
    Index := 2;
  Vp0 := V0[Index];
  Vp1 := V1[Index];
  Vp2 := V2[Index];
  Up0 := U0[Index];
  Up1 := U1[Index];
  Up2 := U2[Index];
  ComputeIntervals(Vp0, Vp1, Vp2, Dv0, Dv1, Dv2, Dv0dv1, Dv0dv2, Isect1[0], Isect1[1]);
  ComputeIntervals(Up0, Up1, Up2, Du0, Du1, Du2, Du0du1, Du0du2, Isect2[0], Isect2[1]);
  Sort(Isect1[0], Isect1[1]);
  Sort(Isect2[0], Isect2[1]);
  if (Isect1[1] < Isect2[0]) or (Isect2[1] < Isect1[0]) then
    Result := 0
  else
    Result := 1;
end;

{ ---------------------------------------------------------------------------------------------------------------- }
{ TOctree }

destructor TOctree.Destroy;
begin
  Sub_004F4248;
  inherited Destroy;
end;

procedure TOctree.Sub_004F4248;

  { 0x4F4210 }
  procedure DeleteNode(var ANode: POctreeNode);
  var
    I: Integer;
  begin
    if ANode = nil then
      Exit;
    for I := 0 to 7 do
      DeleteNode(ANode^.ChildArray[I]);
    Dispose(ANode);
  end;

begin
  DeleteNode(RootNode);
  RootNode := nil;
  TriangleFiler.Free;
  TriangleFiler := nil;
end;

procedure TOctree.Sub_004F4270(ADepth: Integer);
begin
  MaxLevel := ADepth;
  Sub_004F44D8(RootNode, 0);
end;

procedure TOctree.Sub_004F4280(AIndex: Integer);
var
  I, L: Integer;
  Node: POctreeNode;
begin
  for I := 0 to vOctreeResultNodes.Count - 1 do
  begin
    Node := POctreeNode(vOctreeResultNodes[I]);
    L := Length(Node^.TriArray);
    SetLength(Node^.TriArray, L + 1);
    Node^.TriArray[L] := AIndex;
  end;
end;

procedure TOctree.Sub_004F42EC;
var
  I: Integer;
begin
  TriCountMesh := TriangleFiler.Count div 3;
  I := 0;
  while I < TriangleFiler.Count do
  begin
    Sub_004F48F0(RootNode, TriangleFiler.List^[I], TriangleFiler.List^[I + 1], TriangleFiler.List^[I + 2]);
    if vOctreeResultNodes.Count > 0 then
    begin
      Sub_004F4280(I);
      Inc(TriCountOctree);
    end;
    Inc(I, 3);
  end;
end;

function TOctree.Sub_004F4354(AMin, AMax: Single): Single;
begin
  Result := AMax / 2 + AMin / 2;
end;

function TOctree.Sub_004F437C(const AFlags: array of Byte; AParent: POctreeNode): TAffineVector;
var
  EMin, EMax: TAffineVector;
  N: Integer;
begin
  EMin := AParent^.MinExtent;
  EMax := AParent^.MaxExtent;
  for N := 0 to 2 do
    case AFlags[N] of
      0: Result[N] := EMin[N];
      1: Result[N] := Sub_004F4354(EMin[N], EMax[N]);
      2: Result[N] := EMax[N];
    end;
end;

procedure TOctree.Sub_004F4410(const AWorldMinExt, AWorldMaxExt: TAffineVector; ATriList: TAffineVectorList;
  const ATreeDepth: Integer);
var
  N: Integer;
  NewNode: POctreeNode;
begin
  WorldMinExtent := AWorldMinExt;
  WorldMaxExtent := AWorldMaxExt;
  if TriangleFiler = nil then
    TriangleFiler := TAffineVectorList.Create;
  TriangleFiler.Assign(ATriList);
  New(NewNode);
  NewNode^.MinExtent := AWorldMinExt;
  NewNode^.MaxExtent := AWorldMaxExt;
  NewNode^.TriArray := nil;
  for N := 0 to 7 do
    NewNode^.ChildArray[N] := nil;
  RootNode := NewNode;
  NodeCount := 0;
  Sub_004F4270(ATreeDepth);
  Sub_004F42EC;
end;

procedure TOctree.Sub_004F44D8(ANode: POctreeNode; ADepth: Integer);
var
  I, J: Integer;
  NewNode: POctreeNode;
  Kids: array[0..7] of POctreeNode;
begin
  if MaxLevel > ADepth then
  begin
    for I := 0 to 7 do
    begin
      Inc(NodeCount);
      New(NewNode);
      Kids[I] := NewNode;
      NewNode^.MinExtent := Sub_004F437C(cOctreeFlagMin[I], ANode);
      NewNode^.MaxExtent := Sub_004F437C(cOctreeFlagMax[I], ANode);
      NewNode^.TriArray := nil;
      for J := 0 to 7 do
        NewNode^.ChildArray[J] := nil;
      ANode^.ChildArray[I] := NewNode;
    end;
    for I := 0 to 7 do
      Sub_004F44D8(Kids[I], ADepth + 1);
  end;
end;

function TOctree.Sub_004F45EC(const AMin, AMax, APoint: TAffineVector): Boolean;
begin
  Result := (APoint[0] >= AMin[0]) and (APoint[1] >= AMin[1]) and (APoint[2] >= AMin[2])
    and (APoint[0] <= AMax[0]) and (APoint[1] <= AMax[1]) and (APoint[2] <= AMax[2]);
end;

function TOctree.Sub_004F463C(const AMinExtent, AMaxExtent: TAffineVector; const C: TVector;
  ARadius: Single): Boolean;
var
  S, D: Single;
  I: Integer;
begin
  D := 0;
  for I := 0 to 2 do
    if C[I] < AMinExtent[I] then
    begin
      S := C[I] - AMinExtent[I];
      D := D + S * S;
    end
    else if C[I] > AMaxExtent[I] then
    begin
      S := C[I] - AMaxExtent[I];
      D := D + S * S;
    end;
  Result := D <= ARadius * ARadius;
end;

procedure TOctree.Sub_004F46C4(ANode: POctreeNode; const P: TVector; ARadius: Single);
begin
  vOctreeResultNodes.Count := 0;
  Sub_004F46F4(ANode, P, ARadius);
end;

procedure TOctree.Sub_004F46F4(ANode: POctreeNode; const P: TVector; ARadius: Single);
var
  N: Integer;
begin
  if Sub_004F463C(ANode^.MinExtent, ANode^.MaxExtent, P, ARadius) then
    if ANode^.ChildArray[0] <> nil then
      for N := 0 to 7 do
        Sub_004F46F4(ANode^.ChildArray[N], P, ARadius)
    else
      vOctreeResultNodes.Add(ANode);
end;

procedure TOctree.Sub_004F4750(ANode: POctreeNode; const P, V: TVector);
begin
  vOctreeResultNodes.Count := 0;
  Sub_004F4780(ANode, P, V);
end;

procedure TOctree.Sub_004F4780(ANode: POctreeNode; const P, V: TVector);
var
  N: Integer;
  Coord: TVector;
begin
  if Sub_004F3698(ANode^.MinExtent, ANode^.MaxExtent, P, V, Coord) then
    if ANode^.ChildArray[0] <> nil then
      for N := 0 to 7 do
        Sub_004F4780(ANode^.ChildArray[N], P, V)
    else
      vOctreeResultNodes.Add(ANode);
end;

function TOctree.Sub_004F47E0(const AMinExtent, AMaxExtent, V1, V2, V3: TAffineVector): Boolean;
var
  F0, F1, F2, F3: TAffineVector;
  N, O, P: Integer;
  Face: array[0..3] of TAffineVector;
begin
  Result := False;
  for N := 0 to 5 do
  begin
    for O := 0 to 3 do
      for P := 0 to 2 do
        if cOctreeFlagFaces[O + N * 4, P] = 0 then
          Face[O, P] := AMinExtent[P]
        else
          Face[O, P] := AMaxExtent[P];
    F0 := Face[0];
    F1 := Face[1];
    F2 := Face[2];
    F3 := Face[3];
    if Sub_004F3E98(V1, V2, V3, F0, F1, F2) = 1 then
      Result := True
    else if Sub_004F3E98(V1, V2, V3, F2, F3, F0) = 1 then
      Result := True
    else
      Result := False;
    if Result then
      Exit;
  end;
end;

procedure TOctree.Sub_004F48F0(ANode: POctreeNode; const V1, V2, V3: TAffineVector);
begin
  vOctreeResultNodes.Count := 0;
  Sub_004F4924(ANode, V1, V2, V3);
end;

procedure TOctree.Sub_004F4924(ANode: POctreeNode; const V1, V2, V3: TAffineVector);
var
  M: Integer;
begin
  if Sub_004F47E0(ANode^.MinExtent, ANode^.MaxExtent, V1, V2, V3)
    or Sub_004F45EC(ANode^.MinExtent, ANode^.MaxExtent, V1)
    or Sub_004F45EC(ANode^.MinExtent, ANode^.MaxExtent, V2)
    or Sub_004F45EC(ANode^.MinExtent, ANode^.MaxExtent, V3) then
    if ANode^.ChildArray[0] <> nil then
      for M := 0 to 7 do
        Sub_004F4924(ANode^.ChildArray[M], V1, V2, V3)
    else
      vOctreeResultNodes.Add(ANode);
end;

function TOctree.Sub_004F49C4(const ARayStart, ARayVector: TVector; AIntersectPoint, AIntersectNormal: PVector;
  ATriangleInfo: POctreeTriangleInfo): Boolean;
var
  I, T, K: Integer;
  D, MinD: Single;
  P: POctreeNode;
  IPoint, INormal: TVector;
begin
  Sub_004F4750(RootNode, ARayStart, ARayVector);
  if vOctreeResultNodes.Count = 0 then
  begin
    Result := False;
    Exit;
  end;
  MinD := vRayMinDistance;
  for I := 0 to vOctreeResultNodes.Count - 1 do
  begin
    P := POctreeNode(vOctreeResultNodes[I]);
    for T := 0 to High(P^.TriArray) do
    begin
      K := P^.TriArray[T];
      if Sub_004A758C(ARayStart, ARayVector, TriangleFiler.List^[K], TriangleFiler.List^[K + 1],
        TriangleFiler.List^[K + 2], @IPoint, @INormal) then
      begin
        D := Sub_004A396C(ARayStart, IPoint);
        if D < MinD then
        begin
          MinD := D;
          if AIntersectPoint <> nil then
            AIntersectPoint^ := IPoint;
          if AIntersectNormal <> nil then
            AIntersectNormal^ := INormal;
          if ATriangleInfo <> nil then
          begin
            ATriangleInfo^.Index := K;
            ATriangleInfo^.Vertex[0] := TriangleFiler.List^[K];
            ATriangleInfo^.Vertex[1] := TriangleFiler.List^[K + 1];
            ATriangleInfo^.Vertex[2] := TriangleFiler.List^[K + 2];
          end;
        end;
      end;
    end;
  end;
  Result := MinD <> vRayMinDistance;
end;

function TOctree.Sub_004F4B74(const ARayStart, ARayVector: TVector; const AVelocity, ARadius: Single;
  AIntersectPoint, AIntersectNormal: PVector): Boolean;
var
  I, T, K: Integer;
  MinD2, Sd2, Radius2: Single;
  DistanceToTravel, DistanceToTravelMinusRadius2: Single;
  P: POctreeNode;
  PNormal: TAffineVector;
  PNormal4, NegPNormal4: TVector;
  SIPoint, SIPoint2: TVector;
  PIPoint, PolyIPoint: TVector;
  NegVelocity: TVector;
  DirectHit: Boolean;
  P1, P2, P3: PAffineVector;
begin
  Result := False;
  if (AVelocity = 0) or NotTrue(Sub_004A3278(ARayVector) > 0) then
    Exit;
  DistanceToTravel := AVelocity + ARadius + cOctreeSweepEpsilon;
  DistanceToTravelMinusRadius2 := Sqr(AVelocity + cOctreeSweepEpsilon);
  Radius2 := Sqr(ARadius);
  Sub_004F46C4(RootNode, ARayStart, DistanceToTravel);
  if vOctreeResultNodes.Count = 0 then
    Exit;
  Sub_004A36F8(ARayVector, -AVelocity / Sub_004A3224(ARayVector), NegVelocity);
  MinD2 := vSweepMinDistance;
  for I := 0 to vOctreeResultNodes.Count - 1 do
  begin
    P := POctreeNode(vOctreeResultNodes[I]);
    for T := 0 to High(P^.TriArray) do
    begin
      K := P^.TriArray[T];
      P1 := @TriangleFiler.List^[K];
      P2 := @TriangleFiler.List^[K + 1];
      P3 := @TriangleFiler.List^[K + 2];
      Sub_004A5654(P1^, P2^, P3^, PNormal);
      if Sub_004A29D0(PNormal, PAffineVector(@ARayVector)^) > 0.0 then
        Continue;
      Sub_004A35D4(PNormal, ARadius);
      Sub_004A230C(PNormal4, PNormal);
      NegPNormal4 := Sub_004A357C(PNormal4);
      if Sub_004A74DC(ARayStart, NegPNormal4, Sub_004A21C8(P1^, 0), PNormal4, @PIPoint) then
      begin
        DirectHit := False;
        Sd2 := Sub_004A396C(ARayStart, PIPoint);
        if Sd2 > Radius2 then
        begin
          Sub_004A229C(SIPoint, Sub_004A257C(ARayStart, PNormal4));
          Sub_004A74DC(SIPoint, ARayVector, Sub_004A21C8(P1^, 0), PNormal4, @PIPoint);
          if Sub_004A758C(SIPoint, ARayVector, P1^, P2^, P3^, @PolyIPoint, @PNormal4) then
          begin
            Sd2 := Sub_004A396C(SIPoint, PolyIPoint);
            DirectHit := True;
          end;
        end;
        if not DirectHit then
        begin
          if not Sub_004F33E0(Sub_004A215C(PIPoint), P1^, P2^, P3^) then
            Sub_004A227C(PolyIPoint, Sub_004F35AC(P1^, P2^, P3^, PAffineVector(@PIPoint)^), 1)
          else
            PolyIPoint := PIPoint;
          if Sub_004A396C(PolyIPoint, ARayStart) > Radius2 then
          begin
            if Sub_004A76EC(PolyIPoint, Sub_004A34A0(NegVelocity), ARayStart, ARadius, SIPoint, SIPoint2) = 0 then
              Continue;
            Sd2 := Sub_004A396C(SIPoint, PolyIPoint);
          end
          else
            Sd2 := 0;
        end;
        if Sd2 <= DistanceToTravelMinusRadius2 then
        begin
          Result := True;
          if Sd2 < MinD2 then
          begin
            MinD2 := Sd2;
            if AIntersectPoint <> nil then
              AIntersectPoint^ := PolyIPoint;
            if AIntersectNormal <> nil then
              AIntersectNormal^ := PNormal4;
            if Sd2 = 0 then
              Exit;
          end;
        end;
      end;
    end;
  end;
end;

initialization
  vRayMinDistance := PSingle(@cOctreeInfBits)^;
  vSweepMinDistance := PSingle(@cOctreeInfBits)^;
  vOctreeResultNodes := TList.Create;
  vOctreeResultNodes.Capacity := $200;

finalization
  vOctreeResultNodes.Free;

end.
