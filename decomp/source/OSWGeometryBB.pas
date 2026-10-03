unit OSWGeometryBB;
// Reconstructed from the native bounding-volume block. Historical GeometryBB
// is a naming/semantic clue, not proof of the original revision or ownership.
interface
uses OSWVectorTypes, OSWGeometry;
type
  THmgBoundingBox = array[0..7] of TVector;
  TAABB = record // @size 24
    Min: TAffineVector; // @offset 0
    Max: TAffineVector; // @offset 12
  end;
  TBSphere = record // @size 16
    Center: TAffineVector; // @offset 0
    Radius: Single; // @offset 12
  end;
  TAABBCorners = array[0..7] of TAffineVector;
  TSpaceContains = (scNoOverlap, scContainsFully, scContainsPartially); // @size 1
  TPlanIndices = array[0..3] of Integer;
  TPlanBB = array[0..5] of TPlanIndices;
  TDirPlan = array[0..5] of Integer;
const
  cBBPlans: TPlanBB = ((0,1,2,3),(4,5,6,7),(0,4,7,3),
                     (1,5,6,2),(0,1,5,4),(2,3,7,6)); // @addr $008F4D50
  cDirPlan: TDirPlan = (0,0,1,1,2,2); // @addr $008F4DB0
procedure SetPlanBB(var BB: THmgBoundingBox; const NumPlan: Integer; const Value: Double); // @addr $004C4D90
procedure AddAABB(var Dest: TAABB; const Source: TAABB); // @addr $004C4DD8
procedure SetBB(var BB: THmgBoundingBox; const Vector: TVector); // @addr $004C4E40
procedure SetAABB(var BB: TAABB; const Vector: TVector); // @addr $004C4ED0
procedure BBTransform(var BB: THmgBoundingBox; const Matrix: TMatrix); // @addr $004C4F10
procedure AABBTransform(var BB: TAABB; const Matrix: TMatrix); // @addr $004C4F4C
procedure AABBTransformDirection(var BB: TAABB; const Matrix: TMatrix); // @addr $004C50E8
procedure AABBScale(var BB: TAABB; const Scale: TAffineVector); // @addr $004C5284
procedure AABBInclude(var BB: TAABB; const Point: TAffineVector); // @addr $004C52A0
function BBToAABB(const BB: THmgBoundingBox): TAABB; // @addr $004C5304 @ida "void __usercall $name(void *BB@<eax>, void *Dest@<edx>);"
function AABBToBB(const BB: TAABB): THmgBoundingBox; // @addr $004C5390 @ida "void __usercall $name(void *BB@<eax>, void *Dest@<edx>);"
procedure OffsetAABB3(var BB: TAABB; const Delta: TAffineVector); // @addr $004C541C
procedure OffsetAABB4(var BB: TAABB; const Delta: TVector); // @addr $004C5438
function IntersectAABBsAbsolute(const A, B: TAABB): Boolean; // @addr $004C5454
procedure ExtractAABBCorners(const BB: TAABB; var Corners: TAABBCorners); // @addr $004C549C
procedure BSphereToAABB(const Sphere: TBSphere; var BB: TAABB); // @addr $004C5528
function AABBContainsAABB(const Main, Test: TAABB): TSpaceContains; // @addr $004C557C
function AABBContainsBSphere(const Main: TAABB; const Test: TBSphere): TSpaceContains; // @addr $004C5608
function BSphereContainsAABB(const Main: TBSphere; const Test: TAABB): TSpaceContains; // @addr $004C5628
function ClipToAABB(const Vector: TAffineVector; const BB: TAABB): TAffineVector; // @addr $004C5720 @ida "void __usercall $name(void *Vector@<eax>, void *BB@<edx>, void *Dest@<ecx>);"
function BBIntersectsRay(const BB: THmgBoundingBox; const Origin, Target: TAffineVector): Boolean; // @addr $004C5798
procedure ExchangeAABBYZ(var BB: TAABB); // @addr $004C5A50
implementation
{ @routine $004C4D90 SetPlanBB }
procedure SetPlanBB(var BB: THmgBoundingBox; const NumPlan: Integer; const Value: Double);
var I: Integer;
begin
  for I := 0 to 3 do
  begin
    BB[cBBPlans[NumPlan][I]][cDirPlan[NumPlan]] := Value;
    BB[cBBPlans[NumPlan][I]][3] := 1;
  end;
