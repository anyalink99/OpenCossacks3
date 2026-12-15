unit XMath;

{$IFDEF FPC}
  {$MODE DELPHI}
  {$OPTIMIZATION ON}
  {$R-}{$Q-}
{$ENDIF}

interface

uses Math, OSWVectorTypes, OSWGeometry, OSWVectorLists;

type
  TVector2L = array[0..1] of LongInt;
  TMatrix2l = array[0..1, 0..1] of LongInt;
  TMatrix2bType = type Byte;
  TVector4i = array[0..3] of Integer;
  PVector4i = ^TVector4i;
  TXCameraArea = record // @size $30
    A: TVector3f; // @offset $00
    B: TVector3f; // @offset $0C
    C: TVector3f; // @offset $18
    D: TVector3f; // @offset $24
  end;
  TXPositionQuad = record // @size $10
    X1: Single; // @offset $00
    Y1: Single; // @offset $04
    X2: Single; // @offset $08
    Y2: Single; // @offset $0C
  end;
  TXFloatRect = record // @size $10
    Left: Single; // @offset $00
    Top: Single; // @offset $04
    Right: Single; // @offset $08
    Bottom: Single; // @offset $0C
  end;
  TMatrix2i = array[0..1, 0..1] of ShortInt;
  TVector4b = array[0..3] of Boolean;
  TVector2f = array[0..1] of Single;
  TVector2d = array[0..1] of Double;
  TVector2i = array[0..1] of ShortInt;
  PVector2f = ^TVector2f;
  PVector2d = ^TVector2d;
  PVector2i = ^TVector2i;
  TMatrix2f = array[0..1, 0..1] of Single;
  TMatrix2d = array[0..1, 0..1] of Single;
  TXTileType = (ttUsual, ttExtended); // @size $01
  TQuad = TXQuadrangle;
  TMatrix2b = array[0..1, 0..1] of Boolean;

function IsQuadrangeVisible(A, B, C, D: TVector3f; const Bounds: TXPositionQuad): Boolean; // @unbound
function RampIDToIndex(RampID: AnsiString): Integer; // @unbound
function LineIntersectionOutside1(X1, Y1, X2, Y2, X3, Y3, X4, Y4: Single; var X, Y: Single): Boolean; // @unbound
function IsPolygonConvex(Polygon: TAffineVectorList): Boolean; // @unbound
function IsPointInNonConvexQuad(AX, AZ, BX, BZ, CX, CZ, DX, DZ, X, Z: Single): Boolean; // @unbound
function IsPointInNonConvexQuadMy(AX, AZ, BX, BZ, CX, CZ, DX, DZ, X, Z: Single): Boolean; // @unbound

function MinAbs(A, B: Integer): Integer; {$IFDEF FPC}inline;{$ENDIF} // @addr $50DBB8
function Matrix2bType(Flags: TMatrix2b): TMatrix2bType; {$IFDEF FPC}inline;{$ENDIF} // @addr $50DC48 @ida "unsigned char __usercall $name@<al>(unsigned int Flags@<eax>);"
function Matrix2lNorm(const Levels: TMatrix2l): Integer; {$IFDEF FPC}inline;{$ENDIF} // @addr $50DC8C
function Matrices2bToStr(const First, Second: TMatrix2l; Flags: TMatrix2b): AnsiString; // @addr $50DCCC @ida "void __userpurge $name(const int *First@<eax>, const int *Second@<edx>, unsigned int Flags@<ecx>, void *Result@<^0>);"
function BoolToByte(Value: Boolean): Byte; {$IFDEF FPC}inline;{$ENDIF} // @addr $50FC1C
function Matrix2lMake(A, B, C, D: ShortInt): TMatrix2l; {$IFDEF FPC}inline;{$ENDIF} // @addr $50FDA8 @ida "void __userpurge $name(signed char A@<al>, signed char B@<dl>, signed char C@<cl>, int *Result@<^0>, signed char D@<^4>);"

procedure SwapF(var A, B: Single); {$IFDEF FPC}inline;{$ENDIF} // @addr $50DBDC
function GetAngleBetweenVectors(const FromDirection, ToDirection: TAffineVector): Single; // @addr $510BBC
function AngleBySinCos(Sine, Cosine: Single): Single; // @addr $50DBF0
function Det(A11, A12, A21, A22: Single): Single; {$IFDEF FPC}{$IFDEF CPUX86_64}inline;{$ENDIF}{$ENDIF} // @addr $50DFE0
function LineIntersection(X1, Y1, X2, Y2, X3, Y3, X4, Y4: Single;
  var X, Y: Single): Boolean; // @addr $50DFF8

function ProjectPointOnLine(const Point, Origin, Direction: TVector3f): TVector3f; {$IFDEF FPC}inline;{$ENDIF} // @addr $50E688 @ida "void __userpurge $name(const float *Point@<eax>, const float *Origin@<edx>, const float *Direction@<ecx>, float *Result@<^0>);"
function IsInRangeI(Value, Minimum, Maximum: Integer): Boolean; {$IFDEF FPC}inline;{$ENDIF} // @addr $50FBA0
function IsInRangeF(Value, Minimum, Maximum: Single): Boolean; {$IFDEF FPC}inline;{$ENDIF} // @addr $50FBB4
function Quadratic(X, Y: Integer; WeightX, WeightY: Single): Single; {$IFDEF FPC}inline;{$ENDIF} // @addr $50FBE4
function VectorEqualsEpsilon(const A, B: TVector3f; Epsilon: Single): Boolean; overload; {$IFDEF FPC}inline;{$ENDIF} // @addr $50FD08 @identity VectorsEqualWithin
function VectorEqualsEpsilon(const A, B: TVector3f): Boolean; overload; {$IFDEF FPC}inline;{$ENDIF} // @addr $50FD4C
function IsMatrix2bSubMatrix(Pattern, Value: TMatrix2b): Boolean; {$IFDEF FPC}inline;{$ENDIF} // @addr $50FDE0 @ida "bool __usercall $name@<al>(unsigned int Pattern@<eax>, unsigned int Value@<edx>);"
function Matrix2bMetrix(Value: TMatrix2b): Byte; {$IFDEF FPC}inline;{$ENDIF} // @addr $50FE30 @ida "unsigned char __usercall $name@<al>(unsigned int Value@<eax>);"
function ByteNot(Index: Byte): Byte; {$IFDEF FPC}inline;{$ENDIF} // @addr $50FC28
function MaxMatrix2b(A, B: TMatrix2b): TMatrix2b; {$IFDEF FPC}inline;{$ENDIF} // @addr $50FE58 @ida "unsigned int __usercall $name@<eax>(unsigned int A@<eax>, unsigned int B@<edx>);"
function MinMatrix2b(A, B: TMatrix2b): TMatrix2b; {$IFDEF FPC}inline;{$ENDIF} // @addr $50FE94 @ida "unsigned int __usercall $name@<eax>(unsigned int A@<eax>, unsigned int B@<edx>);"
procedure ChangeQuadrangleYZ(var Quad: TQuad); // @addr $50FED0
function PointInRect(X, Y: Single; const Rect: TXFloatRect): Boolean; {$IFDEF FPC}inline;{$ENDIF} // @addr $50FEF4
function IntersectRects(const A, B: TXFloatRect): Boolean; {$IFDEF FPC}inline;{$ENDIF} // @addr $50FF30
function CircleIntersectCircle(X1, Y1, Radius1, X2, Y2, Radius2: Single): Boolean; {$IFDEF FPC}inline;{$ENDIF} // @addr $51004C
function VectorDistance2D(const A, B: TVector3f): Single; {$IFDEF FPC}inline;{$ENDIF} // @addr $5103E0
function IsPointInFOV(const Origin, Direction: TVector3f; Angle: Single; const Point: TVector3f): Boolean; {$IFDEF FPC}inline;{$ENDIF} // @addr $510414
function GetDirectionViaAngle(Angle: Single): TAffineVector; {$IFDEF FPC}inline;{$ENDIF} // @addr $510464 @ida "void __userpurge $name(float *Result@<eax>, float Angle@<^0>);"
function VectorDirection(const A, B: TVector4f): TVector4f; overload; {$IFDEF FPC}inline;{$ENDIF} // @addr $5104C0 @ida "void __usercall $name(const float *A@<eax>, const float *B@<edx>, float *Result@<ecx>);" @identity VectorDirection4
function VectorDirection(const A, B: TVector3f): TVector3f; overload; {$IFDEF FPC}inline;{$ENDIF} // @addr $510528 @ida "void __usercall $name(const float *A@<eax>, const float *B@<edx>, float *Result@<ecx>);"
function VectorInvDirection(const A, B: TVector3f): TVector3f; overload; {$IFDEF FPC}inline;{$ENDIF} // @addr $51058C @ida "void __usercall $name(const float *A@<eax>, const float *B@<edx>, float *Result@<ecx>);"
function DirectionToAngle(const V: TAffineVector): Single; // @addr $5105F0
function GetCirclesCountAroundCircle(InsideRadius, OutsideRadius: Single): Integer; // @addr $5106B4
function AngleToDirection(Angle: Single): TVector3f; {$IFDEF FPC}inline;{$ENDIF} // @addr $510674 @ida "void __userpurge $name(float *Result@<eax>, float Angle@<^0>);"
function CirclesIntersection(X1, Y1, Radius1, X2, Y2, Radius2: Single;
  var FirstX, FirstY, SecondX, SecondY: Single): Boolean; // @addr $510718
function IsCirclesIntersection(X1, Y1, Radius1, X2, Y2, Radius2: Single): Boolean; {$IFDEF FPC}inline;{$ENDIF} // @addr $51098C
function IsCirclesInside(X1, Y1, Radius1, X2, Y2, Radius2: Single): Boolean; {$IFDEF FPC}inline;{$ENDIF} // @addr $5109DC
function IsPointInCircle(CenterX, CenterY, Radius, X, Y: Single): Boolean; {$IFDEF FPC}inline;{$ENDIF} // @addr $510A18

function LineAlphaIntersection(X1, Y1, X2, Y2, X3, Y3, X4, Y4: Single; Strict: Boolean; var X, Y: Single): Boolean; // @addr $50E4D0

function CircleIntersectRect(X, Y, Radius: Single; const Rect: TXFloatRect): Boolean; // @addr $50FF64

function IsPointInQuadrangle(A, B, C, D: TVector3f; X, Z: Single): Integer; // @addr $50EF78 @ida "int __userpurge $name@<eax>(float *A@<eax>, float *B@<edx>, float *C@<ecx>, float *D@<^8>, float X@<^4>, float Z@<^0>);"

procedure IncreaseQuadrangle(var Quad: TQuad; Percent: Single); // @addr $50E6F8
function QuadrangleRectangleIntersect(A, B, C, D: TVector3f; XMin, XMax, YMin, YMax: Single): Boolean; // @unbound
function QuadranglesIntersect(const A, B: TQuad): Boolean; // @addr $510220
function QuadranglesDistance(const A, B: TQuad): Single; // @addr $510088
function QuadrangleDistanceToPoint(const Quad: TQuad; X, Z: Single): Single; // @addr $510190
function QuadrangleSegmentDistance(const Quad: TQuad; A, B: TVector3f): Single; // @addr $510324 @ida "double __usercall $name@<st0>(const float *Quad@<eax>, float *A@<edx>, float *B@<ecx>);"

function InfiniteLineIntersection(X1, Y1, X2, Y2, X3, Y3, X4, Y4: Single; var X, Y: Single): Boolean; // @addr $50E24C
function IsPointInPolygon(Polygon: TAffineVectorList; Point: TVector3f): Boolean; // @addr $510A48 @ida "bool __usercall $name@<al>(void *Polygon@<eax>, float *Point@<edx>);"

procedure ChangeTrapeziumBases(var A, B, C, D: TVector3f); // @addr $50EA00
procedure ReshakeTrapezium(var Quad: TQuad; const Reference: TQuad); // @addr $50F524

procedure OrderingQuadrangle(var A, B, C, D: TVector3f); // @addr $50EC38
function QuadrangleArea(A, B, C, D: TVector3f): Single; // @addr $50EE6C @ida "double __userpurge $name@<st0>(float *A@<eax>, float *B@<edx>, float *C@<ecx>, float *D@<^0>);"

function GetTriangleCircleCenter(X1, Z1, X2, Z2, X3, Z3: Single; var X, Z: Single): Boolean; // @addr $510C60
function GetTriangleCircleCenterTouchSides(X1, Z1, X2, Z2, X3, Z3: Single; var X, Z: Single): Boolean; // @addr $510D6C
function AreQuadranglesEqual(const A, B: TQuad): Boolean; // @addr $50E87C
function AreQuadranglesInside(const A, B, Container: TQuad): Boolean; // @addr $50E8C8

function NullingQuadrangleY(const Quad: TQuad): TQuad; // @addr $50E6D4 @ida "void __usercall $name(const float *Quad@<eax>, float *Result@<edx>);"

procedure ShakeTrapezium(var Quad: TQuad; const Reference: TQuad); // @addr $50F0BC

function LineIntersectionOutside(X1, Y1, X2, Y2, X3, Y3, X4, Y4: Single; var X, Y: Single): Boolean; // @unbound
function LineIntersectionOutside2(X1, Y1, X2, Y2, X3, Y3, X4, Y4: Single; var X, Y: Single): Boolean; // @addr $50E164

procedure SetVector2f(var Dest: TVector2f; const Source: TVector2f); overload; {$IFDEF FPC}inline;{$ENDIF} // @addr $50FC34
procedure AddVector2f(var V: TVector2f; const Other: TVector2f); {$IFDEF FPC}inline;{$ENDIF} // @addr $50FC40
function Vector2fAdd(const A, B: TVector2f): TVector2f; {$IFDEF FPC}inline;{$ENDIF} // @addr $50FC54 @ida "void __usercall $name(const float *A@<eax>, const float *B@<edx>, float *Result@<ecx>);"
procedure SubtractVector2f(var V: TVector2f; const Other: TVector2f); {$IFDEF FPC}inline;{$ENDIF} // @addr $50FC70
function Vector2fSubtract(const A, B: TVector2f): TVector2f; {$IFDEF FPC}inline;{$ENDIF} // @addr $50FC84 @ida "void __usercall $name(const float *A@<eax>, const float *B@<edx>, float *Result@<ecx>);"
procedure ScaleVector2f(var V: TVector2f; Factor: Single); {$IFDEF FPC}inline;{$ENDIF} // @addr $50FCA0
function Vector2fScale(const V: TVector2f; Factor: Single): TVector2f; {$IFDEF FPC}inline;{$ENDIF} // @addr $50FCBC @ida "void __userpurge $name(const float *V@<eax>, float *Result@<edx>, float Factor@<^0>);"
function Vector2fDotProduct(const A, B: TVector2f): Single; {$IFDEF FPC}inline;{$ENDIF} // @addr $50FCDC
function Vector2fNorm(const V: TVector2f): Single; {$IFDEF FPC}inline;{$ENDIF} // @addr $50FCF4
function LightInfiniteLineIntersection(X1, Y1, X2, Y2, X3, Y3, X4, Y4: Single; var HitX, HitY: Single): Boolean; // @addr $50E43C

