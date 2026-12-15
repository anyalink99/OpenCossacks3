unit OSWOctree;

interface

uses Classes, OSWGeometry, OSWVectorLists;

type
  TOctreeTriangleInfo = record // @size $28
    Index: Integer; // @offset $00
    Vertex: array[0..2] of TAffineVector; // @offset $04
  end;
  POctreeTriangleInfo = ^TOctreeTriangleInfo;

  POctreeNode = ^TOctreeNode;
  TOctreeNode = record // @size $3C
    MinExtent: TAffineVector; // @offset $00
    MaxExtent: TAffineVector; // @offset $0C
    TriArray: array of Integer; // @offset $18
    ChildArray: array[0..7] of POctreeNode; // @offset $1C
  end;

  TOctree = class(TObject) // @size $38
  private
    procedure CreateTree(Depth: Integer); // @addr $4F4270
    procedure CutMesh; // @addr $4F42EC
    function GetMidPoint(Minimum, Maximum: Single): Single; // @addr $4F4354
    function GetExtent(const Flags: array of Byte; ParentNode: POctreeNode): TAffineVector; // @addr $4F437C @ida "void __userpurge $name(TOctree *Self@<eax>, const char *Flags@<edx>, int LastFlag@<ecx>, POctreeNode ParentNode@<^4>, TAffineVector *Result@<^0>);"
    procedure Refine(ParentNode: POctreeNode; Level: Integer); // @addr $4F44D8
    function PointInNode(const MinExtent, MaxExtent, Point: TAffineVector): Boolean; // @addr $4F45EC
    function SphereInNode(const MinExtent, MaxExtent: TAffineVector; const Center: TVector; Radius: Single): Boolean; // @addr $4F463C
    procedure WalkSphereToLeafX(Node: POctreeNode; const Center: TVector; Radius: Single); // @addr $4F46F4
    procedure WalkRayToLeaf(Node: POctreeNode; const Point, Direction: TVector); // @addr $4F4750
    procedure WalkRayToLeafX(Node: POctreeNode; const Point, Direction: TVector); // @addr $4F4780
    function TriIntersectNode(const MinExtent, MaxExtent, V1, V2, V3: TAffineVector): Boolean; // @addr $4F47E0
    procedure WalkTriToLeaf(Node: POctreeNode; const V1, V2, V3: TAffineVector); // @addr $4F48F0
    procedure WalkTriToLeafX(Node: POctreeNode; const V1, V2, V3: TAffineVector); // @addr $4F4924
  public
    WorldMinExtent: TAffineVector; // @offset $04
    WorldMaxExtent: TAffineVector; // @offset $10
    RootNode: POctreeNode; // @offset $1C
    MaxLevel: Integer; // @offset $20
    NodeCount: Integer; // @offset $24
    TriCountMesh: Integer; // @offset $28
    TriCountOctree: Integer; // @offset $2C
    MeshCount: Integer; // @offset $30
    TriangleFiler: TAffineVectorList; // @offset $34
    function GetTrianglesFromNodesIntersectingCube(const ObjectBounds: TAABB; const ObjectToSelf, SelfToObject: TMatrix): TAffineVectorList; // @unbound
    function AABBIntersect(const Box: TAABB; M1To2, M2To1: TMatrix; Triangles: TAffineVectorList): Boolean; // @unbound
    function TriangleIntersect(const A, B, C: TAffineVector): Boolean; // @unbound
    destructor Destroy; override; // @addr $4F41E4
    procedure DisposeTree; // @addr $4F4248
    procedure InitializeTree(const WorldMinimum, WorldMaximum: TAffineVector;
      const Triangles: TAffineVectorList; const Depth: Integer); // @addr $4F4410
    procedure WalkSphereToLeaf(Node: POctreeNode; const Center: TVector; Radius: Single); // @addr $4F46C4
    function RayCastIntersect(const Origin, Direction: TVector; IntersectPoint: PVector4f = nil;
       IntersectNormal: PVector4f = nil; TriangleInfo: POctreeTriangleInfo = nil): Boolean; // @addr $4F49C4
    function SphereSweepIntersect(const Origin, Direction: TVector; const Velocity, Radius: Single;
       IntersectPoint: PVector4f = nil; IntersectNormal: PVector4f = nil): Boolean; // @addr $4F4B74
    procedure ConvertR4(Node: POctreeNode; const Scale: TAffineVector); // @unbound
    procedure WalkPointToLeaf(Node: POctreeNode; const Point: TAffineVector); // @unbound
    procedure WalkPointToLeafX(Node: POctreeNode; const Point: TAffineVector); // @unbound
    function GetTrianglesFromNodesIntersectingAABB(const ObjectBounds: TAABB): TAffineVectorList; // @unbound
  end;

function CheckPointInSphere(const Point, Center: TVector; const Radius: Single): Boolean; // @unbound
function CheckPointInTriangle(point, a, b, c: TAffineVector):boolean; // @addr $4F33E0 @ida "bool __userpurge $name@<al>(TAffineVector *point@<eax>, TAffineVector *a@<edx>, TAffineVector *b@<ecx>, TAffineVector *c@<^0>);"
function ClosestPointOnLine(const a, b, p : TAffineVector): TAffineVector; // @addr $4F34E8 @ida "void __userpurge $name(const TAffineVector *a@<eax>, const TAffineVector *b@<edx>, const TAffineVector *p@<ecx>, TAffineVector *Result@<^0>);"
function ClosestPointOnTriangleEdge(const a, b, c, p: TAffineVector): TAffineVector; // @addr $4F35AC @ida "void __userpurge $name(const TAffineVector *a@<eax>, const TAffineVector *b@<edx>, const TAffineVector *c@<ecx>, const TAffineVector *p@<^4>, TAffineVector *Result@<^0>);"
function HitBoundingBox(const minB, maxB: TAffineVector;
                        const origin, dir: TVector;
                        var coord: TVector): BOOLEAN; // @addr $4F3698
