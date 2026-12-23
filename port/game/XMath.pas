unit XMath;
{$I oc3.inc}

{ Geometry helpers of the native unit XMath (code 0x50DAEC..0x510E78): tile mask tables, 2D line and quadrangle
  intersection, circle tests, 2D vectors, small direction/angle routines. Ported from this repository's decomp/
  recovery and the disassembly of the game image. Routines keep their Sub_<VA> names (other units call them so);
  the comment names the routine's role (names from the game's Linux build). Parameter order follows the original
  register/stack assignment (Delphi register convention: floats on the stack, others in EAX/EDX/ECX).
  Floating-point code keeps the original operand order; the two x87 asm routines are rewritten in Pascal with
  Extended intermediates. }

interface

uses
  SysUtils, OSWVectorTypes, OSWVectorLists;

const
  { 0x8F5CC4. Not named EPSILON: OSWGeometry has an EPSILON of its own (0x8F4BD4, 1e-40), and a unit that sees both
    would take either of them without a warning }
  cXMathEpsilon: Single = 1e-5;

type
  TVector2f = array[0..1] of Single;
  { quadrangle: four corners (12-byte affine vectors) }
  TXQuadrangle = array[0..3] of TAffineVector;
  PXQuadrangle = ^TXQuadrangle;
  TXFloatRect = record
    Left, Top, Right, Bottom: Single;
  end;
  { 2x2 corner mask (4 bytes, passed by value) }
  TMatrix2B = array[0..1, 0..1] of Byte;
  PMatrix2B = ^TMatrix2B;
  { 2x2 corner levels (16 bytes) }
  TMatrix2L = array[0..1, 0..1] of LongInt;

{ the original takes Byte arguments (AL/DL/CL); TileType is Ord(TXTileType) }
function Sub_0050DAEC(Mask, Variant: LongInt): LongInt;                 { Mask2ToTile }
function Sub_0050DB08(Mask, Variant, TileType: LongInt): LongInt;       { MaskToTile }
function Sub_0050DBB8(A, B: LongInt): LongInt;                          { MinAbs }
procedure Sub_0050DBDC(var A, B: Single);                               { SwapF }
function Sub_0050DBF0(Sine, Cosine: Single): Single;                    { AngleBySinCos }
function Sub_0050DC48(Value: TMatrix2B): Byte;                          { Matrix2BType }
function Sub_0050DC8C(const Value: TMatrix2L): LongInt;                 { Matrix2LNorm }
function Sub_0050DCCC(const A, B: TMatrix2L; Mask: TMatrix2B): AnsiString; { Matrices2BToStr }
function Sub_0050DFE0(X1, Y1, X2, Y2: Single): Extended;                  { Det }
function Sub_0050DFF8(var X, Y: Single; X1, Y1, X2, Y2, X3, Y3, X4, Y4: Single): Boolean; { LineIntersection }
function Sub_0050E164(var X, Y: Single; X1, Y1, X2, Y2, X3, Y3, X4, Y4: Single): Boolean; { LineIntersectionOutside }
function Sub_0050E24C(var X, Y: Single; X1, Y1, X2, Y2, X3, Y3, X4, Y4: Single): Boolean; { InfiniteLineIntersection }
function Sub_0050E43C(var X, Y: Single; X1, Y1, X2, Y2, X3, Y3, X4, Y4: Single): Boolean; { LightInfiniteLineIntersection }
function Sub_0050E4D0(Strict: Boolean; var X, Y: Single; X1, Y1, X2, Y2, X3, Y3, X4, Y4: Single): Boolean; { LineAlphaIntersection }
procedure Sub_0050E688(const A, B, C: TAffineVector; var D: TAffineVector);  { ProjectPointOnLine }
procedure Sub_0050E6D4(const Q: TXQuadrangle; var R: TXQuadrangle);   { NullingQuadrangleY }
procedure Sub_0050E6F8(var Q: TXQuadrangle; Percent: Single);          { IncreaseQuadrangle }
function Sub_0050E87C(const A, B: TXQuadrangle): Boolean;              { EqualQuadrangles }
function Sub_0050E8C8(var A, B, C: TXQuadrangle): Boolean;             { AreQuadranglesInside }
procedure Sub_0050EA00(var A, B, C, D: TAffineVector);                 { ChangeTrapeziumBases }
procedure Sub_0050EC38(var A, B, C, D: TAffineVector);                 { OrderingQuadrangle }
function Sub_0050EE6C(A, B, C, D: TAffineVector): Single;              { QuadrangleArea }
function Sub_0050EEDC(A, B, C, D: TAffineVector; X, Y: Single): Single; { QuadrangleAreaFromPoint }
function Sub_0050EF78(A, B, C, D: TAffineVector; X, Y: Single): LongInt; { IsPointInQuadrangle: 0 out, 1 in, 2 corner }
procedure Sub_0050F0BC(var Q: TXQuadrangle; const P: TXQuadrangle);   { ShakeTrapezium }
procedure Sub_0050F524(var Q, P: TXQuadrangle);                        { ReshakeTrapezium }
function Sub_0050FBA0(Value, Minimum, Maximum: LongInt): Boolean;      { IsInRangeI }
function Sub_0050FBB4(Value, Minimum, Maximum: Single): Boolean;       { IsInRangeF }
function Sub_0050FBE4(A, B: LongInt; X, Y: Single): Single;            { Quadratic }
function Sub_0050FC1C(B: Byte): Boolean;                               { ByteToBool }
function Sub_0050FC28(B: Byte): Boolean;                               { BinToBool (zero test) }
procedure Sub_0050FC34(var V: TVector2f; const W: TVector2f);          { SetVector2F }
procedure Sub_0050FC40(var V: TVector2f; const W: TVector2f);          { AddVector2F }
function Sub_0050FC54(const V, W: TVector2f): TVector2f;               { Vector2FAdd }
procedure Sub_0050FC70(var V: TVector2f; const W: TVector2f);          { SubtractVector2F }
function Sub_0050FC84(const V, W: TVector2f): TVector2f;               { Vector2FSubtract }
procedure Sub_0050FCA0(var V: TVector2f; Factor: Single);              { ScaleVector2F }
function Sub_0050FCBC(const V: TVector2f; Factor: Single): TVector2f;  { Vector2FScale }
function Sub_0050FCDC(const V, W: TVector2f): Single;                  { Vector2FDotProduct }
function Sub_0050FCF4(const V: TVector2f): Single;                     { Vector2FNorm }
function Sub_0050FD08(const A, B: TAffineVector; Epsilon: Single): Boolean; { VectorEqualsEpsilon }
function Sub_0050FD4C(const A, B: TAffineVector): Boolean;             { VectorEqualsEpsilon (1e-5) }
function Sub_0050FDA8(A, B, C, D: ShortInt): TMatrix2L;                { Matrix2LMake }
function Sub_0050FDE0(A, B: TMatrix2B): Boolean;                       { IsMatrix2BSubMatrix }
function Sub_0050FE30(Value: TMatrix2B): LongInt;                      { Matrix2BNorm }
function Sub_0050FE58(A, B: TMatrix2B): TMatrix2B;                     { MaxMatrix2B }
function Sub_0050FE94(A, B: TMatrix2B): TMatrix2B;                     { MinMatrix2B }
procedure Sub_0050FED0(var Q: TXQuadrangle);                           { ChangeQuadrangleYZ }
function Sub_0050FEF4(X, Y: Single; const R: TXFloatRect): Boolean;    { PointInRect }
function Sub_0050FF30(const A, B: TXFloatRect): Boolean;               { IntersectRects }
function Sub_0050FF64(X, Z, Radius: Single; const R: TXFloatRect): Boolean; { CircleIntersectRect }
function Sub_0051004C(X1, Y1, R1, X2, Y2, R2: Single): Boolean;        { IsCirclesIntersection }
function Sub_00510088(const A, B: array of TAffineVector): Single;               { QuadranglesDistance }
function Sub_00510190(const Q: array of TAffineVector; X, Y: Single): Single;    { QuadrangleDistanceToPoint }
function Sub_00510220(const A, B: array of TAffineVector): Boolean;              { QuadranglesIntersect }
function Sub_00510324(const Q: array of TAffineVector; A, B: TAffineVector): Single; { QuadrangleSegmentDistance }
function Sub_005103E0(const A, B: TAffineVector): Single;              { VectorDistance2D }
function Sub_00510414(const Position, Direction: TAffineVector; Angle: Single;
  const Point: TAffineVector): Boolean;                                { IsPointInFOV }
