unit TestDiffFindings;
{ Differences between the port and the original found by the differential harness (port/tests/OC3Diff.lpr,
  python tools/port/build.py --diff). The expected bit patterns are the results of the original routines on the
  same inputs, called in-process by the harness under the game's control word $1372. }

{$I oc3.inc}

interface

uses
  Classes, SysUtils, Math, fpcunit, testregistry, OSWVectorTypes, OSWGeometry, XMath, D7Math;

type
  TTestDiffFindings = class(TTestCase)
  private
    FSavedCW: Word;
  protected
    procedure SetUp; override;
    procedure TearDown; override;
  published
    procedure TestDetIsNotRoundedToSingle;
    procedure TestLinesIntersectionLastBits;
    procedure TestLineIntersectionLastBits;
    procedure TestQuadrangleAreaFromPointSums;
    procedure TestD7SinCosOutOfRange;
    procedure TestDirectionOfHugeAngle;
    procedure TestRndIntKeepsSignOfZero;
    procedure TestDeterminantPartialSums;
    procedure TestQuaternionMagnitudeAndMatrix;
    procedure TestSlerpLastBits;
    procedure TestSinCosRadiusOutOfRange;
    procedure TestRoundToIntOutOfRangeRaises;
    procedure TestUnscaleMatrixOrder;
    procedure TestDivModQuotientOverflow;
    procedure TestEulerNaNRaises;
  end;

implementation

function S(Bits: LongWord): Single;
begin
  Result := PSingle(@Bits)^;
end;

function Bits(X: Single): LongWord;
begin
  Result := PLongWord(@X)^;
end;

function ExtHex(const X: Extended): string;
var
  K: Integer;
begin
  Result := '';
  for K := 9 downto 0 do
    Result := Result + IntToHex(PByte(PAnsiChar(@X) + K)^, 2);
end;

procedure TTestDiffFindings.SetUp;
begin
  FSavedCW := Get8087CW;
  Set8087CW($1372);
end;

procedure TTestDiffFindings.TearDown;
begin
  Set8087CW(FSavedCW);
end;

{ XMath 0x50DFE0 (FLD; FMUL; FLD; FMUL; FSUBP; RET) leaves the 80-bit difference in ST0: its callers divide by it
  or store it themselves. The port returned a Single and rounded every determinant. }
procedure TTestDiffFindings.TestDetIsNotRoundedToSingle;
var
  E: Extended;
begin
  E := Sub_0050DFE0(S($00000000), S($42707099), S($C3BA7F0B), S($40A00000));
  AssertEquals('0 * 5 - 60.10995865 * -372.9925232', '400DAF29215ABD930000', ExtHex(E));
end;

{ 0x50E24C: T = Det(...) / D in 80 bits, then stored as Single (the result of the original for these inputs) }
procedure TTestDiffFindings.TestLinesIntersectionLastBits;
var
  X, Y: Single;
begin
  X := -7;
  Y := -9;
  AssertTrue(Sub_0050E24C(X, Y, S($C3F72FA2), S($BFE64625), S($BFB341DA), S($BF069710), S($3D06009C), S($40A00000),
    S($BF82BB62), S($C1D77772)));
  AssertEquals('X', IntToHex($BE19297A, 8), IntToHex(Bits(X), 8));
  AssertEquals('Y', IntToHex($BF05C34D, 8), IntToHex(Bits(Y), 8));
end;

{ 0x50DFF8: the same determinant in the segment intersection (the result of the original; the port gave
  C0B44EFC / 431FD83A) }
procedure TTestDiffFindings.TestLineIntersectionLastBits;
var
  X, Y: Single;
begin
  X := -7;
  Y := -9;
  AssertTrue(Sub_0050DFF8(X, Y, S($C44DEA6F), S($C3D55FB2), S($447824D6), S($445AE913), S($C0A00000), S($C3EEE3D7),
    S($C0C00000), S($4403BB55)));
  AssertEquals('X', IntToHex($C0B44E8B, 8), IntToHex(Bits(X), 8));
  AssertEquals('Y', IntToHex($431FD83D, 8), IntToHex(Bits(Y), 8));
end;

function V(X, Y, Z: LongWord): TAffineVector;
begin
  Result[0] := S(X);
  Result[1] := S(Y);
  Result[2] := S(Z);
end;

{ 0x50EEDC: the four triangle areas are added in 80 bits (0x50EF38 / 0x50EF4F); the port rounded the partial sums
  to Single and gave 496B7913 }
procedure TTestDiffFindings.TestQuadrangleAreaFromPointSums;
var
  R: Single;
begin
  R := Sub_0050EEDC(V($C43F97CB, $BDB002F4, $BFA4A82E), V($C1000000, $C3F3DC72, $C4157960),
    V($C43DA788, $3F800000, $C0C00000), V($444AA22C, $40C00000, $BF07DB63), S($43EF7BFE), S($C0E00000));
  AssertEquals(IntToHex($496B7914, 8), IntToHex(Bits(R), 8));
end;

{ System.@SIN 0x40342C / @COS 0x403404: FSIN / FCOS leave an argument out of range (C2) in ST0; Delphi 7 gives 0 }
procedure TTestDiffFindings.TestD7SinCosOutOfRange;
begin
  AssertTrue('sin 1e30', D7Sin(1E30) = 0);
  AssertTrue('cos -1e30', D7Cos(-1E30) = 0);
  AssertTrue('sin 0.5', D7Sin(0.5) = System.Sin(Extended(0.5)));
  AssertTrue('cos 2', D7Cos(2.0) = System.Cos(Extended(2.0)));
end;

{ XMath 0x510464 (@COS / @SIN of the angle in radians): an angle of -3E37 degrees is out of the x87 range, the
  original gives (0, 0, -0); the port returned the argument itself }
procedure TTestDiffFindings.TestDirectionOfHugeAngle;
var
  R: TAffineVector;
begin
  R := Sub_00510464(S($FDB3B156));
  AssertEquals('X', '00000000', IntToHex(Bits(R[0]), 8));
  AssertEquals('Z', '80000000', IntToHex(Bits(R[2]), 8));
end;

{ OSWGeometry 0x4A69CC: FLD; FRNDINT keeps the sign of a zero result; Round gave +0 }
procedure TTestDiffFindings.TestRndIntKeepsSignOfZero;
var
  R: Single;
begin
  R := Sub_004A69CC(S($80000001));
  AssertEquals('-denormal', '80000000', IntToHex(Bits(R), 8));
  R := Sub_004A69CC(-0.3);
  AssertEquals('-0.3', '80000000', IntToHex(Bits(R), 8));
  R := Sub_004A69CC(2.5);
  AssertEquals('2.5 (to even)', IntToHex(Bits(2), 8), IntToHex(Bits(R), 8));
end;

{ 0x4A4B7C: the four cofactor products are summed in 80-bit temporaries; the port's Single expression spilled
  them as Singles and gave 595222D3 (the matrix is the one the harness built from these 16 inputs) }
procedure TTestDiffFindings.TestDeterminantPartialSums;
const
  F: array[0..15] of LongWord = ($C3489791, $BFA76166, $3FAC4F02, $3FC309B6, $CB184D28, $C412E2A1, $45077BD6,
    $431CE437, $BF8CA523, $BFF71D03, $444CF06A, $C3AE5849, $C4155288, $C4063852, $446E2E40, $44650F35);
var
  M: TMatrix;
  K: Integer;
begin
  for K := 0 to 15 do
    M[K div 4][K mod 4] := S(F[(K * 7) mod 16]);
  AssertEquals('595222D2', IntToHex(Bits(Sub_004A4B7C(M)), 8));
end;

{ 0x4A5DE8 stores the norm of the imaginary part as a Single (0x4A5DF5) before adding RealPart^2; the
  normalisation inside the quaternion -> matrix conversion 0x4A5F08 depends on it }
procedure TTestDiffFindings.TestQuaternionMagnitudeAndMatrix;
var
  Q: TQuaternion;
  M: TMatrix;
begin
  Q.ImagPart[0] := S($C302E09C);
  Q.ImagPart[1] := S($44620D05);
  Q.ImagPart[2] := S($43DE7997);
  Q.RealPart := S($430EB6BC);
  M := Sub_004A5F08(Q);
  AssertEquals('M00', 'BF6DC4EC', IntToHex(Bits(M[0][0]), 8));
  AssertEquals('M01', 'BDD54DBD', IntToHex(Bits(M[0][1]), 8));
  AssertEquals('M02', 'BEB61BAA', IntToHex(Bits(M[0][2]), 8));
end;

{ 0x4A6FA4 (slerp, normalised by 0x4A5E10 at the end): the result of the original }
procedure TTestDiffFindings.TestSlerpLastBits;
var
  A, B, R: TQuaternion;
begin
  A.ImagPart[0] := S($3EAAAAAB);
  A.ImagPart[1] := S($42C80000);
  A.ImagPart[2] := S($007FFFFF);
  A.RealPart := S($BF800000);
  B.ImagPart[0] := S($C2C80000);
  B.ImagPart[1] := S($00000001);
  B.ImagPart[2] := S($00000001);
  B.RealPart := S($3F000000);
  R := Sub_004A6FA4(A, B, S($BF800000));
  AssertEquals('X', 'BEE3BE9D', IntToHex(Bits(R.ImagPart[0]), 8));
  AssertEquals('Y', '3F6545E7', IntToHex(Bits(R.ImagPart[1]), 8));
  AssertEquals('Z', '00012578', IntToHex(Bits(R.ImagPart[2]), 8));
  AssertEquals('W', 'BBDC1A26', IntToHex(Bits(R.RealPart), 8));
end;

{ 0x4A6644: FSINCOS leaves an argument out of its range in ST0, the original then stores Theta * Radius as the
  cosine (exceptions masked here: the stack fault of the second FMUL gives a NaN sine) }
procedure TTestDiffFindings.TestSinCosRadiusOutOfRange;
var
  Sn, Cs: Single;
begin
  Set8087CW($137F);
  Sub_004A6644(1E30, 2, Sn, Cs);
  Set8087CW($1372);
  AssertEquals('cosine', IntToHex(Bits(2E30), 8), IntToHex(Bits(Cs), 8));
  AssertTrue('sine', IsNan(Sn));
end;

{ 0x4A6A5C: FISTP of a value out of the Integer range raises the invalid operation under the game's control word
  (the port returned Low(Integer) silently); masked, the integer indefinite }
procedure TTestDiffFindings.TestRoundToIntOutOfRangeRaises;
var
  R: Integer;
  Raised: Boolean;
  X: Extended;
begin
  Raised := False;
  try
    R := Sub_004A6A5C(3E9);
    X := R;
    X := X * 2;
    if X = 0 then
      R := 1;
  except
    on EInvalidOp do
      Raised := True;
  end;
  Set8087CW($1372);
  AssertTrue('EInvalidOp', Raised);
  Set8087CW($137F);
  R := Sub_004A6A5C(3E9);
  Set8087CW($1372);
  AssertEquals(Low(Integer), R);
end;

{ 0x4A859C: the inverse-scale matrix is the left operand of the product (0x4A8605..0x4A8612: EAX = scale,
  EDX = M): the rows of M are divided by the scale. The port multiplied M * S and divided the columns. }
procedure TTestDiffFindings.TestUnscaleMatrixOrder;
var
  M, R: TMatrix;
  V: TAffineVector;
  I, J: Integer;
begin
  for I := 0 to 3 do
    for J := 0 to 3 do
      M[I][J] := I * 4 + J + 1;
  V[0] := 2;
  V[1] := 4;
  V[2] := 8;
  R := Sub_004A859C(M, V);
  AssertEquals('row 0 / 2', 0.5, R[0][0], 0);
  AssertEquals('row 0 / 2 (column scaling gave 0.5)', 1.0, R[0][1], 0);
  AssertEquals('row 1 / 4 (column scaling gave 0.875)', 1.75, R[1][2], 0);
  AssertEquals('row 2 / 8', 1.125, R[2][0], 0);
  AssertEquals('row 3 unchanged', 14, R[3][1], 0);
end;

{ 0x4A6F88: DIV BX of DX:AX; a quotient above $FFFF is the divide fault of the CPU (EIntOverflow), the port
  truncated it to a Word }
procedure TTestDiffFindings.TestDivModQuotientOverflow;
var
  D, R: Word;
  Raised: Boolean;
begin
  Sub_004A6F88(100, 7, D, R);
  AssertEquals('100 div 7', 14, D);
  AssertEquals('100 mod 7', 2, R);
  Sub_004A6F88($0005FFFF, 6, D, R);
  AssertEquals('$5FFFF div 6', $FFFF, D);
  AssertEquals('$5FFFF mod 6', 5, R);
  Raised := False;
  try
    Sub_004A6F88(1220667368, 6, D, R);
  except
    on EIntOverflow do
      Raised := True;
  end;
  AssertTrue('EIntOverflow', Raised);
end;

{ 0x4A61C8: the angles go through 0x4A65BC first (results dropped), so a NaN angle raises EInvalidOp under the
  game control word; the port returned a NaN quaternion }
procedure TTestDiffFindings.TestEulerNaNRaises;
var
  Raised: Boolean;
  Q: TQuaternion;
begin
  Q := Sub_004A61C8(0, 0, 0, eulXYZ);
  AssertEquals('identity real part', 1.0, Q.RealPart, 1e-6);
  Raised := False;
  try
    Q := Sub_004A61C8(NaN, 1, 2, eulXYZ);
  except
    on EInvalidOp do
      Raised := True;
  end;
  AssertTrue('EInvalidOp', Raised);
end;

initialization
  RegisterTest(TTestDiffFindings);
end.