const
  Epsilon: Single = 0.00001; // @addr $8F5CC4 @indirect $8FC428
  G: Single = 9.8; // @addr $8F5CC8 @indirect $8FBB4C
  cNullVector4b: TVector4b = (False, False, False, False);
  cIdentityVector4b: TVector4b = (True, True, True, True);
  NullVector2f: TVector2f = (0, 0); // @addr $8F5CCC @indirect $8FC074
  NullVector2d: TVector2d = (0, 0);
  NullVector2i: TVector2i = (0, 0);
  EmptyMatrix2f: TMatrix2f = ((0, 0), (0, 0));
  IdentityMatrix2f: TMatrix2f = ((1, 0), (0, 1)); // @unbound
  EmptyMatrix2d: TMatrix2f = ((0, 0), (0, 0));
  IdentityMatrix2d: TMatrix2f = ((1, 0), (0, 1));
  EmptyMatrix2i: TMatrix2i = ((0, 0), (0, 0)); // @unbound
  IdentityMatrix2i: TMatrix2i = ((1, 0), (0, 1)); // @unbound

function Mask2ToTile(Mask, Variant: Byte): Byte; // @addr $50DAEC
function MaskToTile(Mask, Variant: Byte; TileType: TXTileType): Byte; // @addr $50DB08

function AddressSort(A, B: Pointer): Integer; // @unbound
procedure SwapV(var A, B: TVector4f); overload; {$IFDEF FPC}inline;{$ENDIF} // @unbound
procedure SwapV(var A, B: TVector3f); overload; {$IFDEF FPC}inline;{$ENDIF} // @unbound
procedure OrthogonalBasisProjection(A, B: TVector3f; var First, Second, Third, Fourth: TVector3f); // @unbound
function Matrix2bNorm(M: TMatrix2b): Integer; {$IFDEF FPC}inline;{$ENDIF} // @unbound
function Matrix2iNorm(M: TMatrix2i): Integer; {$IFDEF FPC}inline;{$ENDIF} // @unbound
function Matrices2bToInt(First, Second: TMatrix2i; Flags: TMatrix2b): Integer; // @unbound
function EqualQuadrangles(const A, B: TQuad): Boolean; // @unbound
function SubtractQuadrangles(const A, B: TQuad): Single; // @unbound
function NullQuadrangle(const Quad: TQuad): Boolean; // @unbound
function QuadrangleSegmentIntersect(const Quad: TQuad; A, B: TVector3f): Boolean; // @unbound
function VectorInvDirection(const A, B: TVector4f): TVector4f; overload; {$IFDEF FPC}inline;{$ENDIF} // @unbound
procedure TurnAngle(Angle: Single; var Up, Direction: TVector4f); // @unbound
procedure RollAngle(Angle: Single; var Up, Direction: TVector4f); // @unbound
procedure PitchAngle(Angle: Single; var Up, Direction: TVector4f); // @unbound

function MaxAbs(A, B: Integer): Integer; {$IFDEF FPC}inline;{$ENDIF} // @unbound
function BinaryCompound(var Value: Integer): Byte; // @unbound
procedure Swap(var A, B: Byte); {$IFDEF FPC}inline;{$ENDIF} // @unbound
function PointerToInteger(Value: Pointer): Integer; {$IFDEF FPC}inline;{$ENDIF} // @unbound
function Elliptic(X, Y: Integer; WeightX, WeightY, PowerX, PowerY: Single): Single; // @unbound
procedure SubtractAffineComponent(var V: TVector4f); // @unbound

function BinToSign(Value: Byte): ShortInt; {$IFDEF FPC}inline;{$ENDIF} // @unbound
function BinToBool(Value: Byte): Boolean; {$IFDEF FPC}inline;{$ENDIF} // @unbound
function ByteToBool(Value: Byte): Boolean; {$IFDEF FPC}inline;{$ENDIF} // @unbound
function ByteOr(A, B: Byte): Byte; {$IFDEF FPC}inline;{$ENDIF} // @unbound
function ByteAnd(A, B: Byte): Byte; {$IFDEF FPC}inline;{$ENDIF} // @unbound
function ByteXor(A, B: Byte): Byte; {$IFDEF FPC}inline;{$ENDIF} // @unbound

function Matrix2bEquals(A, B: TMatrix2b): Boolean; {$IFDEF FPC}inline;{$ENDIF} // @unbound
procedure BoolSetVector(var Dest: TVector4b; X, Y, Z, W: Boolean); {$IFDEF FPC}inline;{$ENDIF} // @unbound
procedure BoolVectorAnd(var Dest: TVector4b; A, B: TVector4b); overload; {$IFDEF FPC}inline;{$ENDIF} // @unbound
function BoolVectorAnd(A, B: TVector4b): TVector4b; overload; {$IFDEF FPC}inline;{$ENDIF} // @unbound
procedure BoolVectorOr(var Dest: TVector4b; A, B: TVector4b); overload; {$IFDEF FPC}inline;{$ENDIF} // @unbound
function BoolVectorOr(A, B: TVector4b): TVector4b; overload; {$IFDEF FPC}inline;{$ENDIF} // @unbound
procedure BoolVectorXor(var Dest: TVector4b; A, B: TVector4b); overload; {$IFDEF FPC}inline;{$ENDIF} // @unbound
function BoolVectorXor(A, B: TVector4b): TVector4b; overload; {$IFDEF FPC}inline;{$ENDIF} // @unbound
procedure BoolVectorAdd(var Dest: TVector4b; A, B: TVector4b); overload; {$IFDEF FPC}inline;{$ENDIF} // @unbound
function BoolVectorAdd(A, B: TVector4b): TVector4b; overload; {$IFDEF FPC}inline;{$ENDIF} // @unbound
procedure BoolVectorNot(var V: TVector4b); {$IFDEF FPC}inline;{$ENDIF} // @unbound
function NotBoolVector(V: TVector4b): TVector4b; {$IFDEF FPC}inline;{$ENDIF} // @unbound
function BoolVectorAsMatrix(V: TVector4b): TMatrix2b; {$IFDEF FPC}inline;{$ENDIF} // @unbound
function BoolMatrixAsVector(M: TMatrix2b): TVector4b; {$IFDEF FPC}inline;{$ENDIF} // @unbound
function BoolVectorDotProduct(A, B: TVector4b): Boolean; {$IFDEF FPC}inline;{$ENDIF} // @unbound
procedure BoolMatrixMultiply(var Dest: TMatrix2b; A, B: TMatrix2b); overload; {$IFDEF FPC}inline;{$ENDIF} // @unbound
function BoolMatrixMultiply(A, B: TMatrix2b): TMatrix2b; overload; {$IFDEF FPC}inline;{$ENDIF} // @unbound

procedure SetVector2i(var Dest: TVector2i; X, Y: Integer); overload; {$IFDEF FPC}inline;{$ENDIF} // @unbound
procedure SetVector2i(var Dest: TVector2i; V: TVector2i); overload; {$IFDEF FPC}inline;{$ENDIF} // @unbound
function Vector2iMake(X, Y: Integer): TVector2i; {$IFDEF FPC}inline;{$ENDIF} // @unbound
procedure SetVector2f(var Dest: TVector2f; X, Y: Single); overload; {$IFDEF FPC}inline;{$ENDIF} // @unbound
function Vector2fMake(X, Y: Single): TVector2f; {$IFDEF FPC}inline;{$ENDIF} // @unbound
procedure AddScaledVector2f(var A: TVector2f; const B: TVector2f; ScaleA, ScaleB: Single); {$IFDEF FPC}inline;{$ENDIF} // @unbound
function Vector2fAddScaled(const A, B: TVector2f; ScaleA, ScaleB: Single): TVector2f; {$IFDEF FPC}inline;{$ENDIF} // @unbound
procedure NegateVector2f(var V: TVector2f); {$IFDEF FPC}inline;{$ENDIF} // @unbound
function Vector2fNegate(const V: TVector2f): TVector2f; {$IFDEF FPC}inline;{$ENDIF} // @unbound
function Vector2fLength(const V: TVector2f): Single; {$IFDEF FPC}inline;{$ENDIF} // @unbound
procedure NormalizeVector2f(var V: TVector2f); {$IFDEF FPC}inline;{$ENDIF} // @unbound
function Vector2fNormalize(const V: TVector2f): TVector2f; {$IFDEF FPC}inline;{$ENDIF} // @unbound
function VectorEqualsEpsilon(const A, B: TVector4f): Boolean; overload; {$IFDEF FPC}inline;{$ENDIF} // @unbound
function XYEqualsEpsilon(const A, B: TVector3f): Boolean; overload; {$IFDEF FPC}inline;{$ENDIF} // @unbound
function XYEqualsEpsilon(const A, B: TVector4f): Boolean; overload; {$IFDEF FPC}inline;{$ENDIF} // @unbound
function XZEqualsEpsilon(const A, B: TVector3f): Boolean; overload; {$IFDEF FPC}inline;{$ENDIF} // @unbound
function XZEqualsEpsilon(const A, B: TVector4f): Boolean; overload; {$IFDEF FPC}inline;{$ENDIF} // @unbound

procedure SetMatrix2f(var Dest: TMatrix2f; const A, B: TVector2f); overload; {$IFDEF FPC}inline;{$ENDIF} // @unbound
procedure SetMatrix2f(var Dest: TMatrix2f; const M: TMatrix2f); overload; {$IFDEF FPC}inline;{$ENDIF} // @unbound
function Matrix2fMake(const A, B: TVector2f): TMatrix2f; {$IFDEF FPC}inline;{$ENDIF} // @unbound
procedure AddMatrix2f(var A: TMatrix2f; const B: TMatrix2f); {$IFDEF FPC}inline;{$ENDIF} // @unbound
function Matrix2fAdd(const A, B: TMatrix2f): TMatrix2f; {$IFDEF FPC}inline;{$ENDIF} // @unbound
procedure MultiplyMatrix2f(var Dest: TMatrix2f; const A, B: TMatrix2f); {$IFDEF FPC}inline;{$ENDIF} // @unbound
function Matrix2fMultiply(const A, B: TMatrix2f): TMatrix2f; {$IFDEF FPC}inline;{$ENDIF} // @unbound
procedure TransposeMatrix2f(var M: TMatrix2f); {$IFDEF FPC}inline;{$ENDIF} // @unbound
procedure ScaleMatrix2f(var M: TMatrix2f; Factor: Single); {$IFDEF FPC}inline;{$ENDIF} // @unbound
function Matrix2fScale(const M: TMatrix2f; Factor: Single): TMatrix2f; {$IFDEF FPC}inline;{$ENDIF} // @unbound
function Matrix2fTranspose(const M: TMatrix2f): TMatrix2f; {$IFDEF FPC}inline;{$ENDIF} // @unbound
function Matrix2fDeterminant(const M: TMatrix2f): Single; {$IFDEF FPC}inline;{$ENDIF} // @unbound
procedure InvertMatrix2f(var M: TMatrix2f); // @unbound
function Matrix2fInvert(const M: TMatrix2f): TMatrix2f; // @unbound
function Matrix2iEquals(const A, B: TMatrix2f): Boolean; {$IFDEF FPC}inline;{$ENDIF} // @unbound

implementation

const
  LineDeterminantTolerance: Single = 1e-10; // @addr $8F5CD4
  PartialTileIndices: array[1..14] of Byte = (4, 8, 12, 1, 5, 9, 13, 2, 6, 10, 14, 3, 7, 11); // @addr $8F5CD8
  FullTileIndices: array[0..1] of Byte = (0, 15); // @addr $8F5CE8
  ExtendedTileIndices: array[0..17] of Byte = (0, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31); // @addr $8F5CEC
  AlphaTileIndices: array[0..15, 0..1] of Byte = ((0,16),(2,18),(1,17),(3,19),(8,24),(10,26),(9,25),(11,27),(4,20),(6,22),(5,21),(7,23),(12,28),(14,30),(13,29),(15,31)); // @addr $8F5D00


{ @routine $50DAEC Mask2ToTile }
function Mask2ToTile(Mask, Variant: Byte): Byte;
begin
  Result := AlphaTileIndices[Mask, Variant mod 2];
end;
{ @end $50DAEC }

{ @routine $50DB08 MaskToTile }
function MaskToTile(Mask, Variant: Byte; TileType: TXTileType): Byte;
begin
  Result := 0;
  case TileType of
    ttUsual:
      begin
        if Mask < 15 then Result := PartialTileIndices[Mask];
        if Mask = 15 then Result := FullTileIndices[Variant mod 2];
      end;
    ttExtended:
      begin
        if Mask < 15 then Result := PartialTileIndices[Mask];
        if Mask = 15 then
          case Variant of
            0..135: Result := ExtendedTileIndices[Variant mod 6];
            136..203: Result := ExtendedTileIndices[6 + Variant mod 4];
            204..237: Result := ExtendedTileIndices[10 + Variant mod 4];
            238..255: Result := ExtendedTileIndices[14 + Variant mod 4];
          end;
      end;
  end;
end;
{ @end $50DB08 }

procedure OrthogonalBasisProjection(A, B: TVector3f; var First, Second, Third, Fourth: TVector3f);
begin
  SetVector(First, A);
  Second[0] := B[0];
  Second[1] := 0;
  Second[2] := A[2];
  SetVector(Third, B);
  Fourth[0] := A[0];
  Fourth[1] := 0;
  Fourth[2] := B[2];
end;

