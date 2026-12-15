unit XViewFrustum;

interface

uses OSWVectorTypes, OSWGeometryBB, Classes, OSWGeometry, OSWVectorLists, XMath, Math;

type
  TXLinearMatrix = array[0..15] of Single;
  TFrustumQuad = TQuad;
  TXFrustumBases = record // @size $60
    NearQuad: TFrustumQuad; // @offset $00
    FarQuad: TFrustumQuad; // @offset $30
  end;
  TFrustumVertices = array[0..7] of TVector3f;
  PFrustumVertices = ^TFrustumVertices;
  TFrustumSides = array[0..1] of TFrustumQuad;
  PFrustumSides = ^TFrustumSides;
  TXFrustumSide = (fsRight, fsLeft, fsBottom, fsTop, fsBack, fsFront); // @size $01
  TXFrustumArray = array[TXFrustumSide] of TVector4f;

  TXVector3fList = class(TAffineVectorList) // @size $28
  public
    function Add(const Value: TVector3f): Integer; reintroduce; // @addr $82AA94
  end;

  TXViewFrustum = class(TObject) // @size $13C
  protected
    FPlanes: TXFrustumArray; // @offset $04
    FCorners: TFrustumVertices; // @offset $64
    FCullCorners: TFrustumVertices; // @offset $C4
    FSlicePoints: TXVector3fList; // @offset $124
    FCullSlicePoints: TXVector3fList; // @offset $128
    FSliceHeight: Single; // @offset $12C
    FDepthScale: Single; // @offset $130
    FViewportWidth: Integer; // @offset $134
    FViewportHeight: Integer; // @offset $138
  public
    procedure Assign(Source: TXViewFrustum); // @unbound
    procedure BuildViewShadowedQuadrangle(var Quad: TXQuadrangle; MinHeight, MaxHeight: Single; const Clipping: TRenderContextClippingInfo); // @unbound
    procedure BuildViewQuadrangle(var Quad: TXQuadrangle; const Clipping: TRenderContextClippingInfo); // @unbound
    procedure NormalizePlane(Side: TXFrustumSide); // @unbound
    function GetMaxHeight: Single; // @unbound
    function GetMinHeight: Single; // @unbound
    function ViewQuadrangle: TXQuadrangle; overload; // @unbound
    function ViewShadowedQuadrangle: TXQuadrangle; overload; // @unbound
    function QuadratInFrustumEx(X, Z, Y0, Y1, Y2, Y3: Single): Boolean; // @unbound
    function QuadratInFrustum(X, Z, Y0, Y1, Y2, Y3: Single): Boolean; // @unbound
    function BoundingBoxInFrustum(const Minimum, Maximum: TVector3f): Boolean; // @unbound
    procedure BoundingRectangle(const Quad: TXQuadrangle; var Bounds: TXFloatRect); overload; // @unbound
    function BoundingRectangle(const Quad: TXQuadrangle): TXFloatRect; overload; // @unbound

    constructor Create; // @addr $82AAB4
    destructor Destroy; override; // @addr $82AB38
    property SliceHeight: Single read FSliceHeight write FSliceHeight;
    property Corners: TFrustumVertices read FCorners;
    property CullCorners: TFrustumVertices read FCullCorners;
    function GetTopHeight: Single; // @addr $82B75C
    function GetBottomHeight: Single; // @addr $82B850
    procedure BuildSpaceViewQuadrangle(var Quad: TFrustumQuad; Height1, Height2: Single); overload; // @addr $82B518 @identity BetweenHeights
    procedure BuildSpaceViewQuadrangle(var Quad: TFrustumQuad; Height1, Height2, Height3: Single); overload; // @addr $82B594 @identity AcrossThreeHeights
    procedure BuildSpaceViewQuadrangle(var Quad: TFrustumQuad; Height1, Height2, Height3, Height4: Single); overload; // @addr $82B65C @identity AcrossFourHeights
    function PointInFrustum(X, Y, Z: Single): Boolean; // @addr $82AB74
    procedure SetPlaneWidth(Value: Integer); // @addr $82ABC8
    procedure SetPlaneHeight(Value: Integer); // @addr $82ABD4
    property PlaneWidth: Integer read FViewportWidth write SetPlaneWidth;
    property PlaneHeight: Integer read FViewportHeight write SetPlaneHeight;
    procedure ClearFrustum; // @addr $82ABE0
    procedure CalculateFrustum(const ModelView, Projection: TMatrix4f); // @addr $82AC38
    procedure CalculateFrustumBases; // @addr $82AD50
    procedure CalculateIntersectionList; // @addr $82AF2C
    procedure CalculateShadowedIntersectionList; // @addr $82B1F0
    procedure ViewQuadrangle(var Quad: TFrustumQuad); overload; // @addr $82B4D0
    procedure ViewShadowedQuadrangle(var Quad: TFrustumQuad); overload; // @addr $82B4F4
    function HorizontalPlane: TVector4f; // @addr $82AF0C @ida "void __usercall $name(void *Self@<eax>, float *Result@<edx>);"
  end;

procedure BoundingTSMRectBox(Direction: TVector3f; NearQuad, FarQuad: TXQuadrangle; Depth: Single; var Eye, Center, Up: TVector3f; var HalfWidth, HalfHeight: Single); // @unbound @ida "void __userpurge $name(float *Direction@<eax>, float *NearQuad@<edx>, float *FarQuad@<ecx>, float Depth@<^20>, float *Eye@<^16>, float *Center@<^12>, float *Up@<^8>, float *HalfWidth@<^4>, float *HalfHeight@<^0>);"
procedure BoundingRectBox(Direction: TVector3f; Quad: TXQuadrangle; Depth: Single;
  var Eye, Center, Up: TVector3f; var HalfWidth, HalfHeight: Single); // @unbound
procedure NewBoundingTSMRectBox(Direction: TVector3f; NearQuad, FarQuad: TXQuadrangle; Depth: Single; var Eye, Center, Up: TVector3f; var HalfWidth, HalfHeight: Single); // @addr $828914 @ida "void __userpurge $name(float *Direction@<eax>, float *NearQuad@<edx>, float *FarQuad@<ecx>, float Depth@<^20>, float *Eye@<^16>, float *Center@<^12>, float *Up@<^8>, float *HalfWidth@<^4>, float *HalfHeight@<^0>);"
procedure GetQuadrangleExtents(const Quad: TFrustumQuad; var Minimum, Maximum: TVector3f); // @addr $828E3C
function IsRectangle(const Quad: TFrustumQuad): Boolean; // @addr $828EF4
function PlanePoint(const Plane: TVector4f): TVector3f; // @addr $82A748 @ida "void __usercall $name(const float *Plane@<eax>, float *Result@<edx>);"

const
  Epsilon: Single = 1e-10; // @addr $8FA714

function IsPointInHull(const A, B, C, D: TVector3f; X, Z: Single): Boolean; // @addr $828FC0
function QuadrangleRectIntersect(const Quad: TFrustumQuad; X1, X2, Z1, Z2: Single; var FullyInside: Boolean): Boolean; // @addr $829120

function CastLinePlaneIntersect(const A, B: TVector3f; const Plane: TVector4f; var Point: TVector3f): Boolean; // @addr $82A7B4
procedure MakeHull(Points: TXVector3fList; var Quad: TFrustumQuad); // @addr $82A898

function QuadrangleHull(const A, B: TFrustumQuad): TFrustumQuad; // @addr $829FC0 @ida "void __usercall $name(const float *A@<eax>, const float *B@<edx>, float *Result@<ecx>);"

function RectangleHull(const First, Second: TFrustumQuad): TFrustumQuad; // @addr $82943C @ida "void __usercall $name(const float *First@<eax>, const float *Second@<edx>, float *Result@<ecx>);"

implementation

function VectorLength(V: TVector2f): Single; overload; // @unbound
begin
  Result := Sqrt(Sqr(V[0]) + Sqr(V[1]));
end;

function Collinear(A, B: TVector2f): Boolean; // @unbound
var
  Length: Single;
begin
  Length := VectorLength(A);
  A[0] := Abs(A[0] / Length);
  A[1] := Abs(A[1] / Length);
  Length := VectorLength(B);
  B[0] := Abs(B[0] / Length);
  B[1] := Abs(B[1] / Length);
  Result := (A[0] - B[0]) + (A[1] - B[1]) < 1e-6;
end;

function Distance(A, B: TVector2f): Single; overload; // @unbound @identity Vector2f
begin
  Result := Sqrt(Sqr(A[0] - B[0]) + Sqr(A[1] - B[1]));
end;

function Distance(A, B: TVector3f): Single; overload; // @unbound @identity Vector3f
begin
  Result := Sqrt(Sqr(A[0] - B[0]) + Sqr(A[1] - B[1]) + Sqr(A[2] - B[2]));
end;

function DistanceToLine(A, B, C: Single; Point: TVector2f): Single; // @unbound
begin
  Result := (A * Point[0] + B * Point[1] + C) / Sqrt(Sqr(A) + Sqr(B));
end;

function NormalToLine(A, B, C: Single): TVector2f; // @unbound
begin
  Result[0] := -B;
  Result[1] := A;
end;

function BoundingRect(Quad: TXQuadrangle): TXQuadrangle; // @unbound
var
  Points, Edges: array[0..3] of TVector2f;
  Normal: TVector2f;
  NormalLength, A, B, C, UnreferencedDistance, MinDistance, MaxDistance, SignedDistance: Single;
  I, First, Second: Byte;
begin
  for I := 0 to 3 do
  begin
    Points[I][0] := Quad[I][0];
    Points[I][1] := Quad[I][2];
  end;
  for I := 0 to 3 do
  begin
    Edges[I][0] := Points[(I + 1) mod 4][0] - Points[I][0];
    Edges[I][1] := Points[(I + 1) mod 4][1] - Points[I][1];
  end;
  if Collinear(Edges[0], Edges[2]) then
  begin
    if VectorLength(Edges[0]) > VectorLength(Edges[2]) then
    begin
      First := 0;
      Second := 1;
    end
    else
    begin
      First := 2;
      Second := 3;
    end;
  end
  else if VectorLength(Edges[1]) > VectorLength(Edges[3]) then
  begin
    First := 1;
    Second := 2;
  end
  else
  begin
    First := 3;
    Second := 0;
  end;
  A := -(Points[First][1] - Points[Second][1]);
  B := Points[First][0] - Points[Second][0];
  C := -(A * Points[First][0] + B * Points[First][1]);
  MinDistance := 0;
  MaxDistance := 0;
  for I := 0 to 3 do
  begin
    SignedDistance := DistanceToLine(A, B, C, Points[I]);
    if SignedDistance < MinDistance then MinDistance := SignedDistance;
    if SignedDistance > MaxDistance then MaxDistance := SignedDistance;
  end;
  Normal := NormalToLine(A, B, C);
  NormalLength := Sqrt(Sqr(Normal[0]) + Sqr(Normal[1]));
  Normal[0] := Normal[0] / NormalLength;
  Normal[1] := Normal[1] / NormalLength;
  Result[0] := NullVector;
  Result[1] := NullVector;
  Result[2] := NullVector;
  Result[3] := NullVector;
  Result[0][0] := Points[First][0] + Normal[0] * MinDistance;
  Result[0][2] := Points[First][1] + Normal[1] * MinDistance;
  Result[1][0] := Points[Second][0] + Normal[0] * MinDistance;
  Result[1][2] := Points[Second][1] + Normal[1] * MinDistance;
  Result[2][0] := Points[Second][0] + Normal[0] * MaxDistance;
  Result[2][2] := Points[Second][1] + Normal[1] * MaxDistance;
  Result[3][0] := Points[First][0] + Normal[0] * MaxDistance;
  Result[3][2] := Points[First][1] + Normal[1] * MaxDistance;
end;

function TrapBoundTrap(Quad: TXQuadrangle): TXQuadrangle; // @unbound
var
  Edge01, Edge23, Projection, Perpendicular, Edge12, Edge30, Opposite, Corner: TVector3f;
  Cosine, Difference, FirstLength, SecondLength: Single;
  I: Integer;
begin
  for I := 0 to 3 do Result[I] := Quad[I];
  Edge01 := VectorSubtract(Quad[0], Quad[1]);
  Edge12 := VectorSubtract(Quad[1], Quad[2]);
  Edge23 := VectorSubtract(Quad[2], Quad[3]);
  Edge30 := VectorSubtract(Quad[3], Quad[0]);
  FirstLength := OSWGeometry.VectorLength(VectorSubtract(Quad[0], Quad[1]));
  SecondLength := OSWGeometry.VectorLength(VectorSubtract(Quad[2], Quad[3]));
  Cosine := VectorAngleCosine(VectorSubtract(Quad[0], Quad[1]), VectorSubtract(Quad[2], Quad[3]));
  if (FirstLength > SecondLength) and (Cosine < -0.99) then
  begin
    if OSWGeometry.VectorLength(Edge12) > OSWGeometry.VectorLength(Edge30) then
    begin
      Cosine := VectorAngleCosine(Edge01, Edge12);
      Cosine := Abs(Cosine);
      Projection := VectorScale(Edge01, -OSWGeometry.VectorLength(Edge12) * Cosine / OSWGeometry.VectorLength(Edge01));
      ScaleVector(Projection, 1);
      Perpendicular := VectorSubtract(Edge12, Projection);
      Opposite := VectorSubtract(Perpendicular, Projection);
      Corner := VectorAdd(Quad[3], Opposite);
      Result[0] := Corner;
      FirstLength := OSWGeometry.VectorLength(Edge30);
      SecondLength := OSWGeometry.VectorLength(Opposite);
      Cosine := VectorAngleCosine(Projection, Perpendicular);
      if (Abs(Cosine) > 0.001) and (Abs(FirstLength - SecondLength) > 0.001) then
        Corner := Quad[0];
    end
    else
    begin
      Cosine := VectorAngleCosine(Edge01, Edge30);
      Cosine := Abs(Cosine);
      Projection := VectorScale(Edge01, -OSWGeometry.VectorLength(Edge30) * Cosine / OSWGeometry.VectorLength(Edge01));
      ScaleVector(Projection, 1);
      Perpendicular := VectorSubtract(Projection, Edge30);
      Opposite := VectorAdd(Perpendicular, Projection);
      Corner := VectorAdd(Quad[2], Opposite);
      Result[1] := Corner;
      FirstLength := OSWGeometry.VectorLength(Edge30);
      SecondLength := OSWGeometry.VectorLength(Opposite);
      Cosine := VectorAngleCosine(Projection, Perpendicular);
      if (Abs(Cosine) > 0.001) and (Abs(FirstLength - SecondLength) > 0.001) then
        Corner := Quad[0];
    end;
  end;
  Difference := OSWGeometry.VectorLength(VectorSubtract(Result[0], Result[3])) -
                OSWGeometry.VectorLength(VectorSubtract(Result[2], Result[1]));
  if Abs(Difference) > 0.001 then Result[0] := Result[1];