end;
{ @end $004C4D90 }
{ @routine $004C4DD8 AddAABB }
procedure AddAABB(var Dest: TAABB; const Source: TAABB);
begin
  if Source.Min[0] < Dest.Min[0] then Dest.Min[0] := Source.Min[0];
  if Source.Min[1] < Dest.Min[1] then Dest.Min[1] := Source.Min[1];
  if Source.Min[2] < Dest.Min[2] then Dest.Min[2] := Source.Min[2];
  if Source.Max[0] > Dest.Max[0] then Dest.Max[0] := Source.Max[0];
  if Source.Max[1] > Dest.Max[1] then Dest.Max[1] := Source.Max[1];
  if Source.Max[2] > Dest.Max[2] then Dest.Max[2] := Source.Max[2];
end;
{ @end $004C4DD8 }
{ @routine $004C4E40 SetBB }
procedure SetBB(var BB: THmgBoundingBox; const Vector: TVector);
begin
  SetPlanBB(BB, 0, Vector[0]);
  SetPlanBB(BB, 1, -Vector[0]);
  SetPlanBB(BB, 2, Vector[1]);
  SetPlanBB(BB, 3, -Vector[1]);
  SetPlanBB(BB, 4, Vector[2]);
  SetPlanBB(BB, 5, -Vector[2]);
end;
{ @end $004C4E40 }
{ @routine $004C4ED0 SetAABB }
procedure SetAABB(var BB: TAABB; const Vector: TVector);
begin
  BB.Max[0] := Abs(Vector[0]);
  BB.Max[1] := Abs(Vector[1]);
  BB.Max[2] := Abs(Vector[2]);
  BB.Min[0] := -BB.Max[0];
  BB.Min[1] := -BB.Max[1];
  BB.Min[2] := -BB.Max[2];
end;
{ @end $004C4ED0 }
{ @routine $004C4F10 BBTransform }
procedure BBTransform(var BB: THmgBoundingBox; const Matrix: TMatrix);
var I: Integer;
begin
  for I := 0 to 7 do
    BB[I] := VectorTransform4(BB[I], Matrix);
end;
{ @end $004C4F10 }
{ @routine $004C4F4C AABBTransform }
procedure AABBTransform(var BB: TAABB; const Matrix: TMatrix);
var OldMin, OldMax: TAffineVector;
begin
  OldMin := BB.Min;
  OldMax := BB.Max;
  BB.Min := VectorTransform3(OldMin, Matrix);
  BB.Max := BB.Min;
  AABBInclude(BB, VectorTransform3(AffineVectorMake(OldMin[0], OldMin[1], OldMax[2]), Matrix));
  AABBInclude(BB, VectorTransform3(AffineVectorMake(OldMin[0], OldMax[1], OldMin[2]), Matrix));
  AABBInclude(BB, VectorTransform3(AffineVectorMake(OldMin[0], OldMax[1], OldMax[2]), Matrix));
  AABBInclude(BB, VectorTransform3(AffineVectorMake(OldMax[0], OldMin[1], OldMin[2]), Matrix));
  AABBInclude(BB, VectorTransform3(AffineVectorMake(OldMax[0], OldMin[1], OldMax[2]), Matrix));
  AABBInclude(BB, VectorTransform3(AffineVectorMake(OldMax[0], OldMax[1], OldMin[2]), Matrix));
  AABBInclude(BB, VectorTransform3(OldMax, Matrix));