function QuadrangleRectangleIntersect(A, B, C, D: TVector3f; XMin, XMax, YMin, YMax: Single): Boolean;
var
  UnreferencedRectangleLocals: array[0..7] of Byte;
  XAxis, YAxis: Byte;

  function Det(A11, A12, A21, A22: Single): Single;
  begin
    Result := A11 * A22 - A12 * A21;
  end;

  function IsPointInHull(AX, AY, BX, BY, CX, CY, DX, DY, X, Y: Single): Boolean;
  var
    Signs: array[0..3] of ShortInt;
    I, Side: ShortInt;
  begin
    AX := AX - X;
    AY := AY - Y;
    BX := BX - X;
    BY := BY - Y;
    CX := CX - X;
    CY := CY - Y;
    DX := DX - X;
    DY := DY - Y;
    Signs[0] := OSWGeometry.Sign(Det(AX, BX, AY, BY));
    Signs[1] := OSWGeometry.Sign(Det(BX, CX, BY, CY));
    Signs[2] := OSWGeometry.Sign(Det(CX, DX, CY, DY));
    Signs[3] := OSWGeometry.Sign(Det(DX, AX, DY, AY));
    Side := 0;
    for I := 0 to 3 do
      if Signs[I] <> 0 then
      begin
        Side := Signs[I];
        Break;
      end;
    Result := True;
    for I := 0 to 3 do
      if Signs[I] <> 0 then Result := Result and (Signs[I] = Side);
  end;

  function SetRez(Value: Boolean; var Dest: Boolean): Boolean;
  begin
    Result := Value;
    Dest := Value;
  end;

begin
  Result := False;
  XAxis := 0;
  YAxis := 2;
  if SetRez(IsPointInHull(A[XAxis], A[YAxis], B[XAxis], B[YAxis], C[XAxis], C[YAxis], D[XAxis], D[YAxis], XMin, YMin), Result) then Exit;
  if SetRez(IsPointInHull(A[XAxis], A[YAxis], B[XAxis], B[YAxis], C[XAxis], C[YAxis], D[XAxis], D[YAxis], XMin, YMax), Result) then Exit;
  if SetRez(IsPointInHull(A[XAxis], A[YAxis], B[XAxis], B[YAxis], C[XAxis], C[YAxis], D[XAxis], D[YAxis], XMax, YMin), Result) then Exit;
  if SetRez(IsPointInHull(A[XAxis], A[YAxis], B[XAxis], B[YAxis], C[XAxis], C[YAxis], D[XAxis], D[YAxis], XMax, YMax), Result) then Exit;
end;

function IsQuadrangeVisible(A, B, C, D: TVector3f; const Bounds: TXPositionQuad): Boolean;
var
  X, Y: Single;
  XAxis, YAxis: Byte;

  function Det(A11, A12, A21, A22: Single): Single;
  begin
    Result := A11 * A22 - A12 * A21;
  end;

  function IsPointInHull(AX, AY, BX, BY, CX, CY, DX, DY, X, Y: Single): Boolean;
  var
    Signs: array[0..3] of ShortInt;
    I, Side: ShortInt;
  begin
    AX := AX - X;
    AY := AY - Y;
    BX := BX - X;
    BY := BY - Y;
    CX := CX - X;
    CY := CY - Y;
    DX := DX - X;
    DY := DY - Y;
    Signs[0] := OSWGeometry.Sign(Det(AX, BX, AY, BY));
    Signs[1] := OSWGeometry.Sign(Det(BX, CX, BY, CY));
    Signs[2] := OSWGeometry.Sign(Det(CX, DX, CY, DY));
    Signs[3] := OSWGeometry.Sign(Det(DX, AX, DY, AY));
    Side := 0;
    for I := 0 to 3 do
      if Signs[I] <> 0 then
      begin
        Side := Signs[I];
        Break;
      end;
    Result := True;
    for I := 0 to 3 do
      if Signs[I] <> 0 then Result := Result and (Signs[I] = Side);
  end;

  function SetRez(Value: Boolean; var Dest: Boolean): Boolean;
  begin
    Result := Value;
    Dest := Value;
  end;

begin
  Result := False;
  XAxis := 0;
  YAxis := 2;
  if SetRez(LineIntersection(A[XAxis], A[YAxis], B[XAxis], B[YAxis],
    Bounds.X2, Bounds.Y2, Bounds.X1, Bounds.Y2, X, Y), Result) then Exit;
  if SetRez(LineIntersection(A[XAxis], A[YAxis], B[XAxis], B[YAxis],
    Bounds.X1, Bounds.Y2, Bounds.X1, Bounds.Y1, X, Y), Result) then Exit;
  if SetRez(LineIntersection(A[XAxis], A[YAxis], B[XAxis], B[YAxis],
    Bounds.X1, Bounds.Y1, Bounds.X2, Bounds.Y1, X, Y), Result) then Exit;
  if SetRez(LineIntersection(A[XAxis], A[YAxis], B[XAxis], B[YAxis],
    Bounds.X2, Bounds.Y1, Bounds.X2, Bounds.Y2, X, Y), Result) then Exit;
  if SetRez(LineIntersection(B[XAxis], B[YAxis], C[XAxis], C[YAxis],
    Bounds.X2, Bounds.Y2, Bounds.X1, Bounds.Y2, X, Y), Result) then Exit;
  if SetRez(LineIntersection(B[XAxis], B[YAxis], C[XAxis], C[YAxis],
    Bounds.X1, Bounds.Y2, Bounds.X1, Bounds.Y1, X, Y), Result) then Exit;
  if SetRez(LineIntersection(B[XAxis], B[YAxis], C[XAxis], C[YAxis],
    Bounds.X1, Bounds.Y1, Bounds.X2, Bounds.Y1, X, Y), Result) then Exit;
  if SetRez(LineIntersection(B[XAxis], B[YAxis], C[XAxis], C[YAxis],
    Bounds.X2, Bounds.Y1, Bounds.X2, Bounds.Y2, X, Y), Result) then Exit;
  if SetRez(LineIntersection(C[XAxis], C[YAxis], D[XAxis], D[YAxis],
    Bounds.X2, Bounds.Y2, Bounds.X1, Bounds.Y2, X, Y), Result) then Exit;
  if SetRez(LineIntersection(C[XAxis], C[YAxis], D[XAxis], D[YAxis],
    Bounds.X1, Bounds.Y2, Bounds.X1, Bounds.Y1, X, Y), Result) then Exit;
  if SetRez(LineIntersection(C[XAxis], C[YAxis], D[XAxis], D[YAxis],
    Bounds.X1, Bounds.Y1, Bounds.X2, Bounds.Y1, X, Y), Result) then Exit;
  if SetRez(LineIntersection(C[XAxis], C[YAxis], D[XAxis], D[YAxis],
    Bounds.X2, Bounds.Y1, Bounds.X2, Bounds.Y2, X, Y), Result) then Exit;
  if SetRez(LineIntersection(D[XAxis], D[YAxis], A[XAxis], A[YAxis],
    Bounds.X2, Bounds.Y2, Bounds.X1, Bounds.Y2, X, Y), Result) then Exit;
  if SetRez(LineIntersection(D[XAxis], D[YAxis], A[XAxis], A[YAxis],
    Bounds.X1, Bounds.Y2, Bounds.X1, Bounds.Y1, X, Y), Result) then Exit;
  if SetRez(LineIntersection(D[XAxis], D[YAxis], A[XAxis], A[YAxis],
    Bounds.X1, Bounds.Y1, Bounds.X2, Bounds.Y1, X, Y), Result) then Exit;
  if SetRez(LineIntersection(D[XAxis], D[YAxis], A[XAxis], A[YAxis],
    Bounds.X2, Bounds.Y1, Bounds.X2, Bounds.Y2, X, Y), Result) then Exit;
  if SetRez(IsPointInHull(A[XAxis], A[YAxis], B[XAxis], B[YAxis], C[XAxis], C[YAxis], D[XAxis], D[YAxis],
    Bounds.X2, Bounds.Y2), Result) then Exit;
  if SetRez(IsPointInHull(A[XAxis], A[YAxis], B[XAxis], B[YAxis], C[XAxis], C[YAxis], D[XAxis], D[YAxis],
    Bounds.X2, Bounds.Y1), Result) then Exit;
  if SetRez(IsPointInHull(A[XAxis], A[YAxis], B[XAxis], B[YAxis], C[XAxis], C[YAxis], D[XAxis], D[YAxis],
    Bounds.X1, Bounds.Y2), Result) then Exit;
  if SetRez(IsPointInHull(A[XAxis], A[YAxis], B[XAxis], B[YAxis], C[XAxis], C[YAxis], D[XAxis], D[YAxis],
    Bounds.X1, Bounds.Y1), Result) then Exit;
  if SetRez(IsPointInHull(Bounds.X2, Bounds.Y2, Bounds.X2, Bounds.Y1, Bounds.X1, Bounds.Y1, Bounds.X1, Bounds.Y2,
    A[XAxis], A[YAxis]), Result) then Exit;
  if SetRez(IsPointInHull(Bounds.X2, Bounds.Y2, Bounds.X2, Bounds.Y1, Bounds.X1, Bounds.Y1, Bounds.X1, Bounds.Y2,
    B[XAxis], B[YAxis]), Result) then Exit;
  if SetRez(IsPointInHull(Bounds.X2, Bounds.Y2, Bounds.X2, Bounds.Y1, Bounds.X1, Bounds.Y1, Bounds.X1, Bounds.Y2,
    C[XAxis], C[YAxis]), Result) then Exit;
  if SetRez(IsPointInHull(Bounds.X2, Bounds.Y2, Bounds.X2, Bounds.Y1, Bounds.X1, Bounds.Y1, Bounds.X1, Bounds.Y2,
    D[XAxis], D[YAxis]), Result) then Exit;
end;

function AddressSort(A, B: Pointer): Integer;
{$IFDEF CPUX86_64}
var
  First, Second: PtrUInt;
begin
  First := PtrUInt(A);
  Second := PtrUInt(B);
  if First < Second then Result := 1
  else if First = Second then Result := 0
  else Result := -1;
end;
{$ELSE}
var
  First, Second: Integer;
begin
  First := PointerToInteger(A);
  Second := PointerToInteger(B);
  if First < Second then Result := 1
  else if First = Second then Result := 0
  else Result := -1;
end;
{$ENDIF}

function MaxAbs(A, B: Integer): Integer;
begin
  if Abs(A) > Abs(B) then Result := A else Result := B;
end;

{ @routine $50DBB8 MinAbs }
function MinAbs(A, B: Integer): Integer;
begin
  if Abs(A) < Abs(B) then Result := A else Result := B;
end;
{ @end $50DBB8 }

{ @routine $50DBDC SwapF }
procedure SwapF(var A, B: Single);
var
  Value: Single;
begin
  Value := A;
  A := B;
  B := Value;
end;
{ @end $50DBDC }

procedure SwapV(var A, B: TVector4f);
var
  Value: TVector4f;
begin
  Value := A;
  A := B;
  B := Value;
end;

procedure SwapV(var A, B: TVector3f);
var
  Value: TVector3f;
begin
  Value := A;
  A := B;
  B := Value;
end;

{ @routine $50DBF0 AngleBySinCos }
function AngleBySinCos(Sine, Cosine: Single): Single;
begin
  Result := ArcCos(ClampValue(Cosine, -1, 1));
  if Sine < 0 then Result := -Result;
  Result := NormalizeAngle(Result);
end;
{ @end $50DBF0 }

function RampIDToIndex(RampID: AnsiString): Integer;
var
  I: Integer;
  Variant: Char;
begin
  Result := -1;
  if Length(RampID) <> 5 then Exit;
  for I := 1 to 4 do
    if Pos(RampID[I], 'ABHL') < 1 then Exit;
  if (RampID[5] <> '0') and (RampID[5] <> '1') then Exit;
  Variant := RampID[5];
  Delete(RampID, 5, 1);
  if RampID = 'AHAL' then Result := 0
  else if RampID = 'ALAH' then Result := 1
  else if RampID = 'HALA' then Result := 2
  else if RampID = 'LAHA' then Result := 3
  else if RampID = 'BHAL' then Result := 4
  else if RampID = 'ALBH' then Result := 5
  else if RampID = 'HBLA' then Result := 6
  else if RampID = 'LAHB' then Result := 7
  else if RampID = 'HLAA' then Result := 8
  else if RampID = 'LHAA' then Result := 9
  else if RampID = 'AAHL' then Result := 10
  else if RampID = 'AALH' then Result := 11
  else if RampID = 'HLBA' then Result := 12
  else if RampID = 'LHAB' then Result := 13
  else if RampID = 'BAHL' then Result := 14
  else if RampID = 'ABLH' then Result := 15;
  if Result >= 0 then
  begin
    Result := Result * 2;
    if Variant = '1' then Inc(Result);
  end;
end;

{ @routine $50DC48 Matrix2bType }
function Matrix2bType(Flags: TMatrix2b): TMatrix2bType;
begin
  if Flags[0, 0] and Flags[1, 0] then Result := 0;
  if Flags[0, 1] and Flags[1, 1] then Result := 1;
  if Flags[0, 0] and Flags[0, 1] then Result := 2;
  if Flags[1, 0] and Flags[1, 1] then Result := 3;
end;
{ @end $50DC48 }

function Matrix2bNorm(M: TMatrix2b): Integer;
var
  Bit: Byte;
begin
  Result := 0;
  Bit := 1;
  if M[0, 0] then Inc(Result, Bit);
  Bit := Bit shl 1;
  if M[1, 0] then Inc(Result, Bit);
  Bit := Bit shl 1;
  if M[0, 1] then Inc(Result, Bit);
  Bit := Bit shl 1;
  if M[1, 1] then Inc(Result, Bit);
end;

{ @routine $50DC8C Matrix2lNorm }
function Matrix2lNorm(const Levels: TMatrix2l): Integer;
var
  Bit: Byte;
begin
  Result := 0;
  Bit := 1;
  if Levels[1, 1] = 1 then Inc(Result, Bit);
  Bit := Bit shl 1;
  if Levels[0, 1] = 1 then Inc(Result, Bit);
  Bit := Bit shl 1;
  if Levels[1, 0] = 1 then Inc(Result, Bit);
  Bit := Bit shl 1;
  if Levels[0, 0] = 1 then Inc(Result, Bit);
end;
{ @end $50DC8C }

function Matrix2iNorm(M: TMatrix2i): Integer;
var
  Bit: Byte;
begin
  Result := 0;
  Bit := 1;
  if M[1, 1] = 1 then Inc(Result, Bit);
  Bit := Bit shl 1;
  if M[0, 1] = 1 then Inc(Result, Bit);
  Bit := Bit shl 1;
  if M[1, 0] = 1 then Inc(Result, Bit);
  Bit := Bit shl 1;
  if M[0, 0] = 1 then Inc(Result, Bit);
