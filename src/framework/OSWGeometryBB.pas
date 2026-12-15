unit OSWGeometryBB;

// Bounding-volume transformations and containment tests from GLScene GeometryBB.
interface

uses OSWVectorTypes, OSWGeometry;

type
  THmgBoundingBox = array[0..7] of TVector4f;
  TBoundingBox = THmgBoundingBox;
  TAABBCorners = array[0..7] of TAffineVector;
  TSpaceContains = (scNoOverlap, scContainsFully, scContainsPartially); // @size $01
  TClipRect = record // @size $10
    Left: Single; // @offset $00
    Top: Single; // @offset $04
    Right: Single; // @offset $08
    Bottom: Single; // @offset $0C
  end;
  TPlanIndices = array[0..3] of Integer;
  TPlanBB = array[0..5] of TPlanIndices;
  TDirPlan = array[0..5] of Integer;

const
  cBBFront :  TPlanIndices = (0, 1, 2, 3);
  cBBBack :   TPlanIndices = (4, 5, 6, 7);
  cBBLeft :   TPlanIndices = (0, 4, 7, 3);
  cBBRight :  TPlanIndices = (1, 5, 6, 2);
  cBBTop :    TPlanIndices = (0, 1, 5, 4);
  cBBBottom : TPlanIndices = (2, 3, 7, 6);
  cBBPlans: TPlanBB = ((0, 1, 2, 3), (4, 5, 6, 7), (0, 4, 7, 3), (1, 5, 6, 2), (0, 1, 5, 4), (2, 3, 7, 6)); // @addr $8F4D50
  cDirPlan: TDirPlan = (0, 0, 1, 1, 2, 2); // @addr $8F4DB0

procedure OffsetAABB(var Box: TAABB; const Delta: TVector3f); overload; // @addr $4C541C
procedure OffsetAABB(var Box: TAABB; const Delta: TVector4f); overload; // @addr $4C5438 @identity OffsetAABB4
function IntersectAABBsAbsolute(const A, B: TAABB): Boolean; // @addr $4C5454
function IntersectAABBs(const AABB1, AABB2: TAABB; const M1To2, M2To1: TMatrix): Boolean; // @unbound
function PlaneIntersectAABB(Normal: TAffineVector; D: Single; Box: TAABB): Boolean; // @unbound
function TriangleIntersectAABB(const Box: TAABB; V1, V2, V3: TAffineVector): Boolean; // @unbound

procedure SetPlanBB(var BB : THmgBoundingBox; const NumPlan : Integer; const Valeur : Double); // @addr $4C4D90
procedure AddAABB(var aabb : TAABB; const aabb1 : TAABB); // @addr $4C4DD8
procedure SetBB( var c : THmgBoundingBox; const v : TVector ); // @addr $4C4E40
procedure SetAABB(var bb : TAABB; const v : TVector); // @addr $4C4ED0
procedure BBTransform( var c : THmgBoundingBox; const m : TMatrix ); // @addr $4C4F10
procedure AABBTransform(var bb : TAABB; const m : TMatrix); // @addr $4C4F4C
procedure AABBTransformNorm(var bb : TAABB; const m : TMatrix); // @addr $4C50E8
procedure AABBScale(var bb : TAABB; const v : TAffineVector); // @addr $4C5284
procedure AABBInclude(var bb : TAABB; const p : TAffineVector); // @addr $4C52A0
function BBToAABB(const aBB : THmgBoundingBox) : TAABB; // @addr $4C5304 @ida "void __usercall $name(const THmgBoundingBox *BB@<eax>, TAABB *Result@<edx>);"
function AABBToBB(const anAABB : TAABB) : THmgBoundingBox; overload; // @addr $4C5390 @ida "void __usercall $name(const TAABB *AABB@<eax>, THmgBoundingBox *Result@<edx>);"
procedure ExtractAABBCorners(const AABB: TAABB; var AABBCorners : TAABBCorners); // @addr $4C549C
procedure AABBToBSphere(const AABB: TAABB; var Sphere: TBSphere); // @unbound
procedure BSphereToAABB(const BSphere : TBSphere; var AABB : TAABB); overload; // @addr $4C5528
function AABBContainsAABB(const mainAABB, testAABB : TAABB) : TSpaceContains; // @addr $4C557C
function AABBContainsBSphere(const mainAABB : TAABB; const testBSphere : TBSphere) : TSpaceContains; // @addr $4C5608
function BSphereContainsAABB(const mainBSphere : TBSphere; const testAABB : TAABB) : TSpaceContains; // @addr $4C5628
function ClipToAABB(const v : TAffineVector; const AABB : TAABB) : TAffineVector; // @addr $4C5720 @ida "void __usercall $name(const TAffineVector *V@<eax>, const TAABB *AABB@<edx>, TAffineVector *Result@<ecx>);"

procedure AABBFlipYZAxis(var Box: TAABB); // @addr $4C5A50
function SegmentAABBIntersect(const Box: TBoundingBox; const Start, Finish: TAffineVector): Boolean; // @addr $4C5798

