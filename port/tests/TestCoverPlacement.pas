unit TestCoverPlacement;
{ The ground cover sample placement of the terrain (nested routines 0x815BA0 / 0x8168A4 of the cover passes) and
  the vertex normals of the overlay debug grid (0x814770) had no bodies: no grass or bushes were drawn. These tests
  check the pure parts of the translation: the sample hash, the bilinear height, the mesh pick by frequency, the
  terrain triangle up vector and the overlay normal. }

{$I oc3.inc}

interface

uses
  Classes, SysUtils, fpcunit, testregistry, OSWVectorTypes, XCover, XHeightField;

type
  TTestCoverPlacement = class(TTestCase)
  published
    procedure TestSampleSeed;
    procedure TestSimpleJitterExactAngle;
    procedure TestBilinearCorners;
    procedure TestPickMeshByFrequency;
    procedure TestTriangleUpFlat;
    procedure TestTriangleUpSlope;
    procedure TestOverlayNormal;
  end;

implementation

const
  Eps = 1E-5;

procedure CheckVector(const Msg: String; X, Y, Z: Single; const V: TAffineVector);
begin
  TAssert.AssertEquals(Msg + ' x', X, V[0], Eps);
  TAssert.AssertEquals(Msg + ' y', Y, V[1], Eps);
  TAssert.AssertEquals(Msg + ' z', Z, V[2], Eps);
end;

procedure TTestCoverPlacement.TestSampleSeed;
begin
  { (X + 100) * (100 - Z) / (X + Z + 10) / 0.12 }
  AssertEquals(10000 / 10 / 0.12, CoverSampleSeed(0, 0), 1E-2);
  AssertEquals(110 * 90 / 30 / 0.12, CoverSampleSeed(10, 10), 1E-2);
  { X + Z = -10 divides by 10 instead of by zero }
  AssertEquals(95 * 105 / 10 / 0.12, CoverSampleSeed(-5, -5), 1E-2);
end;

procedure TTestCoverPlacement.TestSimpleJitterExactAngle;
var
  SX, SZ, Size, EX, EZ: Single;
  A, B: Integer;
  E: Extended;
begin
  { M + 1 = 17, I + 1000 = J + 1000 = 1001: the angle 17034017 is above 2^24 and odd, a Single would round it }
  A := 17 * 1001 * 1001;
  AssertTrue('not a Single', Single(A) <> A);
  CoverSimpleJitter(1, 1, 16, SX, SZ);
  B := Sqr(1001) * 17 + Sqr(1001);
  E := B;
  Size := Abs(Sin(E)) * 0.3 + 0.4;
  E := A;
  if Abs(Sin(E)) > 0.1 then
  begin
    EX := Abs(Sin(E)) * Size + 0.5;
    EZ := Cos(E) * Size + 0.5;
  end
  else
  begin
    EX := Abs(Sin(E + 0.21 * Pi)) * Size + 0.5;
    EZ := Cos(E + 0.21 * Pi) * Size + 0.5;
  end;
  AssertEquals('x', EX, SX, 0);
  AssertEquals('z', EZ, SZ, 0);
end;

procedure TTestCoverPlacement.TestBilinearCorners;
begin
  AssertEquals(1, CoverBilinear(1, 2, 3, 4, 0, 0), Eps);
  AssertEquals(2, CoverBilinear(1, 2, 3, 4, 1, 0), Eps);
  AssertEquals(3, CoverBilinear(1, 2, 3, 4, 1, 1), Eps);
  AssertEquals(4, CoverBilinear(1, 2, 3, 4, 0, 1), Eps);
  AssertEquals(2.5, CoverBilinear(1, 2, 3, 4, 0.5, 0.5), Eps);
end;

procedure TTestCoverPlacement.TestPickMeshByFrequency;
var
  Obj: TXCoverObj;
begin
  Obj := TXCoverObj.Create;
  try
    Obj.F8.Add(1);
    Obj.F8.Add(2);
    Obj.F8.Add(1);
    Obj.F34 := 4;
    AssertEquals(0, CoverPickMesh(Obj, 0));
    AssertEquals(0, CoverPickMesh(Obj, 0.2));
    AssertEquals(1, CoverPickMesh(Obj, 0.5));
    AssertEquals(1, CoverPickMesh(Obj, 0.75));
    AssertEquals(2, CoverPickMesh(Obj, 0.9));
    { a pick above the sum runs past the list (the caller takes mesh 0 then) }
    AssertEquals(3, CoverPickMesh(Obj, 1.5));
  finally
    Obj.Free;
  end;
end;

procedure TTestCoverPlacement.TestTriangleUpFlat;
begin
  { both triangles of a flat cell point up (local Z) }
  CheckVector('lower', 0, 0, 1, CoverTriangleUp(3.7, 5.2, 2, 2, 2, 2));
  CheckVector('upper', 0, 0, 1, CoverTriangleUp(3.2, 5.7, 2, 2, 2, 2));
  CheckVector('negative', 0, 0, 1, CoverTriangleUp(-3.7, -5.2, 1, 1, 1, 1));
end;

procedure TTestCoverPlacement.TestTriangleUpSlope;
var
  H: Single;
begin
  H := Sqrt(0.5);
  { lower triangle: the corners at X + 1 one higher than the corner at X }
  CheckVector('slope', -H, 0, H, CoverTriangleUp(0.7, 0.2, 1, 0, 1, 0));
end;

procedure TTestCoverPlacement.TestOverlayNormal;
var
  H: Single;
begin
  H := Sqrt(0.5);
  CheckVector('closed', 0, 0, 1, OverlayNormal(5, 9, 9, 9, 9, True, True, True, True, -1));
  CheckVector('flat', 0, 0, 1, OverlayNormal(5, 5, 5, 5, 5, False, False, False, False, 1));
  CheckVector('flat down', 0, 0, -1, OverlayNormal(5, 5, 5, 5, 5, False, False, False, False, -1));
  { rising to the left: (HL - Z + Z - HR) / 2 = 1 }
  CheckVector('slope', H, 0, H, OverlayNormal(5, 6, 4, 5, 5, False, False, False, False, 1));
  { one side closed: only the open neighbour counts }
  CheckVector('half', H, 0, H, OverlayNormal(5, 6, 0, 5, 5, False, True, True, False, 1));
  { no open side along X: the default up vector }
  CheckVector('no x', 0, 0, 1, OverlayNormal(5, 6, 4, 5, 5, True, True, False, False, 1));
end;

initialization
  RegisterTest(TTestCoverPlacement);
end.