function coplanar_tri_tri(const N,V0,V1,V2,U0,U1,U2: TAffineVector): integer; // @addr $4F3C14
function tri_tri_intersect(const V0,V1,V2,U0,U1,U2: TAffineVector): integer; // @addr $4F3E98

implementation

uses OSWGeometryBB;

const
  USE_EPSILON_TEST = True;
  EPSILON = 0.000001;

  UseMin = 0;
  UseMid = 1;
  UseMax = 2;

  FlagMax: array[0..7, 0..2] of Byte = (
    (UseMid, UseMax, UseMax), (UseMax, UseMax, UseMax),
    (UseMid, UseMax, UseMid), (UseMax, UseMax, UseMid),
    (UseMid, UseMid, UseMax), (UseMax, UseMid, UseMax),
    (UseMid, UseMid, UseMid), (UseMax, UseMid, UseMid)); // @addr $8F5BE4
  FlagMin: array[0..7, 0..2] of Byte = (
    (UseMin, UseMid, UseMid), (UseMid, UseMid, UseMid),
    (UseMin, UseMid, UseMin), (UseMid, UseMid, UseMin),
    (UseMin, UseMin, UseMid), (UseMid, UseMin, UseMid),
    (UseMin, UseMin, UseMin), (UseMid, UseMin, UseMin)); // @addr $8F5BFC
  FlagFaces: array[0..23, 0..2] of Byte = (
    (UseMin, UseMax, UseMax), (UseMax, UseMax, UseMax), (UseMax, UseMin, UseMax), (UseMin, UseMin, UseMax),
    (UseMin, UseMax, UseMin), (UseMax, UseMax, UseMin), (UseMax, UseMin, UseMin), (UseMin, UseMin, UseMin),
    (UseMin, UseMax, UseMax), (UseMax, UseMax, UseMax), (UseMax, UseMax, UseMin), (UseMin, UseMax, UseMin),
    (UseMin, UseMin, UseMax), (UseMax, UseMin, UseMax), (UseMax, UseMin, UseMin), (UseMin, UseMin, UseMin),
    (UseMin, UseMax, UseMax), (UseMin, UseMin, UseMax), (UseMin, UseMin, UseMin), (UseMin, UseMax, UseMin),
    (UseMax, UseMin, UseMax), (UseMax, UseMax, UseMax), (UseMax, UseMax, UseMin), (UseMax, UseMin, UseMin)); // @addr $8F5C14

  RayInitialDistance: Single = 1E40; // @addr $8F5C5C
  SweepInitialDistance: Single = 1E40; // @addr $8F5C60
  SweepEpsilon: Single = 0.05; // @addr $8F5C64

var
  IntersectedNodes: TList; // @addr $902ED4

function CheckPointInSphere(const Point, Center: TVector; const Radius: Single): Boolean;
begin
  Result := VectorDistance2(Point, Center) <= Sqr(Radius);
end;

{ @routine $4F33E0 CheckPointInTriangle }
function CheckPointInTriangle(point, a, b, c: TAffineVector):boolean;
var
  total_angles:Single;
  v1,v2,v3:TAffineVector;
begin
  total_angles := 0;

  // make the 3 vectors
  v1 := VectorSubtract(point,a);
  v2 := VectorSubtract(point,b);
  v3 := VectorSubtract(point,c);

  NormalizeVector(v1);
  NormalizeVector(v2);
  NormalizeVector(v3);

  total_angles := total_angles + arccos(VectorDotProduct(v1,v2));
  total_angles := total_angles + arccos(VectorDotProduct(v2,v3));
  total_angles := total_angles + arccos(VectorDotProduct(v3,v1));

  if (abs(total_angles-2*PI) <= 0.005) then
    result:= TRUE
  else
    result:=FALSE;
end;
{ @end $4F33E0 }

{ @routine $4F34E8 ClosestPointOnLine }
function ClosestPointOnLine(const a, b, p : TAffineVector): TAffineVector;
var d, t: double;
    c, v: TAffineVector;
begin
    VectorSubtract(p, a, c);
    VectorSubtract(b, a, v);

    d:=VectorLength(v);
    NormalizeVector(v);
    t:=VectorDotProduct(v,c);

    //Check to see if t is beyond the extents of the line segment
    if (t < 0.0) then result:=a
    else if (t > d) then result:=b
    else begin
      v[0]:=v[0]*t;
      v[1]:=v[1]*t;
      v[2]:=v[2]*t;
      result:=VectorAdd(a, v);
    end;
end;
{ @end $4F34E8 }

{ @routine $4F35AC ClosestPointOnTriangleEdge }
function ClosestPointOnTriangleEdge(const a, b, c, p: TAffineVector): TAffineVector;
var
   dAB, dBC, dCA : Single;
   Rab, Rbc, Rca : TAffineVector;
begin
    Rab:=ClosestPointOnLine(a, b, p);
    Rbc:=ClosestPointOnLine(b, c, p);
    Rca:=ClosestPointOnLine(c, a, p);

    dAB:=VectorDistance2(p, Rab);
    dBC:=VectorDistance2(p, Rbc);
    dCA:=VectorDistance2(p, Rca);

    if dBC<dAB then
      if dCA<dBC then
         Result:=Rca
      else Result:=Rbc
    else if dCA<dAB then
      Result:=Rca
    else Result:=Rab;
