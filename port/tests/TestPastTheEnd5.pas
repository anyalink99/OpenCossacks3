unit TestPastTheEnd5;
{ Accesses past the end in the gameplay units (fifth batch). Build with --checks (range checks) to prove that the
  accesses stay inside the lists. }

{$I oc3.inc}
{$R+}

interface

uses
  Classes, SysUtils, fpcunit, testregistry;

type
  TTestPastTheEnd5 = class(TTestCase)
  published
    procedure TestGroupActionWithANegativeIndex;
    procedure TestGroupTrackWithANegativeIndex;
  end;

implementation

uses
  OSWVectorTypes, OSWVectorLists, OSWPersistentClasses, XGroup;

{ a group without a collection: only the action and track lists (the constructor needs a player) }
function NewGroup: TXGroup;
begin
  Result := TXGroup(TXGroup.NewInstance);
  Result.FActions := TPersistentObjectList.Create;
  Result.FActions.FOwnsItems := False;
  Result.FField0953 := TVectorList.Create;
end;

procedure FreeGroup(G: TXGroup);
begin
  G.FActions.Free;
  G.FField0953.Free;
  G.FreeInstance;
end;

procedure TTestPastTheEnd5.TestGroupActionWithANegativeIndex;
var
  G: TXGroup;
  A: TObject;
begin
  { 0x7B519C / 0x7B51D8 compare the index unsigned with the count (Int64 compare of a Cardinal): a negative index
    is past the end. The port compared signed and read / freed the item before the list. }
  G := NewGroup;
  A := TObject.Create;
  try
    G.FActions.Add(A);
    AssertTrue('index 0', TObject(G.GetAction(0)) = A);
    AssertNull('index 1', G.GetAction(1));
    AssertNull('index -1', G.GetAction(-1));
    AssertNull('index -MaxInt', G.GetAction(-MaxInt));
    G.RemoveAction(-1);
    AssertEquals('nothing removed', 1, G.FActions.Count);
    G.RemoveAction(1);
    AssertEquals('nothing removed past the end', 1, G.FActions.Count);
  finally
    G.FActions.Clear;
    A.Free;
    FreeGroup(G);
  end;
end;

procedure TTestPastTheEnd5.TestGroupTrackWithANegativeIndex;
var
  G: TXGroup;
  V: TVector;
  P: TAffineVector;
  F: Single;
  C: Integer;
begin
  { 0x7B52EC / 0x7B5364 / 0x7B53C0: the same unsigned compare for the track points }
  G := NewGroup;
  try
    V[0] := 3;
    V[1] := 4;
    V[2] := 0.5;
    V[3] := 6;
    TVectorList(G.FField0953).Add(V);
    AssertTrue('position 0', G.TrackPosition(0, P));
    AssertEquals('x', 3, P[0], 0);
    AssertEquals('z', 4, P[2], 0);
    AssertFalse('position -1', G.TrackPosition(-1, P));
    AssertEquals('null x', 0, P[0], 0);
    AssertEquals('null z', 0, P[2], 0);
    AssertFalse('position 1', G.TrackPosition(1, P));
    AssertTrue('angle 0', G.TrackAngle(0, F));
    AssertEquals('angle', 0.5, F, 0);
    AssertFalse('angle -1', G.TrackAngle(-1, F));
    AssertEquals('no angle', 0, F, 0);
    AssertTrue('cols 0', G.TrackCols(0, C));
    AssertEquals('cols', 6, C);
    AssertFalse('cols -1', G.TrackCols(-1, C));
    AssertFalse('cols -MaxInt', G.TrackCols(-MaxInt, C));
  finally
    FreeGroup(G);
  end;
end;

initialization
  RegisterTest(TTestPastTheEnd5);
end.