function AddBB(var c1 : THmgBoundingBox; const c2 : THmgBoundingBox) : THmgBoundingBox; // @unbound
function BBMinX(const c : THmgBoundingBox ) : Single; // @unbound
function BBMaxX(const c : THmgBoundingBox ) : Single; // @unbound
function BBMinY(const c : THmgBoundingBox ) : Single; // @unbound
function BBMaxY(const c : THmgBoundingBox ) : Single; // @unbound
function BBMinZ(const c : THmgBoundingBox ) : Single; // @unbound
function BBMaxZ(const c : THmgBoundingBox ) : Single; // @unbound
procedure AABBFromSweep(var SweepAABB:TAABB; const Start,Dest:TVector; const Radius:Single); // @unbound
function AABBIntersection(const aabb1, aabb2 : TAABB) : TAABB; // @unbound
function AABBToBB(const anAABB : TAABB; const m : TMatrix) : THmgBoundingBox; overload; // @unbound @identity AABBToBBTransformed
function IntersectAABBsAbsoluteXY(const aabb1, aabb2 : TAABB) : Boolean; // @unbound
function IntersectAABBsAbsoluteXZ(const aabb1, aabb2 : TAABB) : Boolean; // @unbound
function AABBFitsInAABBAbsolute(const aabb1, aabb2 : TAABB) : Boolean; // @unbound
function PointInAABB(const p : TAffineVector; const aabb : TAABB) : Boolean; overload; // @unbound @identity PointInAABB3
function PointInAABB(const p : TVector; const aabb : TAABB) : Boolean; overload; // @unbound @identity PointInAABB4
function BSphereToAABB(const center : TAffineVector; radius : Single) : TAABB; overload; // @unbound @identity BSphereToAABB3
function BSphereToAABB(const center : TVector; radius : Single) : TAABB; overload; // @unbound @identity BSphereToAABB4
function PlaneContainsBSphere(const Location, Normal : TAffineVector; const testBSphere : TBSphere) : TSpaceContains; // @unbound
function BSphereContainsBSphere(const mainBSphere, testBSphere : TBSphere) : TSpaceContains; // @unbound
procedure IncludeInClipRect(var clipRect : TClipRect; x, y : Single); // @unbound
function AABBToClipRect(const aabb : TAABB; modelViewProjection : TMatrix;
                        viewportSizeX, viewportSizeY : Integer) : TClipRect; // @unbound

implementation

// Adapted from GLScene GeometryBB.pas, revision 3483 (Mozilla Public License).
{ @routine $4C4D90 SetPlanBB }
procedure SetPlanBB(var BB : THmgBoundingBox; const NumPlan : Integer; const Valeur : Double);
var
   i : Integer;
begin
   for i := 0 to 3 do
   begin
       BB[cBBPlans[NumPlan][i]][cDirPlan[NumPlan]] := Valeur;
       BB[cBBPlans[NumPlan][i]][3] := 1;
   end;
end;
{ @end $4C4D90 }

function AddBB(var c1 : THmgBoundingBox; const c2 : THmgBoundingBox) : THmgBoundingBox;

var
   i, j : Integer;
begin
   for i:=0 to 7 do begin
      for j:=0 to 3 do
          if c1[cBBFront[j]][0]<c2[i][0] then SetPlanBB(c1, 0, c2[i][0]);
      for j:=0 to 3 do
          if c1[cBBBack[j]][0]>c2[i][0] then SetPlanBB(c1, 1, c2[i][0]);
      for j:=0 to 3 do
          if c1[cBBLeft[j]][1]<c2[i][1] then SetPlanBB(c1, 2, c2[i][1]);
      for j:=0 to 3 do
          if c1[cBBRight[j]][1]>c2[i][1] then SetPlanBB(c1, 3, c2[i][1]);
      for j:=0 to 3 do
          if c1[cBBTop[j]][2]<c2[i][2] then SetPlanBB(c1, 4, c2[i][2]);
      for j:=0 to 3 do
          if c1[cBBBottom[j]][2]>c2[i][2] then SetPlanBB(c1, 5, c2[i][2]);
   end;
   Result:=c1;
end;

{ @routine $4C4DD8 AddAABB }
procedure AddAABB(var aabb : TAABB; const aabb1 : TAABB);
begin
   if aabb1.min[0]<aabb.min[0] then aabb.min[0]:=aabb1.min[0];
   if aabb1.min[1]<aabb.min[1] then aabb.min[1]:=aabb1.min[1];
   if aabb1.min[2]<aabb.min[2] then aabb.min[2]:=aabb1.min[2];
   if aabb1.max[0]>aabb.max[0] then aabb.max[0]:=aabb1.max[0];
   if aabb1.max[1]>aabb.max[1] then aabb.max[1]:=aabb1.max[1];
   if aabb1.max[2]>aabb.max[2] then aabb.max[2]:=aabb1.max[2];
end;
{ @end $4C4DD8 }