end;

function BoundingTrap(Direction: TVector3f; Quad: TXQuadrangle): TXQuadrangle; // @unbound
var
  UnusedBounds: TXQuadrangle;
  Normal: TVector3f;
  UnusedProjection: TXQuadrangle;
  Projection: TXQuadrangle;
  Cosine: Single;
  UnusedCosine: Single;
begin
  Normal := VectorScale(Direction, -1);
  NormalizeVector(Normal);
  Cosine := VectorAngleCosine(Normal, Quad[0]);
  Projection[0] := VectorSubtract(Quad[0], VectorScale(Normal, OSWGeometry.VectorLength(Quad[0]) * Cosine));
  Cosine := VectorAngleCosine(Normal, Quad[1]);
  Projection[1] := VectorSubtract(Quad[1], VectorScale(Normal, OSWGeometry.VectorLength(Quad[1]) * Cosine));
  Cosine := VectorAngleCosine(Normal, Quad[2]);
  Projection[2] := VectorSubtract(Quad[2], VectorScale(Normal, OSWGeometry.VectorLength(Quad[2]) * Cosine));
  Cosine := VectorAngleCosine(Normal, Quad[3]);
  Projection[3] := VectorSubtract(Quad[3], VectorScale(Normal, OSWGeometry.VectorLength(Quad[3]) * Cosine));
  Result := Projection;
  Result := TrapBoundTrap(Projection);
end;

function TrapBoundingFrustumXY(const NearQuad, FarQuad: TXQuadrangle): TXQuadrangle; // @unbound
var
  SecondNear, SecondFar, FirstNear, FirstFar: TVector3f;
  FarBaseA, FarBaseB, NearBaseA, NearBaseB, Apex: TVector3f;
  RayA, RayB, StartPoint, EndPoint, Axis: TVector3f;
  UnusedPoints: array[0..2] of TVector3f;
  Hull, NearFlat, FarFlat: TXQuadrangle;
  X, Z, Angle: Single;
  I, J, K: Integer;
  HasFirstSide, Valid, Boundary: Boolean;

begin
  SetVector(FirstNear, NullVector);
  SetVector(FirstFar, NullVector);
  SetVector(NearBaseA, NullVector);
  SetVector(NearBaseB, NullVector);
  SetVector(SecondNear, NullVector);
  SetVector(SecondFar, NullVector);
  SetVector(FarBaseA, NullVector);
  SetVector(FarBaseB, NullVector);
  SetVector(Apex, NullVector);
  for I := 0 to 3 do
  begin
    NearFlat[I][0] := NearQuad[I][0];
    NearFlat[I][1] := 0;
    NearFlat[I][2] := NearQuad[I][1];
    FarFlat[I][0] := FarQuad[I][0];
    FarFlat[I][1] := 0;
    FarFlat[I][2] := FarQuad[I][1];
  end;
  X := 1;
  for I := 0 to 3 do
    FarFlat[I] := VectorAdd(NearFlat[I], VectorScale(VectorSubtract(NearFlat[I], FarFlat[I]), -X));
  if AreQuadranglesInside(NearFlat, NearFlat, FarFlat) then
  begin
    Result := FarQuad;
    Exit;
  end;
  HasFirstSide := False;
  for I := 0 to 3 do
  begin
    Boundary := True;
    StartPoint := NearFlat[I];
    EndPoint := FarFlat[I];
    for J := 0 to 3 do
      for K := 0 to 3 do
        if (J <> I) and (K <> I) then
        begin
          if (K <> J) and InfiniteLineIntersection(StartPoint[0], StartPoint[2], EndPoint[0], EndPoint[2],
              NearFlat[J][0], NearFlat[J][2], NearFlat[K][0], NearFlat[K][2], X, Z) and
             not LineIntersectionOutside2(StartPoint[0], StartPoint[2], EndPoint[0], EndPoint[2],
              NearFlat[J][0], NearFlat[J][2], NearFlat[K][0], NearFlat[K][2], X, Z) then Boundary := False;
          if (K <> J) and InfiniteLineIntersection(StartPoint[0], StartPoint[2], EndPoint[0], EndPoint[2],
              FarFlat[J][0], FarFlat[J][2], FarFlat[K][0], FarFlat[K][2], X, Z) and
             not LineIntersectionOutside2(StartPoint[0], StartPoint[2], EndPoint[0], EndPoint[2],
              FarFlat[J][0], FarFlat[J][2], FarFlat[K][0], FarFlat[K][2], X, Z) then Boundary := False;
          if InfiniteLineIntersection(StartPoint[0], StartPoint[2], EndPoint[0], EndPoint[2],
              FarFlat[J][0], FarFlat[J][2], NearFlat[K][0], NearFlat[K][2], X, Z) and
             not LineIntersectionOutside2(StartPoint[0], StartPoint[2], EndPoint[0], EndPoint[2],
              FarFlat[J][0], FarFlat[J][2], NearFlat[K][0], NearFlat[K][2], X, Z) then Boundary := False;
        end;
    if Boundary then
      if not HasFirstSide then
      begin
        SetVector(FirstNear, NearFlat[I]);
        SetVector(FirstFar, FarFlat[I]);
        HasFirstSide := True;
      end
      else
      begin
        SetVector(SecondNear, NearFlat[I]);
        SetVector(SecondFar, FarFlat[I]);
      end;
  end;
  InfiniteLineIntersection(FirstNear[0], FirstNear[2], FirstFar[0], FirstFar[2],
    SecondNear[0], SecondNear[2], SecondFar[0], SecondFar[2], Apex[0], Apex[2]);
  RayA := VectorSubtract(FirstNear, Apex);
  RayB := VectorSubtract(SecondNear, Apex);
  RayB := VectorScale(RayB, OSWGeometry.VectorLength(RayA) / OSWGeometry.VectorLength(RayB));
  Axis := VectorAdd(RayA, RayB);
  NormalizeVector(Axis);
  for I := 0 to 3 do
  begin
    StartPoint := NearFlat[I];
    SetVector(EndPoint, NearFlat[I][0] - Axis[2], 0, Axis[0] + NearFlat[I][2]);
    Boundary := True;
    for K := 0 to 3 do
      for J := 0 to 3 do
      begin
        if (K <> J) and InfiniteLineIntersection(StartPoint[0], StartPoint[2], EndPoint[0], EndPoint[2],
            NearFlat[J][0], NearFlat[J][2], NearFlat[K][0], NearFlat[K][2], X, Z) and
           not LineIntersectionOutside2(StartPoint[0], StartPoint[2], EndPoint[0], EndPoint[2],
            NearFlat[J][0], NearFlat[J][2], NearFlat[K][0], NearFlat[K][2], X, Z) then Boundary := False;
        if (K <> J) and InfiniteLineIntersection(StartPoint[0], StartPoint[2], EndPoint[0], EndPoint[2],
            FarFlat[J][0], FarFlat[J][2], FarFlat[K][0], FarFlat[K][2], X, Z) and
           not LineIntersectionOutside2(StartPoint[0], StartPoint[2], EndPoint[0], EndPoint[2],
            FarFlat[J][0], FarFlat[J][2], FarFlat[K][0], FarFlat[K][2], X, Z) then Boundary := False;
        if InfiniteLineIntersection(StartPoint[0], StartPoint[2], EndPoint[0], EndPoint[2],
            FarFlat[J][0], FarFlat[J][2], NearFlat[K][0], NearFlat[K][2], X, Z) and
           not LineIntersectionOutside2(StartPoint[0], StartPoint[2], EndPoint[0], EndPoint[2],
            FarFlat[J][0], FarFlat[J][2], NearFlat[K][0], NearFlat[K][2], X, Z) then Boundary := False;
      end;
    if Boundary then
    begin
      NearBaseA := StartPoint;
      NearBaseB := EndPoint;
    end;
  end;
  for I := 0 to 3 do
  begin
    StartPoint := FarFlat[I];
    SetVector(EndPoint, FarFlat[I][0] - Axis[2], 0, Axis[0] + FarFlat[I][2]);
    Boundary := True;
    for K := 0 to 3 do
      for J := 0 to 3 do
      begin
        if (K <> J) and InfiniteLineIntersection(StartPoint[0], StartPoint[2], EndPoint[0], EndPoint[2],
            NearFlat[J][0], NearFlat[J][2], NearFlat[K][0], NearFlat[K][2], X, Z) and
           not LineIntersectionOutside2(StartPoint[0], StartPoint[2], EndPoint[0], EndPoint[2],
            NearFlat[J][0], NearFlat[J][2], NearFlat[K][0], NearFlat[K][2], X, Z) then Boundary := False;
        if (K <> J) and InfiniteLineIntersection(StartPoint[0], StartPoint[2], EndPoint[0], EndPoint[2],
            FarFlat[J][0], FarFlat[J][2], FarFlat[K][0], FarFlat[K][2], X, Z) and
           not LineIntersectionOutside2(StartPoint[0], StartPoint[2], EndPoint[0], EndPoint[2],
            FarFlat[J][0], FarFlat[J][2], FarFlat[K][0], FarFlat[K][2], X, Z) then Boundary := False;
        if InfiniteLineIntersection(StartPoint[0], StartPoint[2], EndPoint[0], EndPoint[2],
            FarFlat[J][0], FarFlat[J][2], NearFlat[K][0], NearFlat[K][2], X, Z) and
           not LineIntersectionOutside2(StartPoint[0], StartPoint[2], EndPoint[0], EndPoint[2],
            FarFlat[J][0], FarFlat[J][2], NearFlat[K][0], NearFlat[K][2], X, Z) then Boundary := False;
      end;
    if Boundary then
    begin
      FarBaseA := StartPoint;
      FarBaseB := EndPoint;
    end;
  end;
  InfiniteLineIntersection(FirstNear[0], FirstNear[2], FirstFar[0], FirstFar[2],
    FarBaseA[0], FarBaseA[2], FarBaseB[0], FarBaseB[2], X, Z);
  SetVector(Hull[0], X, 0, Z);
  InfiniteLineIntersection(SecondNear[0], SecondNear[2], SecondFar[0], SecondFar[2],
    FarBaseA[0], FarBaseA[2], FarBaseB[0], FarBaseB[2], X, Z);
  SetVector(Hull[1], X, 0, Z);
  InfiniteLineIntersection(SecondNear[0], SecondNear[2], SecondFar[0], SecondFar[2],
    NearBaseA[0], NearBaseA[2], NearBaseB[0], NearBaseB[2], X, Z);
  SetVector(Hull[2], X, 0, Z);
  InfiniteLineIntersection(FirstNear[0], FirstNear[2], FirstFar[0], FirstFar[2],
    NearBaseA[0], NearBaseA[2], NearBaseB[0], NearBaseB[2], X, Z);
  SetVector(Hull[3], X, 0, Z);
  Valid := True;
  for I := 0 to 3 do
  begin
    StartPoint := Hull[I];
    EndPoint := Hull[(I + 1) mod 4];
    for K := 0 to 3 do
      for J := 0 to 3 do
      begin
        if (K <> J) and InfiniteLineIntersection(StartPoint[0], StartPoint[2], EndPoint[0], EndPoint[2],
            NearFlat[J][0], NearFlat[J][2], NearFlat[K][0], NearFlat[K][2], X, Z) and
           not LineIntersectionOutside2(StartPoint[0], StartPoint[2], EndPoint[0], EndPoint[2],
            NearFlat[J][0], NearFlat[J][2], NearFlat[K][0], NearFlat[K][2], X, Z) then Valid := False;
        if (K <> J) and InfiniteLineIntersection(StartPoint[0], StartPoint[2], EndPoint[0], EndPoint[2],
            FarFlat[J][0], FarFlat[J][2], FarFlat[K][0], FarFlat[K][2], X, Z) and
           not LineIntersectionOutside2(StartPoint[0], StartPoint[2], EndPoint[0], EndPoint[2],
            FarFlat[J][0], FarFlat[J][2], FarFlat[K][0], FarFlat[K][2], X, Z) then Valid := False;
        if InfiniteLineIntersection(StartPoint[0], StartPoint[2], EndPoint[0], EndPoint[2],
            FarFlat[J][0], FarFlat[J][2], NearFlat[K][0], NearFlat[K][2], X, Z) and
           not LineIntersectionOutside2(StartPoint[0], StartPoint[2], EndPoint[0], EndPoint[2],
            FarFlat[J][0], FarFlat[J][2], NearFlat[K][0], NearFlat[K][2], X, Z) then Valid := False;
      end;
  end;
  Angle := VectorAngleCosine(VectorSubtract(Hull[0], Hull[1]), VectorSubtract(Hull[2], Hull[3]));
  if not AreQuadranglesInside(NearFlat, FarFlat, Hull) and not Valid then Hull[0][1] := 43;
  StartPoint := VectorCombine(Hull[2], Hull[3], 0.5, 0.5);
  X := OSWGeometry.VectorLength(VectorSubtract(Hull[2], Hull[3])) /
    OSWGeometry.VectorLength(VectorSubtract(Hull[0], Hull[1]));
  X := 1 / X;
  X := X / 10;
  // The final hull uses the original frustum vertices and exchanges Y and Z.
  Hull[2] := NearQuad[0];
  Hull[3] := NearQuad[1];
  Hull[0] := FarQuad[3];
  Hull[1] := FarQuad[2];
  for I := 0 to 3 do
  begin
    Result[I][0] := Hull[I][0];
    Result[I][1] := Hull[I][2];
    Result[I][2] := Hull[I][1];
  end;
  if not AreQuadranglesInside(NearFlat, NearFlat, Hull) then Result[0][0] := Hull[0][0];