end;
{ @end $004C4F4C }
{ @routine $004C50E8 AABBTransformDirection }
procedure AABBTransformDirection(var BB: TAABB; const Matrix: TMatrix);
var OldMin, OldMax: TAffineVector;
begin
  OldMin := BB.Min;
  OldMax := BB.Max;
  BB.Min := VectorTransformDirection(OldMin, Matrix);
  BB.Max := BB.Min;
  AABBInclude(BB, VectorTransformDirection(AffineVectorMake(OldMin[0], OldMin[1], OldMax[2]), Matrix));
  AABBInclude(BB, VectorTransformDirection(AffineVectorMake(OldMin[0], OldMax[1], OldMin[2]), Matrix));
  AABBInclude(BB, VectorTransformDirection(AffineVectorMake(OldMin[0], OldMax[1], OldMax[2]), Matrix));
  AABBInclude(BB, VectorTransformDirection(AffineVectorMake(OldMax[0], OldMin[1], OldMin[2]), Matrix));
  AABBInclude(BB, VectorTransformDirection(AffineVectorMake(OldMax[0], OldMin[1], OldMax[2]), Matrix));
  AABBInclude(BB, VectorTransformDirection(AffineVectorMake(OldMax[0], OldMax[1], OldMin[2]), Matrix));
  AABBInclude(BB, VectorTransformDirection(OldMax, Matrix));
end;
{ @end $004C50E8 }
{ @routine $004C5284 AABBScale }
procedure AABBScale(var BB: TAABB; const Scale: TAffineVector);
begin
  ScaleVector(BB.Min, Scale);
  ScaleVector(BB.Max, Scale);
end;
{ @end $004C5284 }
{ @routine $004C52A0 AABBInclude }
procedure AABBInclude(var BB: TAABB; const Point: TAffineVector);
begin
  if Point[0] < BB.Min[0] then BB.Min[0] := Point[0];
  if Point[0] > BB.Max[0] then BB.Max[0] := Point[0];
  if Point[1] < BB.Min[1] then BB.Min[1] := Point[1];
  if Point[1] > BB.Max[1] then BB.Max[1] := Point[1];
  if Point[2] < BB.Min[2] then BB.Min[2] := Point[2];
  if Point[2] > BB.Max[2] then BB.Max[2] := Point[2];
end;
{ @end $004C52A0 }
{ @routine $004C5304 BBToAABB }
function BBToAABB(const BB: THmgBoundingBox): TAABB;
var I: Integer;
begin
  SetVector3(Result.Min, BB[0]);
  SetVector3(Result.Max, BB[0]);
  for I := 1 to 7 do
  begin
    if BB[I][0] < Result.Min[0] then Result.Min[0] := BB[I][0];
    if BB[I][0] > Result.Max[0] then Result.Max[0] := BB[I][0];
    if BB[I][1] < Result.Min[1] then Result.Min[1] := BB[I][1];
    if BB[I][1] > Result.Max[1] then Result.Max[1] := BB[I][1];
    if BB[I][2] < Result.Min[2] then Result.Min[2] := BB[I][2];
    if BB[I][2] > Result.Max[2] then Result.Max[2] := BB[I][2];
  end;
end;
{ @end $004C5304 }
{ @routine $004C5390 AABBToBB }
function AABBToBB(const BB: TAABB): THmgBoundingBox;
begin
  SetPlanBB(Result, 0, BB.Max[0]);
  SetPlanBB(Result, 1, BB.Min[0]);
  SetPlanBB(Result, 2, BB.Max[1]);
  SetPlanBB(Result, 3, BB.Min[1]);
  SetPlanBB(Result, 4, BB.Max[2]);
  SetPlanBB(Result, 5, BB.Min[2]);
end;
{ @end $004C5390 }
{ @routine $004C541C OffsetAABB3 }
procedure OffsetAABB3(var BB: TAABB; const Delta: TAffineVector);
begin
  AddVector3(BB.Min, Delta);
  AddVector3(BB.Max, Delta);
end;
{ @end $004C541C }
{ @routine $004C5438 OffsetAABB4 }
procedure OffsetAABB4(var BB: TAABB; const Delta: TVector);
begin
  AddVector4(BB.Min, Delta);
  AddVector4(BB.Max, Delta);
