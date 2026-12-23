unit TestLostOrder;
{ The direction of a unit that has a new way of several points and has not begun it (XGameObject 0x7CC1B8): the original
  reads the point before the first one and gets a direction without a meaning; in the port the same read ended the order
  of a whole squad with an access violation. }

{$I oc3.inc}

interface

uses
  Classes, SysUtils, fpcunit, testregistry, OSWVectorTypes, OSWGeometry, XGameObject, XTrackPoint, XCollisionInertia;

type
  TTestLostOrder = class(TTestCase)
  private
    FUnit: TXGameObject;
    FWay: TXTrackPoint;
    procedure Point(X, Z: Single);
  protected
    procedure SetUp; override;
    procedure TearDown; override;
  published
    procedure TestWayNotBegun;
    procedure TestOnTheWay;
  end;

implementation

procedure TTestLostOrder.SetUp;
begin
  FUnit := TXGameObject.Create(nil);
  FUnit.FCollisionInertia := TXCollisionInertia.Create(FUnit);
  FUnit.FField0495 := TXTrackPoint.Create(FUnit);          { of its own: a new object shares the default one }
  FWay := TXTrackPoint(FUnit.FField0495);
  FUnit.FField0146[0] := -1; FUnit.FField0146[1] := 0; FUnit.FField0146[2] := 0;       { it looks to -X }
  FUnit.FField0226 := False;
  Point(5, 0);
  Point(5, 5);
  Point(9, 5);
end;

procedure TTestLostOrder.TearDown;
begin
  FUnit.Free;
end;

procedure TTestLostOrder.Point(X, Z: Single);
var
  V: TAffineVector;
begin
  V[0] := X; V[1] := 0; V[2] := Z;
  FWay.Sub_007D5A40(V);
end;

procedure TTestLostOrder.TestWayNotBegun;
var
  V: TAffineVector;
begin
  FWay.FE8 := 0;
  FWay.F44 := 0;
  AssertEquals('points', 3, FWay.Sub_007D1E20);
  AssertFalse('it has not arrived', FWay.Sub_007D1824);
  V := FUnit.Sub_007CC1B8;
  AssertEquals('X', -1, V[0], 1E-6);
  AssertEquals('Z', 0, V[2], 1E-6);
end;

{ from the first point to the second, as before }
procedure TTestLostOrder.TestOnTheWay;
var
  V: TAffineVector;
begin
  FWay.FE8 := 0;
  FWay.F44 := 1;
  V := FUnit.Sub_007CC1B8;
  AssertEquals('X', 0, V[0], 1E-6);
  AssertEquals('Z', 1, V[2], 1E-6);
  FWay.FE8 := 2;
  FWay.F44 := 1;
  V := FUnit.Sub_007CC1B8;
  AssertEquals('X from point 1 to 2', 1, V[0], 1E-6);
end;

initialization
  RegisterTest(TTestLostOrder);
end.