end;

procedure BoundingRectBox(Direction: TVector3f; Quad: TXQuadrangle; Depth: Single;
  var Eye, Center, Up: TVector3f; var HalfWidth, HalfHeight: Single);
var
  Edge01, Edge12, Edge23, Edge30, Projected12, Projected01, UnreferencedProjection, Projected30, Projected23: TVector3f;
  UnreferencedLocals: array[0..15] of Byte;
begin
  Edge01 := NullVector;
  Projected01 := NullVector;
  Edge12 := NullVector;
  Projected12 := NullVector;
  Eye := NullVector;
  Center := NullVector;
  Edge01[0] := Quad[0][0] - Quad[1][0];
  Edge01[1] := Quad[0][1] - Quad[1][1];
  Edge01[2] := Quad[0][2] - Quad[1][2];
  Edge12[0] := Quad[1][0] - Quad[2][0];
  Edge12[1] := Quad[1][1] - Quad[2][1];
  Edge12[2] := Quad[1][2] - Quad[2][2];
  Edge23[0] := Quad[2][0] - Quad[3][0];
  Edge23[1] := Quad[2][1] - Quad[3][1];
  Edge23[2] := Quad[2][2] - Quad[3][2];
  Edge30[0] := Quad[3][0] - Quad[0][0];
  Edge30[1] := Quad[3][1] - Quad[0][1];
  Edge30[2] := Quad[3][2] - Quad[0][2];
  HalfWidth := OSWGeometry.VectorLength(Edge12) * 0.5;
  Projected01 := Edge01;
  SubtractVector(Projected01, VectorScale(Direction, VectorDotProduct(Edge01, Direction) / VectorDotProduct(Direction, Direction)));
  Projected12 := Edge12;
  SubtractVector(Projected12, VectorScale(Direction, VectorDotProduct(Edge12, Direction) / VectorDotProduct(Direction, Direction)));
  Projected23 := Edge23;
  SubtractVector(Projected23, VectorScale(Direction, VectorDotProduct(Edge23, Direction) / VectorDotProduct(Direction, Direction)));
  Projected30 := Edge30;
  SubtractVector(Projected30, VectorScale(Direction, VectorDotProduct(Edge30, Direction) / VectorDotProduct(Direction, Direction)));
  if OSWGeometry.VectorLength(Projected01) > OSWGeometry.VectorLength(Projected12) then
  begin
    { The compiled routine evaluates both lengths and discards the comparison. }
  end;
  Up := Projected01;
  NormalizeVector(Up);
  AddVector(Projected01, VectorScale(Up, Abs(VectorDotProduct(Up, Projected12))));
  HalfHeight := OSWGeometry.VectorLength(Projected01) * 0.5;
  HalfWidth := Cos(OSWGeometry.ArcCos(VectorAngleCosine(Projected12, Up)) - Pi * 0.5) *
               OSWGeometry.VectorLength(Projected12) * 0.5;
  NormalizeVector(Direction);
  ScaleVector(Direction, Depth * 0.5);
  Eye[0] := (Quad[0][0] + Quad[2][0]) * 0.5;
  Eye[2] := (Quad[0][2] + Quad[2][2]) * 0.5;
  Center[0] := (Quad[0][0] + Quad[2][0]) * 0.5;
  Center[1] := (Quad[0][1] + Quad[2][1]) * 0.5;
  Center[2] := (Quad[0][2] + Quad[2][2]) * 0.5;
  AddVector(Eye, Direction);
end;


function BoundingParallelogram(const First, Second: TXQuadrangle): TXQuadrangle; // @unbound
var
  EdgeStart, EdgeEnd, Hull: TXQuadrangle;
  A, B: TVector3f;
  X, Z: Single;
  I, J, K: Integer;
  IsBoundary: Boolean;
begin
  for I := 0 to 3 do
  begin
    A := First[I];
    B := First[(I + 1) mod 4];
    IsBoundary := True;
    for J := 0 to 3 do
      for K := 0 to 3 do
      begin
        if (J < K) and (I <> J) and (I <> K) then
          if not LineIntersectionOutside2(A[0], A[2], B[0], B[2],
               First[J][0], First[J][2], First[K][0], First[K][2], X, Z) then IsBoundary := False;
        if J < K then
          if not LineIntersectionOutside2(A[0], A[2], B[0], B[2],
               Second[J][0], Second[J][2], Second[K][0], Second[K][2], X, Z) then IsBoundary := False;
        if J <> I then
          if not LineIntersectionOutside2(A[0], A[2], B[0], B[2],
               First[J][0], First[J][2], Second[K][0], Second[K][2], X, Z) then IsBoundary := False;
      end;
    if IsBoundary then
    begin
      SetVector(EdgeStart[I], A);
      SetVector(EdgeEnd[I], B);
    end;
    A := Second[I];
    B := Second[(I + 1) mod 4];
    IsBoundary := True;
    for J := 0 to 3 do
      for K := 0 to 3 do
      begin
        if (J < K) and (I <> J) and (I <> K) then
          if not LineIntersectionOutside2(A[0], A[2], B[0], B[2],
               First[J][0], First[J][2], First[K][0], First[K][2], X, Z) then IsBoundary := False;
        if J < K then
          if not LineIntersectionOutside2(A[0], A[2], B[0], B[2],
               Second[J][0], Second[J][2], Second[K][0], Second[K][2], X, Z) then IsBoundary := False;
        if J <> I then
          if not LineIntersectionOutside2(A[0], A[2], B[0], B[2],
               First[J][0], First[J][2], Second[K][0], Second[K][2], X, Z) then IsBoundary := False;
      end;
    if IsBoundary then
    begin
      SetVector(EdgeStart[I], A);
      SetVector(EdgeEnd[I], B);
    end;
  end;
  for I := 0 to 3 do
    if InfiniteLineIntersection(EdgeStart[I][0], EdgeStart[I][2], EdgeEnd[I][0], EdgeEnd[I][2],
         EdgeStart[(I + 3) mod 4][0], EdgeStart[(I + 3) mod 4][2],
         EdgeEnd[(I + 3) mod 4][0], EdgeEnd[(I + 3) mod 4][2], X, Z) then
      SetVector(Hull[I], X, 0, Z);
  Result := Hull;
end;

procedure BoundingTSMRectBox(Direction: TVector3f; NearQuad, FarQuad: TXQuadrangle; Depth: Single;
  var Eye, Center, Up: TVector3f; var HalfWidth, HalfHeight: Single);
var
  FarPlane, NearPlane, WorldBounds, UnusedBounds, Bounds: TXQuadrangle;
  Normal: TVector3f;
  NearProjected01, NearProjected23, NearProjected12, NearProjected30: TVector3f;
  NearEdge01, NearEdge30, NearEdge23, NearEdge12: TVector3f;
  FarProjected01, FarProjected23, FarProjected12, FarProjected30: TVector3f;
  FaceNormal, Right: TVector3f;
  FarEdge01, FarEdge30, FarEdge23, FarEdge12: TVector3f;
  Origin: TVector3f;
  UnusedAxes: array[0..2] of TVector3f;
  Horizontal, UnusedAxis: TVector3f;
  Cosine, CenterUp, CenterRight: Single;
  UnusedCoordinates: array[0..1] of Single;
  I: Integer;
  NearFlat, FarFlat: TXQuadrangle;
begin
  SetVector(NearEdge23, NullVector);
  SetVector(NearEdge30, NullVector);
  SetVector(NearEdge01, NullVector);
  SetVector(NearEdge12, NullVector);
  SetVector(NearProjected23, NullVector);
  SetVector(NearProjected30, NullVector);
  SetVector(NearProjected01, NullVector);
  SetVector(NearProjected12, NullVector);
  Normal := VectorScale(Direction, -1);
  NormalizeVector(Normal);
  Cosine := VectorAngleCosine(Normal, NearQuad[0]);
  NearPlane[0] := VectorSubtract(NearQuad[0], VectorScale(Normal, OSWGeometry.VectorLength(NearQuad[0]) * Cosine));
  Cosine := VectorAngleCosine(Normal, NearQuad[1]);
  NearPlane[1] := VectorSubtract(NearQuad[1], VectorScale(Normal, OSWGeometry.VectorLength(NearQuad[1]) * Cosine));
  Cosine := VectorAngleCosine(Normal, NearQuad[2]);
  NearPlane[2] := VectorSubtract(NearQuad[2], VectorScale(Normal, OSWGeometry.VectorLength(NearQuad[2]) * Cosine));
  Cosine := VectorAngleCosine(Normal, NearQuad[3]);
  NearPlane[3] := VectorSubtract(NearQuad[3], VectorScale(Normal, OSWGeometry.VectorLength(NearQuad[3]) * Cosine));

  Cosine := VectorAngleCosine(Normal, NearQuad[0]);
  FarPlane[0] := VectorSubtract(FarQuad[0], VectorScale(Normal, OSWGeometry.VectorLength(FarQuad[0]) * Cosine));
  Cosine := VectorAngleCosine(Normal, FarQuad[1]);
  FarPlane[1] := VectorSubtract(FarQuad[1], VectorScale(Normal, OSWGeometry.VectorLength(FarQuad[1]) * Cosine));
  Cosine := VectorAngleCosine(Normal, FarQuad[2]);
  FarPlane[2] := VectorSubtract(FarQuad[2], VectorScale(Normal, OSWGeometry.VectorLength(FarQuad[2]) * Cosine));
  Cosine := VectorAngleCosine(Normal, FarQuad[3]);
  FarPlane[3] := VectorSubtract(FarQuad[3], VectorScale(Normal, OSWGeometry.VectorLength(FarQuad[3]) * Cosine));

  NearEdge01 := VectorSubtract(NearQuad[0], NearQuad[1]);
  NearEdge12 := VectorSubtract(NearQuad[1], NearQuad[2]);
  NearEdge23 := VectorSubtract(NearQuad[2], NearQuad[3]);
  NearEdge30 := VectorSubtract(NearQuad[3], NearQuad[0]);
  NearProjected12 := NearEdge12;
  SubtractVector(NearProjected12, VectorScale(Direction,
    VectorDotProduct(NearEdge12, Direction) / VectorDotProduct(Direction, Direction)));
  NearProjected01 := NearEdge01;
  SubtractVector(NearProjected01, VectorScale(Direction,
    VectorDotProduct(NearEdge01, Direction) / VectorDotProduct(Direction, Direction)));
  NearProjected30 := NearEdge30;
  SubtractVector(NearProjected30, VectorScale(Direction,
    VectorDotProduct(NearEdge30, Direction) / VectorDotProduct(Direction, Direction)));
  NearProjected23 := NearEdge23;
  SubtractVector(NearProjected23, VectorScale(Direction,
    VectorDotProduct(NearEdge23, Direction) / VectorDotProduct(Direction, Direction)));

  FarEdge01 := VectorSubtract(FarQuad[0], FarQuad[1]);
  FarEdge12 := VectorSubtract(FarQuad[1], FarQuad[2]);
  FarEdge23 := VectorSubtract(FarQuad[2], FarQuad[3]);
  FarEdge30 := VectorSubtract(FarQuad[3], FarQuad[0]);
  FarProjected12 := FarEdge12;
  SubtractVector(FarProjected12, VectorScale(Direction,
    VectorDotProduct(FarEdge12, Direction) / VectorDotProduct(Direction, Direction)));
  FarProjected01 := FarEdge01;
  SubtractVector(FarProjected01, VectorScale(Direction,
    VectorDotProduct(FarEdge01, Direction) / VectorDotProduct(Direction, Direction)));
  FarProjected30 := FarEdge30;
  SubtractVector(FarProjected30, VectorScale(Direction,
    VectorDotProduct(FarEdge30, Direction) / VectorDotProduct(Direction, Direction)));
  FarProjected23 := FarEdge23;
  SubtractVector(FarProjected23, VectorScale(Direction,
    VectorDotProduct(FarEdge23, Direction) / VectorDotProduct(Direction, Direction)));

  // Rebuild each face from its projected origin and the original edge vectors.
  FaceNormal := VectorScale(Direction, -1);
  NormalizeVector(FaceNormal);
  Cosine := VectorAngleCosine(FaceNormal, NearQuad[0]);
  NearPlane[0] := VectorSubtract(NearQuad[0], VectorScale(FaceNormal, OSWGeometry.VectorLength(NearQuad[0]) * Cosine));
  Cosine := VectorAngleCosine(FaceNormal, NearQuad[0]);
  SetVector(NearPlane[1], VectorSubtract(NearPlane[0], NearEdge01));
  SetVector(NearPlane[2], VectorSubtract(NearPlane[1], NearEdge12));
  SetVector(NearPlane[3], VectorSubtract(NearPlane[2], NearEdge23));
  FarPlane[0] := VectorSubtract(FarQuad[0], VectorScale(FaceNormal, OSWGeometry.VectorLength(FarQuad[0]) * Cosine));
  SetVector(FarPlane[1], VectorSubtract(FarPlane[0], FarEdge01));
  SetVector(FarPlane[2], VectorSubtract(FarPlane[1], FarEdge12));
  SetVector(FarPlane[3], VectorSubtract(FarPlane[2], FarEdge23));
  Bounds := BoundingParallelogram(NearPlane, FarPlane);
  if AreQuadranglesInside(NearPlane, FarPlane, Bounds) then
    Up := VectorSubtract(Bounds[0], Bounds[1]);
  NormalizeVector(Up);
  HalfHeight := (OSWGeometry.VectorLength(VectorSubtract(Bounds[0], Bounds[1])) +
    Abs(VectorDotProduct(VectorSubtract(Bounds[1], Bounds[2]), Up))) * 0.5;
  HalfWidth := OSWGeometry.VectorLength(VectorCrossProduct(VectorSubtract(Bounds[1], Bounds[2]), Up)) * 0.5;
  SetVector(Horizontal, Direction);
  Horizontal[1] := 0;
  Cosine := VectorDotProduct(Direction, Horizontal) /
    (OSWGeometry.VectorLength(Direction) * OSWGeometry.VectorLength(Horizontal));
  SubtractVector(Up, VectorScale(VectorNormalize(Direction),
    VectorDotProduct(Direction, Up) / OSWGeometry.VectorLength(Direction)));
  Center := VectorCombine(Bounds[0], Bounds[2], 0.5, 0.5);
  NormalizeVector(Direction);
  ScaleVector(Direction, Depth * 0.5);
  Eye := VectorCombine(Bounds[0], Bounds[2], 0.5, 0.5);
  Center := Eye;
  CenterRight := OSWGeometry.VectorLength(VectorSubtract(Center, Bounds[2]));
  SubtractVector(Center, Direction);
  AddVector(Eye, Direction);
  if not AreQuadranglesInside(NearPlane, FarPlane, Bounds) then Bounds[0][1] := 3;

  Right := VectorCrossProduct(Direction, Up);
  NormalizeVector(Right);
  for I := 0 to 3 do
  begin
    NearFlat[I][0] := VectorDotProduct(NearPlane[I], Up);
    NearFlat[I][2] := VectorDotProduct(NearPlane[I], Right);
    FarFlat[I][0] := VectorDotProduct(FarPlane[I], Up);
    FarFlat[I][2] := VectorDotProduct(FarPlane[I], Right);
  end;
  Bounds := BoundingParallelogram(NearFlat, FarFlat);
  // The bounding edges reuse the near-face vectors once projection is complete.
  NearEdge23 := VectorSubtract(Bounds[0], Bounds[1]);
  NearEdge12 := VectorSubtract(Bounds[1], Bounds[2]);
  HalfHeight := OSWGeometry.VectorLength(VectorSubtract(Bounds[0], Bounds[1])) * 0.5;
  HalfHeight := HalfHeight + VectorDotProduct(NearEdge23, NearEdge12) / OSWGeometry.VectorLength(NearEdge12) * 0.5;
  HalfWidth := OSWGeometry.VectorLength(VectorCrossProduct(NearEdge23, NearEdge12)) / OSWGeometry.VectorLength(NearEdge12) * 0.5;
  NormalizeVector(Right);
  Origin := VectorSubtract(Eye, Direction);
  WorldBounds[0] := VectorAdd(VectorAdd(Origin, VectorScale(Up, HalfHeight)), VectorScale(Right, HalfWidth));
  WorldBounds[1] := VectorAdd(VectorAdd(Origin, VectorScale(Up, -HalfHeight)), VectorScale(Right, HalfWidth));
  WorldBounds[2] := VectorAdd(VectorAdd(Origin, VectorScale(Up, -HalfHeight)), VectorScale(Right, -HalfWidth));
  WorldBounds[3] := VectorAdd(VectorAdd(Origin, VectorScale(Up, HalfHeight)), VectorScale(Right, -HalfWidth));
  CenterUp := OSWGeometry.VectorLength(VectorCrossProduct(Center, Up));
  CenterRight := OSWGeometry.VectorLength(VectorCrossProduct(Center, Right));
  SetVector(Bounds[0], CenterUp + HalfHeight, 0, CenterRight + HalfWidth);
  SetVector(Bounds[1], CenterUp - HalfHeight, 0, CenterRight + HalfWidth);
  SetVector(Bounds[2], CenterUp - HalfHeight, 0, CenterRight - HalfWidth);
  SetVector(Bounds[3], CenterUp + HalfHeight, 0, CenterRight - HalfWidth);
  if not AreQuadranglesInside(NearFlat, FarFlat, Bounds) then WorldBounds[0][0] := 3;