end;

{ @routine $50DCCC Matrices2bToStr }
function Matrices2bToStr(const First, Second: TMatrix2l; Flags: TMatrix2b): AnsiString;
var
  FirstMask, SecondMask: Byte;
begin
  FirstMask := Matrix2lNorm(First);
  SecondMask := Matrix2lNorm(Second);
  Result := '';
  case Matrix2bType(Flags) of
    0:
      if (FirstMask = 8) and (SecondMask = 0) then Result := 'HLAA'
      else if (FirstMask = 0) and (SecondMask = 4) then Result := 'LHAA'
      else if (FirstMask = 10) and (SecondMask = 0) then Result := 'HLBA'
      else if (FirstMask = 0) and (SecondMask = 5) then Result := 'LHAB';
    1:
      if (FirstMask = 2) and (SecondMask = 0) then Result := 'AAHL'
      else if (FirstMask = 0) and (SecondMask = 1) then Result := 'AALH'
      else if (FirstMask = 10) and (SecondMask = 0) then Result := 'BAHL'
      else if (FirstMask = 0) and (SecondMask = 5) then Result := 'ABLH';
    2:
      if (FirstMask = 8) and (SecondMask = 0) then Result := 'HALA'
      else if (FirstMask = 0) and (SecondMask = 2) then Result := 'LAHA'
      else if (FirstMask = 12) and (SecondMask = 0) then Result := 'HBLA'
      else if (FirstMask = 0) and (SecondMask = 3) then Result := 'LAHB';
    3:
      if (FirstMask = 4) and (SecondMask = 0) then Result := 'AHAL'
      else if (FirstMask = 0) and (SecondMask = 1) then Result := 'ALAH'
      else if (FirstMask = 12) and (SecondMask = 0) then Result := 'BHAL'
      else if (FirstMask = 0) and (SecondMask = 3) then Result := 'ALBH';
  end;
end;
{ @end $50DCCC }

function Matrices2bToInt(First, Second: TMatrix2i; Flags: TMatrix2b): Integer;
var
  FirstMask, SecondMask: Byte;
begin
  FirstMask := Matrix2iNorm(First);
  SecondMask := Matrix2iNorm(Second);
  Result := -1;
  case Matrix2bType(Flags) of
    0:
      if (FirstMask = 8) and (SecondMask = 0) then Result := 0
      else if (FirstMask = 0) and (SecondMask = 4) then Result := 1
      else if (FirstMask = 10) and (SecondMask = 0) then Result := 2
      else if (FirstMask = 0) and (SecondMask = 5) then Result := 3;
    1:
      if (FirstMask = 2) and (SecondMask = 0) then Result := 4
      else if (FirstMask = 0) and (SecondMask = 1) then Result := 5
      else if (FirstMask = 10) and (SecondMask = 0) then Result := 6
      else if (FirstMask = 0) and (SecondMask = 5) then Result := 7;
    2:
      if (FirstMask = 8) and (SecondMask = 0) then Result := 8
      else if (FirstMask = 0) and (SecondMask = 2) then Result := 9
      else if (FirstMask = 12) and (SecondMask = 0) then Result := 10
      else if (FirstMask = 0) and (SecondMask = 3) then Result := 11;
    3:
      if (FirstMask = 4) and (SecondMask = 0) then Result := 12
      else if (FirstMask = 0) and (SecondMask = 1) then Result := 13
      else if (FirstMask = 12) and (SecondMask = 0) then Result := 14
      else if (FirstMask = 0) and (SecondMask = 3) then Result := 15;
  end;
end;

{ @routine $50DFE0 Det }
function Det(A11, A12, A21, A22: Single): Single;
{$IFDEF CPUX86_64}
begin
  Result := A11 * A22 - A12 * A21;
end;
{$ELSE}
asm
  fld A11
  fmul A22
  fld A12
  fmul A21
  fsubp st(1), st
  fwait
end;
{$ENDIF}
{ @end $50DFE0 }

{ @routine $50DFF8 LineIntersection }
function LineIntersection(X1, Y1, X2, Y2, X3, Y3, X4, Y4: Single;
  var X, Y: Single): Boolean;
var
  Denominator, AlongFirst, AlongSecond: Single;
begin
  Result := False;
  Denominator := Det(X2 - X1, Y2 - Y1, X3 - X4, Y3 - Y4);
  if Abs(Denominator) > 1e-10 then
  begin
    AlongFirst := Det(X3 - X1, Y3 - Y1, X3 - X4, Y3 - Y4) / Denominator;
    AlongSecond := Det(X2 - X1, Y2 - Y1, X3 - X1, Y3 - Y1) / Denominator;
    if (AlongFirst >= 0) and (AlongFirst <= 1) and
       (AlongSecond >= 0) and (AlongSecond <= 1) then
    begin
      X := (1 - AlongFirst) * X1 + AlongFirst * X2;
      Y := (1 - AlongFirst) * Y1 + AlongFirst * Y2;
      Result := True;
    end;
  end;
end;
{ @end $50DFF8 }

function LineIntersectionOutside(X1, Y1, X2, Y2, X3, Y3, X4, Y4: Single;
  var X, Y: Single): Boolean;
var
  Denominator, AlongFirst, AlongSecond: Single;
begin
  Result := False;
  Denominator := Det(X2 - X1, Y2 - Y1, X3 - X4, Y3 - Y4);
  if Abs(Denominator) > 1e-10 then
  begin
    AlongFirst := Det(X3 - X1, Y3 - Y1, X3 - X4, Y3 - Y4) / Denominator;
    AlongSecond := Det(X2 - X1, Y2 - Y1, X3 - X1, Y3 - Y1) / Denominator;
    if (AlongFirst < 0) or (AlongFirst > 1) or
       (AlongSecond < 0) or (AlongSecond > 1) then Result := True;
    X := (1 - AlongFirst) * X1 + AlongFirst * X2;
    Y := (1 - AlongFirst) * Y1 + AlongFirst * Y2;
  end;
end;

function LineIntersectionOutside1(X1, Y1, X2, Y2, X3, Y3, X4, Y4: Single; var X, Y: Single): Boolean;
var
  FromFirst, FromSecond, UnusedFirst, UnusedSecond: TVector3f;
begin
  // On a failed intersection the release returns the false value still in AL.
  Result := False;
  if InfiniteLineIntersection(X1, Y1, X2, Y2, X3, Y3, X4, Y4, X, Y) then
  begin
    SetVector(FromFirst, X - X1, 0, Y - Y1);
    SetVector(FromSecond, X - X2, 0, Y - Y2);
    if VectorAngleCosine(FromFirst, FromSecond) > 0.0001 then Result := True
    else Result := False;
  end;
end;

{ @routine $50E164 LineIntersectionOutside2 }
function LineIntersectionOutside2(X1, Y1, X2, Y2, X3, Y3, X4, Y4: Single; var X, Y: Single): Boolean;
var
  FromFirst, FromSecond, Zero: TVector3f;
  UnreferencedIntersectionLocals: array[0..7] of Byte;
  Angle: Single;
begin
  Result := True;
  if InfiniteLineIntersection(X1, Y1, X2, Y2, X3, Y3, X4, Y4, X, Y) then
  begin
    SetVector(FromFirst, X - X3, 0, Y - Y3);
    SetVector(FromSecond, X - X4, 0, Y - Y4);
    SetVector(Zero, 0, 0, 0);
    if VectorEqualsEpsilon(FromFirst, Zero) or VectorEqualsEpsilon(FromSecond, Zero) then Result := True
    else
    begin
      Angle := VectorAngleCosine(FromFirst, FromSecond);
      if Angle > 0.0001 then Result := True else Result := False;
    end;
  end;
end;
{ @end $50E164 }

{ @routine $50E24C InfiniteLineIntersection }
function InfiniteLineIntersection(X1, Y1, X2, Y2, X3, Y3, X4, Y4: Single; var X, Y: Single): Boolean;
var
  Intersection, A, B, C, D: TVector3f;
  Denominator, Along: Single;
begin
  SetVector(A, X1, Y1, 0);
  SetVector(B, X2, Y2, 0);
  SetVector(C, X3, Y3, 0);
  SetVector(D, X4, Y4, 0);
  SetVector(Intersection, 3.4e38, 3.4e38, 3.4e38);
  if VectorEquals(A, C) then SetVector(Intersection, A);
  if VectorEquals(A, D) then SetVector(Intersection, A);
  if VectorEquals(B, C) then SetVector(Intersection, B);
  if VectorEquals(B, D) then SetVector(Intersection, B);
  if (Intersection[0] < 1.7e38) or (Intersection[1] < 1.7e38) or (Intersection[2] < 1.7e38) then
  begin
    X := Intersection[0];
    Y := Intersection[1];
    Result := True;
  end
  else
  begin
    Result := False;
    Denominator := Det(X2 - X1, Y2 - Y1, X3 - X4, Y3 - Y4);
    if Abs(Denominator) > 0.00001 then
    begin
      Along := Det(X2 - X1, Y2 - Y1, X3 - X1, Y3 - Y1) / Denominator;
      X := (1 - Along) * X3 + Along * X4;
      Y := (1 - Along) * Y3 + Along * Y4;
      Result := True;
    end;
  end;
end;
{ @end $50E24C }

{ @routine $50E43C LightInfiniteLineIntersection }
function LightInfiniteLineIntersection(X1, Y1, X2, Y2, X3, Y3, X4, Y4: Single;
  var HitX, HitY: Single): Boolean;
{$IFDEF CPUX86_64}
var
  DX12, DY12, DX34, DY34, DX31, DY31: Double;
  Denominator, Along: Double;
begin
  DX12 := X2 - X1;
  DY12 := Y2 - Y1;
  DX34 := X3 - X4;
  DY34 := Y3 - Y4;
  Denominator := DX12 * DY34 - DY12 * DX34;
  if Abs(Denominator) > LineDeterminantTolerance then
  begin
    DX31 := X3 - X1;
    DY31 := Y3 - Y1;
    Along := (DX12 * DY31 - DY12 * DX31) / Denominator;
    HitX := (1.0 - Along) * X3 + Along * X4;
    HitY := (1.0 - Along) * Y3 + Along * Y4;
    Result := True;
  end
  else
    Result := False;
end;
{$ELSE}
label
  Parallel;
begin
  asm
    { Determinant of the two line directions. }
    fld X2
    fsub X1
    fld Y3
    fsub Y4
    fmulp st(1), st
    fld Y2
    fsub Y1
    fld X3
    fsub X4
    fmulp st(1), st
    fsubp st(1), st
    fld st(0)
    fabs
    fld LineDeterminantTolerance
    fcompp
    fwait
    fnstsw ax
    sahf
    jae Parallel

    { Fraction along the second line, followed by its complement. }
    fld X2
    fsub X1
    fld Y3
    fsub Y1
    fmulp st(1), st
    fld Y2
    fsub Y1
    fld X3
    fsub X1
    fmulp st(1), st
    fsubp st(1), st
    fxch st(1)
    fdivp st(1), st
    fld1
    fsub st, st(1)

    fld st(0)
    fmul X3
    fld st(2)
    fmul X4
    faddp st(1), st
    mov eax, HitX
    fstp dword ptr [eax]
    fmul Y3
    fxch st(1)
    fmul Y4
    faddp st(1), st
    mov eax, HitY
    fstp dword ptr [eax]
    fwait
  end;
  Result := True;
  Exit;
Parallel:
  asm
    ffree st(0)
  end;
  Result := False;
end;
{$ENDIF}
{ @end $50E43C }

{ @routine $50E4D0 LineAlphaIntersection }
function LineAlphaIntersection(X1, Y1, X2, Y2, X3, Y3, X4, Y4: Single; Strict: Boolean; var X, Y: Single): Boolean;
var
  Denominator, AlongFirst, AlongSecond: Single;
begin
  Result := False;
  Denominator := -Det(X2 - X1, Y2 - Y1, X3 - X4, Y3 - Y4);
  if Abs(Denominator) > 1e-10 then
  begin
    AlongFirst := -Det(X3 - X1, Y3 - Y1, X3 - X4, Y3 - Y4) / Denominator;
    AlongSecond := -Det(X2 - X1, Y2 - Y1, X3 - X1, Y3 - Y1) / Denominator;
    if ((not Strict) and (AlongFirst >= 0) and (AlongFirst <= 1) and
        (AlongSecond >= 0) and (AlongSecond <= 1)) or
       (Strict and (AlongFirst > 0) and (AlongFirst < 1) and
        (AlongSecond > 0) and (AlongSecond < 1)) then
    begin
      X := (1 - AlongFirst) * X1 + AlongFirst * X2;
      Y := (1 - AlongFirst) * Y1 + AlongFirst * Y2;
      Result := True;
    end;
  end;
end;
{ @end $50E4D0 }

{ @routine $50E688 ProjectPointOnLine }
function ProjectPointOnLine(const Point, Origin, Direction: TVector3f): TVector3f;
var
  Offset, Scaled: TVector3f;
  Distance: Single;
begin
  Offset := VectorSubtract(Point, Origin);
  Distance := VectorDotProduct(Direction, Offset);
  Scaled := VectorScale(Direction, Distance);
  Result := VectorAdd(Origin, Scaled);
end;
{ @end $50E688 }

{ @routine $50E6D4 NullingQuadrangleY }
function NullingQuadrangleY(const Quad: TQuad): TQuad;
var I: Integer;
begin
  Result := Quad;
  for I := 0 to 3 do Result[I][1] := 0;
end;
{ @end $50E6D4 }

{ @routine $50E6F8 IncreaseQuadrangle }
procedure IncreaseQuadrangle(var Quad: TQuad; Percent: Single);
var
  Center, V: TVector3f;
begin
  SetVector(Center, NullVector);
  LineAlphaIntersection(Quad[0][0], Quad[0][2], Quad[2][0], Quad[2][2],
    Quad[1][0], Quad[1][2], Quad[3][0], Quad[3][2], False, Center[0], Center[2]);
  SetVector(V, VectorSubtract(Quad[0], Center));
  ScaleVector(V, 1 + Percent / 100);
  SetVector(Quad[0], VectorAdd(Center, V));
  SetVector(V, VectorSubtract(Quad[1], Center));
  ScaleVector(V, 1 + Percent / 100);
  SetVector(Quad[1], VectorAdd(Center, V));
  SetVector(V, VectorSubtract(Quad[2], Center));
  ScaleVector(V, 1 + Percent / 100);
  SetVector(Quad[2], VectorAdd(Center, V));
  SetVector(V, VectorSubtract(Quad[3], Center));
  ScaleVector(V, 1 + Percent / 100);
  SetVector(Quad[3], VectorAdd(Center, V));
