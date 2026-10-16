library GeometryCatalogProbe;
uses glvectorgeometry, glvectortypes, GLCrossPlatform, GeometryBB;
type
TTarget0000 = function(const ABoundingBox1, ABoundingBox2: THmgBoundingBox): Boolean;
TTarget0001 = function(const ABoundingBox1, ABoundingBox2: PHmgBoundingBox): Boolean;
TTarget0002 = function(var c1 : THmgBoundingBox; const c2 : THmgBoundingBox) : THmgBoundingBox;
TTarget0003 = procedure(var aabb : TAABB; const aabb1 : TAABB);
TTarget0004 = procedure(var c : THmgBoundingBox; const v : TVector);
TTarget0005 = procedure(var bb : TAABB; const v : TVector);
TTarget0006 = procedure(var c : THmgBoundingBox; const m : TMatrix);
TTarget0007 = procedure(var bb : TAABB; const m : TMatrix);
TTarget0008 = procedure(var bb : TAABB; const v : TAffineVector);
TTarget0009 = function(const c : THmgBoundingBox) : Single;
TTarget0010 = function(const c : THmgBoundingBox) : Single;
TTarget0011 = function(const c : THmgBoundingBox) : Single;
TTarget0012 = function(const c : THmgBoundingBox) : Single;
TTarget0013 = function(const c : THmgBoundingBox) : Single;
TTarget0014 = function(const c : THmgBoundingBox) : Single;
TTarget0015 = procedure(var bb : TAABB; const p : TAffineVector);
TTarget0016 = procedure(var SweepAABB:TAABB; const Start,Dest:TVector; const Radius:Single);
TTarget0017 = function(const aabb1, aabb2 : TAABB) : TAABB;
TTarget0018 = function(const aBB : THmgBoundingBox) : TAABB;
TTarget0019 = function(const anAABB : TAABB) : THmgBoundingBox;
TTarget0020 = function(const anAABB : TAABB; const m : TMatrix) : THmgBoundingBox;
TTarget0021 = procedure(var aabb : TAABB; const delta : TAffineVector);
TTarget0022 = procedure(var aabb : TAABB; const delta : TVector);
TTarget0023 = procedure(var bb : THmgBoundingBox; const delta : TAffineVector);
TTarget0024 = procedure(var bb : THmgBoundingBox; const delta : TVector);
TTarget0025 = procedure(var bb : THmgBoundingBox; const delta : TVector);
TTarget0026 = function(const aabb1, aabb2 : TAABB; const m1To2, m2To1 : TMatrix) : Boolean;
TTarget0027 = function(const aabb1, aabb2 : TAABB) : Boolean;
TTarget0028 = function(const aabb1, aabb2 : TAABB) : Boolean;
TTarget0029 = function(const aabb1, aabb2 : TAABB) : Boolean;
TTarget0030 = function(const aabb1, aabb2 : TAABB) : Boolean;
TTarget0031 = function(const p : TAffineVector; const aabb : TAABB) : Boolean;
TTarget0032 = function(const p : TVector; const aabb : TAABB) : Boolean;
TTarget0033 = function(Normal: TAffineVector; d: single; aabb: TAABB): boolean;
TTarget0034 = function(const aabb: TAABB; const v1, v2, v3: TAffineVector): boolean;
TTarget0035 = procedure(const AABB: TAABB; var AABBCorners : TAABBCorners);
TTarget0036 = procedure(const AABB : TAABB; var BSphere : TBSphere);
TTarget0037 = procedure(const BSphere : TBSphere; var AABB : TAABB);
TTarget0038 = function(const center : TAffineVector; radius : Single) : TAABB;
TTarget0039 = function(const center : TVector; radius : Single) : TAABB;
TTarget0040 = function(const mainAABB, testAABB : TAABB) : TSpaceContains;
TTarget0041 = function(const mainBSphere : TBSphere; const testAABB : TAABB) : TSpaceContains;
TTarget0042 = function(const mainBSphere, testBSphere : TBSphere) : TSpaceContains;
TTarget0043 = function(const mainAABB : TAABB; const testBSphere : TBSphere) : TSpaceContains;
TTarget0044 = function(const Location, Normal : TAffineVector; const testBSphere : TBSphere) : TSpaceContains;
TTarget0045 = function(const Frustum : TFrustum; const testBSphere : TBSphere) : TSpaceContains;
TTarget0046 = function(const Frustum : TFrustum; const testAABB : TAABB) : TSpaceContains;
TTarget0047 = function(const v : TAffineVector; const AABB : TAABB) : TAffineVector;
TTarget0048 = function(const mainBSphere, testBSphere : TBSphere) : boolean;
TTarget0049 = procedure(var clipRect : TClipRect; x, y : Single);
TTarget0050 = function(const aabb : TAABB; modelViewProjection : TMatrix;
                        viewportSizeX, viewportSizeY : Integer) : TClipRect;