end;

{ @routine $828914 NewBoundingTSMRectBox }
procedure NewBoundingTSMRectBox(Direction: TVector3f; NearQuad, FarQuad: TXQuadrangle; Depth: Single; var Eye, Center, Up: TVector3f; var HalfWidth, HalfHeight: Single);
var
  PlaneNear, PlaneFar, FlatNear, FlatFar, FlatBounds, Bounds, Parallelogram: TXQuadrangle;
  Right, Edge1, Edge2, Origin: TVector3f;
  I, J: Integer;
begin
  Origin := NullVector;
  NormalizeVector(Direction);
  for I := 0 to 3 do
  begin
    PlaneNear[I] := VectorSubtract(NearQuad[I], VectorScale(Direction, VectorDotProduct(NearQuad[I], Direction)));
    PlaneFar[I] := VectorSubtract(FarQuad[I], VectorScale(Direction, VectorDotProduct(FarQuad[I], Direction)));
  end;
  Up := VectorSubtract(PlaneNear[0], PlaneNear[1]);
  NormalizeVector(Up);
  Right := VectorCrossProduct(Up, Direction);
  NormalizeVector(Right);
  for I := 0 to 3 do
  begin
    FlatNear[I][0] := VectorDotProduct(PlaneNear[I], Right);
    FlatNear[I][2] := VectorDotProduct(PlaneNear[I], Up);
    FlatFar[I][0] := VectorDotProduct(PlaneFar[I], Right);
    FlatFar[I][2] := VectorDotProduct(PlaneFar[I], Up);
  end;
  FlatBounds := RectangleHull(FlatNear, FlatFar);
  if AreQuadranglesInside(FlatNear, FlatFar, FlatBounds) then
  begin
    for I := 0 to 3 do
      Bounds[I] := VectorAdd(VectorScale(Right, FlatBounds[I][0]), VectorScale(Up, FlatBounds[I][2]));
  end
  else
  begin
    for I := 0 to 3 do
      Bounds[I] := VectorAdd(VectorScale(Right, FlatBounds[I][0]), VectorScale(Up, FlatBounds[I][2]));
  end;
  Edge1 := VectorSubtract(FlatBounds[0], FlatBounds[1]);
  Edge2 := VectorSubtract(FlatBounds[1], FlatBounds[2]);
  HalfHeight := OSWGeometry.VectorLength(Edge1) / 2;
  HalfHeight := HalfHeight + Abs(VectorDotProduct(Edge1, Edge2)) / 2 / OSWGeometry.VectorLength(Edge1);
  HalfWidth := OSWGeometry.VectorLength(VectorCrossProduct(Edge1, Edge2)) / 2 / OSWGeometry.VectorLength(Edge1);
  for I := 0 to 3 do
    Bounds[I] := VectorAdd(VectorScale(Right, FlatBounds[I][0]), VectorScale(Up, FlatBounds[I][2]));
  if AreQuadranglesInside(FlatNear, FlatFar, FlatBounds) then
  begin
    Center := VectorCombine(Bounds[0], Bounds[2], 0.5, 0.5);
    AddVector(Center, VectorScale(Direction, VectorDotProduct(NearQuad[0], Direction)));
  end;
  Eye := VectorAdd(Center, VectorScale(Direction, Depth / 2));
end;
{ @end $828914 }

{ @routine $828E3C GetQuadrangleExtents }
procedure GetQuadrangleExtents(const Quad: TFrustumQuad; var Minimum, Maximum: TVector3f);
var
  I, J: Integer;
  Value: Single;
  Point: TVector3f;
begin
  SetVector(Minimum, 3.4e38, 3.4e38, 3.4e38);
  SetVector(Maximum, -3.4e38, -3.4e38, -3.4e38);
  for I := 0 to 3 do
  begin
    Point := Quad[I];
    for J := 0 to 2 do
    begin
      Value := Point[J];
      if Value < Minimum[J] then Minimum[J] := Value;
      if Value > Maximum[J] then Maximum[J] := Value;
    end;
  end;
end;
{ @end $828E3C }

function GetQuadFromQuadrangle(const Quad: TXQuadrangle): TXQuadrangle; // @unbound
var
  Minimum, Maximum: TVector3f;
begin
  GetQuadrangleExtents(Quad, Minimum, Maximum);
  SetVector(Result[0], Minimum[0], 0, Minimum[2]);
  SetVector(Result[1], Maximum[0], 0, Minimum[2]);
  SetVector(Result[2], Maximum[0], 0, Maximum[2]);
  SetVector(Result[3], Minimum[0], 0, Maximum[2]);
end;

{ @routine $828EF4 IsRectangle }
function IsRectangle(const Quad: TFrustumQuad): Boolean;
var I, Next: Integer;
begin
  Result := True;
  for I := 0 to 3 do
  begin
    Next := (I + 1) mod 4;
    if (Abs(Abs(Quad[I][0]) - Abs(Quad[Next][0])) > 0.0001) and
       (Abs(Abs(Quad[I][2]) - Abs(Quad[Next][2])) > 0.0001) then
      Result := False;
  end;
end;
{ @end $828EF4 }

{ @routine $828FC0 IsPointInHull }
function IsPointInHull(const A, B, C, D: TVector3f; X, Z: Single): Boolean;
var
  Signs: array[0..3] of ShortInt;
  BaseSign: ShortInt;
  I: Byte;

  // @nested $828F88 Sign
  function Sign(Value: Single): ShortInt; // @addr $828F88
  begin
    if Abs(Value) < 0.001 then Result := 0
    else Result := Math.Sign(Value);
  end;

begin
  Signs[0] := Sign(Det(A[0] - X, B[0] - X, A[2] - Z, B[2] - Z));
  Signs[1] := Sign(Det(B[0] - X, C[0] - X, B[2] - Z, C[2] - Z));
  Signs[2] := Sign(Det(C[0] - X, D[0] - X, C[2] - Z, D[2] - Z));
  Signs[3] := Sign(Det(D[0] - X, A[0] - X, D[2] - Z, A[2] - Z));
  BaseSign := 0;
  for I := 0 to 3 do
  begin
    if BaseSign = 0 then BaseSign := Signs[I];
    if (Signs[I] <> BaseSign) and (Signs[I] <> 0) then
    begin
      Result := False;
      Exit;
    end;
  end;
  Result := BaseSign <> 0;
end;
{ @end $828FC0 }

{ @routine $829120 QuadrangleRectIntersect }
function QuadrangleRectIntersect(const Quad: TFrustumQuad; X1, X2, Z1, Z2: Single; var FullyInside: Boolean): Boolean;
var
  X, Z: Single;
  Rect: TFrustumQuad;
  I: Byte;
begin
  Result := False;
  SetVector(Rect[0], X1, 0, Z1);
  SetVector(Rect[1], X1, 0, Z2);
  SetVector(Rect[2], X2, 0, Z2);
  SetVector(Rect[3], X2, 0, Z1);
  if IsPointInHull(Quad[0], Quad[1], Quad[2], Quad[3], X1, Z1) and
     IsPointInHull(Quad[0], Quad[1], Quad[2], Quad[3], X2, Z1) and
     IsPointInHull(Quad[0], Quad[1], Quad[2], Quad[3], X2, Z2) and
     IsPointInHull(Quad[0], Quad[1], Quad[2], Quad[3], X1, Z2) then
  begin
    FullyInside := True;
    Result := True;
    Exit;
  end;
  FullyInside := False;
  if IsPointInHull(Rect[0], Rect[1], Rect[2], Rect[3], Quad[0][0], Quad[0][2]) then
  begin
    Result := True;
    Exit;
  end;
  if IsPointInHull(Rect[0], Rect[1], Rect[2], Rect[3], Quad[1][0], Quad[1][2]) then
  begin
    Result := True;
    Exit;
  end;
  if IsPointInHull(Rect[0], Rect[1], Rect[2], Rect[3], Quad[2][0], Quad[2][2]) then
  begin
    Result := True;
    Exit;
  end;
  if IsPointInHull(Rect[0], Rect[1], Rect[2], Rect[3], Quad[3][0], Quad[3][2]) then
  begin
    Result := True;
    Exit;
  end;
  if IsPointInHull(Quad[0], Quad[1], Quad[2], Quad[3], X1, Z1) then
  begin
    Result := True;
    Exit;
  end;
  if IsPointInHull(Quad[0], Quad[1], Quad[2], Quad[3], X1, Z2) then
  begin
    Result := True;
    Exit;
  end;
  if IsPointInHull(Quad[0], Quad[1], Quad[2], Quad[3], X2, Z1) then
  begin
    Result := True;
    Exit;
  end;
  if IsPointInHull(Quad[0], Quad[1], Quad[2], Quad[3], X2, Z2) then
  begin
    Result := True;
    Exit;
  end;
  for I := 0 to 3 do
  begin
    if LineIntersection(Quad[I][0], Quad[I][2],
       Quad[(I + 1) mod 4][0], Quad[(I + 1) mod 4][2], X1, Z1, X2, Z1, X, Z) then
    begin
      Result := True;
      Exit;
    end;
    if LineIntersection(Quad[I][0], Quad[I][2],
       Quad[(I + 1) mod 4][0], Quad[(I + 1) mod 4][2], X2, Z1, X2, Z2, X, Z) then
    begin
      Result := True;
      Exit;
    end;
    if LineIntersection(Quad[I][0], Quad[I][2],
       Quad[(I + 1) mod 4][0], Quad[(I + 1) mod 4][2], X2, Z2, X1, Z2, X, Z) then
    begin
      Result := True;
      Exit;
    end;
    if LineIntersection(Quad[I][0], Quad[I][2],
       Quad[(I + 1) mod 4][0], Quad[(I + 1) mod 4][2], X1, Z2, X1, Z1, X, Z) then
    begin
      Result := True;
      Exit;
    end;
  end;
end;
{ @end $829120 }

function QuadrangleComposition(const A, B: TXQuadrangle): TXQuadrangle; // @unbound
var
  Center02, Center13: TVector3f;
  DistanceA, DistanceB: Single;
