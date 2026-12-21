unit TestCallAudit;
{ Fixes found by comparing the callees of the native routines with the port: a call to the wrong routine or to the
  wrong virtual slot.
  - TXGameObject 0x7CC714 / 0x7CC808 / 0x7CC928 (quarter of a target): the positions are compared with the 1e-5
    epsilon of XMath 0x50FD4C (the port compared them exactly), the cosine is the plain dot product 0x4A29D0.
  - TOSWCamera.SetDepthOfView / SetFocalLength: the original calls slot 42 TransformationChanged, the port called
    slot 40 StructureChanged.
  - TXStateMachine 0x8645B4 / 0x8645E8: the sums over the states use slot +30 (program size) and +34 (code length);
    the port used +2C (the code buffer address) and +30. }

{$I oc3.inc}

interface

uses
  Classes, SysUtils, fpcunit, testregistry, OSWVectorTypes, OSWGeometry, OSWScene, XGameObject, XStateMachine, XMath;

type
  TTestCallAudit = class(TTestCase)
  published
    procedure TestQuarterNearlySamePosition;
    procedure TestQuarterFovNearlySamePosition;
    procedure TestCameraDepthOfViewChangesTransformation;
    procedure TestCameraFocalLengthChangesTransformation;
    procedure TestStateMachineCodeLengthSum;
    procedure TestTriangleCircleCenterOfCollinearPoints;
  end;

implementation

function V4(X, Y, Z, W: Single): TVector;
begin
  Result[0] := X;
  Result[1] := Y;
  Result[2] := Z;
  Result[3] := W;
end;

procedure TTestCallAudit.TestQuarterNearlySamePosition;
var
  A, B: TXGameObject;
begin
  A := TXGameObject.Create(nil);
  B := TXGameObject.Create(nil);
  try
    A.Position.AsVector := V4(10, 0, 20, 1);
    B.Position.AsVector := V4(10.000002, 3, 20.000002, 1);     { same place within 1e-5 (height ignored) }
    AssertEquals('same place', 2, A.Sub_007CC714(B));
  finally
    B.Free;
    A.Free;
  end;
end;

procedure TTestCallAudit.TestQuarterFovNearlySamePosition;
var
  A, B: TXGameObject;
begin
  A := TXGameObject.Create(nil);
  B := TXGameObject.Create(nil);
  try
    A.Position.AsVector := V4(-5, 0, 7, 1);
    B.Position.AsVector := V4(-5.000003, 0, 7, 1);
    AssertEquals('same place, fov', 2, A.Sub_007CC808(B, 60));
    AssertEquals('same place, point', 2, A.Sub_007CC928(-5, 1, 7.000004, 60));
  finally
    B.Free;
    A.Free;
  end;
end;

procedure TTestCallAudit.TestCameraDepthOfViewChangesTransformation;
var
  C: TOSWCamera;
begin
  C := TOSWCamera.Create(nil);
  try
    C.FChanges := [];
    C.DepthOfView := 250;
    AssertTrue('transformation changed', ocTransformation in C.FChanges);
    AssertFalse('not a structure change', ocStructure in C.FChanges);
  finally
    C.Free;
  end;
end;

procedure TTestCallAudit.TestCameraFocalLengthChangesTransformation;
var
  C: TOSWCamera;
begin
  C := TOSWCamera.Create(nil);
  try
    C.FChanges := [];
    C.FocalLength := 35;
    AssertTrue('transformation changed', ocTransformation in C.FChanges);
    AssertFalse('not a structure change', ocStructure in C.FChanges);
  finally
    C.Free;
  end;
end;

procedure TTestCallAudit.TestStateMachineCodeLengthSum;
var
  M: TXStateMachine;
  S1, S2: TXDWSState;
begin
  M := TXStateMachine.Create;
  try
    S1 := TXDWSState(M.Sub_00863B8C);
    S2 := TXDWSState(M.Sub_00863B8C);
    S1.FCode.Text := 'begin end;';
    S2.FCode.Text := 'var I: Integer;';
    AssertEquals('code length sum (slot +34)', Length(S1.FCode.Text) + Length(S2.FCode.Text), M.Sub_008645E8);
    AssertEquals('program size sum (slot +30), not compiled', 0, M.Sub_008645B4);
  finally
    M.Free;
  end;
end;

{ XMath 0x510C60 / 0x510D6C give the result of their line intersection (the scripts GetTriangleCircleCenter and
  GetTriangleCircleCenterTouchSides return it): the port declared them as procedures and the scripts got True }
procedure TTestCallAudit.TestTriangleCircleCenterOfCollinearPoints;
var
  X, Y: Single;
begin
  AssertTrue('a triangle', Sub_00510C60(X, Y, 0, 0, 2, 0, 0, 2));
  AssertEquals('centre x', 1.0, X, 1e-5);
  AssertEquals('centre y', 1.0, Y, 1e-5);
  AssertFalse('collinear points: parallel bisectors', Sub_00510C60(X, Y, 0, 0, 1, 1, 2, 2));
  AssertTrue('touching the sides, a triangle', Sub_00510D6C(X, Y, 0, 0, 2, 0, 0, 2));
  AssertFalse('touching the sides, collinear', Sub_00510D6C(X, Y, 0, 0, 1, 1, 2, 2));
end;

initialization
  RegisterTest(TTestCallAudit);
end.