end;
{ @end $004C5438 }
{ @routine $004C5454 IntersectAABBsAbsolute }
function IntersectAABBsAbsolute(const A, B: TAABB): Boolean;
begin
  Result := not ((A.Min[0] > B.Max[0]) or (A.Min[1] > B.Max[1]) or
    (A.Min[2] > B.Max[2]) or (B.Min[0] > A.Max[0]) or
    (B.Min[1] > A.Max[1]) or (B.Min[2] > A.Max[2]));
end;
{ @end $004C5454 }
{ @routine $004C549C ExtractAABBCorners }
procedure ExtractAABBCorners(const BB: TAABB; var Corners: TAABBCorners);
begin
  SetVectorXYZ(Corners[0], BB.Min[0], BB.Min[1], BB.Min[2]);
  SetVectorXYZ(Corners[1], BB.Min[0], BB.Min[1], BB.Max[2]);
  SetVectorXYZ(Corners[2], BB.Min[0], BB.Max[1], BB.Min[2]);
  SetVectorXYZ(Corners[3], BB.Min[0], BB.Max[1], BB.Max[2]);
  SetVectorXYZ(Corners[4], BB.Max[0], BB.Min[1], BB.Min[2]);
  SetVectorXYZ(Corners[5], BB.Max[0], BB.Min[1], BB.Max[2]);
  SetVectorXYZ(Corners[6], BB.Max[0], BB.Max[1], BB.Min[2]);
  SetVectorXYZ(Corners[7], BB.Max[0], BB.Max[1], BB.Max[2]);
end;
{ @end $004C549C }
{ @routine $004C5528 BSphereToAABB }
procedure BSphereToAABB(const Sphere: TBSphere; var BB: TAABB);
begin
  BB.Min := VectorSubtractScalar(TVector(Sphere), Sphere.Radius);
  BB.Max := VectorAddScalar(TVector(Sphere), Sphere.Radius);
end;
{ @end $004C5528 }
{ @routine $004C557C AABBContainsAABB }
function AABBContainsAABB(const Main, Test: TAABB): TSpaceContains;
begin
  if (Main.Min[0] < Test.Max[0]) and (Main.Min[1] < Test.Max[1]) and
    (Main.Min[2] < Test.Max[2]) and (Test.Min[0] < Main.Max[0]) and
    (Test.Min[1] < Main.Max[1]) and (Test.Min[2] < Main.Max[2]) then
  begin
    if (Test.Min[0] >= Main.Min[0]) and (Test.Min[1] >= Main.Min[1]) and
      (Test.Min[2] >= Main.Min[2]) and (Test.Max[0] <= Main.Max[0]) and
      (Test.Max[1] <= Main.Max[1]) and (Test.Max[2] <= Main.Max[2]) then
      Result := scContainsFully
    else
      Result := scContainsPartially;
  end
  else
    Result := scNoOverlap;
end;
{ @end $004C557C }
{ @routine $004C5608 AABBContainsBSphere }
function AABBContainsBSphere(const Main: TAABB; const Test: TBSphere): TSpaceContains;
var BB: TAABB;
begin
  BSphereToAABB(Test, BB);
  Result := AABBContainsAABB(Main, BB);
end;
{ @end $004C5608 }
{ @routine $004C5628 BSphereContainsAABB }
function BSphereContainsAABB(const Main: TBSphere; const Test: TAABB): TSpaceContains;
var Radius2: Single;
    ClippedCenter: TAffineVector;
    Corners: TAABBCorners;
    HitCount: Integer;