{ @routine $4C4E40 SetBB }
procedure SetBB( var c : THmgBoundingBox; const v : TVector );
begin
   SetPlanBB( c, 0, v[0] );
   SetPlanBB( c, 1, -v[0] );
   SetPlanBB( c, 2, v[1] );
   SetPlanBB( c, 3, -v[1] );
   SetPlanBB( c, 4, v[2] );
   SetPlanBB( c, 5, -v[2] );
end;
{ @end $4C4E40 }

{ @routine $4C4ED0 SetAABB }
procedure SetAABB(var bb : TAABB; const v : TVector);
begin
   bb.max[0]:=Abs(v[0]);
   bb.max[1]:=Abs(v[1]);
   bb.max[2]:=Abs(v[2]);
   bb.min[0]:=-bb.max[0];
   bb.min[1]:=-bb.max[1];
   bb.min[2]:=-bb.max[2];
end;
{ @end $4C4ED0 }

{ @routine $4C4F10 BBTransform }
procedure BBTransform( var c : THmgBoundingBox; const m : TMatrix );
var
   i : Integer;
begin
   for i:=0 to 7 do
      c[i]:=VectorTransform(c[i], m);
end;
{ @end $4C4F10 }

{ @routine $4C4F4C AABBTransform }
procedure AABBTransform(var bb : TAABB; const m : TMatrix);
var
   oldMin, oldMax : TAffineVector;
begin
   oldMin:=bb.min;
   oldMax:=bb.max;
   bb.min:=VectorTransform(oldMin , m);
   bb.max:=bb.min;
   AABBInclude(bb, VectorTransform(AffineVectorMake(oldMin[0], oldMin[1], oldMax[2]), m));
   AABBInclude(bb, VectorTransform(AffineVectorMake(oldMin[0], oldMax[1], oldMin[2]), m));
   AABBInclude(bb, VectorTransform(AffineVectorMake(oldMin[0], oldMax[1], oldMax[2]), m));
   AABBInclude(bb, VectorTransform(AffineVectorMake(oldMax[0], oldMin[1], oldMin[2]), m));
   AABBInclude(bb, VectorTransform(AffineVectorMake(oldMax[0], oldMin[1], oldMax[2]), m));
   AABBInclude(bb, VectorTransform(AffineVectorMake(oldMax[0], oldMax[1], oldMin[2]), m));
   AABBInclude(bb, VectorTransform(oldMax , m));
end;
{ @end $4C4F4C }

{ @routine $4C50E8 AABBTransformNorm }
procedure AABBTransformNorm(var bb : TAABB; const m : TMatrix);
var
   oldMin, oldMax : TAffineVector;
begin
   oldMin:=bb.min;
   oldMax:=bb.max;
   bb.min:=NormTransform(oldMin , m);
   bb.max:=bb.min;
   AABBInclude(bb, NormTransform(AffineVectorMake(oldMin[0], oldMin[1], oldMax[2]), m));
   AABBInclude(bb, NormTransform(AffineVectorMake(oldMin[0], oldMax[1], oldMin[2]), m));
   AABBInclude(bb, NormTransform(AffineVectorMake(oldMin[0], oldMax[1], oldMax[2]), m));
   AABBInclude(bb, NormTransform(AffineVectorMake(oldMax[0], oldMin[1], oldMin[2]), m));
   AABBInclude(bb, NormTransform(AffineVectorMake(oldMax[0], oldMin[1], oldMax[2]), m));
   AABBInclude(bb, NormTransform(AffineVectorMake(oldMax[0], oldMax[1], oldMin[2]), m));
   AABBInclude(bb, NormTransform(oldMax , m));
end;
{ @end $4C50E8 }

{ @routine $4C5284 AABBScale }
procedure AABBScale(var bb : TAABB; const v : TAffineVector);
begin
  ScaleVector(bb.min,v);
  ScaleVector(bb.max,v);
end;
{ @end $4C5284 }

function BBMinX(const c : THmgBoundingBox ) : Single;
var
   i : Integer;
begin
   Result:=c[0][0];
   for i:=1 to 7 do
      Result:=MinFloat(Result, c[i][0]);
end;

function BBMaxX(const c : THmgBoundingBox ) : Single;
var
   i : Integer;
begin
   result := c[0][0];
   for i := 1 to 7 do
      result := MaxFloat( Result, c[i][0] );
end;

function BBMinY(const c : THmgBoundingBox ) : Single;
var
   i : Integer;
begin
   result := c[0][1];
   for i := 1 to 7 do
      Result := MinFloat( Result, c[i][1] );
end;

function BBMaxY(const c : THmgBoundingBox ) : Single;
var
   i : Integer;
begin
   Result := c[0][1];
   for i := 1 to 7 do
      Result := MaxFloat( Result, c[i][1] );
end;

function BBMinZ(const c : THmgBoundingBox ) : Single;
var
   i : Integer;
begin
   Result := c[0][2];
   for i := 1 to 7 do
      Result := MinFloat( Result, c[i][2] );
end;

function BBMaxZ(const c : THmgBoundingBox ) : Single;
var
   i : Integer;
begin
   Result := c[0][2];
   for i := 1 to 7 do
      Result := MaxFloat( Result, c[i][2] );
end;