function Sub_00510464(Angle: Single): TAffineVector;                   { GetDirectionViaAngle }
procedure Sub_005104C0(const A, B: TVector; var R: TVector);           { VectorDirection (4f) }
function Sub_00510528(const A, B: TAffineVector): TAffineVector;       { VectorDirection }
procedure Sub_0051058C(const A, B: TAffineVector; var R: TAffineVector); { VectorInvDirection }
function Sub_005105F0(const V: TAffineVector): Single;                 { DirectionToAngle }
procedure Sub_00510674(var V: TAffineVector; Angle: Single);           { AngleToDirection }
function Sub_005106B4(R1, R2: Single): LongInt;                        { GetCirclesCountAroundCircle }
function Sub_00510718(var Y1, X1, Y2: Single; P20, P1C, P18, P14, P10, P0C: Single; var X2: Single): Boolean;
                                                                       { CirclesIntersection }
function Sub_0051098C(X1, Y1, R1, X2, Y2, R2: Single): Boolean;        { CircleIntersectCircle }
function Sub_005109DC(X1, Y1, R1, X2, Y2, R2: Single): Boolean;        { IsCirclesInside }
function Sub_00510A18(X1, Y1, R, X2, Y2: Single): Boolean;             { IsPointInCircle }
function Sub_00510A48(List: TAffineVectorList; const P: TAffineVector): Boolean; { IsPointInPolygon }
function Sub_00510BBC(const A, B: TAffineVector): Single;              { GetAngleBetweenVectors }
function Sub_00510C60(var X, Y: Single; X1, Y1, X2, Y2, X3, Y3: Single): Boolean; { GetTriangleCircleCenter }
function Sub_00510D6C(var X, Y: Single; X1, Y1, X2, Y2, X3, Y3: Single): Boolean; { GetTriangleCircleCenterTouchSides }

const
  { 0x8F5CC8: gravity (Single 9.8, bytes CD CC 1C 41), read by ValueReader (f3) }
  G008F5CC8: Single = 9.8;

implementation

uses
  D7Compare, OSWGeometry, D7Math;

const
  { 0x8F5D00: tile of a two-corner mask and variant bit }
  PairTiles: array[0..15, 0..1] of Byte = (
    ($00, $10), ($02, $12), ($01, $11), ($03, $13), ($08, $18), ($0A, $1A), ($09, $19), ($0B, $1B),
    ($04, $14), ($06, $16), ($05, $15), ($07, $17), ($0C, $1C), ($0E, $1E), ($0D, $1D), ($0F, $1F));
  { 0x8F5CD7: tile of a mask 0..14 (entry 0 is the last byte of the preceding Single constant 1e-10) }
  MaskTiles: array[0..14] of Byte = ($2E, $04, $08, $0C, $01, $05, $09, $0D, $02, $06, $0A, $0E, $03, $07, $0B);
  { 0x8F5CE8 / 0x8F5CEC: full-mask variants }
  FullTiles: array[0..1] of Byte = ($00, $0F);
  FullTilesExt: array[0..17] of Byte = ($00, $0F, $10, $11, $12, $13, $14, $15, $16, $17, $18, $19, $1A, $1B,
    $1C, $1D, $1E, $1F);
  LINE_TOLERANCE: Single = 1e-10;       { 0x8F5CD4 }
  ZVector: TAffineVector = (0, 0, 1);   { 0x8F4A80 (through 0x8FC358) }
  NullHmgPoint: TAffineVector = (0, 0, 0); { 0x8F4A98, first three components }

function Sub_0050DAEC(Mask, Variant: LongInt): LongInt;
begin
  { PORT: the original indexes with the full byte; masks above 15 read past the table (never passed) }
  Result := PairTiles[Byte(Mask) and 15, Byte(Variant) and 1];
end;

function Sub_0050DB08(Mask, Variant, TileType: LongInt): LongInt;
var
  M, V: Byte;
begin
  M := Byte(Mask);
  V := Byte(Variant);
  Result := 0;
  case Byte(TileType) of
    0:
      begin
        if M < 15 then Result := MaskTiles[M];
        if M = 15 then Result := FullTiles[V and 1];
      end;
    1:
      begin
        if M < 15 then Result := MaskTiles[M];
        if M = 15 then
          case V of
            $00..$87: Result := FullTilesExt[V mod 6];
            $88..$CB: Result := FullTilesExt[(V and 3) + 6];
            $CC..$ED: Result := FullTilesExt[(V and 3) + 10];
            $EE..$FF: Result := FullTilesExt[(V and 3) + 14];
          end;
      end;
  end;
end;

function Sub_0050DBB8(A, B: LongInt): LongInt;
begin
  if Abs(A) < Abs(B) then Result := A else Result := B;
end;

procedure Sub_0050DBDC(var A, B: Single);
var
  T: Single;
begin
  T := A;
  A := B;
  B := T;
end;

function Sub_0050DBF0(Sine, Cosine: Single): Single;
begin
  Result := Sub_004A67B8(Sub_004A6E64(Cosine, -1, 1));
  if Sine >= 0 then
  else                                      { NaN too }
    Result := -Result;
  Result := Sub_004A6530(Result);
end;

function Sub_0050DC48(Value: TMatrix2B): Byte;
begin
  { PORT: the original leaves the result register unchanged (the low byte of the mask) when no pair matches }
  Result := Value[0, 0];
  if (Value[0, 0] <> 0) and (Value[1, 0] <> 0) then Result := 0;
  if (Value[0, 1] <> 0) and (Value[1, 1] <> 0) then Result := 1;
  if (Value[0, 0] <> 0) and (Value[0, 1] <> 0) then Result := 2;
  if (Value[1, 0] <> 0) and (Value[1, 1] <> 0) then Result := 3;