end;
{ @end $50E6F8 }

{ @routine $50E87C AreQuadranglesEqual }
function AreQuadranglesEqual(const A, B: TQuad): Boolean;
begin
  Result := False;
  if VectorEquals(A[0], B[0]) and
    VectorEquals(A[1], B[1]) and
    VectorEquals(A[2], B[2]) and
    VectorEquals(A[3], B[3]) then Result := True;
end;
{ @end $50E87C }

{ @routine $50E8C8 AreQuadranglesInside }
function AreQuadranglesInside(const A, B, Container: TQuad): Boolean;
var Coincident: Boolean; I, J: Integer;

  function IsPointInHull(A, B, C, D: TVector3f; X, Y: Single): Boolean;
  var
    Signs: array[0..3] of ShortInt;
    I, Side: ShortInt;
  begin
    A[0] := A[0] - X;
    A[2] := A[2] - Y;
    B[0] := B[0] - X;
    B[2] := B[2] - Y;
    C[0] := C[0] - X;
    C[2] := C[2] - Y;
    D[0] := D[0] - X;
    D[2] := D[2] - Y;
    Signs[0] := OSWGeometry.Sign(Det(A[0], B[0], A[2], B[2]));
    Signs[1] := OSWGeometry.Sign(Det(B[0], C[0], B[2], C[2]));
    Signs[2] := OSWGeometry.Sign(Det(C[0], D[0], C[2], D[2]));
    Signs[3] := OSWGeometry.Sign(Det(D[0], A[0], D[2], A[2]));
    Side := 0;
    for I := 0 to 3 do
      if Signs[I] <> 0 then
      begin
        Side := Signs[I];
        Break;
      end;
    Result := True;
    for I := 0 to 3 do
      if Signs[I] <> 0 then Result := Result and (Signs[I] = Side);
  end;

begin
  Result := True;
  for I := 0 to 3 do
  begin
    if IsPointInQuadrangle(Container[0], Container[1], Container[2], Container[3], A[I][0], A[I][2]) = 0 then
    begin
      Coincident := False;
      for J := 0 to 3 do
        if (Abs(Container[J][0] - A[I][0]) < 0.00001) and
           (Abs(Container[J][2] - A[I][2]) < 0.00001) then Coincident := True;
      if not Coincident then Result := False;
    end;
    if IsPointInQuadrangle(Container[0], Container[1], Container[2], Container[3], B[I][0], B[I][2]) = 0 then
    begin
      Coincident := False;
      for J := 0 to 3 do
        if (Abs(Container[J][0] - B[I][0]) < 0.00001) and
           (Abs(Container[J][2] - B[I][2]) < 0.00001) then Coincident := True;
      if not Coincident then Result := False;
    end;
  end;
end;
{ @end $50E8C8 }

{ @routine $50EA00 ChangeTrapeziumBases }
procedure ChangeTrapeziumBases(var A, B, C, D: TVector3f);
var
  X, Z: Single;
  Intersects: Boolean;
  A1, B1, C1, D1: TVector3f;
begin
  SetVector(A1, A);
  SetVector(B1, B);
  SetVector(C1, C);
  SetVector(D1, D);
  Intersects := InfiniteLineIntersection(A[0], A[2], B[0], B[2], C[0], C[2], D[0], D[2], X, Z);
  if (not Intersects) or (Abs(X) > 1000) or (Abs(Z) > 1000) then
  begin
    if VectorLength(VectorSubtract(A, B)) < VectorLength(VectorSubtract(C, D)) then
    begin
      SetVector(A1, D);
      SetVector(B1, C);
      SetVector(C1, B);
      SetVector(D1, A);
    end;
  end
  else if (Abs(X) < 1000) and (Abs(Z) < 1000) then
  begin
    if VectorLength(VectorSubtract(A, D)) < VectorLength(VectorSubtract(B, C)) then
    begin
      SetVector(A1, B);
      SetVector(B1, C);
      SetVector(C1, D);
      SetVector(D1, A);
    end
    else
    begin
      SetVector(A1, A);
      SetVector(B1, D);
      SetVector(C1, C);
      SetVector(D1, B);
    end;
  end
  else
  begin
    if VectorLength(VectorSubtract(A, B)) < VectorLength(VectorSubtract(C, D)) then
    begin
      SetVector(A1, D);
      SetVector(B1, C);
      SetVector(C1, B);
      SetVector(D1, A);
    end;
  end;
  SetVector(A, A1);
  SetVector(B, B1);
  SetVector(C, C1);
  SetVector(D, D1);
end;
{ @end $50EA00 }

{ @routine $50EC38 OrderingQuadrangle }
procedure OrderingQuadrangle(var A, B, C, D: TVector3f);
var
  A1, B1, C1, D1, ScaledA, ScaledB, ScaledC, ScaledD, OriginalD, OriginalC, OriginalB, OriginalA: TVector3f;
  X, Z: Single;
begin
  SetVector(OriginalA, A);
  SetVector(OriginalB, B);
  SetVector(OriginalC, C);
  SetVector(OriginalD, D);
  SetVector(A1, A);
  SetVector(B1, B);
  SetVector(C1, C);
  SetVector(D1, D);
  SetVector(ScaledA, VectorScale(OriginalA, 10000));
  SetVector(ScaledB, VectorScale(OriginalB, 10000));
  SetVector(ScaledC, VectorScale(OriginalC, 10000));
  SetVector(ScaledD, VectorScale(OriginalD, 10000));
  if LineIntersection(ScaledA[0], ScaledA[2], ScaledC[0], ScaledC[2],
     ScaledB[0], ScaledB[2], ScaledD[0], ScaledD[2], X, Z) then
  begin
    SetVector(A1, A);
    SetVector(B1, B);
    SetVector(C1, C);
    SetVector(D1, D);
  end
  else if LineIntersection(ScaledA[0], ScaledA[2], ScaledB[0], ScaledB[2],
     ScaledC[0], ScaledC[2], ScaledD[0], ScaledD[2], X, Z) then
  begin
    SetVector(A1, A);
    SetVector(B1, C);
    SetVector(C1, B);
    SetVector(D1, D);
  end
  else if LineIntersection(ScaledA[0], ScaledA[2], ScaledD[0], ScaledD[2],
     ScaledB[0], ScaledB[2], ScaledC[0], ScaledC[2], X, Z) then
  begin
    SetVector(A1, A);
    SetVector(B1, B);
    SetVector(C1, D);
    SetVector(D1, C);
  end;
  SetVector(A, A1);
  SetVector(B, B1);
  SetVector(C, C1);
  SetVector(D, D1);
  A[1] := 0;
  B[1] := 0;
  C[1] := 0;
  D[1] := 0;
end;
{ @end $50EC38 }

{ @routine $50EE6C QuadrangleArea }
function QuadrangleArea(A, B, C, D: TVector3f): Single;
begin
  OrderingQuadrangle(A, B, C, D);
  Result := TriangleArea(A, B, C) + TriangleArea(A, C, D);
end;
{ @end $50EE6C }

{ @routine $50EF78 IsPointInQuadrangle }
function IsPointInQuadrangle(A, B, C, D: TVector3f; X, Z: Single): Integer;
var
  Area, AreaAtPoint, Difference: Single;
  Inside: Boolean;
  A1, B1, C1, D1, Point: TVector3f;

  // @nested $50EEDC QuadrangleAreaFromPoint
  function QuadrangleAreaFromPoint(A, B, C, D: TVector3f; X, Z: Single): Single; // @addr $50EEDC @ida "double __userpurge $name@<st0>(float *A@<eax>, float *B@<edx>, float *C@<ecx>, float *D@<^8>, float X@<^4>, float Z@<^0>);"
  var Point: TVector3f;
  begin
    SetVector(Point, X, 0, Z);
    Result := TriangleArea(Point, A, B) + TriangleArea(Point, B, C) +
      TriangleArea(Point, C, D) + TriangleArea(Point, D, A);
  end;

begin
  SetVector(A1, A[0], 0, A[2]);
  SetVector(B1, B[0], 0, B[2]);
  SetVector(C1, C[0], 0, C[2]);
  SetVector(D1, D[0], 0, D[2]);
  SetVector(Point, X, 0, Z);
  if VectorEquals(Point, A1) or VectorEquals(Point, B1) or
     VectorEquals(Point, C1) or VectorEquals(Point, D1) then Result := 2
  else
  begin
    OrderingQuadrangle(A1, B1, C1, D1);
    Area := QuadrangleArea(A1, B1, C1, D1);
    AreaAtPoint := QuadrangleAreaFromPoint(A1, B1, C1, D1, X, Z);
    Difference := Abs(Area - AreaAtPoint);
    Inside := Difference / Area < 0.0001;
    if Inside then Result := 1 else Result := 0;
  end;
end;
{ @end $50EF78 }

function IsPointInNonConvexQuad(AX, AZ, BX, BZ, CX, CZ, DX, DZ, X, Z: Single): Boolean;
var
  XCoords, ZCoords: array of Single;
  A, B, C, D, Point: TVector3f;
begin
  SetVector(A, AX, 0, AZ);
  SetVector(B, BX, 0, BZ);
  SetVector(C, CX, 0, CZ);
  SetVector(D, DX, 0, DZ);
  SetVector(Point, X, 0, Z);
  Result := False;
  SetLength(XCoords, 5);
  SetLength(ZCoords, 5);
  OrderingQuadrangle(A, B, C, D);
  if TriangleArea(A, B, C) + TriangleArea(A, C, D) <
     TriangleArea(A, B, D) + TriangleArea(B, C, D) then
  begin
    XCoords[0] := A[0]; XCoords[1] := B[0]; XCoords[2] := C[0];
    ZCoords[0] := A[2]; ZCoords[1] := B[2]; ZCoords[2] := C[2];
    if Abs(TriangleArea(A, B, Point) + TriangleArea(A, C, Point) +
      TriangleArea(B, C, Point) - TriangleArea(A, B, C)) < Epsilon then Result := True;
    XCoords[0] := D[0]; XCoords[1] := B[0]; XCoords[2] := C[0];
    ZCoords[0] := D[2]; ZCoords[1] := B[2]; ZCoords[2] := C[2];
    if Abs(TriangleArea(C, B, Point) + TriangleArea(C, D, Point) +
      TriangleArea(B, D, Point) - TriangleArea(C, B, D)) < Epsilon then Result := True;
  end
  else
  begin
    XCoords[0] := A[0]; XCoords[1] := B[0]; XCoords[2] := D[0];
    ZCoords[0] := A[2]; ZCoords[1] := B[2]; ZCoords[2] := D[2];
    if Abs(TriangleArea(A, B, Point) + TriangleArea(A, D, Point) +
      TriangleArea(B, D, Point) - TriangleArea(A, B, D)) < Epsilon then Result := True;
    XCoords[0] := C[0]; XCoords[1] := B[0]; XCoords[2] := D[0];
    ZCoords[0] := C[2]; ZCoords[1] := B[2]; ZCoords[2] := D[2];
    if Abs(TriangleArea(C, B, Point) + TriangleArea(C, D, Point) +
      TriangleArea(B, D, Point) - TriangleArea(C, B, D)) < Epsilon then Result := True;
  end;
  SetLength(XCoords, 0);
  SetLength(ZCoords, 0);
end;

function IsPointInNonConvexQuadMy(AX, AZ, BX, BZ, CX, CZ, DX, DZ, X, Z: Single): Boolean;
var
  A, B, C, D, Point, RayEnd: TVector3f;
  Crossings: Integer;
begin
  SetVector(A, AX, 0, AZ);
  SetVector(B, BX, 0, BZ);
  SetVector(C, CX, 0, CZ);
  SetVector(D, DX, 0, DZ);
  SetVector(Point, X, 0, Z);
  RayEnd := Point;
  RayEnd[0] := RayEnd[0] + 10000;
  Crossings := 0;
  if SegmentSegmentDistance(A, B, Point, RayEnd) < Epsilon then Inc(Crossings);
  if SegmentSegmentDistance(B, C, Point, RayEnd) < Epsilon then Inc(Crossings);
  if SegmentSegmentDistance(C, D, Point, RayEnd) < Epsilon then Inc(Crossings);
  if SegmentSegmentDistance(D, A, Point, RayEnd) < Epsilon then Inc(Crossings);
  Result := Crossings mod 2 = 1;
end;

{ @routine $50F0BC ShakeTrapezium }
procedure ShakeTrapezium(var Quad: TQuad; const Reference: TQuad);
var Temp, Scaled: TQuad; I: Integer;
begin
  for I := 0 to 3 do SetVector(Scaled[I], VectorScale(Quad[I], 10000));
  if VectorAngleCosine(
    VectorCrossProduct(VectorSubtract(Reference[0], Reference[1]), VectorSubtract(Reference[0], Reference[2])),
    VectorCrossProduct(VectorSubtract(Scaled[0], Scaled[1]), VectorSubtract(Scaled[0], Scaled[2]))) < 0 then
  begin
    Temp := Quad;
    Quad[0] := Temp[0];
    Quad[1] := Temp[3];
    Quad[2] := Temp[2];
    Quad[3] := Temp[1];
    Temp := Scaled;
    Scaled[0] := Temp[0];
    Scaled[1] := Temp[3];
    Scaled[2] := Temp[2];
    Scaled[3] := Temp[1];
  end;
  if Abs(VectorAngleCosine(VectorSubtract(Reference[0], Reference[1]), VectorSubtract(Scaled[0], Scaled[1])) - 1) > 0.01 then
  begin
    Temp := Quad;
    Quad[0] := Temp[1];
    Quad[1] := Temp[2];
    Quad[2] := Temp[3];
    Quad[3] := Temp[0];
    Temp := Scaled;
    Scaled[0] := Temp[1];
    Scaled[1] := Temp[2];
    Scaled[2] := Temp[3];
    Scaled[3] := Temp[0];
  end;
  if VectorAngleCosine(
    VectorSubtract(Reference[2], PointLineClosestPoint(Reference[2], Reference[0], VectorSubtract(Reference[0], Reference[1]))),
    VectorSubtract(Scaled[2], PointLineClosestPoint(Scaled[2], Scaled[0], VectorSubtract(Scaled[0], Scaled[1])))) < 0 then
  begin
    Temp := Quad;
    Quad[0] := Temp[2];
    Quad[1] := Temp[3];
    Quad[2] := Temp[0];
    Quad[3] := Temp[1];
    Temp := Scaled;
    Scaled[0] := Temp[2];
    Scaled[1] := Temp[3];
    Scaled[2] := Temp[0];
    Scaled[3] := Temp[1];
  end;
