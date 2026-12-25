unit XMath;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, OSWVectorTypes, OSWGeometry, OSWVectorLists;

type
  PVector4i = ^TVector4i;
  TXFloatRect = record
    Left: Single;
    Top: Single;
    Right: Single;
    Bottom: Single;
  end;
  TVector2l = array[0..1] of Integer;
  TVector4i = array[0..3] of Integer;
  TMatrix2b = array[0..3] of Boolean;
  TMatrix2l = array[0..3] of Integer;
  TVector2f = array[0..1] of Single;

function Mask2ToTile(AValue, AValue2: Byte): Byte; // @005204DC
function QuadrangleRectangleIntersect(V, V2, V3, V4: TAffineVector; Left, Top, Right, Bottom: Single): Boolean; // @005206E8
function MinAbs(Index, Index2: Integer): Integer; // @00520814
procedure SwapF(var Value, Value2: Single); // @00520838
function AngleBySinCos(Sine, Cosine: Single): Single; // @0052084C
function Matrix2LNorm(const Value: TMatrix2l): Integer; // @005208E8
function Matrices2BToStr(const AValue, AValue2: TMatrix2l; Mask: TMatrix2b): string; // @00520928
function Det(X1, Y1, X2, Y2: Single): Single; // @00520C3C
function LineIntersection(var AValue, AValue2: Single; X1, Y1, X2, Y2, X3, Y3, X4, Y4: Single): Boolean; // @00520C54
function LineIntersectionOutside2(var AValue, AValue2: PSingle; X1, Y1, X2, Y2, X3, Y3, X4, Y4: Single): Boolean; // @00520DC0
function InfiniteLineIntersection(var AValue, AValue2: Single; X1, Y1, X2, Y2, X3, Y3, X4, Y4: Single): Boolean; // @00520EA8
function LightInfiniteLineIntersection(var AValue, AValue2: Single; X1, Y1, X2, Y2, X3, Y3, X4, Y4: Single): Boolean; // @00521098
procedure LineAlphaIntersection(AValue: Pointer; var AValue2, AValue3: Single; X1, Y1, X2, Y2, X3, Y3, X4, Y4: Single); // @0052112C
function ProjectPointOnLine(const V, V2, V3: TAffineVector): TAffineVector; // @005212E4
function NullingQuadrangleY(const AQuadrangle: TXQuadrangle): TXQuadrangle; // @00521330
procedure IncreaseQuadrangle(var AQuadrangle: TXQuadrangle; Percent: Single); // @00521354
function AreQuadranglesEqual(const AQuadrangle, AQuadrangle2: TXQuadrangle): Boolean; // @005214D8
function AreQuadranglesInside(var AQuadrangle, AQuadrangle2, AQuadrangle3: TXQuadrangle): Boolean; // @00521524
procedure ChangeTrapeziumBases(const V, V2, V3, V4: TAffineVector); // @0052165C
procedure OrderingQuadrangle(var V, V2, V3, V4: TAffineVector); // @00521894
function QuadrangleArea(V, V2, V3, V4: TAffineVector): Single; // @00521AC8
function IsPointInQuadrangle(V, V2, V3, V4: TAffineVector; Value, Value2: Single): Integer; // @00521BD4
procedure ShakeTrapezium(var AQuadrangle: TXQuadrangle; const AQuadrangle2: TXQuadrangle); // @00521D18
procedure ReshakeTrapezium(var AQuadrangle, AQuadrangle2: TXQuadrangle); // @00522180
function IsInRangeI(Value, Minimum, Maximum: Integer): Boolean; // @005227FC
function IsInRangeF(Value, Minimum, Maximum: Single): Boolean; // @00522810
function Quadratic(Index, Index2: Integer; Value, Value2: Single): Single; // @00522840
function BinToSign(AValue: Byte): ShortInt; // @00522878
function BinToBool(AValue: Byte): Boolean; // @00522884
function BoolToByte(Value: Boolean): Byte; // @00522890
function ByteNot(AValue: Byte): Byte; // @0052289C
procedure SetVector2F(var AValue: TVector2f; const AValue2: TVector2f); // @005228A8
procedure AddVector2F(var AValue: TVector2f; const AValue2: TVector2f); // @005228B4
function Vector2FAdd(const AValue, AValue2: TVector2f): TVector2f; // @005228C8
procedure SubtractVector2F(var AValue: TVector2f; const AValue2: TVector2f); // @005228E4
function Vector2FSubtract(const AValue, AValue2: TVector2f): TVector2f; // @005228F8
procedure ScaleVector2F(var AValue: TVector2f; Factor: Single); // @00522914
function Vector2FScale(const AValue: TVector2f; Factor: Single): TVector2f; // @00522930
function Vector2FNorm(const AValue: TVector2f): Single; // @00522950
function Vector2fLength(const AValue: TVector2f): Single; // @00522968
function VectorEqualsEpsilon(const V, V2: TAffineVector; Epsilon: Single): Boolean; overload; // @0052297C
function VectorEqualsEpsilon(const V, V2: TAffineVector): Boolean; overload; // @005229C0
function Matrix2LMake(AValue, AValue2, AValue3, AValue4: ShortInt): TMatrix2l; // @00522A1C
function IsMatrix2BSubMatrix(AValue, AValue2: TMatrix2b): Boolean; // @00522A54
function Matrix2bmeTrix(Value: TMatrix2b): Byte; // @00522AA4
function MaxMatrix2B(AValue, AValue2: TMatrix2b): TMatrix2b; // @00522ACC
function MinMatrix2B(AValue, AValue2: TMatrix2b): TMatrix2b; // @00522B08
function PointInRect(Value, Value2: Single; const AFloatRect: TXFloatRect): Boolean; // @00522B68
function IntersectRects(const AFloatRect, AFloatRect2: TXFloatRect): Boolean; // @00522BA4
function CircleIntersectRect(Value, Value2, Radius: Single; const AFloatRect: TXFloatRect): Boolean; // @00522BD8
function QuadranglesDistance(const AQuadrangle, AQuadrangle2: TXQuadrangle): Single; // @00522CFC
function QuadrangleDistanceToPoint(const AQuadrangle: TXQuadrangle; Value, Value2: Single): Single; // @00522E04
function QuadranglesIntersect(const AQuadrangle, AQuadrangle2: TXQuadrangle): Boolean; // @00522E94
function QuadrangleSegmentDistance(const AQuadrangle: TXQuadrangle; V, V2: TAffineVector): Single; // @00522F98
function VectorDistance2D(const V, V2: TAffineVector): Single; // @00523054
function IsPointInFOV(const Position, Direction: TAffineVector; Angle: Single; const Point: TAffineVector): Boolean; // @00523088
function GetDirectionViaAngle(Angle: Single): TAffineVector; // @005230D8
function VectorDirection(const V, V2: TVector): TVector; overload; // @00523134
function VectorDirection(const V, V2: TAffineVector): TAffineVector; overload; // @0052319C
function VectorInvDirection(const V, V2: TAffineVector): TAffineVector; // @00523200
function DirectionToAngle(const V: TAffineVector): Single; // @00523264
function AngleToDirection(var Value: Single): TAffineVector; stdcall; // @005232E8
function GetCirclesCountAroundCircle(R1, R2: Single): Integer; // @00523328
function IsPointInPolygon(List: TAffineVectorList; const V: TAffineVector): Boolean; // @005236BC
function GetAngleBetweenVectors(const V, V2: TAffineVector): Single; // @00523830
function GetTriangleCircleCenter(Value, Value2, Value3, Value4, Value5, Value6: Single; var Value7, Value8: Single): Boolean; // @005238D4
function GetTriangleCircleCenterTouchSides(Value, Value2, Value3, Value4, Value5, Value6: Single; var Value7, Value8: Single): Boolean; // @005239E0