end;

function Sub_0050DC8C(const Value: TMatrix2L): LongInt;
var
  N: Byte;
begin
  Result := 0;
  N := 1;
  if Value[1, 1] = 1 then Inc(Result, N);
  N := N * 2;
  if Value[0, 1] = 1 then Inc(Result, N);
  N := N * 2;
  if Value[1, 0] = 1 then Inc(Result, N);
  N := N * 2;
  if Value[0, 0] = 1 then Inc(Result, N);
end;

function Sub_0050DCCC(const A, B: TMatrix2L; Mask: TMatrix2B): AnsiString;
var
  X, Y: Byte;
begin
  X := Sub_0050DC8C(A);
  Y := Sub_0050DC8C(B);
  Result := '';
  case Sub_0050DC48(Mask) of
    0: if (X = 8) and (Y = 0) then Result := 'HLAA'
       else if (X = 0) and (Y = 4) then Result := 'LHAA'
       else if (X = 10) and (Y = 0) then Result := 'HLBA'
       else if (X = 0) and (Y = 5) then Result := 'LHAB';
    1: if (X = 2) and (Y = 0) then Result := 'AAHL'
       else if (X = 0) and (Y = 1) then Result := 'AALH'
       else if (X = 10) and (Y = 0) then Result := 'BAHL'
       else if (X = 0) and (Y = 5) then Result := 'ABLH';
    2: if (X = 8) and (Y = 0) then Result := 'HALA'
       else if (X = 0) and (Y = 2) then Result := 'LAHA'
       else if (X = 12) and (Y = 0) then Result := 'HBLA'
       else if (X = 0) and (Y = 3) then Result := 'LAHB';
    3: if (X = 4) and (Y = 0) then Result := 'AHAL'
       else if (X = 0) and (Y = 1) then Result := 'ALAH'
       else if (X = 12) and (Y = 0) then Result := 'BHAL'
       else if (X = 0) and (Y = 3) then Result := 'ALBH';
  end;
end;

function Sub_0050DFE0(X1, Y1, X2, Y2: Single): Extended;
var
  P, Q: Extended;
begin
  { x87 original (asm): FLD X1; FMUL Y2; FLD Y1; FMUL X2; FSUBP }
  P := X1;
  P := P * Y2;
  Q := Y1;
  Q := Q * X2;
  Result := P - Q;
end;

function Sub_0050DFF8(var X, Y: Single; X1, Y1, X2, Y2, X3, Y3, X4, Y4: Single): Boolean;
var
  D, T, U: Single;
begin
  Result := False;
  D := Sub_0050DFE0(X2 - X1, Y2 - Y1, X3 - X4, Y3 - Y4);
  if Abs(D) > 1E-10 then
  begin
    T := Sub_0050DFE0(X3 - X1, Y3 - Y1, X3 - X4, Y3 - Y4) / D;
    U := Sub_0050DFE0(X2 - X1, Y2 - Y1, X3 - X1, Y3 - Y1) / D;
    if (T >= 0) and (T <= 1) and (U >= 0) and (U <= 1) then
    begin
      X := (1 - T) * X1 + T * X2;
      Y := (1 - T) * Y1 + T * Y2;
      Result := True;
    end;
  end;
end;

function Sub_0050E164(var X, Y: Single; X1, Y1, X2, Y2, X3, Y3, X4, Y4: Single): Boolean;
var
  D: Single;
  V1, V2, Z: TAffineVector;
begin
  Result := True;
  if not Sub_0050E24C(X, Y, X1, Y1, X2, Y2, X3, Y3, X4, Y4) then
    Exit;
  V1 := Sub_004A2188(X - X3, 0, Y - Y3);
  V2 := Sub_004A2188(X - X4, 0, Y - Y4);
  Z := Sub_004A2188(0, 0, 0);
  if Sub_0050FD4C(V1, Z) or Sub_0050FD4C(V2, Z) then
    Result := True
  else
  begin
    D := Sub_004A3528(V1, V2);
    if NotTrue(D <= 0.0001) then Result := True else Result := False;  { 50E22B }
  end;
end;

function Sub_0050E24C(var X, Y: Single; X1, Y1, X2, Y2, X3, Y3, X4, Y4: Single): Boolean;
var
  D, T: Single;
  R, P1, P2, P3, P4: TAffineVector;
begin
  P1 := Sub_004A2188(X1, Y1, 0);
  P2 := Sub_004A2188(X2, Y2, 0);
  P3 := Sub_004A2188(X3, Y3, 0);
  P4 := Sub_004A2188(X4, Y4, 0);
  R := Sub_004A2188(3.4E38, 3.4E38, 3.4E38);
  if Sub_004A3858(P1, P3) then Sub_004A21B4(R, P1);
  if Sub_004A3858(P1, P4) then Sub_004A21B4(R, P1);
  if Sub_004A3858(P2, P3) then Sub_004A21B4(R, P2);
  if Sub_004A3858(P2, P4) then Sub_004A21B4(R, P2);
  if (1.7E38 > R[0]) or (1.7E38 > R[1]) or (1.7E38 > R[2]) then
  begin
    X := R[0];
    Y := R[1];
    Result := True;
  end
  else
  begin
    Result := False;
    D := Sub_0050DFE0(X2 - X1, Y2 - Y1, X3 - X4, Y3 - Y4);
    if 1E-5 >= Abs(D) then
    else                                    { NaN too: X, Y are NaN and the result is True }
    begin
      T := Sub_0050DFE0(X2 - X1, Y2 - Y1, X3 - X1, Y3 - Y1) / D;
      X := (1 - T) * X3 + T * X4;
      Y := (1 - T) * Y3 + T * Y4;
      Result := True;
    end;
  end;
end;

function Sub_0050E43C(var X, Y: Single; X1, Y1, X2, Y2, X3, Y3, X4, Y4: Single): Boolean;
var
  D, T, U, EX1, EY1, EX2, EY2, EX3, EY3, EX4, EY4: Extended;
begin
  { x87 original (asm) rewritten with Extended intermediates }
  EX1 := X1; EY1 := Y1; EX2 := X2; EY2 := Y2; EX3 := X3; EY3 := Y3; EX4 := X4; EY4 := Y4;
  D := (EX2 - EX1) * (EY3 - EY4) - (EY2 - EY1) * (EX3 - EX4);
  if LINE_TOLERANCE >= Abs(D) then
  begin
    Result := False;
    Exit;
  end;
  T := ((EX2 - EX1) * (EY3 - EY1) - (EY2 - EY1) * (EX3 - EX1)) / D;
  U := 1 - T;
  X := U * EX3 + T * EX4;
  Y := U * EY3 + T * EY4;
  Result := True;
end;