end;
{ @end $4F35AC }

{ @routine $4F3698 HitBoundingBox }
function HitBoundingBox(const minB, maxB: TAffineVector;
                        const origin, dir: TVector;
                        var coord: TVector): BOOLEAN;
const
   NUMDIM	= 2;
   RIGHT	= 0;
   LEFT	= 1;
   MIDDLE    = 2;
var
   i, whichplane: integer;
   inside: BOOLEAN;
   quadrant: array [0..NUMDIM] of byte;
   maxT: array [0..NUMDIM] of double;
   candidatePlane: array [0..NUMDIM] of double;

begin
    inside := TRUE;

    // Find candidate planes; this loop can be avoided if
    // rays cast all from the eye(assume perpsective view)
        for i:=0 to NUMDIM do begin
        if(origin[i] < minB[i]) then begin
            quadrant[i] := LEFT;
            candidatePlane[i] := minB[i];
            inside := FALSE;
                end
        else if (origin[i] > maxB[i]) then begin
            quadrant[i] := RIGHT;
            candidatePlane[i] := maxB[i];
            inside := FALSE;
                end
        else	quadrant[i] := MIDDLE;
        end;

    if inside then begin
        SetVector(coord,  origin);
        result:= TRUE;
                exit;
    end;

        for i:=0 to NUMDIM do begin
        if (quadrant[i] <> MIDDLE) AND (dir[i] <> 0) then
            maxT[i] := (candidatePlane[i]-origin[i]) / dir[i]
        else
            maxT[i] := -1;
        end;

    whichPlane := 0;
        for i:=1 to NUMDIM do
            if (maxT[whichPlane] < maxT[i]) then whichPlane := i;

    if (maxT[whichPlane] < 0) then begin
            result:=FALSE;
            exit;
        end;

        for i:=0 to NUMDIM do begin
        if whichPlane <> i then begin
            coord[i] := origin[i] + maxT[whichPlane] * dir[i];
            if (coord[i] < minB[i]) OR (coord[i] > maxB[i]) then begin
                result:=FALSE;
                                exit;
                        end;
                end
        else 	coord[i] := candidatePlane[i];
        end;

    result:=TRUE;

end;
{ @end $4F3698 }

{ @routine $4F3C14 coplanar_tri_tri }
function coplanar_tri_tri(const N,V0,V1,V2,U0,U1,U2: TAffineVector): integer;
var
   A: TAffineVector;
   i0,i1: shortint;

   // @nested $4F39F8 EDGE_AGAINST_TRI_EDGES
   function EDGE_AGAINST_TRI_EDGES(const V0,V1,U0,U1,U2: TAffineVector): integer; // @addr $4F39F8
   var
      Ax,Ay,Bx,By,Cx,Cy,e,d,f: single;

      //   "Faster Line Segment Intersection", in Graphics Gems III,
      //   pp. 199-202 */
      // @nested $4F382C EDGE_EDGE_TEST
      function EDGE_EDGE_TEST(const V0, U0, U1 : TAffineVector) : Integer; // @addr $4F382C
      begin
         result:=0;
         Bx:=U0[i0]-U1[i0];
         By:=U0[i1]-U1[i1];
         Cx:=V0[i0]-U0[i0];
         Cy:=V0[i1]-U0[i1];
         f:=Ay*Bx-Ax*By;
         d:=By*Cx-Bx*Cy;
         if((f>0) and (d>=0) and (d<=f)) or ((f<0) and (d<=0) and (d>=f)) then begin
            e:=Ax*Cy-Ay*Cx;
            if(f>0) then begin
               if (e>=0) and (e<=f) then result:=1
            end else if(e<=0) and (e>=f) then result:=1;
         end;
      end;

   begin
     Ax:=V1[i0]-V0[i0];
     Ay:=V1[i1]-V0[i1];

     result:=EDGE_EDGE_TEST(V0,U0,U1);
     if result=1 then exit;

     result:=EDGE_EDGE_TEST(V0,U1,U2);
     if result=1 then exit;

     result:=EDGE_EDGE_TEST(V0,U2,U0);
   end;

   // @nested $4F3A6C POINT_IN_TRI
   function POINT_IN_TRI(const V0,U0,U1,U2: TAffineVector): integer; // @addr $4F3A6C
   var
      a,b,c,d0,d1,d2: single;
   begin
      result:=0;

      a:=U1[i1]-U0[i1];
      b:=-(U1[i0]-U0[i0]);
      c:=-a*U0[i0]-b*U0[i1];
      d0:=a*V0[i0]+b*V0[i1]+c;

      a:=U2[i1]-U1[i1];
      b:=-(U2[i0]-U1[i0]);
      c:=-a*U1[i0]-b*U1[i1];
      d1:=a*V0[i0]+b*V0[i1]+c;

      a:=U0[i1]-U2[i1];
      b:=-(U0[i0]-U2[i0]);
      c:=-a*U2[i0]-b*U2[i1];
      d2:=a*V0[i0]+b*V0[i1]+c;
      if (d0*d1>0.0) then
         if (d0*d2>0.0) then result:=1;
   end;

/// Begin Main logic ///////////////////////////////
begin

   A[0]:=abs(N[0]);
   A[1]:=abs(N[1]);
   A[2]:=abs(N[2]);
   if(A[0]>A[1]) then begin
      if(A[0]>A[2]) then begin
          i0:=1;
          i1:=2;
      end else begin
          i0:=0;
          i1:=1;
      end
   end else begin
      if(A[2]>A[1]) then begin
          i0:=0;
          i1:=1;
      end else begin
          i0:=0;
          i1:=2;
      end
   end;

   result:=EDGE_AGAINST_TRI_EDGES(V0,V1,U0,U1,U2);
   if result=1 then exit;
   result:=EDGE_AGAINST_TRI_EDGES(V1,V2,U0,U1,U2);
   if result=1 then exit;
   result:=EDGE_AGAINST_TRI_EDGES(V2,V0,U0,U1,U2);
   if result=1 then exit;

   result:=POINT_IN_TRI(V0,U0,U1,U2);
   if result=1 then exit;
   result:=POINT_IN_TRI(U0,V0,V1,V2);