end;
{ @end $50F0BC }

{ @routine $50F524 ReshakeTrapezium }
procedure ReshakeTrapezium(var Quad: TQuad; const Reference: TQuad);
var
  Angle, Distance1, Distance2, Distance3, Distance4, Angle2, Angle3: Single;
  Temp, Cross1, Cross2, Cross3, Cross4: TVector3f;
  A, B: TQuad;
  I, J: Integer;
begin
  A := NullingQuadrangleY(Quad);
  B := NullingQuadrangleY(Reference);
  for I := 0 to 3 do
  begin
    Angle := VectorAngleCosine(VectorSubtract(B[0], B[1]), VectorSubtract(B[2], B[3]));
    if Abs(Angle) > 0.9999999999 then
    begin
      Angle := VectorAngleCosine(VectorSubtract(A[0], A[1]), VectorSubtract(A[2], A[3]));
      if Angle < -0.9999999999 then
      begin
        Cross1 := VectorSubtract(B[0], B[1]);
        SetVector(Temp, Cross1[2], Cross1[1], Cross1[0]);
        Cross1 := VectorAdd(Cross1, Temp);
        Cross2 := VectorSubtract(B[0], B[1]);
        SetVector(Temp, Cross2[2], Cross2[1], Cross2[0]);
        Cross2 := VectorAdd(Cross2, Temp);
        Angle := VectorAngleCosine(VectorSubtract(A[0], A[1]), VectorSubtract(B[0], B[1]));
        if Abs(Angle) > 0.99 then
        begin
          Cross1 := VectorCrossProduct(VectorSubtract(A[0], B[0]), VectorSubtract(B[1], B[0]));
          Cross2 := VectorCrossProduct(VectorSubtract(A[2], B[0]), VectorSubtract(B[1], B[0]));
          Cross3 := VectorCrossProduct(VectorSubtract(A[0], B[2]), VectorSubtract(B[3], B[2]));
          Cross4 := VectorCrossProduct(VectorSubtract(A[2], B[2]), VectorSubtract(B[3], B[2]));
          ScaleVector(Cross1, 1000);
          ScaleVector(Cross2, 1000);
          ScaleVector(Cross3, 1000);
          ScaleVector(Cross4, 1000);
          Distance1 := PointLineDistance(A[0], B[0], VectorSubtract(B[0], B[1]));
          Distance2 := PointLineDistance(A[2], B[0], VectorSubtract(B[0], B[1]));
          Distance3 := PointLineDistance(A[0], B[2], VectorSubtract(B[2], B[3]));
          Distance4 := PointLineDistance(A[2], B[2], VectorSubtract(B[2], B[3]));
          Angle := VectorAngleCosine(Cross1, Cross2);
          Angle2 := VectorAngleCosine(Cross3, Cross4);
          if (Angle > 0) and (Angle2 > 0) then
          begin
            Angle3 := VectorAngleCosine(Cross1, Cross3);
            if Angle3 < 0 then
            begin
              if (Distance3 < Distance1) and (Distance3 < Distance4) then Exit;
              if (Distance1 < Distance3) and (Distance1 > Distance2) then Exit;
            end
            else if (Distance1 < Distance2) and (Distance4 < Distance3) then Exit;
          end
          else if (Angle < 0) and (Angle2 > 0) then
          begin
            if Distance4 < Distance3 then Exit;
          end
          else if (Angle > 0) and (Angle2 < 0) then
          begin
            if Distance1 < Distance2 then Exit;
          end
          else if Distance1 < Distance3 then Exit;
        end;
      end;
    end;
    Temp := A[0];
    for J := 0 to 3 do A[J] := A[(J + 1) mod 4];
    A[3] := Temp;
    Temp := Quad[0];
    for J := 0 to 3 do Quad[J] := Quad[(J + 1) mod 4];
    Quad[3] := Temp;
  end;
end;
{ @end $50F524 }

{ @routine $50FBA0 IsInRangeI }
function IsInRangeI(Value, Minimum, Maximum: Integer): Boolean;
begin
  Result := (Minimum <= Maximum) and (Minimum <= Value) and (Value <= Maximum);
end;
{ @end $50FBA0 }

{ @routine $50FBB4 IsInRangeF }
function IsInRangeF(Value, Minimum, Maximum: Single): Boolean;
begin
  Result := (Minimum <= Maximum) and (Minimum <= Value) and (Value <= Maximum);
end;
{ @end $50FBB4 }

function BinaryCompound(var Value: Integer): Byte;
begin
  Value := Abs(Value);
  if Odd(Value) then
  begin
    Result := 1;
    Dec(Value);
  end
  else if Value > 0 then
  begin
    Result := 2;
    Dec(Value, 2);
  end
  else Result := 0;
end;

procedure Swap(var A, B: Byte);
var
  Value: Byte;
begin
  Value := A;
  A := B;
  B := Value;
end;

function PointerToInteger(Value: Pointer): Integer;
begin
{$IFDEF CPUX86_64}
  Result := Integer(PtrUInt(Value));
{$ELSE}
  Result := Integer(Value);
{$ENDIF}
end;

{ @routine $50FBE4 Quadratic }
function Quadratic(X, Y: Integer; WeightX, WeightY: Single): Single;
begin
  Result := Sqr(X) * WeightX + Sqr(Y) * WeightY;
end;
{ @end $50FBE4 }

function Elliptic(X, Y: Integer; WeightX, WeightY, PowerX, PowerY: Single): Single;
begin
  Result := WeightX * OSWGeometry.Power(Abs(X), PowerX) + WeightY * OSWGeometry.Power(Abs(Y), PowerY);
end;

procedure SubtractAffineComponent(var V: TVector4f);
var
  Minimum: Single;
  I: Byte;
begin
  Minimum := V[0];
  for I := 1 to 3 do
    if V[I] < Minimum then Minimum := V[I];
  for I := 0 to 3 do
    V[I] := V[I] - Minimum;
end;

function BinToSign(Value: Byte): ShortInt;
begin
  if Value = 1 then Result := 1 else Result := -1;
end;

function BinToBool(Value: Byte): Boolean;
begin
  if Value = 1 then Result := True else Result := False;
end;

function Matrix2bEquals(A, B: TMatrix2b): Boolean;
begin
  Result := (A[0, 0] = B[0, 0]) and (A[1, 0] = B[1, 0]) and
            (A[0, 1] = B[0, 1]) and (A[1, 1] = B[1, 1]);
end;

procedure BoolSetVector(var Dest: TVector4b; X, Y, Z, W: Boolean);
begin
  Dest[0] := X;
  Dest[1] := Y;
  Dest[2] := Z;
  Dest[3] := W;
end;

procedure BoolVectorAnd(var Dest: TVector4b; A, B: TVector4b);
begin
  Dest[0] := A[0] and B[0];
  Dest[1] := A[1] and B[1];
  Dest[2] := A[2] and B[2];
  Dest[3] := A[3] and B[3];
end;

function BoolVectorAnd(A, B: TVector4b): TVector4b;
begin
  BoolVectorAnd(Result, A, B);
end;

procedure BoolVectorOr(var Dest: TVector4b; A, B: TVector4b);
begin
  Dest[0] := A[0] or B[0];
  Dest[1] := A[1] or B[1];
  Dest[2] := A[2] or B[2];
  Dest[3] := A[3] or B[3];
end;

function BoolVectorOr(A, B: TVector4b): TVector4b;
begin
  BoolVectorOr(Result, A, B);
end;

procedure BoolVectorXor(var Dest: TVector4b; A, B: TVector4b);
begin
  Dest[0] := A[0] xor B[0];
  Dest[1] := A[1] xor B[1];
  Dest[2] := A[2] xor B[2];
  Dest[3] := A[3] xor B[3];
end;

function BoolVectorXor(A, B: TVector4b): TVector4b;
begin
  BoolVectorXor(Result, A, B);
end;

procedure BoolVectorNot(var V: TVector4b);
begin
  V[0] := not V[0];
  V[1] := not V[1];
  V[2] := not V[2];
  V[3] := not V[3];
end;

function NotBoolVector(V: TVector4b): TVector4b;
begin
  Result := V;
  BoolVectorNot(Result);
end;

procedure BoolVectorAdd(var Dest: TVector4b; A, B: TVector4b);
begin
  Dest[0] := A[0] <> B[0];
  Dest[1] := A[1] <> B[1];
  Dest[2] := A[2] <> B[2];
  Dest[3] := A[3] <> B[3];
end;

function BoolVectorAdd(A, B: TVector4b): TVector4b;
begin
  BoolVectorAdd(Result, A, B);
end;

function BoolVectorAsMatrix(V: TVector4b): TMatrix2b;
begin
  Result[0, 0] := V[0];
  Result[0, 1] := V[1];
  Result[1, 0] := V[2];
  Result[1, 1] := V[3];
end;

function BoolMatrixAsVector(M: TMatrix2b): TVector4b;
begin
  Result[0] := M[0, 0];
  Result[1] := M[0, 1];
  Result[2] := M[1, 0];
  Result[3] := M[1, 1];
end;

function BoolVectorDotProduct(A, B: TVector4b): Boolean;
begin
  Result := (A[0] and B[0]) or (A[1] and B[1]) or
            (A[2] and B[2]) or (A[3] and B[3]);
end;

procedure BoolMatrixMultiply(var Dest: TMatrix2b; A, B: TMatrix2b);
begin
  Dest[0, 0] := (A[0, 0] and B[0, 0]) or (A[0, 1] and B[1, 0]);
  Dest[1, 0] := (A[0, 0] and B[0, 1]) or (A[0, 1] and B[1, 1]);
  Dest[0, 1] := (A[1, 0] and B[0, 0]) or (A[1, 1] and B[1, 0]);
  Dest[1, 1] := (A[1, 0] and B[0, 1]) or (A[1, 1] and B[1, 1]);
end;

function BoolMatrixMultiply(A, B: TMatrix2b): TMatrix2b;
begin
  BoolMatrixMultiply(Result, A, B);
end;

{ @routine $50FC1C BoolToByte }
function BoolToByte(Value: Boolean): Byte;
begin
  if Value then Result := 1 else Result := 0;
end;
{ @end $50FC1C }

function ByteToBool(Value: Byte): Boolean;
begin
  if Value = 0 then Result := False else Result := True;
end;

{ @routine $50FC28 ByteNot }
function ByteNot(Index: Byte): Byte;
begin
  if Index = 0 then Result := 1 else Result := 0;
end;
{ @end $50FC28 }

function ByteOr(A, B: Byte): Byte;
begin
  Result := BoolToByte(ByteToBool(A) or ByteToBool(B));
end;

function ByteAnd(A, B: Byte): Byte;
begin
  Result := BoolToByte(ByteToBool(A) and ByteToBool(B));
end;

function ByteXor(A, B: Byte): Byte;
begin
  Result := BoolToByte(ByteToBool(A) xor ByteToBool(B));
end;

procedure SetVector2i(var Dest: TVector2i; X, Y: Integer);
begin
  Dest[0] := X;
  Dest[1] := Y;
end;

procedure SetVector2i(var Dest: TVector2i; V: TVector2i);
begin
  Dest := V;
end;

function Vector2iMake(X, Y: Integer): TVector2i;
begin
  SetVector2i(Result, X, Y);
end;

procedure SetVector2f(var Dest: TVector2f; X, Y: Single);
begin
  Dest[0] := X;
  Dest[1] := Y;
end;

{ @routine $50FC34 SetVector2f }
procedure SetVector2f(var Dest: TVector2f; const Source: TVector2f);
begin
  Dest := Source;
end;
{ @end $50FC34 }

function Vector2fMake(X, Y: Single): TVector2f;
begin
  SetVector2f(Result, X, Y);
end;

{ @routine $50FC40 AddVector2f }
procedure AddVector2f(var V: TVector2f; const Other: TVector2f);
begin
  V[0] := V[0] + Other[0];
  V[1] := V[1] + Other[1];
end;
{ @end $50FC40 }

{ @routine $50FC54 Vector2fAdd }
function Vector2fAdd(const A, B: TVector2f): TVector2f;
begin
  SetVector2f(Result, A);
  AddVector2f(Result, B);
end;
{ @end $50FC54 }

{ @routine $50FC70 SubtractVector2f }
procedure SubtractVector2f(var V: TVector2f; const Other: TVector2f);
begin
  V[0] := V[0] - Other[0];
  V[1] := V[1] - Other[1];
end;
{ @end $50FC70 }

{ @routine $50FC84 Vector2fSubtract }
function Vector2fSubtract(const A, B: TVector2f): TVector2f;
begin
  SetVector2f(Result, A);
  SubtractVector2f(Result, B);
end;
{ @end $50FC84 }

{ @routine $50FCA0 ScaleVector2f }
procedure ScaleVector2f(var V: TVector2f; Factor: Single);
begin
  V[0] := V[0] * Factor;
  V[1] := V[1] * Factor;
end;
{ @end $50FCA0 }

{ @routine $50FCBC Vector2fScale }
function Vector2fScale(const V: TVector2f; Factor: Single): TVector2f;
begin
  SetVector2f(Result, V);
  ScaleVector2f(Result, Factor);
end;
{ @end $50FCBC }

procedure AddScaledVector2f(var A: TVector2f; const B: TVector2f; ScaleA, ScaleB: Single);
begin
  ScaleVector2f(A, ScaleA);
  AddVector2f(A, Vector2fScale(B, ScaleB));
end;

function Vector2fAddScaled(const A, B: TVector2f; ScaleA, ScaleB: Single): TVector2f;
begin
  SetVector2f(Result, A);
  AddScaledVector2f(Result, B, ScaleA, ScaleB);
end;

procedure NegateVector2f(var V: TVector2f);
begin
  V[0] := -V[0];
  V[1] := -V[1];
end;

function Vector2fNegate(const V: TVector2f): TVector2f;
begin
  SetVector2f(Result, V);
  NegateVector2f(Result);
end;

{ @routine $50FCDC Vector2fDotProduct }
function Vector2fDotProduct(const A, B: TVector2f): Single;
begin
  Result := A[0] * B[0] + A[1] * B[1];