function Sub_0050E4D0(Strict: Boolean; var X, Y: Single; X1, Y1, X2, Y2, X3, Y3, X4, Y4: Single): Boolean;
var
  Den, T1, T2: Single;
begin
  Result := False;
  Den := -Sub_0050DFE0(X2 - X1, Y2 - Y1, X3 - X4, Y3 - Y4);
  if Abs(Den) > 1E-10 then
  begin
    T1 := -Sub_0050DFE0(X3 - X1, Y3 - Y1, X3 - X4, Y3 - Y4) / Den;
    T2 := -Sub_0050DFE0(X2 - X1, Y2 - Y1, X3 - X1, Y3 - Y1) / Den;
    if (not Strict and (T1 >= 0) and (T1 <= 1) and (T2 >= 0) and (T2 <= 1)) or
       (Strict and (T1 > 0) and (T1 < 1) and (T2 > 0) and (T2 < 1)) then
    begin
      X := (1 - T1) * X1 + T1 * X2;
      Y := (1 - T1) * Y1 + T1 * Y2;
      Result := True;
    end;
  end;
end;

procedure Sub_0050E688(const A, B, C: TAffineVector; var D: TAffineVector);
var
  S: Single;
  T1, T2: TAffineVector;
begin
  T1 := Sub_004A2504(A, B);
  S := Sub_004A29D0(C, T1);
  T2 := Sub_004A368C(C, S);
  D := Sub_004A2338(B, T2);
end;

procedure Sub_0050E6D4(const Q: TXQuadrangle; var R: TXQuadrangle);
var
  I: Integer;
begin
  R := Q;
  for I := 0 to 3 do
    R[I][1] := 0;
end;

procedure Sub_0050E6F8(var Q: TXQuadrangle; Percent: Single);
var
  C, T: TAffineVector;
  I: Integer;
begin
  Sub_004A21B4(C, NullHmgPoint);
  Sub_0050E4D0(False, C[0], C[2], Q[0][0], Q[0][2], Q[2][0], Q[2][2], Q[1][0], Q[1][2], Q[3][0], Q[3][2]);
  for I := 0 to 3 do
  begin
    Sub_004A21B4(T, Sub_004A2504(Q[I], C));
    Sub_004A35D4(T, Percent / 100 + 1);
    Sub_004A21B4(Q[I], Sub_004A2338(C, T));
  end;
end;

function Sub_0050E87C(const A, B: TXQuadrangle): Boolean;
begin
  Result := False;
  if Sub_004A3858(A[0], B[0]) and Sub_004A3858(A[1], B[1]) and Sub_004A3858(A[2], B[2]) and
     Sub_004A3858(A[3], B[3]) then
    Result := True;
end;

function Sub_0050E8C8(var A, B, C: TXQuadrangle): Boolean;
var
  Found: Boolean;
  I, J: Integer;
begin
  Result := True;
  for I := 0 to 3 do
  begin
    if Sub_0050EF78(C[0], C[1], C[2], C[3], A[I][0], A[I][2]) = 0 then
    begin
      Found := False;
      for J := 0 to 3 do
        if (1E-5 > Abs(C[J][0] - A[I][0])) and (1E-5 > Abs(C[J][2] - A[I][2])) then
          Found := True;
      if not Found then
        Result := False;
    end;
    if Sub_0050EF78(C[0], C[1], C[2], C[3], B[I][0], B[I][2]) = 0 then
    begin
      Found := False;
      for J := 0 to 3 do
        if (1E-5 > Abs(C[J][0] - B[I][0])) and (1E-5 > Abs(C[J][2] - B[I][2])) then
          Found := True;
      if not Found then
        Result := False;
    end;
  end;
end;

procedure Sub_0050EA00(var A, B, C, D: TAffineVector);
var
  U, W: Single;
  Ok: Boolean;
  P0, P1, P2, P3: TAffineVector;
begin
  Sub_004A21B4(P0, A);
  Sub_004A21B4(P1, B);
  Sub_004A21B4(P2, C);
  Sub_004A21B4(P3, D);
  Ok := Sub_0050E24C(U, W, A[0], A[2], B[0], B[2], C[0], C[2], D[0], D[2]);
  if not Ok or (Abs(U) > 1000) or (Abs(W) > 1000) then
  begin
    if Sub_004A31FC(Sub_004A2504(A, B)) < Sub_004A31FC(Sub_004A2504(C, D)) then
    begin
      Sub_004A21B4(P0, D);
      Sub_004A21B4(P1, C);
      Sub_004A21B4(P2, B);
      Sub_004A21B4(P3, A);
    end;
  end
  else if NotTrue(Abs(U) >= 1000) and NotTrue(Abs(W) >= 1000) then  { 50EAFB, 50EB0F }
  begin
    if Sub_004A31FC(Sub_004A2504(A, D)) < Sub_004A31FC(Sub_004A2504(B, C)) then
    begin
      Sub_004A21B4(P0, B);
      Sub_004A21B4(P1, C);
      Sub_004A21B4(P2, D);
      Sub_004A21B4(P3, A);
    end
    else
    begin
      Sub_004A21B4(P0, A);
      Sub_004A21B4(P1, D);
      Sub_004A21B4(P2, C);
      Sub_004A21B4(P3, B);
    end;
  end
  else
  begin
    if Sub_004A31FC(Sub_004A2504(A, B)) < Sub_004A31FC(Sub_004A2504(C, D)) then
    begin
      Sub_004A21B4(P0, D);
      Sub_004A21B4(P1, C);
      Sub_004A21B4(P2, B);
      Sub_004A21B4(P3, A);
    end;
  end;
  Sub_004A21B4(A, P0);
  Sub_004A21B4(B, P1);
  Sub_004A21B4(C, P2);
  Sub_004A21B4(D, P3);
end;

procedure Sub_0050EC38(var A, B, C, D: TAffineVector);
var
  R1, R2: Single;
  S1, S2, S3, S4, T1, T2, T3, T4, U1, U2, U3, U4: TAffineVector;
begin
  Sub_004A21B4(U1, A);
  Sub_004A21B4(U2, B);
  Sub_004A21B4(U3, C);
  Sub_004A21B4(U4, D);
  Sub_004A21B4(S1, A);
  Sub_004A21B4(S2, B);
  Sub_004A21B4(S3, C);
  Sub_004A21B4(S4, D);
  Sub_004A21B4(T1, Sub_004A368C(U1, 10000));
  Sub_004A21B4(T2, Sub_004A368C(U2, 10000));
  Sub_004A21B4(T3, Sub_004A368C(U3, 10000));
  Sub_004A21B4(T4, Sub_004A368C(U4, 10000));
  if Sub_0050DFF8(R1, R2, T1[0], T1[2], T3[0], T3[2], T2[0], T2[2], T4[0], T4[2]) then
  begin
    Sub_004A21B4(S1, A);
    Sub_004A21B4(S2, B);
    Sub_004A21B4(S3, C);
    Sub_004A21B4(S4, D);
  end
  else if Sub_0050DFF8(R1, R2, T1[0], T1[2], T2[0], T2[2], T3[0], T3[2], T4[0], T4[2]) then
  begin
    Sub_004A21B4(S1, A);
    Sub_004A21B4(S2, C);
    Sub_004A21B4(S3, B);
    Sub_004A21B4(S4, D);
  end
  else if Sub_0050DFF8(R1, R2, T1[0], T1[2], T4[0], T4[2], T2[0], T2[2], T3[0], T3[2]) then
  begin
    Sub_004A21B4(S1, A);
    Sub_004A21B4(S2, B);
    Sub_004A21B4(S3, D);
    Sub_004A21B4(S4, C);
  end;
  Sub_004A21B4(A, S1);
  Sub_004A21B4(B, S2);
  Sub_004A21B4(C, S3);
  Sub_004A21B4(D, S4);
  A[1] := 0;
  B[1] := 0;
  C[1] := 0;
  D[1] := 0;