{ @routine $4C52A0 AABBInclude }
procedure AABBInclude(var bb : TAABB; const p : TAffineVector);
begin
   if p[0]<bb.min[0] then bb.min[0]:=p[0];
   if p[0]>bb.max[0] then bb.max[0]:=p[0];
   if p[1]<bb.min[1] then bb.min[1]:=p[1];
   if p[1]>bb.max[1] then bb.max[1]:=p[1];
   if p[2]<bb.min[2] then bb.min[2]:=p[2];
   if p[2]>bb.max[2] then bb.max[2]:=p[2];
end;
{ @end $4C52A0 }

procedure AABBFromSweep(var SweepAABB:TAABB; const Start,Dest:TVector; const Radius:Single);
begin
   if Start[0]<Dest[0] then
   begin
     SweepAABB.min[0]:=Start[0]-radius;
     SweepAABB.max[0]:=Dest[0]+radius;
   end
   else
   begin
     SweepAABB.min[0]:=Dest[0]-radius;
     SweepAABB.max[0]:=Start[0]+radius;
   end;

   if Start[1]<Dest[1] then
   begin
     SweepAABB.min[1]:=Start[1]-radius;
     SweepAABB.max[1]:=Dest[1]+radius;
   end
   else
   begin
     SweepAABB.min[1]:=Dest[1]-radius;
     SweepAABB.max[1]:=Start[1]+radius;
   end;

   if Start[2]<Dest[2] then
   begin
     SweepAABB.min[2]:=Start[2]-radius;
     SweepAABB.max[2]:=Dest[2]+radius;
   end
   else
   begin
     SweepAABB.min[2]:=Dest[2]-radius;
     SweepAABB.max[2]:=Start[2]+radius;
   end;
end;

function AABBIntersection(const aabb1, aabb2 : TAABB) : TAABB;
var
   i : Integer;
begin
   for i:=0 to 2 do begin
      Result.min[i]:=MaxFloat(aabb1.min[i], aabb2.min[i]);
      Result.max[i]:=MinFloat(aabb1.max[i], aabb2.max[i]);
   end;
end;

{ @routine $4C5304 BBToAABB }
function BBToAABB(const aBB : THmgBoundingBox) : TAABB;
var
   i : Integer;
begin
   SetVector(Result.min, aBB[0]);
   SetVector(Result.max, aBB[0]);
   for i:=1 to 7 do begin
      if aBB[i][0]<Result.min[0] then
         Result.min[0]:=aBB[i][0];
      if aBB[i][0]>Result.max[0] then
         Result.max[0]:=aBB[i][0];
      if aBB[i][1]<Result.min[1] then
         Result.min[1]:=aBB[i][1];
      if aBB[i][1]>Result.max[1] then
         Result.max[1]:=aBB[i][1];
      if aBB[i][2]<Result.min[2] then
         Result.min[2]:=aBB[i][2];
      if aBB[i][2]>Result.max[2] then
         Result.max[2]:=aBB[i][2];
   end;
end;
{ @end $4C5304 }

{ @routine $4C5390 AABBToBB }
function AABBToBB(const anAABB : TAABB) : THmgBoundingBox;
begin
   with anAABB do begin
      SetPlanBB( Result, 0, max[0] );
      SetPlanBB( Result, 1, min[0] );
      SetPlanBB( Result, 2, max[1] );
      SetPlanBB( Result, 3, min[1] );
      SetPlanBB( Result, 4, max[2] );
      SetPlanBB( Result, 5, min[2] );
   end;
end;
{ @end $4C5390 }

function AABBToBB(const anAABB : TAABB; const m : TMatrix) : THmgBoundingBox; // @identity AABBToBBTransformed
begin
   Result:=AABBToBB(anAABB);
   BBTransform(Result, m);
end;

{ @routine $4C541C OffsetAABB }
procedure OffsetAABB(var Box: TAABB; const Delta: TVector3f);
begin
  AddVector(Box.Min, Delta);
  AddVector(Box.Max, Delta);
end;
{ @end $4C541C }

{ @routine $4C5438 OffsetAABB4 }
procedure OffsetAABB(var Box: TAABB; const Delta: TVector4f); // @identity OffsetAABB4
begin
  AddVector(Box.Min, Delta);
  AddVector(Box.Max, Delta);
end;
{ @end $4C5438 }

function IntersectAABBs(const AABB1, AABB2: TAABB; const M1To2, M2To1: TMatrix): Boolean;
const
  cWires : array[0..11,0..1] of Integer //Points of the wire
         = ((0,1),(1,2),(2,3),(3,0),
            (4,5),(5,6),(6,7),(7,4),
            (0,4),(1,5),(2,6),(3,7));
  cPlanes : array[0..5,0..3] of Integer //points of the planes
         = ((1,2,6,5), (2,3,7,6), (0,1,2,3), (0,3,7,4), (0,1,5,4), (5,6,7,4));

   procedure MakeAABBPoints(const AABB : TAABB; var pt : array of TAffineVector);
   begin
      with AABB do begin
         SetVector(pt[0], min[0], min[1], min[2]);
         SetVector(pt[1], max[0], min[1], min[2]);
         SetVector(pt[2], max[0], max[1], min[2]);
         SetVector(pt[3], min[0], max[1], min[2]);
         SetVector(pt[4], min[0], min[1], max[2]);
         SetVector(pt[5], max[0], min[1], max[2]);
         SetVector(pt[6], max[0], max[1], max[2]);
         SetVector(pt[7], min[0], max[1], max[2]);
      end;
   end;

   procedure MakePlanes(const pt : array of TAffineVector; var planes : array of THmgPlane);
   var
      i : Integer;
   begin
      for i:=0 to 5 do
         planes[i]:=PlaneMake(pt[cPlanes[i, 0]], pt[cPlanes[i, 1]], pt[cPlanes[i, 2]]);
   end;