TTarget0051 = function(const rayOrigin, rayDirection: TVector; const aabb: TAABB;
  out tNear, tFar: single): boolean;
TTarget0052 = function(const rayOrigin, rayDirection: TVector;
  const aabb: TAABB; intersectPoint: PVector): boolean;
function Keep0000: Pointer;
var Target: TTarget0000;
begin
  Target := GeometryBB.BoundingBoxesAreEqual;
  Result := @Target;
end;
function Keep0001: Pointer;
var Target: TTarget0001;
begin
  Target := GeometryBB.BoundingBoxesAreEqual;
  Result := @Target;
end;
function Keep0002: Pointer;
var Target: TTarget0002;
begin
  Target := GeometryBB.AddBB;
  Result := @Target;
end;
function Keep0003: Pointer;
var Target: TTarget0003;
begin
  Target := GeometryBB.AddAABB;
  Result := @Target;
end;
function Keep0004: Pointer;
var Target: TTarget0004;
begin
  Target := GeometryBB.SetBB;
  Result := @Target;
end;
function Keep0005: Pointer;
var Target: TTarget0005;
begin
  Target := GeometryBB.SetAABB;
  Result := @Target;
end;
function Keep0006: Pointer;
var Target: TTarget0006;
begin
  Target := GeometryBB.BBTransform;
  Result := @Target;
end;
function Keep0007: Pointer;
var Target: TTarget0007;
begin
  Target := GeometryBB.AABBTransform;
  Result := @Target;
end;
function Keep0008: Pointer;
var Target: TTarget0008;
begin
  Target := GeometryBB.AABBScale;
  Result := @Target;
end;
function Keep0009: Pointer;
var Target: TTarget0009;
begin
  Target := GeometryBB.BBMinX;
  Result := @Target;
end;
function Keep0010: Pointer;
var Target: TTarget0010;
begin
  Target := GeometryBB.BBMaxX;
  Result := @Target;
end;
function Keep0011: Pointer;
var Target: TTarget0011;
begin
  Target := GeometryBB.BBMinY;
  Result := @Target;
end;
function Keep0012: Pointer;
var Target: TTarget0012;
begin
  Target := GeometryBB.BBMaxY;
  Result := @Target;
end;
function Keep0013: Pointer;
var Target: TTarget0013;
begin
  Target := GeometryBB.BBMinZ;
  Result := @Target;
end;
function Keep0014: Pointer;
var Target: TTarget0014;
begin
  Target := GeometryBB.BBMaxZ;
  Result := @Target;
end;
function Keep0015: Pointer;
var Target: TTarget0015;
begin
  Target := GeometryBB.AABBInclude;
  Result := @Target;
end;
function Keep0016: Pointer;
var Target: TTarget0016;
begin
  Target := GeometryBB.AABBFromSweep;
  Result := @Target;
end;
function Keep0017: Pointer;
var Target: TTarget0017;
begin
  Target := GeometryBB.AABBIntersection;
  Result := @Target;
end;
function Keep0018: Pointer;
var Target: TTarget0018;
begin
  Target := GeometryBB.BBToAABB;
  Result := @Target;
end;
function Keep0019: Pointer;
var Target: TTarget0019;
begin
  Target := GeometryBB.AABBToBB;
  Result := @Target;
end;
function Keep0020: Pointer;
var Target: TTarget0020;
begin
  Target := GeometryBB.AABBToBB;
  Result := @Target;
end;
function Keep0021: Pointer;
var Target: TTarget0021;
begin
  Target := GeometryBB.OffsetAABB;
  Result := @Target;
end;
function Keep0022: Pointer;
var Target: TTarget0022;
begin
  Target := GeometryBB.OffsetAABB;
  Result := @Target;
end;
function Keep0023: Pointer;
var Target: TTarget0023;
begin
  Target := GeometryBB.OffsetBB;
  Result := @Target;
end;
function Keep0024: Pointer;
var Target: TTarget0024;
begin
  Target := GeometryBB.OffsetBB;
  Result := @Target;
end;
function Keep0025: Pointer;
var Target: TTarget0025;
begin
  Target := GeometryBB.OffsetBBPoint;
  Result := @Target;
end;
function Keep0026: Pointer;
var Target: TTarget0026;
begin
  Target := GeometryBB.IntersectAABBs;
  Result := @Target;
end;
function Keep0027: Pointer;
var Target: TTarget0027;
begin
  Target := GeometryBB.IntersectAABBsAbsoluteXY;
  Result := @Target;
end;
function Keep0028: Pointer;
var Target: TTarget0028;
begin
  Target := GeometryBB.IntersectAABBsAbsoluteXZ;
  Result := @Target;