end;

function Sub_0050EE6C(A, B, C, D: TAffineVector): Single;
begin
  Sub_0050EC38(A, B, C, D);
  Result := Sub_004A6D20(A, B, C) + Sub_004A6D20(A, C, D);
end;

function Sub_0050EEDC(A, B, C, D: TAffineVector; X, Y: Single): Single;
var
  L: TAffineVector;
  S: Single;
  E: Extended;
begin
  L := Sub_004A2188(X, 0, Y);
  { the original keeps the partial sums in 80-bit temporaries (0x50EF38, 0x50EF4F); only the result is a Single }
  S := Sub_004A6D20(L, A, B);
  E := Sub_004A6D20(L, B, C) + S;
  E := E + Sub_004A6D20(L, C, D);
  Result := E + Sub_004A6D20(L, D, A);
end;

function Sub_0050EF78(A, B, C, D: TAffineVector; X, Y: Single): LongInt;
var
  S1, S2, S3: Single;
  V1, V2, V3, V4, V5: TAffineVector;
begin
  V1 := Sub_004A2188(A[0], 0, A[2]);
  V2 := Sub_004A2188(B[0], 0, B[2]);
  V3 := Sub_004A2188(C[0], 0, C[2]);
  V4 := Sub_004A2188(D[0], 0, D[2]);
  V5 := Sub_004A2188(X, 0, Y);
  if Sub_004A3858(V5, V1) or Sub_004A3858(V5, V2) or Sub_004A3858(V5, V3) or Sub_004A3858(V5, V4) then
    Result := 2
  else
  begin
    Sub_0050EC38(V1, V2, V3, V4);
    S1 := Sub_0050EE6C(V1, V2, V3, V4);
    S2 := Sub_0050EEDC(V1, V2, V3, V4, X, Y);
    S3 := Abs(S1 - S2);
    if S3 / S1 < 0.0001 then Result := 1 else Result := 0;
  end;
end;

procedure Sub_0050F0BC(var Q: TXQuadrangle; const P: TXQuadrangle);
var
  T, W: TXQuadrangle;
  I: Integer;
begin
  for I := 0 to 3 do
    Sub_004A21B4(W[I], Sub_004A368C(Q[I], 10000));
  if NotTrue(Sub_004A3528(Sub_004A2A60(Sub_004A2504(P[0], P[1]), Sub_004A2504(P[0], P[2])),
    Sub_004A2A60(Sub_004A2504(W[0], W[1]), Sub_004A2504(W[0], W[2]))) >= 0) then     { 50F189, jae }
  begin
    T := Q;
    Q[0] := T[0]; Q[1] := T[3]; Q[2] := T[2]; Q[3] := T[1];
    T := W;
    W[0] := T[0]; W[1] := T[3]; W[2] := T[2]; W[3] := T[1];
  end;
  if NotTrue(Abs(Sub_004A3528(Sub_004A2504(P[0], P[1]), Sub_004A2504(W[0], W[1])) - 1) <= 0.01) then  { 50F2B2 }
  begin
    T := Q;
    Q[0] := T[1]; Q[1] := T[2]; Q[2] := T[3]; Q[3] := T[0];
    T := W;
    W[0] := T[1]; W[1] := T[2]; W[2] := T[3]; W[3] := T[0];
  end;
  if NotTrue(Sub_004A3528(Sub_004A2504(P[2], Sub_004A597C(P[2], P[0], Sub_004A2504(P[0], P[1]))),
    Sub_004A2504(W[2], Sub_004A597C(W[2], W[0], Sub_004A2504(W[0], W[1])))) >= 0) then     { 50F421, jae }
  begin
    T := Q;
    Q[0] := T[2]; Q[1] := T[3]; Q[2] := T[0]; Q[3] := T[1];
    T := W;
    W[0] := T[2]; W[1] := T[3]; W[2] := T[0]; W[3] := T[1];
  end;
end;

procedure Sub_0050F524(var Q, P: TXQuadrangle);
var
  S, D1, D2, D3, D4, S2, S3: Single;
  T, N0, N1, N2, N3: TAffineVector;
  A, B: TXQuadrangle;
  K, I: Integer;
begin
  Sub_0050E6D4(Q, A);
  Sub_0050E6D4(P, B);
  for K := 0 to 3 do
  begin
    S := Sub_004A3528(Sub_004A2504(B[0], B[1]), Sub_004A2504(B[2], B[3]));
    if NotTrue(Abs(S) <= 0.9999999999) then  { 50F5AC }
    begin
      S := Sub_004A3528(Sub_004A2504(A[0], A[1]), Sub_004A2504(A[2], A[3]));
      if S < -0.9999999999 then
      begin
        N0 := Sub_004A2504(B[0], B[1]);
        T := Sub_004A2188(N0[2], N0[1], N0[0]);
        N0 := Sub_004A2338(N0, T);
        N1 := Sub_004A2504(B[0], B[1]);
        T := Sub_004A2188(N1[2], N1[1], N1[0]);
        N1 := Sub_004A2338(N1, T);
        S := Sub_004A3528(Sub_004A2504(A[0], A[1]), Sub_004A2504(B[0], B[1]));
        if NotTrue(Abs(S) <= 0.99) then  { 50F71E }
        begin
          N0 := Sub_004A2A60(Sub_004A2504(A[0], B[0]), Sub_004A2504(B[1], B[0]));
          N1 := Sub_004A2A60(Sub_004A2504(A[2], B[0]), Sub_004A2504(B[1], B[0]));
          N2 := Sub_004A2A60(Sub_004A2504(A[0], B[2]), Sub_004A2504(B[3], B[2]));
          N3 := Sub_004A2A60(Sub_004A2504(A[2], B[2]), Sub_004A2504(B[3], B[2]));
          Sub_004A35D4(N0, 1000);
          Sub_004A35D4(N1, 1000);
          Sub_004A35D4(N2, 1000);
          Sub_004A35D4(N3, 1000);
          D1 := Sub_004A59E8(A[0], B[0], Sub_004A2504(B[0], B[1]));
          D2 := Sub_004A59E8(A[2], B[0], Sub_004A2504(B[0], B[1]));
          D3 := Sub_004A59E8(A[0], B[2], Sub_004A2504(B[2], B[3]));
          D4 := Sub_004A59E8(A[2], B[2], Sub_004A2504(B[2], B[3]));
          S := Sub_004A3528(N0, N1);
          S2 := Sub_004A3528(N2, N3);
          if (S > 0) and (S2 > 0) then
          begin
            S3 := Sub_004A3528(N0, N2);
            if NotTrue(S3 >= 0) then  { 50F9C3 }
            begin
              if NotTrue(D3 >= D1) and NotTrue(D3 >= D4) then Exit;  { 50F9D0, 50F9DD }
              if NotTrue(D1 >= D3) and (D1 > D2) then Exit;  { 50F9EE }
            end
            else if NotTrue(D1 >= D2) and NotTrue(D4 >= D3) then Exit;  { 50FA15, 50FA26 }
          end
          else if NotTrue(S >= 0) and (S2 > 0) then  { 50FA3A }
          begin
            if NotTrue(D4 >= D3) then Exit;  { 50FA56 }
          end
          else if (S > 0) and NotTrue(S2 >= 0) then  { 50FA79 }
          begin
            if NotTrue(D1 >= D2) then Exit;  { 50FA86 }
          end
          else if NotTrue(D1 >= D3) then Exit;  { 50FA99 }
        end;
      end;
    end;
    T := A[0];
    for I := 0 to 3 do A[I] := A[(I + 1) mod 4];
    A[3] := T;
    T := Q[0];
    for I := 0 to 3 do Q[I] := Q[(I + 1) mod 4];
    Q[3] := T;
  end;