var
  pt1, pt2: array[0..7] of TAffineVector;
  pt:TAffineVector;
  Planes2: array[0..5] of THmgPlane;
  i, t: integer;
  V: TAffineVector;
  P: TVector;
begin
  result:= false;

  MakeAABBPoints(AABB1, pt1);
  MakeAABBPoints(AABB2, pt2);
  for i:=0 to 7 do
  begin
    pt:= VectorTransform(pt2[i], m2To1);

    if IsInRange(pt[0], AABB1.Min[0], AABB1.Max[0]) and
      IsInRange(pt[1], AABB1.Min[1], AABB1.Max[1]) and
      IsInRange(pt[2], AABB1.Min[2], AABB1.Max[2]) then
    begin
      result:= true;
      exit;
    end;
  end;

  for i:=0 to 7 do
  begin
    pt1[i]:= VectorTransform(pt1[i], m1To2);

    if IsInRange(pt1[i][0], AABB2.Min[0], AABB2.Max[0]) and
      IsInRange(pt1[i][1], AABB2.Min[1], AABB2.Max[1]) and
      IsInRange(pt1[i][2], AABB2.Min[2], AABB2.Max[2]) then
    begin
      result:= true;
      exit;
    end;
  end;

  MakePlanes(pt2, Planes2);

  for i:=0 to 11 do
  begin
    for t:=0 to 5 do
    begin

      V:= VectorSubtract(pt1[cWires[i,0]], pt1[cWires[i,1]]);
      if IntersectLinePlane(VectorMake(pt1[cWires[i,0]], 0), VectorMake(V, 0), Planes2[t], @P) = 1 then
      begin

        if IsInRange(P[0], pt1[cWires[i,0]][0], pt1[cWires[i,1]][0]) and
          IsInRange(P[1], pt1[cWires[i,0]][1], pt1[cWires[i,1]][1]) and
          IsInRange(P[2], pt1[cWires[i,0]][2], pt1[cWires[i,1]][2]) then
        begin

          if IsInRange(P[0], pt2[cPlanes[t, 0]][0], pt2[cPlanes[t, 2]][0]) and
            IsInRange(P[1], pt2[cPlanes[t, 0]][1], pt2[cPlanes[t, 2]][1]) and
            IsInRange(P[2], pt2[cPlanes[t, 0]][2], pt2[cPlanes[t, 2]][2]) then
          begin
            result:= true;
            exit;
          end;
        end;
      end;
    end;
  end;
end;

function IntersectAABBsAbsoluteXY(const aabb1, aabb2 : TAABB) : Boolean;
begin
  result:= false;

  if (AABB2.min[0]>AABB1.max[0])or (AABB2.min[1]>AABB1.max[1]) then Exit
  else if (AABB2.max[0]<AABB1.min[0])or (AABB2.max[1]<AABB1.min[1]) then Exit
  else Result:=true;

end;

function IntersectAABBsAbsoluteXZ(const aabb1, aabb2 : TAABB) : Boolean;
begin
  result :=
   ((AABB1.min[0]<AABB2.max[0]) and
    (AABB1.min[2]<AABB2.max[2]) and

    (AABB2.min[0]<AABB1.max[0]) and
    (AABB2.min[2]<AABB1.max[2]));
end;

{ @routine $4C5454 IntersectAABBsAbsolute }
function IntersectAABBsAbsolute(const A, B: TAABB): Boolean;
begin
  Result := not ((A.Min[0] > B.Max[0]) or (A.Min[1] > B.Max[1]) or
    (A.Min[2] > B.Max[2]) or (B.Min[0] > A.Max[0]) or
    (B.Min[1] > A.Max[1]) or (B.Min[2] > A.Max[2]));
end;
{ @end $4C5454 }

function AABBFitsInAABBAbsolute(const aabb1, aabb2 : TAABB) : Boolean;
begin
  // AABB1 fits completely inside AABB2?
  // AABB1 min must be >= to AABB2 min
  // AABB1 max must be <= to AABB2 max

  result :=
    (AABB1.min[0]>=AABB2.min[0]) and
    (AABB1.min[1]>=AABB2.min[1]) and
    (AABB1.min[2]>=AABB2.min[2]) and

    (AABB1.max[0]<=AABB2.max[0]) and
    (AABB1.max[1]<=AABB2.max[1]) and
    (AABB1.max[2]<=AABB2.max[2]);