begin
  Radius2 := Sqr(Main.Radius);
  ClippedCenter := ClipToAABB(Main.Center, Test);
  if VectorDistance2(ClippedCenter, Main.Center) < Radius2 then
  begin
    ExtractAABBCorners(Test, Corners);
    HitCount := 0;
    if VectorDistance2(Main.Center, Corners[0]) < Radius2 then Inc(HitCount);
    if VectorDistance2(Main.Center, Corners[1]) < Radius2 then Inc(HitCount);
    if VectorDistance2(Main.Center, Corners[2]) < Radius2 then Inc(HitCount);
    if VectorDistance2(Main.Center, Corners[3]) < Radius2 then Inc(HitCount);
    if VectorDistance2(Main.Center, Corners[4]) < Radius2 then Inc(HitCount);
    if VectorDistance2(Main.Center, Corners[5]) < Radius2 then Inc(HitCount);
    if VectorDistance2(Main.Center, Corners[6]) < Radius2 then Inc(HitCount);
    if VectorDistance2(Main.Center, Corners[7]) < Radius2 then Inc(HitCount);
    // Seven, not eight: preserve the actual native predicate, even if odd.
    if HitCount = 7 then Result := scContainsFully
    else Result := scContainsPartially;
  end
  else Result := scNoOverlap;
end;
{ @end $004C5628 }
{ @routine $004C5720 ClipToAABB }
function ClipToAABB(const Vector: TAffineVector; const BB: TAABB): TAffineVector;
begin
  Result := Vector;
  if Result[0] < BB.Min[0] then Result[0] := BB.Min[0];
  if Result[1] < BB.Min[1] then Result[1] := BB.Min[1];
  if Result[2] < BB.Min[2] then Result[2] := BB.Min[2];
  if Result[0] > BB.Max[0] then Result[0] := BB.Max[0];
  if Result[1] > BB.Max[1] then Result[1] := BB.Max[1];
  if Result[2] > BB.Max[2] then Result[2] := BB.Max[2];
end;
{ @end $004C5720 }
{ @routine $004C5798 BBIntersectsRay }
function BBIntersectsRay(const BB: THmgBoundingBox; const Origin, Target: TAffineVector): Boolean;
var Front, Back: array[0..3] of TAffineVector;
    Direction: TAffineVector;
    I: Integer;
begin
  Direction := VectorSubtract3(Target, Origin);
  NormalizeVector3(Direction);
  for I := 0 to 3 do
  begin
    Front[I] := AffineVectorFromVector(BB[I]);
    Back[I] := AffineVectorFromVector(BB[I+4]);
  end;
  if RayCastTriangleIntersect(VectorMake(Origin), VectorMake(Direction), Front[0], Front[1], Front[2]) then
  begin Result := True; Exit; end;
  if RayCastTriangleIntersect(VectorMake(Origin), VectorMake(Direction), Front[0], Front[2], Front[3]) then
  begin Result := True; Exit; end;
  if RayCastTriangleIntersect(VectorMake(Origin), VectorMake(Direction), Back[0], Back[1], Back[2]) then
  begin Result := True; Exit; end;
  if RayCastTriangleIntersect(VectorMake(Origin), VectorMake(Direction), Back[0], Back[2], Back[3]) then
  begin Result := True; Exit; end;
  for I := 0 to 3 do
  begin
    if RayCastTriangleIntersect(VectorMake(Origin), VectorMake(Direction), Front[I], Front[(I+1) mod 4], Back[I]) then
    begin Result := True; Exit; end;
    if RayCastTriangleIntersect(VectorMake(Origin), VectorMake(Direction), Back[I], Back[(I+1) mod 4], Front[(I+1) mod 4]) then
    begin Result := True; Exit; end;
  end;
  Result := False;
end;
{ @end $004C5798 }
{ @routine $004C5A50 ExchangeAABBYZ }
procedure ExchangeAABBYZ(var BB: TAABB);
var Temp: Single;
begin
  Temp := BB.Min[1];
  BB.Min[1] := BB.Min[2];
  BB.Min[2] := Temp;
  Temp := BB.Max[1];
  BB.Max[1] := BB.Max[2];
  BB.Max[2] := Temp;
end;
{ @end $004C5A50 }
// @unit-initialization $004C5AA8
// @unit-finalization $004C5A78
initialization
finalization
end.