begin
  SetVector(Center02, VectorScale(VectorAdd(A[0], A[2]), 0.5));
  SetVector(Center13, VectorScale(VectorAdd(A[1], A[3]), 0.5));
  DistanceA := OSWGeometry.VectorLength(VectorSubtract(A[0], Center02));
  DistanceB := OSWGeometry.VectorLength(VectorSubtract(B[0], Center02));
  if DistanceA > DistanceB then SetVector(Result[0], A[0])
  else SetVector(Result[0], B[0]);
  DistanceA := OSWGeometry.VectorLength(VectorSubtract(A[1], Center13));
  DistanceB := OSWGeometry.VectorLength(VectorSubtract(B[1], Center13));
  if DistanceA > DistanceB then SetVector(Result[1], A[1])
  else SetVector(Result[1], B[1]);
  DistanceA := OSWGeometry.VectorLength(VectorSubtract(A[2], Center02));
  DistanceB := OSWGeometry.VectorLength(VectorSubtract(B[2], Center02));
  if DistanceA > DistanceB then SetVector(Result[2], A[2])
  else SetVector(Result[2], B[2]);
  DistanceA := OSWGeometry.VectorLength(VectorSubtract(A[3], Center13));
  DistanceB := OSWGeometry.VectorLength(VectorSubtract(B[3], Center13));
  if DistanceA > DistanceB then SetVector(Result[3], A[3])
  else SetVector(Result[3], B[3]);
end;

function QuadranglesUnited(const A, B: TXQuadrangle): TXQuadrangle; // @unbound
var
  MinA, MaxA, MinB, MaxB, Minimum, Maximum: TVector3f;
  Extents: TXQuadrangle;
begin
  GetQuadrangleExtents(A, MinA, MaxA);
  GetQuadrangleExtents(B, MinB, MaxB);
  SetVector(Extents[0], MinA);
  SetVector(Extents[1], MaxA);
  SetVector(Extents[2], MinB);
  SetVector(Extents[3], MaxB);
  GetQuadrangleExtents(Extents, Minimum, Maximum);
  Result[0][0] := Minimum[0];
  Result[0][2] := Minimum[2];
  Result[1][0] := Minimum[0];
  Result[1][2] := Maximum[2];
  Result[2][0] := Maximum[0];
  Result[2][2] := Minimum[2];
  Result[3][0] := Maximum[0];
  Result[3][2] := Maximum[2];
end;

{ @routine $82943C RectangleHull }
function RectangleHull(const First, Second: TFrustumQuad): TFrustumQuad;
var
  I: Integer;
  MinPoint2, MaxPoint2, MinPoint1, MaxPoint1, Direction1, Direction2: TVector3f;
  A, B, Candidate: TFrustumQuad;
  UnusedExtent, Minimum1, Maximum1, Minimum2, Maximum2, Area: Single;
  J: Integer;
begin
  A := First;
  B := Second;
  for I := 0 to 3 do Result[I] := NullVector;
  Area := 3.4e38;
  for I := 0 to 3 do
  begin
    A[I][1] := 0;
    B[I][1] := 0;
  end;
  for I := 0 to 1 do
  begin
    Direction1 := VectorSubtract(A[I], A[I + 1]);
    NormalizeVector(Direction1);
    Direction2 := Direction1;
    RotateVector(Direction2, YVector, Pi / 2);
    Minimum1 := 3.4e38;
    Maximum1 := -3.4e38;
    Minimum2 := 3.4e38;
    Maximum2 := -3.4e38;
    for J := 0 to 3 do
    begin
      if VectorDotProduct(Direction1, A[J]) < Minimum1 then
      begin
        Minimum1 := VectorDotProduct(Direction1, A[J]);
        MinPoint1 := A[J];
      end;
      if VectorDotProduct(Direction1, B[J]) < Minimum1 then
      begin
        Minimum1 := VectorDotProduct(Direction1, B[J]);
        MinPoint1 := B[J];
      end;
      if VectorDotProduct(Direction1, A[J]) > Maximum1 then
      begin
        Maximum1 := VectorDotProduct(Direction1, A[J]);
        MaxPoint1 := A[J];
      end;
      if VectorDotProduct(Direction1, B[J]) > Maximum1 then
      begin
        Maximum1 := VectorDotProduct(Direction1, B[J]);
        MaxPoint1 := B[J];
      end;
      if VectorDotProduct(Direction2, A[J]) < Minimum2 then
      begin
        Minimum2 := VectorDotProduct(Direction2, A[J]);
        MinPoint2 := A[J];
      end;
      if VectorDotProduct(Direction2, B[J]) < Minimum2 then
      begin
        Minimum2 := VectorDotProduct(Direction2, B[J]);
        MinPoint2 := B[J];
      end;
      if VectorDotProduct(Direction2, A[J]) > Maximum2 then
      begin
        Maximum2 := VectorDotProduct(Direction2, A[J]);
        MaxPoint2 := A[J];
      end;
      if VectorDotProduct(Direction2, B[J]) > Maximum2 then
      begin
        Maximum2 := VectorDotProduct(Direction2, B[J]);
        MaxPoint2 := B[J];
      end;
    end;
    Candidate[0] := ProjectPointOnLine(MinPoint2, MinPoint1, Direction2);
    Candidate[1] := ProjectPointOnLine(MaxPoint1, MinPoint2, Direction1);
    Candidate[2] := ProjectPointOnLine(MaxPoint2, MaxPoint1, Direction2);
    Candidate[3] := ProjectPointOnLine(MinPoint1, MaxPoint2, Direction1);
    if AreQuadranglesInside(A, B, Candidate) then
      if QuadrangleArea(Candidate[0], Candidate[1], Candidate[2], Candidate[3]) < Area then
      begin
        Area := QuadrangleArea(Candidate[0], Candidate[1], Candidate[2], Candidate[3]);
        Result := Candidate;
      end;
  end;
end;
{ @end $82943C }

{ @routine $829FC0 QuadrangleHull }
function QuadrangleHull(const A, B: TFrustumQuad): TFrustumQuad;
var
  Candidate: TFrustumQuad;
  BottomA, BottomB, TopA, TopB, RightA, RightB, LeftA, LeftB: TList;
  X, Z: Single;
  Encloses: Boolean;
  L, R, T, Btm: Integer;
  BoxA, BoxB: TAABB;

  // @nested $8298B0 IsRight
  function IsRight(CheckConnectingEdges: Boolean; const A, B: TFrustumQuad; const First, Second: TVector3f): Boolean; // @addr $8298B0
  var
    I, J, InsideCount: Integer;
    CrossesEdge: Boolean;
    X, Z: Single;
  begin
    InsideCount := 0;
    CrossesEdge := False;
    Result := True;
    if CheckConnectingEdges then
      for I := 0 to 3 do
        for J := 0 to 3 do
          if not LineIntersectionOutside2(First[0], First[2], Second[0], Second[2], A[I][0], A[I][2], B[J][0], B[J][2], X, Z) and
             ((Abs(X - First[0]) > 0.0001) or (Abs(Z - First[2]) > 0.0001)) and
             ((Abs(X - Second[0]) > 0.0001) or (Abs(Z - Second[2]) > 0.0001)) then Result := False;
    for I := 0 to 3 do
    begin
      J := (I + 1) mod 4;
      if not LineIntersectionOutside2(First[0], First[2], Second[0], Second[2], A[I][0], A[I][2], A[J][0], A[J][2], X, Z) and
         ((Abs(X - First[0]) > 0.0001) or (Abs(Z - First[2]) > 0.0001)) and
         ((Abs(X - Second[0]) > 0.0001) or (Abs(Z - Second[2]) > 0.0001)) then CrossesEdge := True;
    end;
    for I := 0 to 3 do
    begin
      J := (I + 1) mod 4;
      if not LineIntersectionOutside2(First[0], First[2], Second[0], Second[2], B[I][0], B[I][2], B[J][0], B[J][2], X, Z) and
         ((Abs(X - First[0]) > 0.0001) or (Abs(Z - First[2]) > 0.0001)) and
         ((Abs(X - Second[0]) > 0.0001) or (Abs(Z - Second[2]) > 0.0001)) then CrossesEdge := True;
    end;
    if CrossesEdge then Result := False;
    if IsPointInQuadrangle(A[0], A[1], A[2], A[3], First[0], First[2]) = 1 then Inc(InsideCount);
    if IsPointInQuadrangle(B[0], B[1], B[2], B[3], First[0], First[2]) = 1 then Inc(InsideCount);
    if IsPointInQuadrangle(A[0], A[1], A[2], A[3], Second[0], Second[2]) = 1 then Inc(InsideCount);
    if IsPointInQuadrangle(B[0], B[1], B[2], B[3], Second[0], Second[2]) = 1 then Inc(InsideCount);
    if InsideCount > 0 then Result := False;
  end;

  // @nested $829BC4 MakeOneSide
  procedure MakeOneSide(CheckConnectingEdges: Boolean; const A, B: TFrustumQuad; FirstIndex, LastIndex: Integer; var Starts, Stops: TList); // @addr $829BC4
  var
    Count: Integer;
    UnreferencedSideLocals: array[0..7] of Byte;
    First, Last: TVector3f;
  begin
    Count := 0;
    if VectorEqualsEpsilon(A[FirstIndex], A[LastIndex]) then
    begin
      SetVector(First, VectorCombine(A[FirstIndex], VectorSubtract(B[FirstIndex], B[LastIndex]), 1, 0.003));
      SetVector(Last, VectorCombine(A[FirstIndex], VectorSubtract(B[FirstIndex], B[LastIndex]), 1, -0.003));
      if IsRight(CheckConnectingEdges, A, B, First, Last) then
      begin
        Starts.Add(@First);
        Stops.Add(@Last);
        Inc(Count);
      end;
    end
    else if IsRight(CheckConnectingEdges, A, B, A[FirstIndex], A[LastIndex]) then
    begin
      Starts.Add(@A[FirstIndex]);
      Stops.Add(@A[LastIndex]);
      Inc(Count);
    end;
    if not VectorEqualsEpsilon(A[FirstIndex], B[LastIndex]) then
      if IsRight(CheckConnectingEdges, A, B, A[FirstIndex], B[LastIndex]) then
      begin
        Starts.Add(@A[FirstIndex]);
        Stops.Add(@B[LastIndex]);
        Inc(Count);
      end;
    if not VectorEqualsEpsilon(B[FirstIndex], A[LastIndex]) then
      if IsRight(CheckConnectingEdges, A, B, B[FirstIndex], A[LastIndex]) then
      begin
        Starts.Add(@B[FirstIndex]);
        Stops.Add(@A[LastIndex]);
        Inc(Count);
      end;
    if VectorEqualsEpsilon(B[FirstIndex], B[LastIndex]) then
    begin
      SetVector(First, VectorCombine(B[FirstIndex], VectorSubtract(B[FirstIndex], B[LastIndex]), 1, 0.003));
      SetVector(Last, VectorCombine(B[FirstIndex], VectorSubtract(B[FirstIndex], B[LastIndex]), 1, -0.003));
      if IsRight(CheckConnectingEdges, B, B, First, Last) then
      begin
        Starts.Add(@First);
        Stops.Add(@Last);
        Inc(Count);
      end;
    end
    else if IsRight(CheckConnectingEdges, A, B, B[FirstIndex], B[LastIndex]) then
    begin
      Starts.Add(@B[FirstIndex]);
      Stops.Add(@B[LastIndex]);
      Inc(Count);
    end;
    if Count = 0 then
    begin
      Starts.Add(@A[FirstIndex]);
      Stops.Add(@A[LastIndex]);
      Starts.Add(@A[FirstIndex]);
      Stops.Add(@B[LastIndex]);
      Starts.Add(@B[FirstIndex]);
      Stops.Add(@A[LastIndex]);
      Starts.Add(@B[FirstIndex]);
      Stops.Add(@B[LastIndex]);
    end;
  end;

  // @nested $829F58 MakeSides
  procedure MakeSides(const A, B: TFrustumQuad; var LeftA, LeftB, RightA, RightB, TopA, TopB, BottomA, BottomB: TList); // @addr $829F58
  begin
    MakeOneSide(True, A, B, 0, 1, LeftA, LeftB);
    MakeOneSide(True, A, B, 2, 3, RightA, RightB);
    MakeOneSide(True, A, B, 1, 2, TopA, TopB);
    MakeOneSide(True, A, B, 0, 3, BottomA, BottomB);
  end;