end;

function PointInAABB(const p : TAffineVector; const aabb : TAABB) : Boolean; // @identity PointInAABB3
begin
   Result:=    (p[0]<=aabb.max[0]) and (p[0]>=aabb.min[0])
           and (p[1]<=aabb.max[1]) and (p[1]>=aabb.min[1])
           and (p[2]<=aabb.max[2]) and (p[2]>=aabb.min[2]);
end;

function PointInAABB(const p : TVector; const aabb : TAABB) : Boolean; // @identity PointInAABB4
begin
   Result:=    (p[0]<=aabb.max[0]) and (p[0]>=aabb.min[0])
           and (p[1]<=aabb.max[1]) and (p[1]>=aabb.min[1])
           and (p[2]<=aabb.max[2]) and (p[2]>=aabb.min[2]);
end;

function PlaneIntersectAABB(Normal: TAffineVector; D: Single; Box: TAABB): Boolean;
var
  VMax, VMin: TAffineVector;
  I: Integer;
begin
  Result := False;
  for I := 0 to 2 do
    if Normal[I] > 0 then
    begin
      VMin[I] := Box.Min[I];
      VMax[I] := Box.Max[I];
    end
    else
    begin
      VMin[I] := Box.Max[I];
      VMax[I] := Box.Min[I];
    end;
  if VectorDotProduct(Normal, VMin) + D > 0 then Exit;
  if VectorDotProduct(Normal, VMax) + D >= 0 then Result := True;
end;

function TriangleIntersectAABB(const Box: TAABB; V1, V2, V3: TAffineVector): Boolean;
var
  D, Minimum, Maximum: Single;
  Axis, Normal: TAffineVector;
  Edges, Axes: array[1..3] of TAffineVector;
  I, J: Integer;
  P1, P2, P3, Radius: Single;
begin
  Result := False;
  VectorSubtract(V2, V1, Edges[1]);
  VectorSubtract(V3, V2, Edges[2]);
  VectorSubtract(V1, V3, Edges[3]);
  Axes[1] := XVector;
  Axes[2] := YVector;
  Axes[3] := ZVector;
  Minimum := MinXYZComponent(AffineVectorMake(V1[0], V2[0], V3[0]));
  Maximum := MaxXYZComponent(AffineVectorMake(V1[0], V2[0], V3[0]));
  if (Minimum > Box.Max[0]) or (Maximum < Box.Min[0]) then Exit;
  Minimum := MinXYZComponent(AffineVectorMake(V1[1], V2[1], V3[1]));
  Maximum := MaxXYZComponent(AffineVectorMake(V1[1], V2[1], V3[1]));
  if (Minimum > Box.Max[1]) or (Maximum < Box.Min[1]) then Exit;
  Minimum := MinXYZComponent(AffineVectorMake(V1[2], V2[2], V3[2]));
  Maximum := MaxXYZComponent(AffineVectorMake(V1[2], V2[2], V3[2]));
  if (Minimum > Box.Max[2]) or (Maximum < Box.Min[2]) then Exit;

  VectorCrossProduct(Edges[1], Edges[2], Normal);
  D := -VectorDotProduct(Normal, V1);
  if not PlaneIntersectAABB(Normal, D, Box) then Exit;

  for I := 1 to 3 do
    for J := 1 to 3 do
    begin
      VectorCrossProduct(Axes[I], Edges[J], Axis);
      P1 := VectorDotProduct(Axis, V1);
      P2 := VectorDotProduct(Axis, V2);
      P3 := VectorDotProduct(Axis, V3);
      Radius := Box.Max[0] * Abs(Axis[0]) + Box.Max[1] * Abs(Axis[1]) + Box.Max[2] * Abs(Axis[2]);
      if (MinFloat(P1, P2, P3) > Radius) or (MaxFloat(P1, P2, P3) < -Radius) then Exit;
    end;
  Result := True;
end;

{ @routine $4C549C ExtractAABBCorners }
procedure ExtractAABBCorners(const AABB: TAABB; var AABBCorners : TAABBCorners);
begin
  MakeVector(AABBCorners[0], AABB.min[0], AABB.min[1], AABB.min[2]);
  MakeVector(AABBCorners[1], AABB.min[0], AABB.min[1], AABB.max[2]);
  MakeVector(AABBCorners[2], AABB.min[0], AABB.max[1], AABB.min[2]);
  MakeVector(AABBCorners[3], AABB.min[0], AABB.max[1], AABB.max[2]);

  MakeVector(AABBCorners[4], AABB.max[0], AABB.min[1], AABB.min[2]);
  MakeVector(AABBCorners[5], AABB.max[0], AABB.min[1], AABB.max[2]);
  MakeVector(AABBCorners[6], AABB.max[0], AABB.max[1], AABB.min[2]);
  MakeVector(AABBCorners[7], AABB.max[0], AABB.max[1], AABB.max[2]);
end;
{ @end $4C549C }

