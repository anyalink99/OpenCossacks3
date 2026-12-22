unit TestNaN;
{ NaN in the movement code. The original's normalise gives NaN for a zero vector, for example when a unit stands exactly
  on its track point. Its float comparisons then leave the routine or end the detour, so no unit keeps a NaN. FPC
  decides the same comparisons the other way (port/compat/D7Compare.pas): units lost their position, passed the NaN
  on to every unit they touched, and the path search did not end. The addresses are the jumps of the original. }

{$I oc3.inc}

interface

uses
  Math, SysUtils, fpcunit, testregistry, OSWVectorTypes, OSWGeometry, D7Compare, XGameObject, XCollisionInertia, XTrackPoint,
  XSpacePartition, XDateTimeManager, OSWPersistentClasses;

type
  TTestNaN = class(TTestCase)
  private
    FNaN, FOne: Single;
    A, B: TXGameObject;
    IA, IB: TXCollisionInertia;
    TA, TB: TXTrackPoint;
    function Walker(X, TargetX: Single; out T: TXTrackPoint; out I: TXCollisionInertia): TXGameObject;
    procedure Detour(T: TXTrackPoint; X: Single);
    procedure CheckPlace(O: TXGameObject; X: Single);
  protected
    procedure SetUp; override;
    procedure TearDown; override;
  published
    procedure TestNotTrue;
    procedure TestIfElse;
    procedure TestNegatedCompound;
    procedure TestClamp;
    procedure TestDodgeOfAUnitOnItsPoint;
    procedure TestDodgeWithoutATarget;
    procedure TestContactDoesNotSpread;
    procedure TestDetourEnds;
    procedure TestDetourAroundAUnitEnds;
    procedure TestStepEndsTheDetour;
  end;

implementation

procedure TTestNaN.SetUp;
begin
  FNaN := NaN;
  FOne := 1;
  A := Walker(0, 5, TA, IA);
  B := Walker(2, 2, TB, IB);                               { B stands exactly on its track point }
  IA.F48[0] := 1;                                          { A walks to +X, B looks to -X }
  B.FField0146[0] := -1; B.FField0146[1] := 0; B.FField0146[2] := 0;
  B.FField0226 := False;
end;

procedure TTestNaN.TearDown;
begin
  B.Free;
  A.Free;
end;

{ a unit at X walking to its only track point TargetX, radius 0.16 }
function TTestNaN.Walker(X, TargetX: Single; out T: TXTrackPoint; out I: TXCollisionInertia): TXGameObject;
var
  V: TAffineVector;
begin
  Result := TXGameObject.Create(nil);
  { of its own: a new object shares the default track }
  Result.FCollisionInertia := TXCollisionInertia.Create(Result);
  Result.FField0495 := TXTrackPoint.Create(Result);
  T := TXTrackPoint(Result.FField0495);
  I := TXCollisionInertia(Result.FCollisionInertia);
  I.F10 := 0.16;
  Result.FPosition.FCoords[0] := X;
  V[0] := TargetX; V[1] := 0; V[2] := 0;
  T.Sub_007D5A40(V);
  T.FMoveMode := 1;
end;

procedure TTestNaN.Detour(T: TXTrackPoint; X: Single);
var
  V: TAffineVector;
begin
  V[0] := X; V[1] := 0; V[2] := X;
  T.Sub_007D23D8(V);
  T.Sub_007D23CC(True);
end;

procedure TTestNaN.CheckPlace(O: TXGameObject; X: Single);
begin
  AssertFalse('the position is a number', IsNan(O.FPosition.FCoords[0]) or IsNan(O.FPosition.FCoords[2]));
  AssertEquals('X', X, O.FPosition.FCoords[0], 0.5);
end;

procedure TTestNaN.TestNotTrue;
begin
  AssertTrue('NaN > 1', NotTrue(FNaN > FOne));
  AssertTrue('NaN < 1', NotTrue(FNaN < FOne));
  AssertTrue('NaN >= 1', NotTrue(FNaN >= FOne));
  AssertTrue('NaN <= 1', NotTrue(FNaN <= FOne));
  AssertTrue('1 > NaN', NotTrue(FOne > FNaN));
  AssertFalse('1 > 0', NotTrue(FOne > 0));
  AssertTrue('0 > 1', NotTrue(0 > FOne));
end;

procedure TTestNaN.TestIfElse;
var
  Left: Boolean;
begin
  Left := False;
  if FNaN > FOne then begin end else Left := True;
  AssertTrue(Left);
end;

{ a "not" around several comparisons is compiled right, nancheck.py does not ask to change it }
procedure TTestNaN.TestNegatedCompound;
var
  A, B: Boolean;