implementation


function Mask2ToTile(AValue, AValue2: Byte): Byte; {@005204DC}
begin
end;

function Determinant(A, B, C, D: Single): Single;
begin
  Result := A * D - B * C;
end;

function IsPointInside(X1, Y1, X2, Y2, X3, Y3, X4, Y4, X, Y: Single): Boolean;
var
  Signs: array[0..3] of ShortInt;
  First: ShortInt;
  I: Byte;
begin
  X1 := X1 - X;
  Y1 := Y1 - Y;
  X2 := X2 - X;
  Y2 := Y2 - Y;
  X3 := X3 - X;
  Y3 := Y3 - Y;
  X4 := X4 - X;
  Y4 := Y4 - Y;
  Signs[0] := Sign(Determinant(X1, X2, Y1, Y2));
  Signs[1] := Sign(Determinant(X2, X3, Y2, Y3));
  Signs[2] := Sign(Determinant(X3, X4, Y3, Y4));
  Signs[3] := Sign(Determinant(X4, X1, Y4, Y1));
  First := 0;
  for I := 0 to 3 do
    if Signs[I] <> 0 then
    begin
      First := Signs[I];
      Break;
    end;
  Result := True;
  for I := 0 to 3 do
    if Signs[I] <> 0 then
      Result := Result and (Signs[I] = First);
end;

function Store(Value: Boolean; var Target: Boolean): Boolean;
begin
  Result := Value;
  Target := Value;
