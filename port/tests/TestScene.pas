unit TestScene;
{ Scene objects: a change of Position, Direction or Up reaches the object (CoordinateChanged through the hook of
  OSWMisc that OSWScene sets), so the absolute matrix follows it. Without the hook a scene object kept the matrix
  of its first use: the editor camera stayed where it was made and the scene was black. }

{$I oc3.inc}

interface

uses
  Classes, SysUtils, fpcunit, testregistry, OSWVectorTypes, OSWGeometry, OSWMisc, OSWScene;

type
  TTestScene = class(TTestCase)
  private
    FParent, FChild: TOSWBaseSceneObject;
    procedure CheckVector(const What: string; X, Y, Z: Single; const V: TVector);
  protected
    procedure SetUp; override;
    procedure TearDown; override;
  published
    procedure TestHookIsSet;
    procedure TestPositionChangeMovesObject;
    procedure TestParentMoveMovesChild;
    procedure TestDirectionChangeTurnsObject;
  end;

implementation

function V4(X, Y, Z, W: Single): TVector;
begin
  Result[0] := X;
  Result[1] := Y;
  Result[2] := Z;
  Result[3] := W;
end;

procedure TTestScene.SetUp;
begin
  FParent := TOSWBaseSceneObject.Create(nil);
  FChild := FParent.Sub_004C9EE4(TOSWBaseSceneObject);        { AddNewChild }
end;

procedure TTestScene.TearDown;
begin
  FreeAndNil(FParent);                                        { frees its children }
  FChild := nil;
end;

procedure TTestScene.CheckVector(const What: string; X, Y, Z: Single; const V: TVector);
begin
  AssertEquals(What + ' x', X, V[0], 1e-5);
  AssertEquals(What + ' y', Y, V[1], 1e-5);
  AssertEquals(What + ' z', Z, V[2], 1e-5);
end;

procedure TTestScene.TestHookIsSet;
begin
  AssertTrue('owner class', OSWMisc.vCoordinatesOwnerClass = TOSWBaseSceneObject);
  AssertTrue('owner notice', Assigned(OSWMisc.vCoordinatesOwnerChanged));
end;

procedure TTestScene.TestPositionChangeMovesObject;
begin
  FChild.Position.AsVector := V4(1, 2, 3, 1);
  CheckVector('first', 1, 2, 3, FChild.AbsolutePosition);     { builds the matrices }
  FChild.Position.AsVector := V4(10, 20, 30, 1);
  CheckVector('after the move', 10, 20, 30, FChild.AbsolutePosition);
end;

procedure TTestScene.TestParentMoveMovesChild;
begin
  FChild.Position.AsVector := V4(0, 0.05, 0.08, 1);
  CheckVector('first', 0, 0.05, 0.08, FChild.AbsolutePosition);
  FParent.Position.AsVector := V4(-31, 20, 57, 1);
  CheckVector('after the parent moved', -31, 20.05, 57.08, FChild.AbsolutePosition);
end;

procedure TTestScene.TestDirectionChangeTurnsObject;
var
  D: TVector;
begin
  D := FChild.Sub_004CA360;                                   { GetAbsoluteDirection: +Z at first }
  CheckVector('first', 0, 0, 1, D);
  FChild.Direction.AsVector := V4(1, 0, 0, 0);
  CheckVector('after the turn', 1, 0, 0, FChild.Sub_004CA360);
end;

initialization
  RegisterTest(TTestScene);
end.
