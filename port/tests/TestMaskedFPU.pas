unit TestMaskedFPU;
{ NaN under the control word of the running game ($127F: every x87 exception masked). Delphi 7 compares with fcomp /
  sahf / jb, jbe, je: NaN counts as below and as equal. Free Pascal answers False to every comparison with NaN but
  "<>", so a routine takes the other branch unless its condition is written in the direction of the original's jump.
  The expected values are those of cossacks_gog.exe (build.py --diff runs 434 routines under both control words). }

{$I oc3.inc}

interface

uses
  Classes, SysUtils, fpcunit, testregistry, OSWVectorTypes, OSWGeometry, XMath, XCollisionMask, XSpacePartition,
  XTerrainData, OSWScene, D7Val;

type
  TTestMaskedFPU = class(TTestCase)
  private
    FCW: Word;
    FNaN, FInf: Single;
  protected
    procedure SetUp; override;
    procedure TearDown; override;
  published
    procedure TestFloorAndCeil;
    procedure TestMinMaxClampSign;
    procedure TestSegmentOfNoLength;
    procedure TestSegmentDistance;
    procedure TestInvertMatrixOfNaN;
    procedure TestDecomposeAndSlerp;
    procedure TestRangesAndEquality;
    procedure TestLineIntersection;
    procedure TestCircleOfEqualPoints;
    procedure TestExponentOutOfRange;
    procedure TestSecondSeed;
    procedure TestSectorsAndBrush;
    procedure TestRayAlongAnEdge;
  end;

implementation

function IsNaN32(const X: Single): Boolean;
begin
  Result := (PLongWord(@X)^ and $7FFFFFFF) > $7F800000;
end;

{ a ray to a point on an edge of a box }
function RayHitsTestBox: Boolean;
const
  Bits: array[0..11] of LongWord = ($C0C00000, $BFFAFB03, $C0A00000, $4367BDA5, $4478A4E7, $3F2D808F,
    $C4303B65, $C1000000, $40000000, $C0C00000, $BFC2B5C5, $C0A00000);
var
  F: array[0..11] of Single absolute Bits;
  BB: THmgBoundingBox;
  K: Integer;
begin
  { the corners of each face in order around it; low and high in F[0..2] and F[3..5] }
  for K := 0 to 7 do
  begin
    if (K and 3) in [0, 3] then BB[K][0] := F[0] else BB[K][0] := F[3];
    if (K and 3) in [0, 1] then BB[K][1] := F[1] else BB[K][1] := F[4];
    if K < 4 then BB[K][2] := F[2] else BB[K][2] := F[5];
    BB[K][3] := 1;
  end;
  Result := XSpacePartition.Sub_004C5798(BB, Sub_004A2144(F[6], F[7], F[8]), Sub_004A2144(F[9], F[10], F[11]));
end;

procedure TTestMaskedFPU.SetUp;
begin
  FCW := Get8087CW;
  Set8087CW($127F);
  PLongWord(@FNaN)^ := $7FC00000;
  PLongWord(@FInf)^ := $7F800000;
end;

procedure TTestMaskedFPU.TearDown;
begin
  asm
    fnclex
  end;
  Set8087CW(FCW);
end;

procedure TTestMaskedFPU.TestFloorAndCeil;
begin
  AssertEquals('floor of NaN', MaxInt, Sub_004A6AA0(FNaN));
  AssertEquals('floor of infinity', MaxInt, Sub_004A6AA0(FInf));
  AssertEquals('ceil of NaN', -MaxInt, Sub_004A6A6C(FNaN));
  AssertEquals('floor of -1.5', -2, Sub_004A6AA0(-1.5));
  AssertEquals('floor of 1.5', 1, Sub_004A6AA0(1.5));
  AssertEquals('circles around a circle: arccos of a value out of range', MaxInt, XMath.Sub_005106B4(8, -825.978));
end;

procedure TTestMaskedFPU.TestMinMaxClampSign;
begin
  AssertEquals('clamp of NaN is the minimum', -1.0, Sub_004A6E64(FNaN, -1, 1));
  AssertEquals('at least, of NaN', 3.0, Sub_004A6EC8(FNaN, 3));
  AssertTrue('minimum, NaN first', IsNaN32(Sub_004A6B7C(FNaN, 1)));
  AssertEquals('minimum, NaN second', 1.0, Sub_004A6B7C(1, FNaN));
  AssertEquals('sign 0x84B0DC', -1.0, Sub_0084B0DC(FNaN));
  AssertEquals('sign 0x84B66C', -1.0, Sub_0084B66C(FNaN));
  AssertEquals('maximum of three', 115.0, Sub_004A6C5C(-2, FNaN, 115));
  AssertEquals('maximum of three, NaN last', -2.0, Sub_004A6C5C(-2, -1.5, FNaN));
end;

procedure TTestMaskedFPU.TestSegmentOfNoLength;
var
  R: TAffineVector;
begin
  R := Sub_004A5A20(Sub_004A2144(5, 6, 7), Sub_004A2144(1, 2, 3), Sub_004A2144(1, 2, 3));
  AssertEquals(1.0, R[0]);
  AssertEquals(2.0, R[1]);
  AssertEquals(3.0, R[2]);
end;

procedure TTestMaskedFPU.TestSegmentDistance;
begin
  { an overflow inside gives infinity - infinity; the original goes on with the ends of the segments }
  AssertFalse(IsNaN32(Sub_004A5D98(Sub_004A2144(-100, 16777215, -3.402823466E38), Sub_004A2144(0.3333333433, 0, -100),
    Sub_004A2144(-2, -1, 0), Sub_004A2144(0, 0, -100))));