begin
  if VectorEqualsEpsilon(A[0], NullVector) and
     VectorEqualsEpsilon(A[0], NullVector) and
     VectorEqualsEpsilon(A[0], NullVector) and
     VectorEqualsEpsilon(A[0], NullVector) then
  begin
    Result := B;
    Exit;
  end;
  if VectorEqualsEpsilon(B[0], NullVector) and
     VectorEqualsEpsilon(B[0], NullVector) and
     VectorEqualsEpsilon(B[0], NullVector) and
     VectorEqualsEpsilon(B[0], NullVector) then
  begin
    Result := A;
    Exit;
  end;
  if AreQuadranglesEqual(A, B) then
  begin
    Result := A;
    Exit;
  end;
  if AreQuadranglesInside(A, A, B) then
  begin
    Result := B;
    Exit;
  end;
  if AreQuadranglesInside(B, B, A) then
  begin
    Result := A;
    Exit;
  end;
  if IsRectangle(A) and IsRectangle(B) then
  begin
    GetQuadrangleExtents(A, BoxA.Min, BoxA.Max);
    GetQuadrangleExtents(B, BoxB.Min, BoxB.Max);
    AddAABB(BoxA, BoxB);
    SetVector(Result[0], BoxA.Min[0], 0, BoxA.Min[2]);
    SetVector(Result[1], BoxA.Min[0], 0, BoxA.Max[2]);
    SetVector(Result[2], BoxA.Max[0], 0, BoxA.Max[2]);
    SetVector(Result[3], BoxA.Max[0], 0, BoxA.Min[2]);
  end
  else
  begin
    LeftA := TList.Create;
    LeftB := TList.Create;
    RightA := TList.Create;
    RightB := TList.Create;
    BottomA := TList.Create;
    BottomB := TList.Create;
    TopA := TList.Create;
    TopB := TList.Create;
    MakeSides(A, B, LeftA, LeftB, RightA, RightB, TopA, TopB, BottomA, BottomB);
    for L := 0 to LeftA.Count - 1 do
      for R := 0 to RightA.Count - 1 do
        for T := 0 to TopA.Count - 1 do
          for Btm := 0 to BottomA.Count - 1 do
          begin
            if InfiniteLineIntersection(PVector3f(LeftA[L])^[0], PVector3f(LeftA[L])^[2], PVector3f(LeftB[L])^[0], PVector3f(LeftB[L])^[2],
              PVector3f(BottomA[Btm])^[0], PVector3f(BottomA[Btm])^[2], PVector3f(BottomB[Btm])^[0], PVector3f(BottomB[Btm])^[2], X, Z) then SetVector(Candidate[0], X, 0, Z);
            if InfiniteLineIntersection(PVector3f(LeftA[L])^[0], PVector3f(LeftA[L])^[2], PVector3f(LeftB[L])^[0], PVector3f(LeftB[L])^[2],
              PVector3f(TopA[T])^[0], PVector3f(TopA[T])^[2], PVector3f(TopB[T])^[0], PVector3f(TopB[T])^[2], X, Z) then SetVector(Candidate[1], X, 0, Z);
            if InfiniteLineIntersection(PVector3f(RightA[R])^[0], PVector3f(RightA[R])^[2], PVector3f(RightB[R])^[0], PVector3f(RightB[R])^[2],
              PVector3f(TopA[T])^[0], PVector3f(TopA[T])^[2], PVector3f(TopB[T])^[0], PVector3f(TopB[T])^[2], X, Z) then SetVector(Candidate[2], X, 0, Z);
            if InfiniteLineIntersection(PVector3f(RightA[R])^[0], PVector3f(RightA[R])^[2], PVector3f(RightB[R])^[0], PVector3f(RightB[R])^[2],
              PVector3f(BottomA[Btm])^[0], PVector3f(BottomA[Btm])^[2], PVector3f(BottomB[Btm])^[0], PVector3f(BottomB[Btm])^[2], X, Z) then SetVector(Candidate[3], X, 0, Z);
            IncreaseQuadrangle(Candidate, 2);
            Encloses := AreQuadranglesInside(A, B, Candidate);
            if (OSWGeometry.VectorLength(Candidate[0]) > 10000) or
               (OSWGeometry.VectorLength(Candidate[1]) > 10000) or
               (OSWGeometry.VectorLength(Candidate[2]) > 10000) or
               (OSWGeometry.VectorLength(Candidate[3]) > 10000) then Encloses := False;
            if Encloses then
            begin
              Result := Candidate;
              LeftA.Destroy;
              LeftB.Destroy;
              RightA.Destroy;
              RightB.Destroy;
              BottomA.Destroy;
              BottomB.Destroy;
              TopA.Destroy;
              TopB.Destroy;
              Exit;
            end;
          end;
    if not Encloses then
    begin
      SetVector(Candidate[0], PVector3f(RightA[0])^);
      SetVector(Candidate[1], PVector3f(RightB[0])^);
      SetVector(Candidate[2], PVector3f(LeftA[0])^);
      SetVector(Candidate[3], PVector3f(LeftB[0])^);
    end;
    IncreaseQuadrangle(Candidate, 2);
    Encloses := AreQuadranglesInside(A, B, Candidate);
    if not Encloses then
    begin
      SetVector(Candidate[0], A[0]);
      SetVector(Candidate[1], B[1]);
    end;
    Result := Candidate;
    LeftA.Destroy;
    LeftB.Destroy;
    RightA.Destroy;
    RightB.Destroy;
    BottomA.Destroy;
    BottomB.Destroy;
    TopA.Destroy;
    TopB.Destroy;
  end;
end;
{ @end $829FC0 }

{ @routine $82A748 PlanePoint }
function PlanePoint(const Plane: TVector4f): TVector3f;
begin
  SetVector(Result, NullHmgVector);
  if Abs(Plane[0]) > Epsilon then
    Result[0] := -Plane[3] / Plane[0]
  else if Abs(Plane[1]) > Epsilon then
    Result[1] := -Plane[3] / Plane[1]
  else if Abs(Plane[2]) > Epsilon then
    Result[2] := -Plane[3] / Plane[2];
end;
{ @end $82A748 }

{ @routine $82A7B4 CastLinePlaneIntersect }
function CastLinePlaneIntersect(const A, B: TVector3f; const Plane: TVector4f; var Point: TVector3f): Boolean;
var
  PlanePoint, PlaneNormal: TVector3f;
  PlanePoint4, PlaneNormal4, Intersection, Start4, End4: TVector4f;
  Temp: TVector3f;
begin
  SetVector(Point, NullVector);
  SetVector(Start4, A, 0);
  SetVector(End4, B, 0);
  SetVector(PlaneNormal, Plane);
  Temp := XViewFrustum.PlanePoint(Plane);
  SetVector(PlanePoint, Temp);
  SetVector(PlaneNormal4, PlaneNormal, 0);
  SetVector(PlanePoint4, PlanePoint, 0);
  Result := False;
  if RayCastPlaneIntersect(Start4, VectorSubtract(End4, Start4), PlanePoint4, PlaneNormal4, @Intersection) then
  begin
    Result := PointIsInHalfSpace(Start4, PlanePoint4, PlaneNormal4) <>
              PointIsInHalfSpace(End4, PlanePoint4, PlaneNormal4);
    if Result then SetVector(Point, Intersection);
  end;
end;
{ @end $82A7B4 }

procedure CanonicLineEquation(const A, B: TVector3f; var Origin, Direction: TVector3f); // @unbound
begin
  SetVector(Origin, A);
  SetVector(Direction, VectorSubtract(A, B));
  NormalizeVector(Direction);
end;

{ @routine $82A898 MakeHull }
procedure MakeHull(Points: TXVector3fList; var Quad: TFrustumQuad);
var
  I, J, K, L, Corner: Byte;
  X, Z: Single;
begin
  for Corner := 0 to 3 do SetVector(Quad[Corner], NullVector);
  if (Points <> nil) and (Points.Count = 4) then
    for I := 0 to 3 do
      for J := 0 to 3 do
        for K := 0 to 3 do
          for L := 0 to 3 do
            if (I <> J) and (I <> K) and (I <> L) and
               (J <> K) and (J <> L) and (K <> L) then
              if LineAlphaIntersection(Points[I][0], Points[I][2], Points[K][0], Points[K][2],
                Points[J][0], Points[J][2], Points[L][0], Points[L][2], True, X, Z) then
              begin
                SetVector(Quad[0], Points[I]);
                SetVector(Quad[1], Points[J]);
                SetVector(Quad[2], Points[K]);
                SetVector(Quad[3], Points[L]);
                Exit;
              end;
end;
{ @end $82A898 }

{ @routine $82AA94 TXVector3fList_Add }
function TXVector3fList.Add(const Value: TVector3f): Integer;
begin
  Result := IndexOf(Value);
  if Result < 0 then Result := inherited Add(Value);
end;
{ @end $82AA94 }

{ @routine $82AAB4 TXViewFrustum_Create }
constructor TXViewFrustum.Create;
begin
  inherited Create;
  FSlicePoints := TXVector3fList.Create;
  FCullSlicePoints := TXVector3fList.Create;
  ClearFrustum;
  FDepthScale := 1;
  FViewportWidth := 0;
  FViewportHeight := 0;
  FSliceHeight := 0;
end;
{ @end $82AAB4 }

{ @routine $82AB38 TXViewFrustum_Destroy }
destructor TXViewFrustum.Destroy;
begin
  FSlicePoints.Free;
  FCullSlicePoints.Free;
  inherited Destroy;
end;
{ @end $82AB38 }

procedure TXViewFrustum.Assign(Source: TXViewFrustum);
begin
  if Assigned(Source) then
  begin
    FPlanes := Source.FPlanes;
    FCorners := Source.FCorners;
    FSlicePoints.Assign(Source.FSlicePoints);
    FSliceHeight := Source.FSliceHeight;
    FViewportWidth := Source.FViewportWidth;
    FViewportHeight := Source.FViewportHeight;
  end;
end;

{ @routine $82AB74 TXViewFrustum_PointInFrustum }
function TXViewFrustum.PointInFrustum(X, Y, Z: Single): Boolean;
var
  Point: TVector3f;
  Side: TXFrustumSide;
begin
  SetVector(Point, X, Y, Z);
  for Side := Low(TXFrustumSide) to High(TXFrustumSide) do
    if PlaneEvaluatePoint1(FPlanes[Side], Point) <= 0 then
    begin
      Result := False;
      Exit;
    end;
  Result := True;
end;
{ @end $82AB74 }

function TXViewFrustum.QuadratInFrustum(X, Z, Y0, Y1, Y2, Y3: Single): Boolean;
var
  UnreferencedLocals: array[0..235] of Byte;
begin
  if PointInFrustum(X, Y0, Z) then Result := True
  else if PointInFrustum(X + 1, Y1, Z) then Result := True
  else if PointInFrustum(X + 1, Y2, Z + 1) then Result := True
  else if PointInFrustum(X, Y3, Z + 1) then Result := True
  else Result := False;
end;

function TXViewFrustum.QuadratInFrustumEx(X, Z, Y0, Y1, Y2, Y3: Single): Boolean;
var
  UnreferencedLocals: array[0..99] of Byte; // Frame space preceding the two vector temporaries.
begin
  if PointInFrustum(X, Y0, Z) then Result := True
  else if PointInFrustum(X + 1, Y1, Z) then Result := True
  else if PointInFrustum(X + 1, Y2, Z + 1) then Result := True
  else if PointInFrustum(X, Y3, Z + 1) then Result := True
  else if PointInFrustum(X - 1, Y0, Z - 1) or
          PointInFrustum(X + 1, Y0, Z - 1) or
          PointInFrustum(X - 1, Y0, Z + 1) or
          PointInFrustum(X + 1, Y0, Z + 1) then Result := True
  else if PointInFrustum(X + 1 - 1, Y1, Z - 1) or
          PointInFrustum(X + 1 + 1, Y1, Z - 1) or
          PointInFrustum(X + 1 - 1, Y1, Z + 1) or
          PointInFrustum(X + 1 + 1, Y1, Z + 1) then Result := True
  else if PointInFrustum(X - 1, Y2, Z + 1 - 1) or
          PointInFrustum(X + 1, Y2, Z + 1 - 1) or
          PointInFrustum(X - 1, Y2, Z + 1 + 1) or
          PointInFrustum(X + 1, Y2, Z + 1 + 1) then Result := True
  else if PointInFrustum(X + 1 - 1, Y3, Z + 1 - 1) or
          PointInFrustum(X + 1 + 1, Y3, Z + 1 - 1) or
          PointInFrustum(X + 1 - 1, Y3, Z + 1 + 1) or
          PointInFrustum(X + 1 + 1, Y3, Z + 1 + 1) then Result := True
  else
  begin
    if VectorNorm(VectorSubtract(AffineVectorMake(X, Y0, Z), FCorners[0])) < 4 then Result := True;
    if VectorNorm(VectorSubtract(AffineVectorMake(X, Y0, Z), FCorners[3])) < 4 then Result := True;
    if VectorNorm(VectorSubtract(AffineVectorMake(X, Y0, Z), FCorners[4])) < 4 then Result := True;
    if VectorNorm(VectorSubtract(AffineVectorMake(X, Y0, Z), FCorners[7])) < 4 then Result := True;
    if VectorNorm(VectorSubtract(AffineVectorMake(X + 1, Y1, Z), FCorners[0])) < 4 then Result := True;
    if VectorNorm(VectorSubtract(AffineVectorMake(X + 1, Y1, Z), FCorners[3])) < 4 then Result := True;
    if VectorNorm(VectorSubtract(AffineVectorMake(X + 1, Y1, Z), FCorners[4])) < 4 then Result := True;
    if VectorNorm(VectorSubtract(AffineVectorMake(X + 1, Y1, Z), FCorners[7])) < 4 then Result := True;
    if VectorNorm(VectorSubtract(AffineVectorMake(X + 1, Y2, Z + 1), FCorners[0])) < 4 then Result := True;
    if VectorNorm(VectorSubtract(AffineVectorMake(X + 1, Y2, Z + 1), FCorners[3])) < 4 then Result := True;
    if VectorNorm(VectorSubtract(AffineVectorMake(X + 1, Y2, Z + 1), FCorners[4])) < 4 then Result := True;
    if VectorNorm(VectorSubtract(AffineVectorMake(X + 1, Y2, Z + 1), FCorners[7])) < 4 then Result := True;
    if VectorNorm(VectorSubtract(AffineVectorMake(X, Y3, Z + 1), FCorners[0])) < 4 then Result := True;
    if VectorNorm(VectorSubtract(AffineVectorMake(X, Y3, Z + 1), FCorners[3])) < 4 then Result := True;
    if VectorNorm(VectorSubtract(AffineVectorMake(X, Y3, Z + 1), FCorners[4])) < 4 then Result := True;
    if VectorNorm(VectorSubtract(AffineVectorMake(X, Y3, Z + 1), FCorners[7])) < 4 then Result := True;
    Result := False;
  end;
end;

function TXViewFrustum.BoundingBoxInFrustum(const Minimum, Maximum: TVector3f): Boolean;
begin
  if PointInFrustum(Minimum[0], Minimum[1], Minimum[2]) then Result := True
  else if PointInFrustum(Minimum[0], Minimum[1], Minimum[2]) then Result := True
  else if PointInFrustum(Minimum[0], Maximum[1], Minimum[2]) then Result := True
  else if PointInFrustum(Minimum[0], Maximum[1], Maximum[2]) then Result := True
  else if PointInFrustum(Maximum[0], Minimum[1], Minimum[2]) then Result := True
  else if PointInFrustum(Maximum[0], Minimum[1], Maximum[2]) then Result := True
  else if PointInFrustum(Maximum[0], Maximum[1], Minimum[2]) then Result := True
  else if PointInFrustum(Maximum[0], Maximum[1], Maximum[2]) then Result := True
  else Result := False;
end;

{ @routine $82ABC8 TXViewFrustum_SetPlaneWidth }
procedure TXViewFrustum.SetPlaneWidth(Value: Integer);
begin
  if Value >= 0 then FViewportWidth := Value;
end;
{ @end $82ABC8 }