procedure AABBToBSphere(const AABB: TAABB; var Sphere: TBSphere);
begin
  Sphere.Center := VectorScale(VectorAdd(AABB.Min, AABB.Max), 0.5);
  Sphere.Radius := VectorDistance(AABB.Min, AABB.Max) * 0.5;
end;

{ @routine $4C5528 BSphereToAABB }
procedure BSphereToAABB(const BSphere : TBSphere; var AABB : TAABB);
begin
   AABB.min:=VectorSubtract(BSphere.Center, BSphere.Radius);
   AABB.max:=VectorAdd(BSphere.Center, BSphere.Radius);
end;
{ @end $4C5528 }

function BSphereToAABB(const center : TAffineVector; radius : Single) : TAABB; // @identity BSphereToAABB3
begin
   Result.min:=VectorSubtract(center, radius);
   Result.max:=VectorAdd(center, radius);
end;

function BSphereToAABB(const center : TVector; radius : Single) : TAABB; // @identity BSphereToAABB4
begin
   SetVector(Result.min, VectorSubtract(center, radius));
   SetVector(Result.max, VectorAdd(center, radius));
end;

{ @routine $4C557C AABBContainsAABB }
function AABBContainsAABB(const mainAABB, testAABB : TAABB) : TSpaceContains;
begin
  // AABB1 fits completely inside AABB2?
  // AABB1 min must be >= to AABB2 min
  // AABB1 max must be <= to AABB2 max

  if
   ((mainAABB.min[0]<testAABB.max[0]) and
    (mainAABB.min[1]<testAABB.max[1]) and
    (mainAABB.min[2]<testAABB.max[2]) and

    (testAABB.min[0]<mainAABB.max[0]) and
    (testAABB.min[1]<mainAABB.max[1]) and
    (testAABB.min[2]<mainAABB.max[2])) then
  begin
    if(testAABB.min[0]>=mainAABB.min[0]) and
      (testAABB.min[1]>=mainAABB.min[1]) and
      (testAABB.min[2]>=mainAABB.min[2]) and

      (testAABB.max[0]<=mainAABB.max[0]) and
      (testAABB.max[1]<=mainAABB.max[1]) and
      (testAABB.max[2]<=mainAABB.max[2]) then
      result := scContainsFully
    else
      result := scContainsPartially;
  end else
    result := scNoOverlap;
end;
{ @end $4C557C }

{ @routine $4C5608 AABBContainsBSphere }
function AABBContainsBSphere(const mainAABB : TAABB; const testBSphere : TBSphere) : TSpaceContains;
var
  testAABB : TAABB;
begin
  BSphereToAABB(testBSphere, testAABB);
  result := AABBContainsAABB(mainAABB, testAABB);
end;
{ @end $4C5608 }

function PlaneContainsBSphere(const Location, Normal : TAffineVector; const testBSphere : TBSphere) : TSpaceContains;
var
  Dist : single;
begin
  Dist := PointPlaneDistance(testBSphere.Center, Location, Normal);

  if Dist > testBSphere.Radius then
    result := scNoOverlap
  else if abs(Dist)<= testBSphere.Radius then
    result := scContainsPartially
  else
    result := scContainsFully;
end;

{ @routine $4C5628 BSphereContainsAABB }
function BSphereContainsAABB(const mainBSphere : TBSphere; const testAABB : TAABB) : TSpaceContains;
var
  r2: single;
  ClippedCenter : TAffineVector;

  AABBCorners : TAABBCorners;
  CornerHitCount : integer;
begin
  r2 := sqr(mainBSphere.Radius);

  ClippedCenter := ClipToAABB(mainBSphere.Center, testAABB);

  if VectorDistance2(ClippedCenter, mainBSphere.Center) < r2 then
  begin
    ExtractAABBCorners(testAABB, AABBCorners);

    CornerHitCount := 0;
    // BSphere fully contains aabb if all corners of aabb are within bsphere.
    if (VectorDistance2(mainBSphere.Center, AABBCorners[0]) < r2) then inc(CornerHitCount);
    if (VectorDistance2(mainBSphere.Center, AABBCorners[1]) < r2) then inc(CornerHitCount);
    if (VectorDistance2(mainBSphere.Center, AABBCorners[2]) < r2) then inc(CornerHitCount);
    if (VectorDistance2(mainBSphere.Center, AABBCorners[3]) < r2) then inc(CornerHitCount);
    if (VectorDistance2(mainBSphere.Center, AABBCorners[4]) < r2) then inc(CornerHitCount);
    if (VectorDistance2(mainBSphere.Center, AABBCorners[5]) < r2) then inc(CornerHitCount);
    if (VectorDistance2(mainBSphere.Center, AABBCorners[6]) < r2) then inc(CornerHitCount);
    if (VectorDistance2(mainBSphere.Center, AABBCorners[7]) < r2) then inc(CornerHitCount);

    if CornerHitCount=7 then
      result := scContainsFully
    else
      result := scContainsPartially;
  end else
    result := scNoOverlap;
end;
{ @end $4C5628 }

function BSphereContainsBSphere(const mainBSphere, testBSphere : TBSphere) : TSpaceContains;
var
  d2 : single;