end;
{ @end $50FCDC }

{ @routine $50FCF4 Vector2fNorm }
function Vector2fNorm(const V: TVector2f): Single;
begin
  Result := Vector2fDotProduct(V, V);
end;
{ @end $50FCF4 }

function Vector2fLength(const V: TVector2f): Single;
begin
  Result := Sqrt(Vector2fNorm(V));
end;

procedure NormalizeVector2f(var V: TVector2f);
begin
  ScaleVector2f(V, 1 / Vector2fLength(V));
end;

function Vector2fNormalize(const V: TVector2f): TVector2f;
begin
  SetVector2f(Result, V);
  NormalizeVector2f(Result);
end;

{ @routine $50FD08 VectorsEqualWithin }
function VectorEqualsEpsilon(const A, B: TVector3f; Epsilon: Single): Boolean; // @identity VectorsEqualWithin
begin
  Result := (Abs(A[0] - B[0]) < Epsilon) and
            (Abs(A[1] - B[1]) < Epsilon) and
            (Abs(A[2] - B[2]) < Epsilon);
end;
{ @end $50FD08 }

{ @routine $50FD4C VectorEqualsEpsilon }
function VectorEqualsEpsilon(const A, B: TVector3f): Boolean;
begin
  Result := (Abs(A[0] - B[0]) < 0.00001) and
            (Abs(A[1] - B[1]) < 0.00001) and
            (Abs(A[2] - B[2]) < 0.00001);
end;
{ @end $50FD4C }

function VectorEqualsEpsilon(const A, B: TVector4f): Boolean;
begin
  Result := (Abs(A[0] - B[0]) < 0.00001) and
            (Abs(A[1] - B[1]) < 0.00001) and
            (Abs(A[2] - B[2]) < 0.00001) and
            (Abs(A[3] - B[3]) < 0.00001);
end;

function XYEqualsEpsilon(const A, B: TVector3f): Boolean;
begin
  Result := (Abs(A[0] - B[0]) < 0.00001) and
            (Abs(A[1] - B[1]) < 0.00001);
end;

function XYEqualsEpsilon(const A, B: TVector4f): Boolean;
begin
  Result := (Abs(A[0] - B[0]) < 0.00001) and
            (Abs(A[1] - B[1]) < 0.00001);
end;

function XZEqualsEpsilon(const A, B: TVector3f): Boolean;
begin
  Result := (Abs(A[0] - B[0]) < 0.00001) and
            (Abs(A[2] - B[2]) < 0.00001);
end;

function XZEqualsEpsilon(const A, B: TVector4f): Boolean;
begin
  Result := (Abs(A[0] - B[0]) < 0.00001) and
            (Abs(A[2] - B[2]) < 0.00001);
end;

procedure SetMatrix2f(var Dest: TMatrix2f; const A, B: TVector2f);
begin
  TVector2f(Dest[0]) := A;
  TVector2f(Dest[1]) := B;
end;

procedure SetMatrix2f(var Dest: TMatrix2f; const M: TMatrix2f);
begin
  Dest := M;
end;

{ @routine $50FDA8 Matrix2lMake }
function Matrix2lMake(A, B, C, D: ShortInt): TMatrix2l;
var
  Value: TMatrix2l;
begin
  Value[0, 0] := A;
  Value[0, 1] := B;
  Value[1, 0] := C;
  Value[1, 1] := D;
  Result := Value;
end;
{ @end $50FDA8 }

function Matrix2fMake(const A, B: TVector2f): TMatrix2f;
begin
  SetMatrix2f(Result, A, B);
end;

procedure AddMatrix2f(var A: TMatrix2f; const B: TMatrix2f);
begin
  AddVector2f(TVector2f(A[0]), TVector2f(B[0]));
  AddVector2f(TVector2f(A[1]), TVector2f(B[1]));
end;

function Matrix2fAdd(const A, B: TMatrix2f): TMatrix2f;
begin
  SetMatrix2f(Result, A);
  AddMatrix2f(Result, B);
end;

procedure MultiplyMatrix2f(var Dest: TMatrix2f; const A, B: TMatrix2f);
begin
  Dest[0, 0] := A[0, 0] * B[0, 0] + A[0, 1] * B[1, 0];
  Dest[0, 1] := A[0, 0] * B[0, 1] + A[0, 1] * B[1, 1];
  Dest[1, 0] := A[1, 0] * B[0, 0] + A[1, 1] * B[1, 1];
  Dest[1, 1] := A[1, 0] * B[0, 1] + A[1, 1] * B[1, 1];
end;

function Matrix2fMultiply(const A, B: TMatrix2f): TMatrix2f;
begin
  MultiplyMatrix2f(Result, A, B);
end;

procedure TransposeMatrix2f(var M: TMatrix2f);
var
  Value: Single;
begin
  Value := M[0, 0];
  M[0, 0] := M[1, 1];
  M[1, 1] := Value;
end;

procedure ScaleMatrix2f(var M: TMatrix2f; Factor: Single);
begin
  ScaleVector2f(TVector2f(M[0]), Factor);
  ScaleVector2f(TVector2f(M[1]), Factor);
end;

function Matrix2fScale(const M: TMatrix2f; Factor: Single): TMatrix2f;
begin
  SetMatrix2f(Result, M);
  ScaleMatrix2f(Result, Factor);
end;

function Matrix2fTranspose(const M: TMatrix2f): TMatrix2f;
begin
  SetMatrix2f(Result, M);
end;

function Matrix2fDeterminant(const M: TMatrix2f): Single;
begin
  Result := M[0, 0] * M[1, 1] - M[0, 1] * M[1, 0];
end;

procedure InvertMatrix2f(var M: TMatrix2f);
begin
  SetMatrix2f(M, Matrix2fInvert(M));
end;

function Matrix2fInvert(const M: TMatrix2f): TMatrix2f;
var
  Factor: Single;
begin
  Factor := 1 / Matrix2fDeterminant(M);
  if Abs(Factor) > 0 then
  begin
    Result[0, 0] := M[1, 1];
    Result[1, 0] := -M[0, 1];
    Result[0, 1] := -M[1, 0];
    Result[1, 1] := M[0, 0];
    ScaleMatrix2f(Result, Factor);
  end
  else Result := IdentityMatrix2f;
end;

function Matrix2iEquals(const A, B: TMatrix2f): Boolean;
begin
  Result := (A[0, 0] = B[0, 0]) and (A[0, 1] = B[0, 1]) and
            (A[1, 0] = B[1, 0]) and (A[1, 1] = B[1, 1]);
end;

{ @routine $50FDE0 IsMatrix2bSubMatrix }
function IsMatrix2bSubMatrix(Pattern, Value: TMatrix2b): Boolean;
begin
  Result := ((Pattern[0, 0] = Value[0, 0]) or not Pattern[0, 0]) and
            ((Pattern[0, 1] = Value[0, 1]) or not Pattern[0, 1]) and
            ((Pattern[1, 0] = Value[1, 0]) or not Pattern[1, 0]) and
            ((Pattern[1, 1] = Value[1, 1]) or not Pattern[1, 1]);
end;
{ @end $50FDE0 }

{ @routine $50FE30 Matrix2bMetrix }
function Matrix2bMetrix(Value: TMatrix2b): Byte;
begin
  Result := 0;
  if Value[0, 0] then Inc(Result);
  if Value[0, 1] then Inc(Result);
  if Value[1, 0] then Inc(Result);
  if Value[1, 1] then Inc(Result);
end;
{ @end $50FE30 }

{ @routine $50FE58 MaxMatrix2b }
function MaxMatrix2b(A, B: TMatrix2b): TMatrix2b;
begin
  if Matrix2bMetrix(A) > Matrix2bMetrix(B) then Result := A
  else Result := B;
end;
{ @end $50FE58 }

{ @routine $50FE94 MinMatrix2b }
function MinMatrix2b(A, B: TMatrix2b): TMatrix2b;
begin
  if Matrix2bMetrix(A) < Matrix2bMetrix(B) then Result := A
  else Result := B;
end;
{ @end $50FE94 }

{ @routine $50FED0 ChangeQuadrangleYZ }
procedure ChangeQuadrangleYZ(var Quad: TQuad);
var
  I: Integer;
  Value: Single;
begin
  for I := 0 to 3 do
  begin
    Value := Quad[I][1];
    Quad[I][1] := Quad[I][2];
    Quad[I][2] := Value;
  end;
end;
{ @end $50FED0 }

{ @routine $50FEF4 PointInRect }
function PointInRect(X, Y: Single; const Rect: TXFloatRect): Boolean;
begin
  Result := (X <= Rect.Right) and (X >= Rect.Left) and
            (Y <= Rect.Bottom) and (Y >= Rect.Top);
end;
{ @end $50FEF4 }

{ @routine $50FF30 IntersectRects }
function IntersectRects(const A, B: TXFloatRect): Boolean;
begin
  Result := not ((A.Left > B.Right) or (A.Top > B.Bottom) or
                 (B.Left > A.Right) or (B.Top > A.Bottom));
end;
{ @end $50FF30 }

{ @routine $50FF64 CircleIntersectRect }
function CircleIntersectRect(X, Y, Radius: Single; const Rect: TXFloatRect): Boolean;
var
  Point: TVector3f;
  Quad: TQuad;
  I, Next: Integer;
  Distance: Single;
begin
  Result := False;
  SetVector(Point, NullVector);
  Point[0] := X;
  Point[2] := Y;
  for I := 0 to 3 do SetVector(Quad[I], NullVector);
  Quad[0][0] := Rect.Left;
  Quad[0][2] := Rect.Top;
  Quad[1][0] := Rect.Right;
  Quad[1][2] := Rect.Top;
  Quad[2][0] := Rect.Right;
  Quad[2][2] := Rect.Bottom;
  Quad[3][0] := Rect.Left;
  Quad[3][2] := Rect.Bottom;
  if IsPointInQuadrangle(Quad[0], Quad[1], Quad[2], Quad[3], X, Y) = 1 then Result := True;
  if not Result then
    for I := 0 to 3 do
    begin
      Next := (I + 1) mod 4;
      Distance := PointSegmentDistance(Point, Quad[I], Quad[Next]);
      if Distance < Radius then
      begin
        Result := True;
        Break;
      end;
    end;
end;
{ @end $50FF64 }

function EqualQuadrangles(const A, B: TQuad): Boolean;
var
  I: Integer;
begin
  Result := True;
  for I := 0 to 3 do
    if not VectorEqualsEpsilon(A[I], B[I]) then Result := False;
end;

function SubtractQuadrangles(const A, B: TQuad): Single;
var
  I: Integer;
begin
  Result := 0;
  for I := 0 to 3 do
    Result := Result + VectorLength(VectorSubtract(A[I], B[I]));
end;

function NullQuadrangle(const Quad: TQuad): Boolean;
var
  I: Integer;
begin
  Result := True;
  for I := 0 to 3 do
    if (VectorLength(Quad[I]) > 0.000001) and not Math.IsNan(VectorLength(Quad[I])) then
      Result := False;
end;

{ @routine $51004C CircleIntersectCircle }
function CircleIntersectCircle(X1, Y1, Radius1, X2, Y2, Radius2: Single): Boolean;
begin
  Result := Sqr(X2 - X1) + Sqr(Y2 - Y1) <= Sqr(Radius2 + Radius1);
end;
{ @end $51004C }

{ @routine $510088 QuadranglesDistance }
function QuadranglesDistance(const A, B: TQuad): Single;
var
  I, J: Integer;
  Distance: Single;
begin
  Result := 3.4e38;
  if IsPointInQuadrangle(A[0], A[1], A[2], A[3], B[0][0], B[0][2]) = 1 then
  begin
    Result := 0;
    Exit;
  end;
  if IsPointInQuadrangle(B[0], B[1], B[2], B[3], A[0][0], A[0][2]) = 1 then
  begin
    Result := 0;
    Exit;
  end;
  for I := 0 to 3 do
    for J := 0 to 3 do
    begin
      Distance := SegmentSegmentDistance(A[I], A[(I + 1) mod 4], B[J], B[(J + 1) mod 4]);
      if Distance < Result then Result := Distance;
    end;
end;
{ @end $510088 }

{ @routine $510190 QuadrangleDistanceToPoint }
function QuadrangleDistanceToPoint(const Quad: TQuad; X, Z: Single): Single;
var
  I: Integer;
  Distance: Single;
  Point: TVector3f;
begin
  if IsPointInQuadrangle(Quad[0], Quad[1], Quad[2], Quad[3], X, Z) = 1 then Result := 0
  else
  begin
    Result := 3.4e38;
    Point := AffineVectorMake(X, 0, Z);
    for I := 0 to 3 do
    begin
      Distance := PointSegmentDistance(Point, Quad[I], Quad[(I + 1) mod 4]);
      if Distance < Result then Result := Distance;
    end;
  end;
end;
{ @end $510190 }

{ @routine $510220 QuadranglesIntersect }
function QuadranglesIntersect(const A, B: TQuad): Boolean;
var
  I, J: Integer;
  Distance: Single;
begin
  Result := False;
  if IsPointInQuadrangle(A[0], A[1], A[2], A[3], B[0][0], B[0][2]) = 1 then
  begin
    Result := True;
    Exit;
  end;
  if IsPointInQuadrangle(B[0], B[1], B[2], B[3], A[0][0], A[0][2]) = 1 then
  begin
    Result := True;
    Exit;
  end;
  for I := 0 to 3 do
    for J := 0 to 3 do
    begin
      Distance := SegmentSegmentDistance(A[I], A[(I + 1) mod 4], B[J], B[(J + 1) mod 4]);
      if Distance < Epsilon then
      begin
        Result := True;
        Exit;
      end;
    end;
end;
{ @end $510220 }

function QuadrangleSegmentIntersect(const Quad: TQuad; A, B: TVector3f): Boolean;
var
  I: Integer;
  X, Z: Single;
begin
  Result := False;
  if IsPointInQuadrangle(Quad[0], Quad[1], Quad[2], Quad[3], A[0], A[2]) = 1 then
  begin
    Result := True;
    Exit;
  end;
  if IsPointInQuadrangle(Quad[0], Quad[1], Quad[2], Quad[3], B[0], B[2]) = 1 then
  begin
    Result := True;
    Exit;
  end;
  for I := 0 to 3 do
    if LineIntersection(Quad[I][0], Quad[I][2], Quad[(I + 1) mod 4][0], Quad[(I + 1) mod 4][2],
      A[0], A[2], B[0], B[2], X, Z) then
    begin
      Result := True;
      Exit;
    end;