{ @routine $82ABD4 TXViewFrustum_SetPlaneHeight }
procedure TXViewFrustum.SetPlaneHeight(Value: Integer);
begin
  if Value >= 0 then FViewportHeight := Value;
end;
{ @end $82ABD4 }

{ @routine $82ABE0 TXViewFrustum_ClearFrustum }
procedure TXViewFrustum.ClearFrustum;
var
  Side: TXFrustumSide;
  I: Byte;
begin
  for Side := Low(TXFrustumSide) to High(TXFrustumSide) do
    SetVector(FPlanes[Side], NullHmgVector);
  for I := 0 to 3 do
    with TXFrustumBases(FCorners) do
    begin
      SetVector(NearQuad[I], NullHmgVector);
      SetVector(FarQuad[I], NullHmgVector);
    end;
end;
{ @end $82ABE0 }

procedure TXViewFrustum.NormalizePlane(Side: TXFrustumSide);
begin
  NormalizeVector(FPlanes[Side]);
end;

{ @routine $82AC38 TXViewFrustum_CalculateFrustum }
procedure TXViewFrustum.CalculateFrustum(const ModelView, Projection: TMatrix4f);
var Clip: TXLinearMatrix;
begin
  MatrixMultiply(Projection, ModelView, TMatrix4f(Clip));
  FPlanes[fsRight][0] := Clip[3] - Clip[0];
  FPlanes[fsRight][1] := Clip[7] - Clip[4];
  FPlanes[fsRight][2] := Clip[11] - Clip[8];
  FPlanes[fsRight][3] := Clip[15] - Clip[12];
  FPlanes[fsLeft][0] := Clip[3] + Clip[0];
  FPlanes[fsLeft][1] := Clip[7] + Clip[4];
  FPlanes[fsLeft][2] := Clip[11] + Clip[8];
  FPlanes[fsLeft][3] := Clip[15] + Clip[12];
  FPlanes[fsBottom][0] := Clip[3] + Clip[1];
  FPlanes[fsBottom][1] := Clip[7] + Clip[5];
  FPlanes[fsBottom][2] := Clip[11] + Clip[9];
  FPlanes[fsBottom][3] := Clip[15] + Clip[13];
  FPlanes[fsTop][0] := Clip[3] - Clip[1];
  FPlanes[fsTop][1] := Clip[7] - Clip[5];
  FPlanes[fsTop][2] := Clip[11] - Clip[9];
  FPlanes[fsTop][3] := Clip[15] - Clip[13];
  FPlanes[fsBack][0] := Clip[3] - Clip[2];
  FPlanes[fsBack][1] := Clip[7] - Clip[6];
  FPlanes[fsBack][2] := Clip[11] - Clip[10];
  FPlanes[fsBack][3] := Clip[15] - Clip[14];
  FPlanes[fsFront][0] := Clip[3] + Clip[2];
  FPlanes[fsFront][1] := Clip[7] + Clip[6];
  FPlanes[fsFront][2] := Clip[11] + Clip[10];
  FPlanes[fsFront][3] := Clip[15] + Clip[14];
  CalculateFrustumBases;
end;
{ @end $82AC38 }

{ @routine $82AD50 TXViewFrustum_CalculateFrustumBases }
procedure TXViewFrustum.CalculateFrustumBases;
var
  I: Integer;
  Corners: PFrustumVertices;
  CullBases: ^TXFrustumBases;
begin
  Corners := @FCorners;
  Cast3PlanesIntersect(FPlanes[fsTop], FPlanes[fsFront], FPlanes[fsLeft], Corners^[0]);
  Cast3PlanesIntersect(FPlanes[fsTop], FPlanes[fsBack], FPlanes[fsLeft], Corners^[1]);
  Cast3PlanesIntersect(FPlanes[fsTop], FPlanes[fsBack], FPlanes[fsRight], Corners^[2]);
  Cast3PlanesIntersect(FPlanes[fsTop], FPlanes[fsFront], FPlanes[fsRight], Corners^[3]);
  Cast3PlanesIntersect(FPlanes[fsBottom], FPlanes[fsFront], FPlanes[fsLeft], Corners^[4]);
  Cast3PlanesIntersect(FPlanes[fsBottom], FPlanes[fsBack], FPlanes[fsLeft], Corners^[5]);
  Cast3PlanesIntersect(FPlanes[fsBottom], FPlanes[fsBack], FPlanes[fsRight], Corners^[6]);
  Cast3PlanesIntersect(FPlanes[fsBottom], FPlanes[fsFront], FPlanes[fsRight], Corners^[7]);
  CullBases := @FCullCorners;
  CullBases^.NearQuad[0] := FCorners[4];
  CullBases^.NearQuad[1] := FCorners[0];
  CullBases^.NearQuad[2] := FCorners[3];
  CullBases^.NearQuad[3] := FCorners[7];
  CullBases^.FarQuad[0] := FCorners[5];
  CullBases^.FarQuad[1] := FCorners[1];
  CullBases^.FarQuad[2] := FCorners[2];
  CullBases^.FarQuad[3] := FCorners[6];
  for I := 0 to 3 do
    CullBases^.FarQuad[I] := VectorAdd(CullBases^.NearQuad[I],
      VectorScale(VectorSubtract(CullBases^.FarQuad[I], CullBases^.NearQuad[I]), FDepthScale));
end;
{ @end $82AD50 }

{ @routine $82AF0C TXViewFrustum_HorizontalPlane }
function TXViewFrustum.HorizontalPlane: TVector4f;
begin
  SetVector(Result, 0, 1, 0, -FSliceHeight);
end;
{ @end $82AF0C }

{ @routine $82AF2C TXViewFrustum_CalculateIntersectionList }
procedure TXViewFrustum.CalculateIntersectionList;
var
  Plane: TVector4f;
  A, B, Point: TVector3f;
begin
  FSlicePoints.Clear;
  Plane := HorizontalPlane;
  SetVector(A, FCorners[0]);
  SetVector(B, FCorners[4]);
  if CastLinePlaneIntersect(A, B, Plane, Point) then FSlicePoints.Add(PAffineVector(@Point[0])^);
  SetVector(A, FCorners[1]);
  SetVector(B, FCorners[5]);
  if CastLinePlaneIntersect(A, B, Plane, Point) then FSlicePoints.Add(PAffineVector(@Point[0])^);
  SetVector(A, FCorners[2]);
  SetVector(B, FCorners[6]);
  if CastLinePlaneIntersect(A, B, Plane, Point) then FSlicePoints.Add(PAffineVector(@Point[0])^);
  SetVector(A, FCorners[3]);
  SetVector(B, FCorners[7]);
  if CastLinePlaneIntersect(A, B, Plane, Point) then FSlicePoints.Add(PAffineVector(@Point[0])^);
  SetVector(A, FCorners[0]);
  SetVector(B, FCorners[1]);
  if CastLinePlaneIntersect(A, B, Plane, Point) then FSlicePoints.Add(PAffineVector(@Point[0])^);
  SetVector(A, FCorners[1]);
  SetVector(B, FCorners[2]);
  if CastLinePlaneIntersect(A, B, Plane, Point) then FSlicePoints.Add(PAffineVector(@Point[0])^);
  SetVector(A, FCorners[2]);
  SetVector(B, FCorners[3]);
  if CastLinePlaneIntersect(A, B, Plane, Point) then FSlicePoints.Add(PAffineVector(@Point[0])^);
  SetVector(A, FCorners[3]);
  SetVector(B, FCorners[0]);
  if CastLinePlaneIntersect(A, B, Plane, Point) then FSlicePoints.Add(PAffineVector(@Point[0])^);
  SetVector(A, FCorners[4]);
  SetVector(B, FCorners[5]);
  if CastLinePlaneIntersect(A, B, Plane, Point) then FSlicePoints.Add(PAffineVector(@Point[0])^);
  SetVector(A, FCorners[5]);
  SetVector(B, FCorners[6]);
  if CastLinePlaneIntersect(A, B, Plane, Point) then FSlicePoints.Add(PAffineVector(@Point[0])^);
  SetVector(A, FCorners[6]);
  SetVector(B, FCorners[7]);
  if CastLinePlaneIntersect(A, B, Plane, Point) then FSlicePoints.Add(PAffineVector(@Point[0])^);
  SetVector(A, FCorners[7]);
  SetVector(B, FCorners[4]);
  if CastLinePlaneIntersect(A, B, Plane, Point) then FSlicePoints.Add(PAffineVector(@Point[0])^);
end;
{ @end $82AF2C }

{ @routine $82B1F0 TXViewFrustum_CalculateShadowedIntersectionList }
procedure TXViewFrustum.CalculateShadowedIntersectionList;
var
  Plane: TVector4f;
  A, B, Point: TVector3f;
begin
  FCullSlicePoints.Clear;
  Plane := HorizontalPlane;
  SetVector(A, FCullCorners[1]);
  SetVector(B, FCullCorners[0]);
  if CastLinePlaneIntersect(A, B, Plane, Point) then FCullSlicePoints.Add(PAffineVector(@Point[0])^);
  SetVector(A, FCullCorners[5]);
  SetVector(B, FCullCorners[4]);
  if CastLinePlaneIntersect(A, B, Plane, Point) then FCullSlicePoints.Add(PAffineVector(@Point[0])^);
  SetVector(A, FCullCorners[6]);
  SetVector(B, FCullCorners[7]);
  if CastLinePlaneIntersect(A, B, Plane, Point) then FCullSlicePoints.Add(PAffineVector(@Point[0])^);
  SetVector(A, FCullCorners[2]);
  SetVector(B, FCullCorners[3]);
  if CastLinePlaneIntersect(A, B, Plane, Point) then FCullSlicePoints.Add(PAffineVector(@Point[0])^);
  SetVector(A, FCullCorners[1]);
  SetVector(B, FCullCorners[5]);
  if CastLinePlaneIntersect(A, B, Plane, Point) then FCullSlicePoints.Add(PAffineVector(@Point[0])^);
  SetVector(A, FCullCorners[5]);
  SetVector(B, FCullCorners[6]);
  if CastLinePlaneIntersect(A, B, Plane, Point) then FCullSlicePoints.Add(PAffineVector(@Point[0])^);
  SetVector(A, FCullCorners[6]);
  SetVector(B, FCullCorners[2]);
  if CastLinePlaneIntersect(A, B, Plane, Point) then FCullSlicePoints.Add(PAffineVector(@Point[0])^);
  SetVector(A, FCullCorners[2]);
  SetVector(B, FCullCorners[1]);
  if CastLinePlaneIntersect(A, B, Plane, Point) then FCullSlicePoints.Add(PAffineVector(@Point[0])^);
  SetVector(A, FCullCorners[0]);
  SetVector(B, FCullCorners[4]);
  if CastLinePlaneIntersect(A, B, Plane, Point) then FCullSlicePoints.Add(PAffineVector(@Point[0])^);
  SetVector(A, FCullCorners[4]);
  SetVector(B, FCullCorners[7]);
  if CastLinePlaneIntersect(A, B, Plane, Point) then FCullSlicePoints.Add(PAffineVector(@Point[0])^);
  SetVector(A, FCullCorners[7]);
  SetVector(B, FCullCorners[3]);
  if CastLinePlaneIntersect(A, B, Plane, Point) then FCullSlicePoints.Add(PAffineVector(@Point[0])^);
  SetVector(A, FCullCorners[3]);
  SetVector(B, FCullCorners[0]);
  if CastLinePlaneIntersect(A, B, Plane, Point) then FCullSlicePoints.Add(PAffineVector(@Point[0])^);
end;
{ @end $82B1F0 }

{ @routine $82B4D0 TXViewFrustum_ViewQuadrangle }
procedure TXViewFrustum.ViewQuadrangle(var Quad: TFrustumQuad);
begin
  CalculateFrustumBases;
  CalculateIntersectionList;
  MakeHull(FSlicePoints, Quad);
end;
{ @end $82B4D0 }

function TXViewFrustum.ViewQuadrangle: TXQuadrangle;
begin
  ViewQuadrangle(Result);
end;

{ @routine $82B4F4 TXViewFrustum_ViewShadowedQuadrangle }
procedure TXViewFrustum.ViewShadowedQuadrangle(var Quad: TFrustumQuad);
begin
  CalculateFrustumBases;
  CalculateShadowedIntersectionList;
  MakeHull(FCullSlicePoints, Quad);
end;
{ @end $82B4F4 }

function TXViewFrustum.ViewShadowedQuadrangle: TXQuadrangle;
begin
  ViewShadowedQuadrangle(Result);
end;

procedure TXViewFrustum.BuildViewQuadrangle(var Quad: TXQuadrangle; const Clipping: TRenderContextClippingInfo);
var
  UnreferencedQuadrangles: array[0..5] of TXQuadrangle;
begin
end;

{ @routine $82B518 TXViewFrustum_BetweenHeights }
procedure TXViewFrustum.BuildSpaceViewQuadrangle(var Quad: TFrustumQuad; Height1, Height2: Single); // @identity BetweenHeights
var
  A, B: TFrustumQuad;
begin
  FSliceHeight := Height1;
  ViewQuadrangle(A);
  FSliceHeight := Height2;
  ViewQuadrangle(B);
  ChangeTrapeziumBases(A[0], A[1], A[2], A[3]);
  ReshakeTrapezium(B, A);
  Quad := QuadrangleHull(A, B);
end;
{ @end $82B518 }

{ @routine $82B594 TXViewFrustum_AcrossThreeHeights }
procedure TXViewFrustum.BuildSpaceViewQuadrangle(var Quad: TFrustumQuad; Height1, Height2, Height3: Single); // @identity AcrossThreeHeights
var
  A, B, C: TFrustumQuad;
begin
  FSliceHeight := Height1;
  ViewQuadrangle(A);
  ChangeTrapeziumBases(A[0], A[1], A[2], A[3]);
  FSliceHeight := Height2;
  ViewQuadrangle(B);
  ReshakeTrapezium(B, A);
  A := QuadrangleHull(A, B);
  FSliceHeight := Height3;
  ViewQuadrangle(C);
  ReshakeTrapezium(C, A);
  Quad := QuadrangleHull(A, C);
end;
{ @end $82B594 }