end;

function QuadrangleRectangleIntersect(V, V2, V3, V4: TAffineVector; Left, Top, Right, Bottom: Single): Boolean;
var
  X, Z: Byte;
begin
  Result := False;
  X := 0;
  Z := 2;
  if Store(IsPointInside(V[X], V[Z], V2[X], V2[Z], V3[X], V3[Z], V4[X], V4[Z], Left, Right), Result) or
    Store(IsPointInside(V[X], V[Z], V2[X], V2[Z], V3[X], V3[Z], V4[X], V4[Z], Left, Bottom), Result) or
    Store(IsPointInside(V[X], V[Z], V2[X], V2[Z], V3[X], V3[Z], V4[X], V4[Z], Top, Right), Result) or
    Store(IsPointInside(V[X], V[Z], V2[X], V2[Z], V3[X], V3[Z], V4[X], V4[Z], Top, Bottom), Result) then
    Exit;
end;

function MinAbs(Index, Index2: Integer): Integer; {@00520814}
begin
end;

procedure SwapF(var Value, Value2: Single); {@00520838}
begin
end;

function AngleBySinCos(Sine, Cosine: Single): Single; {@0052084C}
begin
end;

function Matrix2LNorm(const Value: TMatrix2l): Integer; {@005208E8}
begin
end;

function Matrices2BToStr(const AValue, AValue2: TMatrix2l; Mask: TMatrix2b): string; {@00520928}
begin
end;

function Det(X1, Y1, X2, Y2: Single): Single; {@00520C3C}
begin
end;

function LineIntersection(var AValue, AValue2: Single; X1, Y1, X2, Y2, X3, Y3, X4, Y4: Single): Boolean; {@00520C54}
begin
end;

function LineIntersectionOutside2(var AValue, AValue2: PSingle; X1, Y1, X2, Y2, X3, Y3, X4, Y4: Single): Boolean; {@00520DC0}
begin
end;

function InfiniteLineIntersection(var AValue, AValue2: Single; X1, Y1, X2, Y2, X3, Y3, X4, Y4: Single): Boolean; {@00520EA8}
begin
end;

function LightInfiniteLineIntersection(var AValue, AValue2: Single; X1, Y1, X2, Y2, X3, Y3, X4, Y4: Single): Boolean; {@00521098}
begin
end;

procedure LineAlphaIntersection(AValue: Pointer; var AValue2, AValue3: Single; X1, Y1, X2, Y2, X3, Y3, X4, Y4: Single); {@0052112C}
begin
end;

function ProjectPointOnLine(const V, V2, V3: TAffineVector): TAffineVector; {@005212E4}
begin
end;

function NullingQuadrangleY(const AQuadrangle: TXQuadrangle): TXQuadrangle; {@00521330}
begin
end;

procedure IncreaseQuadrangle(var AQuadrangle: TXQuadrangle; Percent: Single); {@00521354}
begin
end;

function AreQuadranglesEqual(const AQuadrangle, AQuadrangle2: TXQuadrangle): Boolean; {@005214D8}
begin
end;

function AreQuadranglesInside(var AQuadrangle, AQuadrangle2, AQuadrangle3: TXQuadrangle): Boolean; {@00521524}
begin
end;

procedure ChangeTrapeziumBases(const V, V2, V3, V4: TAffineVector); {@0052165C}
begin
end;

procedure OrderingQuadrangle(var V, V2, V3, V4: TAffineVector); {@00521894}
begin
end;

function QuadrangleArea(V, V2, V3, V4: TAffineVector): Single; {@00521AC8}
begin
end;

function IsPointInQuadrangle(V, V2, V3, V4: TAffineVector; Value, Value2: Single): Integer; {@00521BD4}
begin
end;

procedure ShakeTrapezium(var AQuadrangle: TXQuadrangle; const AQuadrangle2: TXQuadrangle); {@00521D18}
begin
end;

procedure ReshakeTrapezium(var AQuadrangle, AQuadrangle2: TXQuadrangle); {@00522180}
begin
end;

function IsInRangeI(Value, Minimum, Maximum: Integer): Boolean; {@005227FC}
begin
end;

function IsInRangeF(Value, Minimum, Maximum: Single): Boolean; {@00522810}
begin
end;

function Quadratic(Index, Index2: Integer; Value, Value2: Single): Single; {@00522840}
begin
end;

function BinToSign(AValue: Byte): ShortInt;
begin
  if AValue = 1 then
    Result := 1
  else
    Result := -1;
end;

function BinToBool(AValue: Byte): Boolean;
begin
  if AValue = 1 then
    Result := True
  else
    Result := False;
