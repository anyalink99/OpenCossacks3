unit TestWarningsFixes;
{ Fixes found through the compiler's warnings: results that were dropped or never set, and locals that were
  read before any write (undefined in the original, 0 in the port). }

{$I oc3.inc}

interface

uses
  Classes, SysUtils, fpcunit, testregistry, OSWVectorTypes, OSWGeometry, OSWRegExpr, Types3DS, Const3DS,
  Utils3DS;

type
  TTestWarningsFixes = class(TTestCase)
  private
    function ReplaceByUpper(ARegExpr: TRegExpr): string;
  published
    procedure TestRegExprReplaceWithFunctionReturnsTheText;
    procedure TestMatrixDecomposePerspectiveIsZero;
    procedure TestInitMeshObjKeepsCountsAndAllocates;
    procedure TestInitMeshObjEmpty;
  end;

implementation

function TTestWarningsFixes.ReplaceByUpper(ARegExpr: TRegExpr): string;
begin
  Result := UpperCase(ARegExpr.Match[0]);
end;

procedure TTestWarningsFixes.TestRegExprReplaceWithFunctionReturnsTheText;
var
  R: TRegExpr;
begin
  R := TRegExpr.Create;
  try
    R.Expression := 'b+';
    AssertEquals('aBBcBd', R.Replace('abbcbd', ReplaceByUpper));
    { the same as ReplaceEx }
    AssertEquals(R.ReplaceEx('abbcbd', ReplaceByUpper), R.Replace('abbcbd', ReplaceByUpper));
  finally
    R.Free;
  end;
end;

procedure TTestWarningsFixes.TestMatrixDecomposePerspectiveIsZero;
var
  M: TMatrix;
  Tran: TTransformations;
  I: Integer;
begin
  M := IdentityHmgMatrix;
  M[0][3] := 0.5;   { a perspective part: the solution goes through the never written local matrix }
  M[3][0] := 2;     { translation }
  for I := 0 to 15 do
    Tran[I] := 123;
  AssertTrue(Sub_004A5218(M, Tran));
  for I := 12 to 15 do
    AssertEquals('perspective ' + IntToStr(I), 0, Tran[I], 0);
  AssertEquals('translation x', 2, Tran[9], 1e-6);
end;

procedure TTestWarningsFixes.TestInitMeshObjKeepsCountsAndAllocates;
var
  Mesh: TMesh3DS;
begin
  { a dirty destination: the native works on the caller's record, which InitMeshObj clears first }
  FillChar(Mesh, SizeOf(Mesh), 0);
  Mesh := InitMeshObj(4, 3, InitTextArray3DS or InitVFlagArray3DS or InitSmoothArray3DS);
  try
    AssertEquals('vertices', 4, Mesh.NVertices);
    AssertEquals('faces', 3, Mesh.NFaces);
    AssertEquals('texture vertices', 4, Mesh.NTextVerts);
    AssertEquals('vertex flags', 4, Mesh.NVFlags);
    AssertTrue('vertex array', Mesh.VertexArray <> nil);
    AssertTrue('face array', Mesh.FaceArray <> nil);
    AssertTrue('texture array', Mesh.TextArray <> nil);
    AssertTrue('flag array', Mesh.VFlagArray <> nil);
    AssertTrue('smooth array', Mesh.SmoothArray <> nil);
    AssertEquals('tile x', 1, Mesh.Map.TileX, 0);
    AssertEquals('scale', 1, Mesh.Map.Scale, 0);
  finally
    RelMeshObjField(Mesh, RelAll3DS);
  end;
end;

procedure TTestWarningsFixes.TestInitMeshObjEmpty;
var
  Mesh: TMesh3DS;
begin
  Mesh := InitMeshObj(0, 0, 0);
  AssertEquals(0, Mesh.NVertices);
  AssertEquals(0, Mesh.NFaces);
  AssertTrue(Mesh.VertexArray = nil);
  AssertTrue(Mesh.FaceArray = nil);
  AssertEquals(1, Mesh.Map.TileY, 0);
end;

initialization
  RegisterTest(TTestWarningsFixes);
end.