begin
  A := False; B := False;
  if not ((FNaN > FOne) or (FNaN < FOne)) then A := True;
  if not ((FNaN > FOne) and (FOne > 0)) then B := True;
  AssertTrue('or', A);
  AssertTrue('and', B);
  A := not ((FNaN > FOne) or (FNaN < FOne));
  AssertTrue('or, as a value', A);
  B := not ((FNaN > FOne) and (FOne > 0));
  AssertTrue('and, as a value', B);
end;

{ 0x4A6E9C }
procedure TTestNaN.TestClamp;
begin
  AssertEquals(-1.0, Sub_004A6E64(FNaN, -1, 1), 0);
  AssertEquals(3.0, Sub_004A6EC8(FNaN, 3), 0);
  AssertEquals(-1.0, Sub_004A6E64(-2, -1, 1), 0);
  AssertEquals(1.0, Sub_004A6E64(2, -1, 1), 0);
  AssertEquals(0.5, Sub_004A6E64(0.5, -1, 1), 0);
end;

{ 0x82C0FA: the direction of B is NaN, so there is no place for it to dodge to }
procedure TTestNaN.TestDodgeOfAUnitOnItsPoint;
begin
  IA.Sub_0082BC98(B);
  AssertTrue('A dodges, so the routine came past its first tests', IA.FB0);
  AssertFalse('B does not dodge', IB.FB0);
  AssertFalse('the target of B is a number', IsNan(TB.F10[0]) or IsNan(TB.F10[2]));
end;

{ 0x82BD52 }
procedure TTestNaN.TestDodgeWithoutATarget;
begin
  TA.Sub_007D5A2C(0).FPosition[0] := FNaN;
  TB.Sub_007D5A2C(0).FPosition[0] := -5;
  IA.Sub_0082BC98(B);
  AssertFalse(IA.FB0);
  AssertFalse(IB.FB0);
end;

{ 0x82C8D5: a unit without a position touches nobody }
procedure TTestNaN.TestContactDoesNotSpread;
begin
  A.FPosition.FCoords[0] := FNaN;
  A.FPosition.FCoords[2] := FNaN;
  IA.Sub_0082C86C(B);
  CheckPlace(B, 2);
  AssertEquals('contacts of A', 0, IA.F44);
  IB.Sub_0082C86C(A);
  CheckPlace(B, 2);
  AssertEquals('contacts of B', 0, IB.F44);
end;

{ 0x82C819 }
procedure TTestNaN.TestDetourEnds;
begin
  Detour(TA, FNaN);
  IA.FB0 := True;
  IA.Sub_0082C5C4;
  AssertFalse('no detour', TA.F1C);
  AssertFalse(IA.FB0);
  AssertEquals('the target is the track point again', 5.0, TA.F20[0], 0);
end;

{ 0x82C74D, and 0x82C662 for a unit that walks }
procedure TTestNaN.TestDetourAroundAUnitEnds;
var
  Child: TXSpaceChild;
  Mode: Integer;
  Ended: array[0..1] of Boolean;
begin
  Child := TXSpaceChild(TXSpaceChild.NewInstance);         { A has a contact }
  Child.FContacts := TPersistentObjectList.Create;
  Child.FContacts.OwnsItems := False;
  Child.FContacts.Add(Child.FContacts);
  A.TagObject := Child;
  for Mode := 0 to 1 do
  begin
    TB.FMoveMode := Mode;
    Detour(TA, FNaN);
    IA.F98 := B;
    IA.Sub_0082C5C4;
    Ended[Mode] := not TA.F1C and (IA.F98 = nil);
  end;
  A.TagObject := nil;
  Child.FContacts.Free;
  Child.FreeInstance;
  AssertTrue('around a standing unit', Ended[0]);
  AssertTrue('around a walking unit', Ended[1]);
end;

{ 0x7D3664, and the clamp: the turn is a number, the unit "arrives" and goes on to its track point }
procedure TTestNaN.TestStepEndsTheDetour;
var
  Clock, Before: TXDateTimeManager;
begin
  Before := Sub_00872CE4;
  Clock := TXDateTimeManager.Create;
  Sub_00873688(Clock);
  Detour(TA, FNaN);
  TA.Sub_007D31F8(0.01);
  Sub_00873688(Before);
  Clock.Free;
  AssertFalse('no detour', TA.F1C);
  AssertEquals('the target is the track point again', 5.0, TA.F20[0], 0);
  CheckPlace(A, 0);
  AssertFalse('the direction is a number', IsNan(A.Sub_007CC45C[0]) or IsNan(A.Sub_007CC45C[2]));
end;

initialization
  RegisterTest(TTestNaN);
end.