{ @routine $82B65C TXViewFrustum_AcrossFourHeights }
procedure TXViewFrustum.BuildSpaceViewQuadrangle(var Quad: TFrustumQuad; Height1, Height2, Height3, Height4: Single); // @identity AcrossFourHeights
var
  A, B, C: TFrustumQuad;
begin
  FSliceHeight := Height1;
  ViewQuadrangle(A);
  ChangeTrapeziumBases(A[0], A[1], A[2], A[3]);
  FSliceHeight := Height2;
  ViewQuadrangle(B);
  ReshakeTrapezium(B, A);
  A := QuadrangleHull(A, B);
  FSliceHeight := Height3;
  ViewQuadrangle(B);
  ReshakeTrapezium(B, A);
  A := QuadrangleHull(A, B);
  FSliceHeight := Height4;
  ViewQuadrangle(C);
  ReshakeTrapezium(C, A);
  Quad := QuadrangleHull(A, C);
end;
{ @end $82B65C }

procedure TXViewFrustum.BuildViewShadowedQuadrangle(var Quad: TXQuadrangle; MinHeight, MaxHeight: Single; const Clipping: TRenderContextClippingInfo);
var
  NearBase, FarBase, CurrentSlice, GroundSlice, HeightSlice, UnreferencedSlice, UpperSlice, LowerSlice: TXQuadrangle;
  NearPlane, FarPlane, DepthPlane: TVector4f;
  UpperHeight, LowerHeight: Single;
  Heights: array[0..3] of Single;
  I, Higher: Integer;
begin
  with Clipping.Planes do
  begin
    NearPlane := VectorScale(pNear, 1 /
      Sqrt(Sqr(pNear[0]) + Sqr(pNear[1]) + Sqr(pNear[2])));
    FarPlane := VectorScale(pFar, 1 /
      Sqrt(Sqr(pFar[0]) + Sqr(pFar[1]) + Sqr(pFar[2])));
  end;
  if Abs(NearPlane[0] + FarPlane[0]) < 0.0001 then ScaleVector(NearPlane, -1);
  SetVector(DepthPlane, NearPlane[0], NearPlane[1], NearPlane[2],
    (FarPlane[3] - NearPlane[3]) * FDepthScale + NearPlane[3]);
  Cast3PlanesIntersect(Clipping.Planes.pNear, Clipping.Planes.pBottom, Clipping.Planes.pLeft, NearBase[0]);
  Cast3PlanesIntersect(Clipping.Planes.pNear, Clipping.Planes.pTop, Clipping.Planes.pLeft, NearBase[1]);
  Cast3PlanesIntersect(Clipping.Planes.pNear, Clipping.Planes.pTop, Clipping.Planes.pRight, NearBase[2]);
  Cast3PlanesIntersect(Clipping.Planes.pNear, Clipping.Planes.pBottom, Clipping.Planes.pRight, NearBase[3]);
  Cast3PlanesIntersect(DepthPlane, Clipping.Planes.pBottom, Clipping.Planes.pLeft, FarBase[0]);
  Cast3PlanesIntersect(DepthPlane, Clipping.Planes.pTop, Clipping.Planes.pLeft, FarBase[1]);
  Cast3PlanesIntersect(DepthPlane, Clipping.Planes.pTop, Clipping.Planes.pRight, FarBase[2]);
  Cast3PlanesIntersect(DepthPlane, Clipping.Planes.pBottom, Clipping.Planes.pRight, FarBase[3]);
  Heights[0] := FarBase[0][1];
  Heights[1] := FarBase[2][1];
  Heights[2] := NearBase[0][1];
  Heights[3] := NearBase[2][1];
  OrderingQuadrangle(NearBase[0], NearBase[1], NearBase[2], NearBase[3]);
  ViewShadowedQuadrangle(CurrentSlice);
  for I := 0 to 3 do CurrentSlice[I][1] := 0;
  OrderingQuadrangle(CurrentSlice[0], CurrentSlice[1], CurrentSlice[2], CurrentSlice[3]);
  ChangeTrapeziumBases(CurrentSlice[0], CurrentSlice[1], CurrentSlice[2], CurrentSlice[3]);
  SliceHeight := 0;
  ViewShadowedQuadrangle(GroundSlice);
  for I := 0 to 3 do GroundSlice[I][1] := 0;
  OrderingQuadrangle(GroundSlice[0], GroundSlice[1], GroundSlice[2], GroundSlice[3]);
  ChangeTrapeziumBases(GroundSlice[0], GroundSlice[1], GroundSlice[2], GroundSlice[3]);
  SliceHeight := MaxHeight;
  ViewShadowedQuadrangle(HeightSlice);
  for I := 0 to 3 do HeightSlice[I][1] := 0;
  OrderingQuadrangle(HeightSlice[0], HeightSlice[1], HeightSlice[2], HeightSlice[3]);
  ChangeTrapeziumBases(HeightSlice[0], HeightSlice[1], HeightSlice[2], HeightSlice[3]);
  if ((OSWGeometry.VectorLength(CurrentSlice[0]) + OSWGeometry.VectorLength(CurrentSlice[1]) + OSWGeometry.VectorLength(CurrentSlice[2]) + OSWGeometry.VectorLength(CurrentSlice[3])) < Epsilon) and
     ((OSWGeometry.VectorLength(GroundSlice[0]) + OSWGeometry.VectorLength(GroundSlice[1]) + OSWGeometry.VectorLength(GroundSlice[2]) + OSWGeometry.VectorLength(GroundSlice[3])) < Epsilon) and
     ((OSWGeometry.VectorLength(HeightSlice[0]) + OSWGeometry.VectorLength(HeightSlice[1]) + OSWGeometry.VectorLength(HeightSlice[2]) + OSWGeometry.VectorLength(HeightSlice[3])) < Epsilon) then
  begin
    Quad := CurrentSlice;
    Exit;
  end;
  for I := 0 to 3 do
  begin
    Higher := Integer(Heights[I] - Heights[(I + 1) mod 4] < 0) +
              Integer(Heights[I] - Heights[(I + 2) mod 4] < 0) +
              Integer(Heights[I] - Heights[(I + 3) mod 4] < 0);
    if Higher = 1 then UpperHeight := Heights[I] + 0.01;
    if Higher = 2 then LowerHeight := Heights[I] + 0.01;
  end;
  SliceHeight := UpperHeight;
  ViewShadowedQuadrangle(UpperSlice);
  for I := 0 to 3 do UpperSlice[I][1] := 0;
  OrderingQuadrangle(UpperSlice[0], UpperSlice[1], UpperSlice[2], UpperSlice[3]);
  ChangeTrapeziumBases(UpperSlice[0], UpperSlice[1], UpperSlice[2], UpperSlice[3]);
  SliceHeight := LowerHeight;
  ViewShadowedQuadrangle(LowerSlice);
  for I := 0 to 3 do HeightSlice[I][1] := 0;
  OrderingQuadrangle(LowerSlice[0], LowerSlice[1], LowerSlice[2], LowerSlice[3]);
  ChangeTrapeziumBases(LowerSlice[0], LowerSlice[1], LowerSlice[2], LowerSlice[3]);
  if (OSWGeometry.VectorLength(CurrentSlice[0]) + OSWGeometry.VectorLength(CurrentSlice[1]) + OSWGeometry.VectorLength(CurrentSlice[2]) + OSWGeometry.VectorLength(CurrentSlice[3])) > Epsilon then
  begin
    ChangeTrapeziumBases(CurrentSlice[0], CurrentSlice[1], CurrentSlice[2], CurrentSlice[3]);
    ShakeTrapezium(GroundSlice, CurrentSlice);
    ShakeTrapezium(HeightSlice, CurrentSlice);
    ShakeTrapezium(UpperSlice, CurrentSlice);
    ShakeTrapezium(LowerSlice, CurrentSlice);
    ShakeTrapezium(NearBase, CurrentSlice);
  end
  else if (OSWGeometry.VectorLength(GroundSlice[0]) + OSWGeometry.VectorLength(GroundSlice[1]) + OSWGeometry.VectorLength(GroundSlice[2]) + OSWGeometry.VectorLength(GroundSlice[3])) > Epsilon then
  begin
    ChangeTrapeziumBases(GroundSlice[0], GroundSlice[1], GroundSlice[2], GroundSlice[3]);
    ShakeTrapezium(HeightSlice, GroundSlice);
    ShakeTrapezium(CurrentSlice, GroundSlice);
    ShakeTrapezium(UpperSlice, GroundSlice);
    ShakeTrapezium(LowerSlice, GroundSlice);
    ShakeTrapezium(NearBase, GroundSlice);
  end
  else
  begin
    ChangeTrapeziumBases(HeightSlice[0], HeightSlice[1], HeightSlice[2], HeightSlice[3]);
    ShakeTrapezium(GroundSlice, HeightSlice);
    ShakeTrapezium(CurrentSlice, HeightSlice);
    ReshakeTrapezium(UpperSlice, HeightSlice);
    ShakeTrapezium(LowerSlice, HeightSlice);
    ShakeTrapezium(NearBase, HeightSlice);
  end;
  CurrentSlice := QuadrangleHull(CurrentSlice, HeightSlice);
  if (OSWGeometry.VectorLength(GroundSlice[0]) + OSWGeometry.VectorLength(GroundSlice[1]) + OSWGeometry.VectorLength(GroundSlice[2]) + OSWGeometry.VectorLength(GroundSlice[3])) < Epsilon then
  begin
    CurrentSlice := QuadrangleHull(CurrentSlice, UpperSlice);
    CurrentSlice := QuadrangleHull(CurrentSlice, LowerSlice);
  end;
  Quad := QuadrangleHull(NearBase, CurrentSlice);
end;

procedure TXViewFrustum.BoundingRectangle(const Quad: TXQuadrangle; var Bounds: TXFloatRect);
var
  I: Byte;
begin
  Bounds.Left := Quad[0][0];
  Bounds.Top := Quad[0][2];
  Bounds.Right := Quad[0][0];
  Bounds.Bottom := Quad[0][2];
  for I := 0 to 3 do
  begin
    Bounds.Left := Min(Bounds.Left, Quad[I][0]);
    Bounds.Top := Min(Bounds.Top, Quad[I][2]);
    Bounds.Right := Max(Bounds.Right, Quad[I][0]);
    Bounds.Bottom := Max(Bounds.Bottom, Quad[I][2]);
  end;
  Bounds.Left := Max(Bounds.Left, -FViewportWidth);
  Bounds.Right := Min(Bounds.Right, FViewportWidth);
  Bounds.Top := Max(Bounds.Top, -FViewportHeight);
  Bounds.Bottom := Min(Bounds.Bottom, FViewportHeight);
end;

function TXViewFrustum.BoundingRectangle(const Quad: TXQuadrangle): TXFloatRect;
begin
  BoundingRectangle(Quad, Result);
end;

{ @routine $82B75C TXViewFrustum_GetTopHeight }
function TXViewFrustum.GetTopHeight: Single;
var
  Minimum, Maximum, Value, UnusedHeight: Single;
  I: Integer;
begin
  Minimum := 3.4e38;
  Maximum := -3.4e38;
  Value := -3.4e38;
  for I := 0 to 1 do
  begin
    Minimum := OSWGeometry.MinFloat(Minimum, FCorners[I][1]);
    Minimum := OSWGeometry.MinFloat(Minimum, FCorners[I + 4][1]);
    Maximum := OSWGeometry.MaxFloat(Maximum, FCorners[I][1]);
    Maximum := OSWGeometry.MaxFloat(Maximum, FCorners[I + 4][1]);
  end;
  for I := 0 to 0 do
  begin
    Value := FCorners[I][1];
    if (Abs(Value - Minimum) > Epsilon) and (Abs(Value - Maximum) > Epsilon) then Break;
    Value := FCorners[I + 4][1];
    if (Abs(Value - Minimum) > Epsilon) and (Abs(Value - Maximum) > Epsilon) then Break;
  end;
  Result := Value;
end;
{ @end $82B75C }

{ @routine $82B850 TXViewFrustum_GetBottomHeight }
function TXViewFrustum.GetBottomHeight: Single;
var
  Minimum, Maximum, Value, UnusedHeight: Single;
  I: Integer;
  UseMinimum: Boolean;
  Corners: PFrustumVertices;
begin
  Minimum := 3.4e38;
  Maximum := -3.4e38;
  UseMinimum := False;
  for I := 0 to 1 do
  begin
    Minimum := OSWGeometry.MinFloat(Minimum, FCorners[I][1]);
    Minimum := OSWGeometry.MinFloat(Minimum, FCorners[I + 4][1]);
    Maximum := OSWGeometry.MaxFloat(Maximum, FCorners[I][1]);
    Maximum := OSWGeometry.MaxFloat(Maximum, FCorners[I + 4][1]);
  end;
  for I := 1 to 1 do
  begin
    Value := FCorners[I][1];
    if (Abs(Value - Minimum) > Epsilon) and (Abs(Value - Maximum) > Epsilon) then Break;
    Value := FCorners[I + 4][1];
    if (Abs(Value - Minimum) > Epsilon) and (Abs(Value - Maximum) > Epsilon) then Break;
    UseMinimum := True;
  end;
  if UseMinimum then
  begin
    Corners := @FCorners;
    Value := OSWGeometry.MinFloat(Corners^[0][1], Corners^[4][1]);
  end;
  Result := Value;
end;
{ @end $82B850 }

function TXViewFrustum.GetMaxHeight: Single;
var
  I: Integer;
begin
  Result := -3.4e38;
  for I := 0 to 1 do
  begin
    if FCorners[I][1] > Result then Result := FCorners[I][1];
    if FCorners[I + 4][1] > Result then Result := FCorners[I + 4][1];
  end;
end;

function TXViewFrustum.GetMinHeight: Single;
var
  I: Integer;
begin
  Result := 3.4e38;
  for I := 0 to 1 do
  begin
    if FCorners[I][1] < Result then Result := FCorners[I][1];
    if FCorners[I + 4][1] < Result then Result := FCorners[I + 4][1];
  end;
end;

// @unit-initialization $82B99C
// @unit-finalization $82B96C
initialization
end.