end;

{ @routine $510324 QuadrangleSegmentDistance }
function QuadrangleSegmentDistance(const Quad: TQuad; A, B: TVector3f): Single;
var
  I: Integer;
  Distance: Single;
begin
  Result := 3.4e38;
  if IsPointInQuadrangle(Quad[0], Quad[1], Quad[2], Quad[3], A[0], A[2]) = 1 then
  begin
    Result := 0;
    Exit;
  end;
  if IsPointInQuadrangle(Quad[0], Quad[1], Quad[2], Quad[3], B[0], B[2]) = 1 then
  begin
    Result := 0;
    Exit;
  end;
  for I := 0 to 3 do
  begin
    Distance := SegmentSegmentDistance(Quad[I], Quad[(I + 1) mod 4], A, B);
    if Distance < Result then Result := Distance;
  end;
end;
{ @end $510324 }

procedure TurnAngle(Angle: Single; var Up, Direction: TVector4f);
var
  UnreferencedAngle: Single;
  Axis: TVector4f;
begin
  Angle := DegToRad(Angle);
  SetVector(Axis, Up);
  RotateVector(Up, Axis, Angle);
  NormalizeVector(Up);
  RotateVector(Direction, Axis, Angle);
  NormalizeVector(Direction);
end;

procedure RollAngle(Angle: Single; var Up, Direction: TVector4f);
var
  UnreferencedAngle: Single;
  Axis: TVector4f;
begin
  Angle := DegToRad(Angle);
  SetVector(Axis, Direction);
  RotateVector(Up, Axis, Angle);
  NormalizeVector(Up);
  RotateVector(Direction, Axis, Angle);
  NormalizeVector(Direction);
end;

procedure PitchAngle(Angle: Single; var Up, Direction: TVector4f);
var
  UnreferencedAngle: Single;
  Axis: TVector4f;
begin
  Angle := -DegToRad(Angle);
  Axis := VectorCrossProduct(Direction, Up);
  RotateVector(Up, Axis, Angle);
  NormalizeVector(Up);
  RotateVector(Direction, Axis, Angle);
  NormalizeVector(Direction);
end;

{ @routine $5103E0 VectorDistance2D }
function VectorDistance2D(const A, B: TVector3f): Single;
begin
  Result := Sqrt(Sqr(A[0] - B[0]) + Sqr(A[2] - B[2]));
end;
{ @end $5103E0 }

{ @routine $510414 IsPointInFOV }
function IsPointInFOV(const Origin, Direction: TVector3f; Angle: Single; const Point: TVector3f): Boolean;
begin
  if VectorAngleCosine(Direction, VectorSubtract(Point, Origin)) >= Cos(DegToRad(Angle)) then
    Result := True
  else
    Result := False;
end;
{ @end $510414 }

{ @routine $510464 GetDirectionViaAngle }
function GetDirectionViaAngle(Angle: Single): TAffineVector;
begin
  SetVector(Result, Cos(OSWGeometry.DegToRad(Angle + 90)), 0, -Sin(OSWGeometry.DegToRad(Angle + 90)));
end;
{ @end $510464 }

{ @routine $5104C0 VectorDirection4 }
function VectorDirection(const A, B: TVector4f): TVector4f; // @identity VectorDirection4
var
  Scale: Single;
begin
  Result[0] := B[0] - A[0];
  Result[1] := B[1] - A[1];
  Result[2] := B[2] - A[2];
  Scale := RSqrt(Result[0] * Result[0] + Result[1] * Result[1] + Result[2] * Result[2]);
  Result[0] := Result[0] * Scale;
  Result[1] := Result[1] * Scale;
  Result[2] := Result[2] * Scale;
  Result[3] := 0;
end;
{ @end $5104C0 }

{ @routine $510528 VectorDirection }
function VectorDirection(const A, B: TVector3f): TVector3f;
var
  Scale: Single;
begin
  Result[0] := B[0] - A[0];
  Result[1] := B[1] - A[1];
  Result[2] := B[2] - A[2];
  Scale := RSqrt(Result[0] * Result[0] + Result[1] * Result[1] + Result[2] * Result[2]);
  Result[0] := Result[0] * Scale;
  Result[1] := Result[1] * Scale;
  Result[2] := Result[2] * Scale;
end;
{ @end $510528 }

function VectorInvDirection(const A, B: TVector4f): TVector4f;
var
  Scale: Single;
begin
  Result[0] := A[0] - B[0];
  Result[1] := A[1] - B[1];
  Result[2] := A[2] - B[2];
  Scale := RSqrt(Result[0] * Result[0] + Result[1] * Result[1] + Result[2] * Result[2]);
  Result[0] := Result[0] * Scale;
  Result[1] := Result[1] * Scale;
  Result[2] := Result[2] * Scale;
  Result[3] := 0;
end;

{ @routine $51058C VectorInvDirection }
function VectorInvDirection(const A, B: TVector3f): TVector3f;
var
  Scale: Single;
begin
  Result[0] := A[0] - B[0];
  Result[1] := A[1] - B[1];
  Result[2] := A[2] - B[2];
  Scale := RSqrt(Result[0] * Result[0] + Result[1] * Result[1] + Result[2] * Result[2]);
  Result[0] := Result[0] * Scale;
  Result[1] := Result[1] * Scale;
  Result[2] := Result[2] * Scale;
end;
{ @end $51058C }

{ @routine $5105F0 DirectionToAngle }
function DirectionToAngle(const V: TAffineVector): Single;
var
  Axis, Cross: TAffineVector;
begin
  Axis := ZVector;
  Result := RadToDeg(ArcCos(VectorAngleCosine(Axis, V)));
  Cross := VectorCrossProduct(V, Axis);
  if Cross[1] > 0 then Result := 360 - Result;
end;
{ @end $5105F0 }

{ @routine $510674 AngleToDirection }
function AngleToDirection(Angle: Single): TVector3f;
var
  Radians: Single;
begin
  Radians := DegToRad(Angle);
  SetVector(Result, Sin(Radians), 0, Cos(Radians));
end;
{ @end $510674 }

{ @routine $5106B4 GetCirclesCountAroundCircle }
function GetCirclesCountAroundCircle(InsideRadius, OutsideRadius: Single): Integer;
var
  Ratio, Cosine, Angle: Single;
begin
  Ratio := OutsideRadius / (InsideRadius + OutsideRadius);
  Cosine := 1 - Sqr(Ratio) * 2;
  Angle := ArcCos(Cosine);
  Result := Floor((2 * Pi) / Angle);
end;
{ @end $5106B4 }

{ @routine $510718 CirclesIntersection }
function CirclesIntersection(X1, Y1, Radius1, X2, Y2, Radius2: Single;
  var FirstX, FirstY, SecondX, SecondY: Single): Boolean;
var
  A, B, C, Distance, Slope, Intercept: Single;
begin
  Result := False;
  Distance := Sqrt(Sqr(X1 - X2) + Sqr(Y1 - Y2));
  if (Radius1 + Radius2 > Distance) and (Abs(Radius1 - Radius2) < Distance) then
    if Abs(X1 - X2) > Epsilon then
    begin
      Slope := (Y1 - Y2) * -2;
      Intercept := Sqr(X1) - Sqr(X2) + Sqr(Y1) - Sqr(Y2) + Sqr(Radius2) - Sqr(Radius1);
      Slope := Slope / ((X1 - X2) * 2);
      Intercept := Intercept / ((X1 - X2) * 2);
      A := Sqr(Slope) + 1;
      B := 2 * Slope * (Intercept - X1) - 2 * Y1;
      C := Sqr(Intercept - X1) + Sqr(Y1) - Sqr(Radius1);
      FirstY := (Sqrt(Sqr(B) - 4 * A * C) + (-B)) / (2 * A);
      FirstX := Slope * FirstY + Intercept;
      SecondY := (-B - Sqrt(Sqr(B) - 4 * A * C)) / (2 * A);
      SecondX := Slope * SecondY + Intercept;
      Result := True;
    end
    else if Abs(Y1 - Y2) > Epsilon then
    begin
      FirstY := Sqr(Radius1) - Sqr(Radius2) - Sqr(Y1) + Sqr(Y2);
      FirstY := FirstY / ((Y1 - Y2) * -2);
      SecondY := FirstY;
      FirstX := Sqrt(Sqr(Radius1) - Sqr(FirstY - Y1)) + X1;
      SecondX := X1 - Sqrt(Sqr(Radius1) - Sqr(FirstY - Y1));
      Result := True;
    end;
end;
{ @end $510718 }

{ @routine $51098C IsCirclesIntersection }
function IsCirclesIntersection(X1, Y1, Radius1, X2, Y2, Radius2: Single): Boolean;
var
  Distance: Single;
begin
  Distance := Sqrt(Sqr(X1 - X2) + Sqr(Y1 - Y2));
  Result := (Radius1 + Radius2 > Distance) and (Abs(Radius1 - Radius2) < Distance);
end;
{ @end $51098C }

{ @routine $5109DC IsCirclesInside }
function IsCirclesInside(X1, Y1, Radius1, X2, Y2, Radius2: Single): Boolean;
var
  Distance: Single;
begin
  Distance := Sqrt(Sqr(X1 - X2) + Sqr(Y1 - Y2));
  Result := Distance + Radius2 < Radius1;
end;
{ @end $5109DC }

{ @routine $510A18 IsPointInCircle }
function IsPointInCircle(CenterX, CenterY, Radius, X, Y: Single): Boolean;
begin
  Result := Sqrt(Sqr(CenterX - X) + Sqr(CenterY - Y)) < Radius;
end;
{ @end $510A18 }

{ @routine $510A48 IsPointInPolygon }
function IsPointInPolygon(Polygon: TAffineVectorList; Point: TVector3f): Boolean;
var
  X, Z: Single;
  I, J: Integer;
begin
  Result := False;
  X := Point[0];
  Z := Point[2];
  for I := Polygon.Count - 1 downto 0 do
  begin
    J := (I + 1) mod Polygon.Count;
    if (((Polygon[I][2] <= Z) and (Z < Polygon[J][2])) or
       ((Polygon[J][2] <= Z) and (Z < Polygon[I][2]))) and
       ((Polygon[J][0] - Polygon[I][0]) * (Z - Polygon[I][2]) /
        (Polygon[J][2] - Polygon[I][2]) + Polygon[I][0] > X) then
        Result := not Result;
  end;
end;
{ @end $510A48 }

function IsPolygonConvex(Polygon: TAffineVectorList): Boolean;
var
  Current, Previous, Following, ToPrevious, ToFollowing, Cross: TAffineVector;
  Count, I: Integer;
begin
  Count := Polygon.Count;
  Result := True;
  if Count < 3 then Exit;
  for I := 0 to Count - 1 do
  begin
    Current := Polygon[I];
    Previous := Polygon[(I - 1 + Count) mod Count];
    Following := Polygon[(I + 1 + Count) mod Count];
    ToPrevious := VectorSubtract(Previous, Current);
    ToFollowing := VectorSubtract(Following, Current);
    Cross := VectorCrossProduct(ToPrevious, ToFollowing);
    if Cross[1] > 0 then
    begin
      Result := False;
      Break;
    end;
  end;
end;

{ @routine $510BBC GetAngleBetweenVectors }
function GetAngleBetweenVectors(const FromDirection, ToDirection: TAffineVector): Single;
var
  Cosine, Sine: Single;
  FromUnit, ToUnit: TAffineVector;
begin
  FromUnit := VectorNormalize(FromDirection);
  ToUnit := VectorNormalize(ToDirection);
  Cosine := VectorAngleCosine(FromUnit, ToUnit);
  Sine := VectorLength(VectorCrossProduct(FromUnit, ToUnit));
  Result := AngleBySinCos(Sine, Cosine);
  if VectorCrossProduct(FromUnit, ToUnit)[1] > 0 then
    Result := -Result;
  Result := RadToDeg(Result);
end;
{ @end $510BBC }

{ @routine $510C60 GetTriangleCircleCenter }
function GetTriangleCircleCenter(X1, Z1, X2, Z2, X3, Z3: Single; var X, Z: Single): Boolean;
var A, B, C, UnusedPoint, MidAB, MidAC, NormalAB, NormalAC: TVector3f;
begin
  X := 0;
  Z := 0;
  A := AffineVectorMake(X1, 0, Z1);
  B := AffineVectorMake(X2, 0, Z2);
  C := AffineVectorMake(X3, 0, Z3);
  MidAB := VectorCombine(A, B, 0.5, 0.5);
  MidAC := VectorCombine(A, C, 0.5, 0.5);
  NormalAB := VectorSubtract(B, A);
  NormalAC := VectorSubtract(C, A);
  NormalizeVector(NormalAB);
  NormalizeVector(NormalAC);
  RotateVectorAroundY(NormalAB, Pi / 2);
  RotateVectorAroundY(NormalAC, Pi / 2);
  Result := InfiniteLineIntersection(MidAB[0], MidAB[2], MidAB[0] + NormalAB[0], MidAB[2] + NormalAB[2],
    MidAC[0], MidAC[2], MidAC[0] + NormalAC[0], MidAC[2] + NormalAC[2], X, Z);
end;
{ @end $510C60 }

{ @routine $510D6C GetTriangleCircleCenterTouchSides }
function GetTriangleCircleCenterTouchSides(X1, Z1, X2, Z2, X3, Z3: Single; var X, Z: Single): Boolean;
var A, B, C, UnusedPoint, NormalBA, NormalBC: TVector3f;
begin
  X := 0;
  Z := 0;
  A := AffineVectorMake(X1, 0, Z1);
  B := AffineVectorMake(X2, 0, Z2);
  C := AffineVectorMake(X3, 0, Z3);
  NormalBA := VectorSubtract(A, B);
  NormalBC := VectorSubtract(C, B);
  NormalizeVector(NormalBA);
  NormalizeVector(NormalBC);
  RotateVectorAroundY(NormalBA, Pi / 2);
  RotateVectorAroundY(NormalBC, Pi / 2);
  Result := InfiniteLineIntersection(A[0], A[2], A[0] + NormalBA[0], A[2] + NormalBA[2],
    C[0], C[2], C[0] + NormalBC[0], C[2] + NormalBC[2], X, Z);
end;
{ @end $510D6C }

// @unit-initialization $510E78
// @unit-finalization $510E48
initialization
finalization
end.