end;
{ @end $4F3C14 }

{ @routine $4F3E98 tri_tri_intersect }
function tri_tri_intersect(const V0,V1,V2,U0,U1,U2: TAffineVector): integer;
var
   E1,E2: TAffineVector;
   N1,N2: TAffineVector;
   d1,d2: single;
   du0,du1,du2,dv0,dv1,dv2: single;
   D: TAffineVector;
   isect1: array[0..1] of single;
   isect2: array[0..1] of single;
   du0du1,du0du2,dv0dv1,dv0dv2: single;
   index: shortint;
   vp0,vp1,vp2: single;
   up0,up1,up2: single;
   b,c,max: single;

   // @nested $4F3D0C ISECT
   procedure ISECT(VV0,VV1,VV2,D0,D1,D2: single; var isect0,isect1: single); // @addr $4F3D0C
   begin
      isect0:=VV0+(VV1-VV0)*D0/(D0-D1);
      isect1:=VV0+(VV2-VV0)*D0/(D0-D2);
   end;

   // @nested $4F3D44 COMPUTE_INTERVALS
   function COMPUTE_INTERVALS(VV0,VV1,VV2,D0,D1,D2,D0D1,D0D2: single; var isect0,isect1: single): integer; // @addr $4F3D44
   begin
     result:=0;
     if(D0D1>0.0) then

       ISECT(VV2,VV0,VV1,D2,D0,D1,isect0,isect1)
     else if(D0D2>0.0) then

       ISECT(VV1,VV0,VV2,D1,D0,D2,isect0,isect1)
     else if(D1*D2>0.0) or (D0<>0.0) then

       ISECT(VV0,VV1,VV2,D0,D1,D2,isect0,isect1)
     else if(D1<>0.0) then
       ISECT(VV1,VV0,VV2,D1,D0,D2,isect0,isect1)
     else if(D2<>0.0) then
       ISECT(VV2,VV0,VV1,D2,D0,D1,isect0,isect1)
     else

       result:=coplanar_tri_tri(N1,V0,V1,V2,U0,U1,U2);
   end;

   // @nested $4F3E78 SORT
   procedure SORT(var a: single; var b: single); // @addr $4F3E78
   var
      c : single;
   begin
      if (a>b) then begin
         c:=a;
         a:=b;
         b:=c;
      end;
   end;

begin

   E1:=VectorSubtract(V1,V0);
   E2:=VectorSubtract(V2,V0);
   N1:=VectorCrossProduct(E1, E2);
   d1:=-VectorDotProduct(N1,V0);

   du0:=VectorDotProduct(N1,U0)+d1;
   du1:=VectorDotProduct(N1,U1)+d1;
   du2:=VectorDotProduct(N1,U2)+d1;

   if USE_EPSILON_TEST=TRUE then begin
      if (abs(du0)<EPSILON) then du0:=0.0;
      if (abs(du1)<EPSILON) then du1:=0.0;
      if (abs(du2)<EPSILON) then du2:=0.0;
   end;
   du0du1:=du0*du1;
   du0du2:=du0*du2;

   if(du0du1>0.0) and (du0du2>0.0) then begin
      result:=0;
      exit;
   end;

   E1:=VectorSubtract(U1,U0);
   E2:=VectorSubtract(U2,U0);
   N2:=VectorCrossProduct(E1, E2);
   d2:=-VectorDotProduct(N2,U0);

   dv0:=VectorDotProduct(N2,V0)+d2;
   dv1:=VectorDotProduct(N2,V1)+d2;
   dv2:=VectorDotProduct(N2,V2)+d2;

   if USE_EPSILON_TEST=TRUE then begin
      if(abs(dv0)<EPSILON) then dv0:=0.0;
      if(abs(dv1)<EPSILON) then dv1:=0.0;
      if(abs(dv2)<EPSILON) then dv2:=0.0;
   end;

   dv0dv1:=dv0*dv1;
   dv0dv2:=dv0*dv2;

   if(dv0dv1>0.0) and (dv0dv2>0.0) then begin
      result:=0;
      exit;
   end;

   D:=VectorCrossProduct(N1, N2);

   max:=abs(D[0]);
   index:=0;
   b:=abs(D[1]);
   c:=abs(D[2]);
   if(b>max) then begin
     max:=b; index:=1;
   end;
   if(c>max) then begin
     //max:=c;   why?
     index:=2;
   end;

   vp0:=V0[index];
   vp1:=V1[index];
   vp2:=V2[index];

   up0:=U0[index];
   up1:=U1[index];
   up2:=U2[index];

   COMPUTE_INTERVALS(vp0,vp1,vp2,dv0,dv1,dv2,dv0dv1,dv0dv2,isect1[0],isect1[1]);

   COMPUTE_INTERVALS(up0,up1,up2,du0,du1,du2,du0du1,du0du2,isect2[0],isect2[1]);

   SORT(isect1[0],isect1[1]);
   SORT(isect2[0],isect2[1]);

   if (isect1[1]<isect2[0]) or (isect2[1]<isect1[0]) then
      result:=0
   else result:=1;
end;
{ @end $4F3E98 }