begin
  d2 := VectorDistance2(mainBSphere.Center, testBSphere.Center);

  if d2<sqr(mainBSphere.Radius+testBSphere.Radius) then
  begin
    if d2<sqr(mainBSphere.Radius-testBSphere.Radius) then
      result := scContainsFully
    else
      result := scContainsPartially;
  end else
    result := scNoOverlap;
end;

{ @routine $4C5720 ClipToAABB }
function ClipToAABB(const v : TAffineVector; const AABB : TAABB) : TAffineVector;
begin
  result := v;

  if result[0]<AABB.min[0] then result[0] := AABB.min[0];
  if result[1]<AABB.min[1] then result[1] := AABB.min[1];
  if result[2]<AABB.min[2] then result[2] := AABB.min[2];

  if result[0]>AABB.max[0] then result[0] := AABB.max[0];
  if result[1]>AABB.max[1] then result[1] := AABB.max[1];
  if result[2]>AABB.max[2] then result[2] := AABB.max[2];
end;
{ @end $4C5720 }

procedure IncludeInClipRect(var clipRect : TClipRect; x, y : Single);
begin
   with clipRect do begin
      if x<Left then Left:=x;
      if x>Right then Right:=x;
      if y<Top then Top:=y;
      if y>Bottom then Bottom:=y;
   end;
end;

function AABBToClipRect(const aabb : TAABB; modelViewProjection : TMatrix;
                        viewportSizeX, viewportSizeY : Integer) : TClipRect;
var
   i : Integer;
   v, vt : TVector;
   minmax : array [0..1] of PAffineVector;
begin
   minmax[0]:=@aabb.min;
   minmax[1]:=@aabb.max;
   v[3]:=1;
   for i:=0 to 7 do begin
      v[0]:=minmax[i and 1][0];
      v[1]:=minmax[(i shr 1) and 1][1];
      v[2]:=minmax[(i shr 2) and 1][2];

      // Project
      vt:=VectorTransform(v, modelViewProjection);
      ScaleVector(vt, 1/vt[3]);

      // Convert to screen coordinates
      if i>0 then
         IncludeInClipRect(Result, viewportSizeX*(vt[0]+1)*0.5, viewportSizeY*(vt[1]+1)*0.5)
      else begin
         Result.Left:=viewportSizeX*(vt[0]+1)*0.5;
         Result.Top:=viewportSizeY*(vt[1]+1)*0.5;
         Result.Right:=Result.Left;
         Result.Bottom:=Result.Top;
      end;
   end;
end;

{ @routine $4C5798 SegmentAABBIntersect }
function SegmentAABBIntersect(const Box: TBoundingBox; const Start, Finish: TAffineVector): Boolean;
var
  Base, Top: array[0..3] of TAffineVector;
  Direction: TAffineVector;
  I: Integer;
begin
  Direction := VectorSubtract(Finish, Start);
  NormalizeVector(Direction);
  for I := 0 to 3 do
  begin
    Base[I] := AffineVectorMake(Box[I]);
    Top[I] := AffineVectorMake(Box[I + 4]);
  end;
  if RayCastTriangleIntersect(VectorMake(Start, 0), VectorMake(Direction, 0),
    Base[0], Base[1], Base[2], nil, nil) then
  begin
    Result := True;
    Exit;
  end;
  if RayCastTriangleIntersect(VectorMake(Start, 0), VectorMake(Direction, 0),
    Base[0], Base[2], Base[3], nil, nil) then
  begin
    Result := True;
    Exit;
  end;
  if RayCastTriangleIntersect(VectorMake(Start, 0), VectorMake(Direction, 0),
    Top[0], Top[1], Top[2], nil, nil) then
  begin
    Result := True;
    Exit;
  end;
  if RayCastTriangleIntersect(VectorMake(Start, 0), VectorMake(Direction, 0),
    Top[0], Top[2], Top[3], nil, nil) then
  begin
    Result := True;
    Exit;
  end;
  for I := 0 to 3 do
  begin
    if RayCastTriangleIntersect(VectorMake(Start, 0), VectorMake(Direction, 0),
      Base[I], Base[(I + 1) mod 4], Top[I], nil, nil) then
    begin
      Result := True;
      Exit;
    end;
    if RayCastTriangleIntersect(VectorMake(Start, 0), VectorMake(Direction, 0),
      Top[I], Top[(I + 1) mod 4], Base[(I + 1) mod 4], nil, nil) then
    begin
      Result := True;
      Exit;
    end;
  end;
  Result := False;
end;
{ @end $4C5798 }

{ @routine $4C5A50 AABBFlipYZAxis }
procedure AABBFlipYZAxis(var Box: TAABB);
var
  Swap: Single;
begin
  Swap := Box.Min[1];
  Box.Min[1] := Box.Min[2];
  Box.Min[2] := Swap;
  Swap := Box.Max[1];
  Box.Max[1] := Box.Max[2];
  Box.Max[2] := Swap;
end;
{ @end $4C5A50 }

// @unit-initialization $4C5AA8
// @unit-finalization $4C5A78
initialization
finalization
end.