end;
function Keep0029: Pointer;
var Target: TTarget0029;
begin
  Target := GeometryBB.IntersectAABBsAbsolute;
  Result := @Target;
end;
function Keep0030: Pointer;
var Target: TTarget0030;
begin
  Target := GeometryBB.AABBFitsInAABBAbsolute;
  Result := @Target;
end;
function Keep0031: Pointer;
var Target: TTarget0031;
begin
  Target := GeometryBB.PointInAABB;
  Result := @Target;
end;
function Keep0032: Pointer;
var Target: TTarget0032;
begin
  Target := GeometryBB.PointInAABB;
  Result := @Target;
end;
function Keep0033: Pointer;
var Target: TTarget0033;
begin
  Target := GeometryBB.PlaneIntersectAABB;
  Result := @Target;
end;
function Keep0034: Pointer;
var Target: TTarget0034;
begin
  Target := GeometryBB.TriangleIntersectAABB;
  Result := @Target;
end;
function Keep0035: Pointer;
var Target: TTarget0035;
begin
  Target := GeometryBB.ExtractAABBCorners;
  Result := @Target;
end;
function Keep0036: Pointer;
var Target: TTarget0036;
begin
  Target := GeometryBB.AABBToBSphere;
  Result := @Target;
end;
function Keep0037: Pointer;
var Target: TTarget0037;
begin
  Target := GeometryBB.BSphereToAABB;
  Result := @Target;
end;
function Keep0038: Pointer;
var Target: TTarget0038;
begin
  Target := GeometryBB.BSphereToAABB;
  Result := @Target;
end;
function Keep0039: Pointer;
var Target: TTarget0039;
begin
  Target := GeometryBB.BSphereToAABB;
  Result := @Target;
end;
function Keep0040: Pointer;
var Target: TTarget0040;
begin
  Target := GeometryBB.AABBContainsAABB;
  Result := @Target;
end;
function Keep0041: Pointer;
var Target: TTarget0041;
begin
  Target := GeometryBB.BSphereContainsAABB;
  Result := @Target;
end;
function Keep0042: Pointer;
var Target: TTarget0042;
begin
  Target := GeometryBB.BSphereContainsBSphere;
  Result := @Target;
end;
function Keep0043: Pointer;
var Target: TTarget0043;
begin
  Target := GeometryBB.AABBContainsBSphere;
  Result := @Target;
end;
function Keep0044: Pointer;
var Target: TTarget0044;
begin
  Target := GeometryBB.PlaneContainsBSphere;
  Result := @Target;
end;
function Keep0045: Pointer;
var Target: TTarget0045;
begin
  Target := GeometryBB.FrustumContainsBSphere;
  Result := @Target;
end;
function Keep0046: Pointer;
var Target: TTarget0046;
begin
  Target := GeometryBB.FrustumContainsAABB;
  Result := @Target;
end;
function Keep0047: Pointer;
var Target: TTarget0047;
begin
  Target := GeometryBB.ClipToAABB;
  Result := @Target;
end;
function Keep0048: Pointer;
var Target: TTarget0048;
begin
  Target := GeometryBB.BSphereIntersectsBSphere;
  Result := @Target;
end;
function Keep0049: Pointer;
var Target: TTarget0049;
begin
  Target := GeometryBB.IncludeInClipRect;
  Result := @Target;
end;
function Keep0050: Pointer;
var Target: TTarget0050;
begin
  Target := GeometryBB.AABBToClipRect;
  Result := @Target;
end;
function Keep0051: Pointer;
var Target: TTarget0051;
begin
  Target := GeometryBB.RayCastAABBIntersect;
  Result := @Target;
end;
function Keep0052: Pointer;
var Target: TTarget0052;
begin
  Target := GeometryBB.RayCastAABBIntersect;
  Result := @Target;
end;
exports
  Keep0000,
  Keep0001,
  Keep0002,
  Keep0003,
  Keep0004,
  Keep0005,
  Keep0006,
  Keep0007,
  Keep0008,
  Keep0009,
  Keep0010,
  Keep0011,
  Keep0012,
  Keep0013,
  Keep0014,
  Keep0015,
  Keep0016,
  Keep0017,
  Keep0018,
  Keep0019,
  Keep0020,
  Keep0021,
  Keep0022,
  Keep0023,
  Keep0024,
  Keep0025,
  Keep0026,
  Keep0027,
  Keep0028,
  Keep0029,
  Keep0030,
  Keep0031,
  Keep0032,
  Keep0033,
  Keep0034,
  Keep0035,
  Keep0036,
  Keep0037,
  Keep0038,
  Keep0039,
  Keep0040,
  Keep0041,
  Keep0042,
  Keep0043,
  Keep0044,
  Keep0045,
  Keep0046,
  Keep0047,
  Keep0048,
  Keep0049,
  Keep0050,
  Keep0051,
  Keep0052;
begin end.