{ @routine $4F41E4 TOctree_Destroy }
destructor TOctree.Destroy;
begin
  DisposeTree;
  inherited Destroy;
end;
{ @end $4F41E4 }

{ @routine $4F4248 TOctree_DisposeTree }
procedure TOctree.DisposeTree;

  // @nested $4F4210 WalkDispose
  procedure WalkDispose(var Node: POctreeNode); // @addr $4F4210 @ida "void __userpurge $name(POctreeNode *Node@<eax>, void *Frame@<^0>);"
  var
    I: Integer;
  begin
    if Assigned(Node) then
    begin
      for I := 0 to 7 do WalkDispose(Node.ChildArray[I]);
      Dispose(Node);
    end;
  end;

begin
  WalkDispose(RootNode);
  RootNode := nil;
  TriangleFiler.Free;
  TriangleFiler := nil;
end;
{ @end $4F4248 }

{ @routine $4F4270 TOctree_CreateTree }
procedure TOctree.CreateTree(Depth: Integer);
begin
  MaxLevel := Depth;
  Refine(RootNode, 0);
end;
{ @end $4F4270 }

{ @routine $4F42EC TOctree_CutMesh }
procedure TOctree.CutMesh;

  // @nested $4F4280 AddTriangleToNodes
  procedure AddTriangleToNodes(Index: Integer); // @addr $4F4280 @ida "void __userpurge $name(int Index@<eax>, void *Frame@<^0>);"
  var
    I, Count: Integer;
    Node: POctreeNode;
  begin
    for I := 0 to IntersectedNodes.Count - 1 do
    begin
      Node := IntersectedNodes[I];
      Count := Length(Node.TriArray);
      SetLength(Node.TriArray, Count + 1);
      Node.TriArray[Count] := Index;
    end;
  end;

var
  I: Integer;
begin
  TriCountMesh := TriangleFiler.Count div 3;
  I := 0;
  while I < TriangleFiler.Count do
  begin
    WalkTriToLeaf(RootNode, TriangleFiler.Data^[I],
      TriangleFiler.Data^[I + 1], TriangleFiler.Data^[I + 2]);
    if IntersectedNodes.Count > 0 then
    begin
      AddTriangleToNodes(I);
      Inc(TriCountOctree);
    end;
    Inc(I, 3);
  end;
end;
{ @end $4F42EC }

{ @routine $4F4354 TOctree_GetMidPoint }
function TOctree.GetMidPoint(Minimum, Maximum: Single): Single;
begin
  Result := Maximum / 2 + Minimum / 2;
end;
{ @end $4F4354 }

{ @routine $4F437C TOctree_GetExtent }
function TOctree.GetExtent(const Flags: array of Byte; ParentNode: POctreeNode): TAffineVector;
var
  Minimum, Maximum: TAffineVector;
  I: Integer;
begin
  Minimum := ParentNode.MinExtent;
  Maximum := ParentNode.MaxExtent;
  for I := 0 to 2 do
    case Flags[I] of
      UseMin: Result[I] := Minimum[I];
      UseMid: Result[I] := GetMidPoint(Minimum[I], Maximum[I]);
      UseMax: Result[I] := Maximum[I];
    end;
end;
{ @end $4F437C }

{ @routine $4F4410 TOctree_InitializeTree }
procedure TOctree.InitializeTree(const WorldMinimum, WorldMaximum: TAffineVector;
  const Triangles: TAffineVectorList; const Depth: Integer);
var
  I: Integer;
  Node: POctreeNode;
begin
  WorldMinExtent := WorldMinimum;
  WorldMaxExtent := WorldMaximum;
  if TriangleFiler = nil then TriangleFiler := TAffineVectorList.Create;
  TriangleFiler.Assign(Triangles);
  New(Node);
  Node.MinExtent := WorldMinimum;
  Node.MaxExtent := WorldMaximum;
  Node.TriArray := nil;
  for I := 0 to 7 do Node.ChildArray[I] := nil;
  RootNode := Node;
  NodeCount := 0;
  CreateTree(Depth);
  CutMesh;
end;
{ @end $4F4410 }

{ @routine $4F44D8 TOctree_Refine }
procedure TOctree.Refine(ParentNode: POctreeNode; Level: Integer);
var
  I, Child, Slot: Integer;
  Children: array[0..7] of POctreeNode;
  Node: POctreeNode;
begin
  if Level < MaxLevel then
  begin
    for I := 0 to 7 do
    begin
      Inc(NodeCount);
      New(Node);
      Children[I] := Node;
      Node.MinExtent := GetExtent(FlagMin[I], ParentNode);
      Node.MaxExtent := GetExtent(FlagMax[I], ParentNode);
      Node.TriArray := nil;
      for Slot := 0 to 7 do Node.ChildArray[Slot] := nil;
      ParentNode.ChildArray[I] := Node;
    end;
    for Child := 0 to 7 do Refine(Children[Child], Level + 1);
  end;
end;
{ @end $4F44D8 }

procedure TOctree.ConvertR4(Node: POctreeNode; const Scale: TAffineVector);
var
  I: SmallInt;
begin
  ScaleVector(Node.MinExtent, Scale);
  ScaleVector(Node.MaxExtent, Scale);
  if Node.ChildArray[0] <> nil then
    for I := 0 to 7 do ConvertR4(Node.ChildArray[I], Scale);
end;

{ @routine $4F45EC TOctree_PointInNode }
function TOctree.PointInNode(const MinExtent, MaxExtent, Point: TAffineVector): Boolean;
begin
  Result := (Point[0] >= MinExtent[0]) and (Point[1] >= MinExtent[1]) and
    (Point[2] >= MinExtent[2]) and (Point[0] <= MaxExtent[0]) and
    (Point[1] <= MaxExtent[1]) and (Point[2] <= MaxExtent[2]);