end;

function Sub_0050FBA0(Value, Minimum, Maximum: LongInt): Boolean;
begin
  if (Minimum > Maximum) or (Minimum > Value) or (Value > Maximum) then Result := False else Result := True;
end;

function Sub_0050FBB4(Value, Minimum, Maximum: Single): Boolean;
begin
  { fcomp, ja: NaN counts as below or equal }
  if (Minimum > Maximum) or (Minimum > Value) or (Value > Maximum) then
    Result := False
  else
    Result := True;
end;

function Sub_0050FBE4(A, B: LongInt; X, Y: Single): Single;
begin
  Result := Sqr(A) * X + Sqr(B) * Y;
end;

function Sub_0050FC1C(B: Byte): Boolean;
begin
  if B <> 0 then Result := True else Result := False;
end;

function Sub_0050FC28(B: Byte): Boolean;
begin
  if B = 0 then Result := True else Result := False;
end;

procedure Sub_0050FC34(var V: TVector2f; const W: TVector2f);
begin
  V[0] := W[0];
  V[1] := W[1];
end;

procedure Sub_0050FC40(var V: TVector2f; const W: TVector2f);
begin
  V[0] := V[0] + W[0];
  V[1] := V[1] + W[1];
end;

function Sub_0050FC54(const V, W: TVector2f): TVector2f;
begin
  Sub_0050FC34(Result, V);
  Sub_0050FC40(Result, W);
end;

procedure Sub_0050FC70(var V: TVector2f; const W: TVector2f);
begin
  V[0] := V[0] - W[0];
  V[1] := V[1] - W[1];
end;

function Sub_0050FC84(const V, W: TVector2f): TVector2f;
begin
  Sub_0050FC34(Result, V);
  Sub_0050FC70(Result, W);
end;

procedure Sub_0050FCA0(var V: TVector2f; Factor: Single);
begin
  V[0] := V[0] * Factor;
  V[1] := V[1] * Factor;
end;

function Sub_0050FCBC(const V: TVector2f; Factor: Single): TVector2f;
begin
  Sub_0050FC34(Result, V);
  Sub_0050FCA0(Result, Factor);
end;

function Sub_0050FCDC(const V, W: TVector2f): Single;
begin
  Result := V[0] * W[0] + V[1] * W[1];
end;

function Sub_0050FCF4(const V: TVector2f): Single;
begin
  Result := Sub_0050FCDC(V, V);
end;

function Sub_0050FD08(const A, B: TAffineVector; Epsilon: Single): Boolean;
begin
  { fcomp, jae: NaN counts as below }
  if (Abs(A[0] - B[0]) >= Epsilon) or (Abs(A[1] - B[1]) >= Epsilon) or (Abs(A[2] - B[2]) >= Epsilon) then
    Result := False
  else
    Result := True;
end;

function Sub_0050FD4C(const A, B: TAffineVector): Boolean;
begin
  Result := (Abs(A[0] - B[0]) < 0.00001) and (Abs(A[1] - B[1]) < 0.00001) and (Abs(A[2] - B[2]) < 0.00001);
end;

function Sub_0050FDA8(A, B, C, D: ShortInt): TMatrix2L;
var
  V: TMatrix2L;
begin
  V[0, 0] := A;
  V[0, 1] := B;
  V[1, 0] := C;
  V[1, 1] := D;
  Result := V;
end;

function Sub_0050FDE0(A, B: TMatrix2B): Boolean;
begin
  if ((A[0, 0] <> B[0, 0]) and (A[0, 0] <> 0)) or ((A[0, 1] <> B[0, 1]) and (A[0, 1] <> 0)) or
     ((A[1, 0] <> B[1, 0]) and (A[1, 0] <> 0)) or ((A[1, 1] <> B[1, 1]) and (A[1, 1] <> 0)) then
    Result := False
  else
    Result := True;
end;

function Sub_0050FE30(Value: TMatrix2B): LongInt;
begin
  Result := 0;
  if Value[0, 0] <> 0 then Inc(Result);
  if Value[0, 1] <> 0 then Inc(Result);
  if Value[1, 0] <> 0 then Inc(Result);
  if Value[1, 1] <> 0 then Inc(Result);
end;

function Sub_0050FE58(A, B: TMatrix2B): TMatrix2B;
begin
  if Byte(Sub_0050FE30(A)) > Byte(Sub_0050FE30(B)) then Result := A else Result := B;
end;

function Sub_0050FE94(A, B: TMatrix2B): TMatrix2B;
begin
  if Byte(Sub_0050FE30(A)) < Byte(Sub_0050FE30(B)) then Result := A else Result := B;
end;

procedure Sub_0050FED0(var Q: TXQuadrangle);
var
  I: Integer;
  T: Single;
begin
  for I := 0 to 3 do
  begin
    T := Q[I][1];
    Q[I][1] := Q[I][2];
    Q[I][2] := T;
  end;
end;

function Sub_0050FEF4(X, Y: Single; const R: TXFloatRect): Boolean;
begin
  Result := (X <= R.Right) and (X >= R.Left) and (Y <= R.Bottom) and (Y >= R.Top);
end;

function Sub_0050FF30(const A, B: TXFloatRect): Boolean;
begin
  { 50FF3A, 50FF45, 50FF4F, 50FF5A }
  Result := NotTrue(A.Left > B.Right) and NotTrue(A.Top > B.Bottom) and NotTrue(B.Left > A.Right) and
    NotTrue(B.Top > A.Bottom);