end;

function BoolToByte(Value: Boolean): Byte; {@00522890}
begin
end;

function ByteNot(AValue: Byte): Byte; {@0052289C}
begin
end;

procedure SetVector2F(var AValue: TVector2f; const AValue2: TVector2f); {@005228A8}
begin
end;

procedure AddVector2F(var AValue: TVector2f; const AValue2: TVector2f); {@005228B4}
begin
end;

function Vector2FAdd(const AValue, AValue2: TVector2f): TVector2f; {@005228C8}
begin
end;

procedure SubtractVector2F(var AValue: TVector2f; const AValue2: TVector2f); {@005228E4}
begin
end;

function Vector2FSubtract(const AValue, AValue2: TVector2f): TVector2f; {@005228F8}
begin
end;

procedure ScaleVector2F(var AValue: TVector2f; Factor: Single); {@00522914}
begin
end;

function Vector2FScale(const AValue: TVector2f; Factor: Single): TVector2f; {@00522930}
begin
end;

function Vector2FNorm(const AValue: TVector2f): Single; {@00522950}
begin
end;

function Vector2fLength(const AValue: TVector2f): Single; {@00522968}
begin
end;

function VectorEqualsEpsilon(const V, V2: TAffineVector; Epsilon: Single): Boolean; {@0052297C}
begin
end;

function VectorEqualsEpsilon(const V, V2: TAffineVector): Boolean; {@005229C0}
begin
end;

function Matrix2LMake(AValue, AValue2, AValue3, AValue4: ShortInt): TMatrix2l; {@00522A1C}
begin
end;

function IsMatrix2BSubMatrix(AValue, AValue2: TMatrix2b): Boolean; {@00522A54}
begin
end;

function Matrix2bmeTrix(Value: TMatrix2b): Byte; {@00522AA4}
begin
end;

function MaxMatrix2B(AValue, AValue2: TMatrix2b): TMatrix2b; {@00522ACC}
begin
end;

function MinMatrix2B(AValue, AValue2: TMatrix2b): TMatrix2b; {@00522B08}
begin
end;

function PointInRect(Value, Value2: Single; const AFloatRect: TXFloatRect): Boolean; {@00522B68}
begin
end;

function IntersectRects(const AFloatRect, AFloatRect2: TXFloatRect): Boolean; {@00522BA4}
begin
end;

function CircleIntersectRect(Value, Value2, Radius: Single; const AFloatRect: TXFloatRect): Boolean; {@00522BD8}
begin
end;

function QuadranglesDistance(const AQuadrangle, AQuadrangle2: TXQuadrangle): Single; {@00522CFC}
begin
end;

function QuadrangleDistanceToPoint(const AQuadrangle: TXQuadrangle; Value, Value2: Single): Single; {@00522E04}
begin
end;

function QuadranglesIntersect(const AQuadrangle, AQuadrangle2: TXQuadrangle): Boolean; {@00522E94}
begin
end;

function QuadrangleSegmentDistance(const AQuadrangle: TXQuadrangle; V, V2: TAffineVector): Single; {@00522F98}
begin
end;

function VectorDistance2D(const V, V2: TAffineVector): Single; {@00523054}
begin
end;

function IsPointInFOV(const Position, Direction: TAffineVector; Angle: Single; const Point: TAffineVector): Boolean; {@00523088}
begin
end;

function GetDirectionViaAngle(Angle: Single): TAffineVector; {@005230D8}
begin
end;

function VectorDirection(const V, V2: TVector): TVector; {@00523134}
begin
end;

function VectorDirection(const V, V2: TAffineVector): TAffineVector; {@0052319C}
begin
end;

function VectorInvDirection(const V, V2: TAffineVector): TAffineVector; {@00523200}
begin
end;

function DirectionToAngle(const V: TAffineVector): Single; {@00523264}
begin
end;

function AngleToDirection(var Value: Single): TAffineVector; stdcall; {@005232E8}
begin
end;

function GetCirclesCountAroundCircle(R1, R2: Single): Integer; {@00523328}
begin
end;

function IsPointInPolygon(List: TAffineVectorList; const V: TAffineVector): Boolean; {@005236BC}
begin
end;

function GetAngleBetweenVectors(const V, V2: TAffineVector): Single; {@00523830}
begin
end;

function GetTriangleCircleCenter(Value, Value2, Value3, Value4, Value5, Value6: Single; var Value7, Value8: Single): Boolean; {@005238D4}
begin
end;

function GetTriangleCircleCenterTouchSides(Value, Value2, Value3, Value4, Value5, Value6: Single; var Value7, Value8: Single): Boolean; {@005239E0}
begin
end;

end.