end;

procedure TTestMaskedFPU.TestInvertMatrixOfNaN;
var
  M: TMatrix;
begin
  M := IdentityHmgMatrix;
  M[1][1] := FNaN;
  Sub_004A50B8(M);
  AssertTrue('the identity matrix', CompareMem(@M, @IdentityHmgMatrix, SizeOf(M)));
end;

procedure TTestMaskedFPU.TestDecomposeAndSlerp;
var
  M: TMatrix;
  T: TTransformations;
  A, B, Q: TQuaternion;
begin
  M := IdentityHmgMatrix;
  M[3][3] := FNaN;
  AssertFalse('a matrix with a NaN is not taken apart', Sub_004A5218(M, T));
  M := IdentityHmgMatrix;
  AssertTrue('the identity matrix is', Sub_004A5218(M, T));
  FillChar(A, SizeOf(A), 0);
  FillChar(B, SizeOf(B), 0);
  PSingle(@A)^ := 1;
  PSingle(@B)^ := 1;
  Q := Sub_004A6FA4(A, B, 0.5);
  AssertEquals('between two equal quaternions', 1.0, PSingle(@Q)^);
end;

procedure TTestMaskedFPU.TestRangesAndEquality;
begin
  AssertTrue('0x4A6B30', Sub_004A6B30(3, 2, FNaN));
  AssertTrue('0x50FBB4', XMath.Sub_0050FBB4(1, 0, FNaN));
  AssertFalse('0x50FBB4 out of the range', XMath.Sub_0050FBB4(1, 2, 3));
  AssertTrue('0x50FD08', XMath.Sub_0050FD08(Sub_004A2144(1, FNaN, 3), Sub_004A2144(1, 2, 3), 0.1));
  AssertFalse('0x50FD08 different', XMath.Sub_0050FD08(Sub_004A2144(1, FNaN, 3), Sub_004A2144(2, 2, 3), 0.1));
end;

procedure TTestMaskedFPU.TestLineIntersection;
var
  X, Y: Single;
begin
  X := 7;
  Y := 8;
  AssertTrue('a line of NaN is met', XMath.Sub_0050E24C(X, Y, 0, 0, FNaN, 1, 5, 5, 6, 9));
  AssertTrue('in NaN', IsNaN32(X) and IsNaN32(Y));
  X := 7;
  Y := 8;
  AssertFalse('parallel lines do not meet', XMath.Sub_0050E24C(X, Y, 0, 0, 1, 1, 5, 6, 6, 7));
  AssertEquals('X stays', 7.0, X);
end;

procedure TTestMaskedFPU.TestCircleOfEqualPoints;
var
  X, Y: Single;
begin
  AssertTrue('0x510C60', XMath.Sub_00510C60(X, Y, 1, 2, 1, 2, 5, 9));
  AssertTrue('0x510C60: NaN', IsNaN32(X) and IsNaN32(Y));
  AssertTrue('0x510D6C', XMath.Sub_00510D6C(X, Y, 1, 2, 1, 2, 5, 9));
  AssertTrue('0x510D6C: NaN', IsNaN32(X) and IsNaN32(Y));
end;

procedure TTestMaskedFPU.TestExponentOutOfRange;
var
  Code: Integer;
  V: Single;
begin
  V := D7ValExt('7E-2147483648', Code);
  AssertEquals(0, Code);
  AssertEquals('infinity', Integer($7F800000), PInteger(@V)^);
end;

{ found with 20000 inputs of another seed }
procedure TTestMaskedFPU.TestSecondSeed;
var
  A, B: TMatrix;
begin
  A := IdentityHmgMatrix;
  B := A;
  B[2][1] := FNaN;
  AssertTrue('NaN is equal in a matrix (0x4A3768)', Sub_004A3768(A, B));
  A[0][0] := FNaN;
  AssertTrue('0x4A5158', Sub_004A3768(IdentityHmgMatrix, Sub_004A5158(A)));
  AssertEquals('sign 0x4A6AF8', -1, Sub_004A6AF8(FNaN));
  AssertEquals('sign 0x84BC5C', -1.0, Sub_0084BC5C(FNaN));
  AssertEquals('power with the exponent NaN (0x4A6410)', 0.0, Sub_004A6410(3332629.5, FNaN));
end;

{ 0x4A6A6C cuts towards zero and adds one only below zero: 2.5 gives 2 }
procedure TTestMaskedFPU.TestSectorsAndBrush;
var
  P: TXSpacePartition;
begin
  AssertEquals('brush span of 3 (0x82DFC8)', 3, Sub_0082DFC8(3));
  AssertEquals('brush span of 4', 5, Sub_0082DFC8(4));
  P := TXSpacePartition.Create(nil);
  try
    P.SetDimensions(5, 8, 2, 2);
    AssertEquals('sectors of a width of 5 (0x8214D8)', 2, P.CountX);
    AssertEquals('sectors of a height of 8', 4, P.CountY);
  finally
    P.Free;
  end;
end;

{ a last-bit case: the length of the ray direction is not rounded to Single (0x4A32DA) }
procedure TTestMaskedFPU.TestRayAlongAnEdge;
begin
  AssertTrue(RayHitsTestBox);
end;

initialization
  RegisterTest(TTestMaskedFPU);
end.