end;

function Sub_0050FF64(X, Z, Radius: Single; const R: TXFloatRect): Boolean;
var
  D: Single;
  P: TAffineVector;
  Q: TXQuadrangle;
  I: Integer;
begin
  Result := False;
  Sub_004A21B4(P, NullHmgPoint);
  P[0] := X;
  P[2] := Z;
  for I := 0 to 3 do
    Sub_004A21B4(Q[I], NullHmgPoint);
  Q[0][0] := R.Left; Q[0][2] := R.Top;
  Q[1][0] := R.Right; Q[1][2] := R.Top;
  Q[2][0] := R.Right; Q[2][2] := R.Bottom;
  Q[3][0] := R.Left; Q[3][2] := R.Bottom;
  if Sub_0050EF78(Q[0], Q[1], Q[2], Q[3], X, Z) = 1 then
    Result := True;
  if not Result then
    for I := 0 to 3 do
    begin
      D := Sub_004A5AD4(P, Q[I], Q[(I + 1) mod 4]);
      if NotTrue(D >= Radius) then       { 51002D }
      begin
        Result := True;
        Break;
      end;
    end;
end;

function Sub_0051004C(X1, Y1, R1, X2, Y2, R2: Single): Boolean;
begin
  Result := NotTrue(Sqr(X2 - X1) + Sqr(Y2 - Y1) > Sqr(R2 + R1));       { 51007F, setbe }
end;

function Sub_00510088(const A, B: array of TAffineVector): Single;
var
  I, J: Integer;
  T: Single;
begin
  Result := 3.4E38;
  if Sub_0050EF78(A[0], A[1], A[2], A[3], B[0][0], B[0][2]) = 1 then
  begin
    Result := 0;
    Exit;
  end;
  if Sub_0050EF78(B[0], B[1], B[2], B[3], A[0][0], A[0][2]) = 1 then
  begin
    Result := 0;
    Exit;
  end;
  for I := 0 to 3 do
    for J := 0 to 3 do
    begin
      T := Sub_004A5D98(A[I], A[(I + 1) mod 4], B[J], B[(J + 1) mod 4]);
      if NotTrue(T >= Result) then Result := T;  { 510165 }
    end;
end;

function Sub_00510190(const Q: array of TAffineVector; X, Y: Single): Single;
var
  D: Single;
  V: TAffineVector;
  I: Integer;
begin
  if Sub_0050EF78(Q[0], Q[1], Q[2], Q[3], X, Y) = 1 then
    Result := 0
  else
  begin
    Result := 3.4E38;
    V := Sub_004A2144(X, 0, Y);
    for I := 0 to 3 do
    begin
      D := Sub_004A5AD4(V, Q[I], Q[(I + 1) mod 4]);
      if NotTrue(D >= Result) then Result := D;  { 510203 }
    end;
  end;
end;

function Sub_00510220(const A, B: array of TAffineVector): Boolean;
var
  I, J: Integer;
  D: Single;
begin
  Result := False;
  if Sub_0050EF78(A[0], A[1], A[2], A[3], B[0][0], B[0][2]) = 1 then
    Result := True
  else if Sub_0050EF78(B[0], B[1], B[2], B[3], A[0][0], A[0][2]) = 1 then
    Result := True
  else
    for I := 0 to 3 do
      for J := 0 to 3 do
      begin
        D := Sub_004A5D98(A[I], A[(I + 1) mod 4], B[J], B[(J + 1) mod 4]);
        if NotTrue(D >= cXMathEpsilon) then  { 5102FA }
        begin
          Result := True;
          Exit;
        end;
      end;
end;

function Sub_00510324(const Q: array of TAffineVector; A, B: TAffineVector): Single;
var
  D: Single;
  I: Integer;
begin
  Result := 3.4e38;
  if Sub_0050EF78(Q[0], Q[1], Q[2], Q[3], A[0], A[2]) = 1 then
    Result := 0
  else if Sub_0050EF78(Q[0], Q[1], Q[2], Q[3], B[0], B[2]) = 1 then
    Result := 0
  else
    for I := 0 to 3 do
    begin
      D := Sub_004A5D98(Q[I], Q[(I + 1) mod 4], A, B);
      if NotTrue(D >= Result) then Result := D;  { 5103C3 }
    end;
end;

function Sub_005103E0(const A, B: TAffineVector): Single;
begin
  Result := Sqrt(Sqr(A[0] - B[0]) + Sqr(A[2] - B[2]));
end;

function Sub_00510414(const Position, Direction: TAffineVector; Angle: Single;
  const Point: TAffineVector): Boolean;
var
  V: TAffineVector;
  D: Single;
begin
  V := Sub_004A2504(Point, Position);
  D := Sub_004A3528(Direction, V);
  if D7Cos(Sub_004A64E4(Angle)) > D then Result := False else Result := True;
end;

function Sub_00510464(Angle: Single): TAffineVector;
begin
  Result := Sub_004A2188(D7Cos(Sub_004A64B8(Angle + 90)), 0, -D7Sin(Sub_004A64B8(Angle + 90)));
end;

procedure Sub_005104C0(const A, B: TVector; var R: TVector);
var
  S: Single;
begin
  R[0] := B[0] - A[0];
  R[1] := B[1] - A[1];
  R[2] := B[2] - A[2];
  S := Sub_004A6934(R[0] * R[0] + R[1] * R[1] + R[2] * R[2]);
  R[0] := R[0] * S;
  R[1] := R[1] * S;
  R[2] := R[2] * S;
  R[3] := 0;
end;

function Sub_00510528(const A, B: TAffineVector): TAffineVector;
var
  Factor: Single;
begin
  Result[0] := B[0] - A[0];
  Result[1] := B[1] - A[1];
  Result[2] := B[2] - A[2];
  Factor := Sub_004A6934(Result[0] * Result[0] + Result[1] * Result[1] + Result[2] * Result[2]);
  Result[0] := Result[0] * Factor;
  Result[1] := Result[1] * Factor;
  Result[2] := Result[2] * Factor;
end;

procedure Sub_0051058C(const A, B: TAffineVector; var R: TAffineVector);
var
  S: Single;
begin
  R[0] := A[0] - B[0];
  R[1] := A[1] - B[1];
  R[2] := A[2] - B[2];
  S := Sub_004A6934(R[0] * R[0] + R[1] * R[1] + R[2] * R[2]);
  R[0] := R[0] * S;
  R[1] := R[1] * S;
  R[2] := R[2] * S;
end;

function Sub_005105F0(const V: TAffineVector): Single;
var
  Z, R: TAffineVector;
begin
  Z := ZVector;
  Result := Sub_004A6520(Sub_004A67B8(Sub_004A3528(Z, V)));
  R := Sub_004A2A60(V, Z);
  if R[1] > 0 then
    Result := 360 - Result;
end;

procedure Sub_00510674(var V: TAffineVector; Angle: Single);
var
  L: Single;
begin
  L := Sub_004A64E4(Angle);
  V := Sub_004A2188(D7Sin(L), 0, D7Cos(L));