end;
{ @end $4F45EC }

procedure TOctree.WalkPointToLeaf(Node: POctreeNode; const Point: TAffineVector);
begin
  IntersectedNodes.Count := 0;
  WalkPointToLeafX(Node, Point);
end;

procedure TOctree.WalkPointToLeafX(Node: POctreeNode; const Point: TAffineVector);
var
  I: Integer;
begin
  if PointInNode(Node.MinExtent, Node.MaxExtent, Point) then
    if Assigned(Node.ChildArray[0]) then
      for I := 0 to 7 do WalkPointToLeafX(Node.ChildArray[I], Point)
    else IntersectedNodes.Add(Node);
end;

{ @routine $4F463C TOctree_SphereInNode }
function TOctree.SphereInNode(const MinExtent, MaxExtent: TAffineVector;
  const Center: TVector; Radius: Single): Boolean;
var
  S, D: Single;
  I: Integer;
begin
  D := 0;
  for I := 0 to 2 do
    if Center[I] < MinExtent[I] then
    begin
      S := Center[I] - MinExtent[I];
      D := D + S * S;
    end
    else if Center[I] > MaxExtent[I] then
    begin
      S := Center[I] - MaxExtent[I];
      D := D + S * S;
    end;
  if D <= Radius * Radius then Result := True
  else Result := False;
end;
{ @end $4F463C }

{ @routine $4F46C4 TOctree_WalkSphereToLeaf }
procedure TOctree.WalkSphereToLeaf(Node: POctreeNode; const Center: TVector; Radius: Single);
begin
  IntersectedNodes.Count := 0;
  WalkSphereToLeafX(Node, Center, Radius);
end;
{ @end $4F46C4 }

{ @routine $4F46F4 TOctree_WalkSphereToLeafX }
procedure TOctree.WalkSphereToLeafX(Node: POctreeNode; const Center: TVector; Radius: Single);
var
  I: Integer;
begin
  if SphereInNode(Node.MinExtent, Node.MaxExtent, Center, Radius) then
    if Assigned(Node.ChildArray[0]) then
      for I := 0 to 7 do WalkSphereToLeafX(Node.ChildArray[I], Center, Radius)
    else
      IntersectedNodes.Add(Node);
end;
{ @end $4F46F4 }

{ @routine $4F4750 TOctree_WalkRayToLeaf }
procedure TOctree.WalkRayToLeaf(Node: POctreeNode; const Point, Direction: TVector);
begin
  IntersectedNodes.Count := 0;
  WalkRayToLeafX(Node, Point, Direction);
end;
{ @end $4F4750 }

{ @routine $4F4780 TOctree_WalkRayToLeafX }
procedure TOctree.WalkRayToLeafX(Node: POctreeNode; const Point, Direction: TVector);
var
  I: Integer;
  Intersection: TVector;
begin
  if HitBoundingBox(Node.MinExtent, Node.MaxExtent, Point, Direction, Intersection) then
    if Assigned(Node.ChildArray[0]) then
      for I := 0 to 7 do WalkRayToLeafX(Node.ChildArray[I], Point, Direction)
    else
      IntersectedNodes.Add(Node);
end;
{ @end $4F4780 }

{ @routine $4F47E0 TOctree_TriIntersectNode }
function TOctree.TriIntersectNode(const MinExtent, MaxExtent, V1, V2, V3: TAffineVector): Boolean;
var
  F0, F1, F2, F3: TAffineVector;
  Face, Corner, Axis: Integer;
  FaceVertices: array[0..3] of TAffineVector;
begin
  for Face := 0 to 5 do
  begin
    for Corner := 0 to 3 do
      for Axis := 0 to 2 do
        if FlagFaces[Face * 4 + Corner, Axis] = UseMin then
          FaceVertices[Corner, Axis] := MinExtent[Axis]
        else
          FaceVertices[Corner, Axis] := MaxExtent[Axis];
    F0 := FaceVertices[0];
    F1 := FaceVertices[1];
    F2 := FaceVertices[2];
    F3 := FaceVertices[3];
    if tri_tri_intersect(V1, V2, V3, F0, F1, F2) = 1 then
      Result := True
    else if tri_tri_intersect(V1, V2, V3, F2, F3, F0) = 1 then
      Result := True
    else
      Result := False;
    if Result then Exit;
  end;
end;
{ @end $4F47E0 }

{ @routine $4F48F0 TOctree_WalkTriToLeaf }
procedure TOctree.WalkTriToLeaf(Node: POctreeNode; const V1, V2, V3: TAffineVector);
begin
  IntersectedNodes.Count := 0;
  WalkTriToLeafX(Node, V1, V2, V3);
end;
{ @end $4F48F0 }

{ @routine $4F4924 TOctree_WalkTriToLeafX }
procedure TOctree.WalkTriToLeafX(Node: POctreeNode; const V1, V2, V3: TAffineVector);
var
  I: Integer;
begin
  if TriIntersectNode(Node.MinExtent, Node.MaxExtent, V1, V2, V3) or
    PointInNode(Node.MinExtent, Node.MaxExtent, V1) or
    PointInNode(Node.MinExtent, Node.MaxExtent, V2) or
    PointInNode(Node.MinExtent, Node.MaxExtent, V3) then
    if Assigned(Node.ChildArray[0]) then
      for I := 0 to 7 do WalkTriToLeafX(Node.ChildArray[I], V1, V2, V3)
    else
      IntersectedNodes.Add(Node);
end;
{ @end $4F4924 }