end;

function Sub_005106B4(R1, R2: Single): LongInt;
var
  L4, L8, LC: Single;
begin
  L4 := R2 / (R1 + R2);
  L8 := 1.0 - Sqr(L4) * 2.0;
  LC := Sub_004A67B8(L8);
  Result := Sub_004A6AA0(Extended(6.283185307179586477) / LC);
end;

function Sub_00510718(var Y1, X1, Y2: Single; P20, P1C, P18, P14, P10, P0C: Single; var X2: Single): Boolean;
var
  A8, AC, A10, A14, A18, A1C: Single;
begin
  { PORT: the original never assigns the result (an uninitialised stack byte is returned) }
  Result := False;
  A14 := Sqrt(Sqr(P20 - P14) + Sqr(P1C - P10));
  if (P18 + P0C > A14) and (Abs(P18 - P0C) < A14) then
  begin
    if Abs(P20 - P14) > cXMathEpsilon then
    begin
      A18 := (P1C - P10) * -2.0;
      A1C := Sqr(P20) - Sqr(P14) + Sqr(P1C) - Sqr(P10) + Sqr(P0C) - Sqr(P18);
      A18 := A18 / ((P20 - P14) * 2.0);
      A1C := A1C / ((P20 - P14) * 2.0);
      A8 := Sqr(A18) + 1.0;
      AC := 2.0 * A18 * (A1C - P20) - 2.0 * P1C;
      A10 := Sqr(A1C - P20) + Sqr(P1C) - Sqr(P18);
      X1 := (Sqrt(Sqr(AC) - 4.0 * A8 * A10) + -AC) / (2.0 * A8);
      Y1 := A18 * X1 + A1C;
      X2 := (-AC - Sqrt(Sqr(AC) - 4.0 * A8 * A10)) / (2.0 * A8);
      Y2 := A18 * X2 + A1C;
    end
    else if Abs(P1C - P10) > cXMathEpsilon then
    begin
      X1 := Sqr(P18) - Sqr(P0C) - Sqr(P1C) + Sqr(P10);
      X1 := X1 / ((P1C - P10) * -2.0);
      X2 := X1;
      Y1 := Sqrt(Sqr(P18) - Sqr(X1 - P1C)) + P20;
      Y2 := P20 - Sqrt(Sqr(P18) - Sqr(X1 - P1C));
    end;
  end;
end;

function Sub_0051098C(X1, Y1, R1, X2, Y2, R2: Single): Boolean;
var
  L: Single;
begin
  L := Sqrt(Sqr(X1 - X2) + Sqr(Y1 - Y2));
  Result := (R1 + R2 > L) and (Abs(R1 - R2) < L);
end;

function Sub_005109DC(X1, Y1, R1, X2, Y2, R2: Single): Boolean;
var
  D: Single;
begin
  D := Sqrt(Sqr(X1 - X2) + Sqr(Y1 - Y2));
  Result := NotTrue(D + R2 >= R1);  { 510A0D }
end;

function Sub_00510A18(X1, Y1, R, X2, Y2: Single): Boolean;
begin
  Result := NotTrue(Sqrt(Sqr(X1 - X2) + Sqr(Y1 - Y2)) >= R);  { 510A3F }
end;

function Sub_00510A48(List: TAffineVectorList; const P: TAffineVector): Boolean;
var
  X, Z: Single;
  I, J: Integer;
begin
  Result := False;
  X := P[0];
  Z := P[2];
  for I := List.FCount - 1 downto 0 do
  begin
    J := (I + 1) mod List.FCount;
    if (((List.Sub_004A9D98(I)[2] <= Z) and (List.Sub_004A9D98(J)[2] > Z)) or
        ((List.Sub_004A9D98(J)[2] <= Z) and (List.Sub_004A9D98(I)[2] > Z))) and
       ((KeepExt(List.Sub_004A9D98(J)[0]) - List.Sub_004A9D98(I)[0]) * (KeepExt(Z) - List.Sub_004A9D98(I)[2]) /
        (KeepExt(List.Sub_004A9D98(J)[2]) - List.Sub_004A9D98(I)[2]) + List.Sub_004A9D98(I)[0] > X) then
      Result := not Result;
  end;
end;

function Sub_00510BBC(const A, B: TAffineVector): Single;
var
  Cosine, Sine: Single;
  NA, NB, Cross: TAffineVector;
begin
  NA := Sub_004A3308(A);
  NB := Sub_004A3308(B);
  Cosine := Sub_004A3528(NA, NB);
  Cross := Sub_004A2A60(NA, NB);
  Sine := Sub_004A31FC(Cross);
  Result := Sub_0050DBF0(Sine, Cosine);
  Cross := Sub_004A2A60(NA, NB);
  if Cross[1] > 0 then
    Result := -Result;
  Result := Sub_004A6520(Result);
end;

{ the result is the one of the line intersection (AL of 0x50E24C passes through, 0x510D5E) }
function Sub_00510C60(var X, Y: Single; X1, Y1, X2, Y2, X3, Y3: Single): Boolean;
var
  V1, V2, V3, V4, V5, V6, V7: TAffineVector;
begin
  X := 0;
  Y := 0;
  V1 := Sub_004A2144(X1, 0, Y1);
  V2 := Sub_004A2144(X2, 0, Y2);
  V3 := Sub_004A2144(X3, 0, Y3);
  V4 := Sub_004A27D0(V1, V2, 0.5, 0.5);
  V5 := Sub_004A27D0(V1, V3, 0.5, 0.5);
  V6 := Sub_004A2504(V2, V1);
  V7 := Sub_004A2504(V3, V1);
  Sub_004A328C(V6);
  Sub_004A328C(V7);
  Sub_004A3B9C(V6, Pi / 2);
  Sub_004A3B9C(V7, Pi / 2);
  Result := Sub_0050E24C(X, Y, V4[0], V4[2], V4[0] + V6[0], V4[2] + V6[2], V5[0], V5[2], V5[0] + V7[0], V5[2] + V7[2]);
end;

{ the result is the one of the line intersection (0x510E3A) }
function Sub_00510D6C(var X, Y: Single; X1, Y1, X2, Y2, X3, Y3: Single): Boolean;
var
  V1, V2, V3, D1, D2: TAffineVector;
begin
  X := 0;
  Y := 0;
  V1 := Sub_004A2144(X1, 0, Y1);
  V2 := Sub_004A2144(X2, 0, Y2);
  V3 := Sub_004A2144(X3, 0, Y3);
  D1 := Sub_004A2504(V1, V2);
  D2 := Sub_004A2504(V3, V2);
  Sub_004A328C(D1);
  Sub_004A328C(D2);
  Sub_004A3B9C(D1, 1.5707963705062866);
  Sub_004A3B9C(D2, 1.5707963705062866);
  Result := Sub_0050E24C(X, Y, V1[0], V1[2], V1[0] + D1[0], V1[2] + D1[2], V3[0], V3[2], V3[0] + D2[0], V3[2] + D2[2]);
end;

end.