{ @routine $4F49C4 TOctree_RayCastIntersect }
function TOctree.RayCastIntersect(const Origin, Direction: TVector; IntersectPoint,
  IntersectNormal: PVector4f; TriangleInfo: POctreeTriangleInfo): Boolean;
var
  I, J, TriangleIndex: Integer;
  Distance, MinimumDistance: Single;
  Node: POctreeNode;
  Point, Normal: TVector;
begin
  WalkRayToLeaf(RootNode, Origin, Direction);
  if IntersectedNodes.Count = 0 then
  begin
    Result := False;
    Exit;
  end;
  MinimumDistance := RayInitialDistance;
  for I := 0 to IntersectedNodes.Count - 1 do
  begin
    Node := IntersectedNodes[I];
    for J := 0 to High(Node.TriArray) do
    begin
      TriangleIndex := Node.TriArray[J];
      if RayCastTriangleIntersect(Origin, Direction, TriangleFiler.Data^[TriangleIndex],
        TriangleFiler.Data^[TriangleIndex + 1], TriangleFiler.Data^[TriangleIndex + 2],
        @Point, @Normal) then
      begin
        Distance := VectorDistance2(Origin, Point);
        if Distance < MinimumDistance then
        begin
          MinimumDistance := Distance;
          if IntersectPoint <> nil then IntersectPoint^ := Point;
          if IntersectNormal <> nil then IntersectNormal^ := Normal;
          if TriangleInfo <> nil then
          begin
            TriangleInfo.Index := TriangleIndex;
            TriangleInfo.Vertex[0] := TriangleFiler.Data^[TriangleIndex];
            TriangleInfo.Vertex[1] := TriangleFiler.Data^[TriangleIndex + 1];
            TriangleInfo.Vertex[2] := TriangleFiler.Data^[TriangleIndex + 2];
          end;
        end;
      end;
    end;
  end;
  Result := MinimumDistance <> RayInitialDistance;
end;
{ @end $4F49C4 }

{ @routine $4F4B74 TOctree_SphereSweepIntersect }
function TOctree.SphereSweepIntersect(const Origin, Direction: TVector; const Velocity, Radius: Single;
  IntersectPoint, IntersectNormal: PVector4f): Boolean;
var
  I, J, TriangleIndex: Integer;
  MinimumDistance, Distance, RadiusSquared, SearchRadius, TravelSquared: Single;
  Node: POctreeNode;
  TriangleNormal: TAffineVector;
  Normal, NegativeNormal, SpherePoint, SpherePoint2, PlanePoint, PolygonPoint, NegativeVelocity: TVector;
  DirectHit: Boolean;
  P1, P2, P3: PAffineVector;
begin
  Result := False;
  if (Velocity = 0) or not (VectorNorm(Direction) > 0) then Exit;

  SearchRadius := Velocity + Radius + SweepEpsilon;
  TravelSquared := Sqr(Velocity + SweepEpsilon);
  RadiusSquared := Sqr(Radius);
  WalkSphereToLeaf(RootNode, Origin, SearchRadius);
  if IntersectedNodes.Count = 0 then Exit;

  VectorScale(Direction, -Velocity / VectorLength(Direction), NegativeVelocity);
  MinimumDistance := SweepInitialDistance;
  for I := 0 to IntersectedNodes.Count - 1 do
  begin
    Node := IntersectedNodes[I];
    for J := 0 to High(Node.TriArray) do
    begin
      TriangleIndex := Node.TriArray[J];
      P1 := @TriangleFiler.Data^[TriangleIndex];
      P2 := @TriangleFiler.Data^[TriangleIndex + 1];
      P3 := @TriangleFiler.Data^[TriangleIndex + 2];
      TriangleNormal := CalcPlaneNormal(P1^, P2^, P3^);

      if VectorDotProduct(TriangleNormal, PAffineVector(@Direction)^) > 0 then Continue;
      ScaleVector(TriangleNormal, Radius);
      MakeVector(Normal, TriangleNormal);
      NegativeNormal := VectorNegate(Normal);

      if RayCastPlaneIntersect(Origin, NegativeNormal, VectorMake(P1^, 0), Normal, @PlanePoint) then
      begin
        DirectHit := False;
        Distance := VectorDistance2(Origin, PlanePoint);
        if Distance > RadiusSquared then
        begin
          SetVector(SpherePoint, VectorSubtract(Origin, Normal));
          RayCastPlaneIntersect(SpherePoint, Direction, VectorMake(P1^, 0), Normal, @PlanePoint);
          if RayCastTriangleIntersect(SpherePoint, Direction, P1^, P2^, P3^, @PolygonPoint, @Normal) then
          begin
            Distance := VectorDistance2(SpherePoint, PolygonPoint);
            DirectHit := True;
          end;
        end;

        if not DirectHit then
        begin
          if not CheckPointInTriangle(AffineVectorMake(PlanePoint), P1^, P2^, P3^) then
            SetVector(PolygonPoint, ClosestPointOnTriangleEdge(P1^, P2^, P3^,
              PAffineVector(@PlanePoint)^), 1)
          else
            PolygonPoint := PlanePoint;
          if VectorDistance2(PolygonPoint, Origin) > RadiusSquared then
          begin
            if RayCastSphereIntersect(PolygonPoint, VectorNormalize(NegativeVelocity),
              Origin, Radius, SpherePoint, SpherePoint2) = 0 then Continue;
            Distance := VectorDistance2(SpherePoint, PolygonPoint);
          end
          else
            Distance := 0;
        end;

        if Distance <= TravelSquared then
        begin
          Result := True;
          if Distance < MinimumDistance then
          begin
            MinimumDistance := Distance;
            if IntersectPoint <> nil then IntersectPoint^ := PolygonPoint;
            if IntersectNormal <> nil then IntersectNormal^ := Normal;
            if Distance = 0 then Exit;
          end;
        end;
      end;
    end;
  end;
end;
{ @end $4F4B74 }

// @unit-initialization $4F4F64
// @unit-finalization $4F4F28
function TOctree.TriangleIntersect(const A, B, C: TAffineVector): Boolean;
var
  I, J, Index: Integer;
  Node: POctreeNode;
  P1, P2, P3: PAffineVector;
begin
  Result := False;
  WalkTriToLeaf(RootNode, A, B, C);
  if IntersectedNodes.Count = 0 then Exit;
  for I := 0 to IntersectedNodes.Count - 1 do
  begin
    Node := IntersectedNodes[I];
    for J := 0 to High(Node.TriArray) do
    begin
      Index := Node.TriArray[J];
      P1 := @TriangleFiler.Data^[Index];
      P2 := @TriangleFiler.Data^[Index + 1];
      P3 := @TriangleFiler.Data^[Index + 2];
      if tri_tri_intersect(A, B, C, P1^, P2^, P3^) <> 0 then
      begin
        Result := True;
        Exit;
      end;
    end;
  end;
end;

function TOctree.AABBIntersect(const Box: TAABB; M1To2, M2To1: TMatrix; Triangles: TAffineVectorList): Boolean;
var
  Candidates: TAffineVectorList;
  I: Integer;
begin
  Candidates := GetTrianglesFromNodesIntersectingCube(Box, M1To2, M2To1);
  Result := False;
  if Candidates.Count > 0 then
  begin
    Candidates.TransformAsPoints(M2To1);
    I := 0;
    while I < Candidates.Count - 1 do
    begin
      if TriangleIntersectAABB(Box, Candidates[I], Candidates[I + 1], Candidates[I + 2]) then
      begin
        Result := True;
        if not Assigned(Triangles) then Break;
        Triangles.Add(Candidates[I], Candidates[I + 1], Candidates[I + 2]);
      end;
      I := I + 3;
    end;
  end;
  Candidates.Free;
end;

function TOctree.GetTrianglesFromNodesIntersectingAABB(const ObjectBounds: TAABB): TAffineVectorList;
var
  Bounds: TAABB;

  procedure HandleNode(Node: POctreeNode);
  var
    NodeBounds: TAABB;
    I: Integer;
  begin
    NodeBounds.Min := Node.MinExtent;
    NodeBounds.Max := Node.MaxExtent;
    if IntersectAABBsAbsolute(Bounds, NodeBounds) then
      if Assigned(Node.ChildArray[0]) then
        for I := 0 to 7 do HandleNode(Node.ChildArray[I])
      else
        IntersectedNodes.Add(Node);
  end;

var
  I, K: Integer;
  Node: POctreeNode;
  Indices: TIntegerList;
begin
  Bounds := ObjectBounds;
  IntersectedNodes.Count := 0;
  if Assigned(RootNode) then HandleNode(RootNode);
  Result := TAffineVectorList.Create;
  Indices := TIntegerList.Create;
  try
    for I := 0 to IntersectedNodes.Count - 1 do
    begin
      Node := IntersectedNodes[I];
      Indices.AddIntegers(Node.TriArray);
    end;
    Indices.SortAndRemoveDuplicates;
    Result.SetCapacity(Indices.Count * 3);
    for I := 0 to Indices.Count - 1 do
    begin
      K := Indices[I];
      Result.Add(TriangleFiler.Data^[K], TriangleFiler.Data^[K + 1], TriangleFiler.Data^[K + 2]);
    end;
  finally
    Indices.Free;
  end;
end;

function TOctree.GetTrianglesFromNodesIntersectingCube(const ObjectBounds: TAABB; const ObjectToSelf, SelfToObject: TMatrix): TAffineVectorList;
var
  Bounds: TAABB;
  M1To2, M2To1: TMatrix;

  procedure HandleNode(Node: POctreeNode);
  var
    NodeBounds: TAABB;
    I: Integer;
  begin
    NodeBounds.Min := Node.MinExtent;
    NodeBounds.Max := Node.MaxExtent;
    if IntersectAABBs(Bounds, NodeBounds, M1To2, M2To1) then
      if Assigned(Node.ChildArray[0]) then
        for I := 0 to 7 do HandleNode(Node.ChildArray[I])
      else
        IntersectedNodes.Add(Node);
  end;

var
  I, K: Integer;
  Node: POctreeNode;
  Indices: TIntegerList;
begin
  Bounds := ObjectBounds;
  M1To2 := ObjectToSelf;
  M2To1 := SelfToObject;
  IntersectedNodes.Count := 0;
  if Assigned(RootNode) then HandleNode(RootNode);
  Result := TAffineVectorList.Create;
  Indices := TIntegerList.Create;
  try
    for I := 0 to IntersectedNodes.Count - 1 do
    begin
      Node := IntersectedNodes[I];
      Indices.AddIntegers(Node.TriArray);
    end;
    Indices.SortAndRemoveDuplicates;
    Result.SetCapacity(Indices.Count * 3);
    for I := 0 to Indices.Count - 1 do
    begin
      K := Indices[I];
      Result.Add(TriangleFiler.Data^[K], TriangleFiler.Data^[K + 1], TriangleFiler.Data^[K + 2]);
    end;
  finally
    Indices.Free;
  end;
end;

initialization
  IntersectedNodes := TList.Create;
  IntersectedNodes.Capacity := 512;

finalization
  IntersectedNodes.Free;

end.
