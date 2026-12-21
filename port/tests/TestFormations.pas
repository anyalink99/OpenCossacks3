unit TestFormations;
{ The anti-cover formation (TXFormationLogicAntiCover.Process, native 0x7A0548) on hand-made groups: the early
  exits of the routine (no group, every group already standing at a corrected position) and the state the routine
  leaves on the groups and on its own cover list. The placement itself needs a running project (walls, path grid). }

{$I oc3.inc}

interface

uses
  Classes, SysUtils, fpcunit, testregistry, OSWPersistentClasses, XGroup, XGameObjectsGrid, XWorld, XStretchBrush;

type
  TTestFormations = class(TTestCase)
  private
    FLogic: TXFormationLogicAntiCover;
    FWorld: TXWorld;
    FGroups: array of TXGroup;
    function NewGroup: TXGroup;
  protected
    procedure SetUp; override;
    procedure TearDown; override;
  published
    procedure TestAntiCoverNoGroups;
    procedure TestAntiCoverAllCorrected;
  end;

implementation

{ a group without a collection: only the fields the routine reads (the constructor needs a player) }
function TTestFormations.NewGroup: TXGroup;
begin
  Result := TXGroup(TXGroup.NewInstance);
  Result.FGameObjectsGrid := TXGameObjectsGrid.Create;
  Result.FGameObjectsGrid.Member1095 := Result;
  Result.FField0323 := TPersistentObjectList.Create;
  Result.FMinX := 0.5;
  Result.FMinY := 0.5;
  Result.FPositionChanged := True;
  Result.FTag := 7;
  SetLength(FGroups, Length(FGroups) + 1);
  FGroups[High(FGroups)] := Result;
end;

procedure TTestFormations.SetUp;
begin
  FLogic := TXFormationLogicAntiCover.Create;
  { a world whose path grid is up to date: the routine does not rebuild it }
  FWorld := TXWorld(TXWorld.NewInstance);
  FWorld.FPathGridDirty := False;
  FLogic.FCollisionInterface.FWorld := FWorld;
end;

procedure TTestFormations.TearDown;
var I: Integer;
begin
  FLogic.FCollisionInterface.FWorld := nil;
  FLogic.FCovers.Sub_0079AEA8;
  FLogic.Free;
  FWorld.FreeInstance;
  for I := 0 to High(FGroups) do
  begin
    FGroups[I].FGameObjectsGrid.Free;
    FGroups[I].FField0323.Free;
    FGroups[I].FreeInstance;
  end;
  FGroups := nil;
end;

procedure TTestFormations.TestAntiCoverNoGroups;
var G: TXStretchGroupCollection;
begin
  G := TXStretchGroupCollection.Create(nil);
  try
    G.Completed := True;
    FLogic.FBound4C := 5;
    FLogic.FField5C := 9;
    FLogic.Process(G);
    AssertTrue('the collection is taken', FLogic.FGroups = G);
    AssertFalse('not completed', G.Completed);
    { the routine leaves before it resets the bounds of the covered cells }
    AssertEquals('bounds untouched', 5, FLogic.FBound4C);
    AssertEquals('field 5C untouched', 9, FLogic.FField5C);
    AssertEquals('no covers', 0, FLogic.FCovers.Sub_0079AF6C);
  finally
    G.Free;
  end;
end;

procedure TTestFormations.TestAntiCoverAllCorrected;
var G: TXStretchGroupCollection; A, B: TXGroup;
begin
  G := TXStretchGroupCollection.Create(nil);
  try
    A := NewGroup;
    B := NewGroup;
    A.FPosCorrected := True;
    B.FPosCorrected := True;
    G.Sub_0079ADDC(A);
    G.Sub_0079ADDC(B);
    { set after the adding: the group info of a wall-mode group asks the project for the ground }
    A.FStretchWallMode := True;
    B.FStretchWallMode := True;
    FLogic.FBound4C := 5;
    FLogic.FBound50 := 6;
    FLogic.FBound54 := 7;
    FLogic.FBound58 := 8;
    FLogic.FField5C := 9;
    FLogic.Process(G);
    AssertFalse('not completed', G.Completed);
    AssertFalse('A: position not changed', A.FPositionChanged);
    AssertFalse('B: position not changed', B.FPositionChanged);
    AssertFalse('A: no wall mode', A.FStretchWallMode);
    AssertFalse('B: no wall mode', B.FStretchWallMode);
    AssertEquals('A: not yet placed', -1, A.FTag);
    AssertEquals('B: not yet placed', -1, B.FTag);
    AssertEquals('both groups are covers', 2, FLogic.FCovers.Sub_0079AF6C);
    AssertTrue('cover 0', FLogic.Sub_0079F8A0(0) = A);
    AssertTrue('cover 1', FLogic.Sub_0079F8A0(1) = B);
    AssertEquals('bound 4C reset', 2147483647, FLogic.FBound4C);
    AssertEquals('bound 54 reset', 2147483647, FLogic.FBound54);
    AssertEquals('bound 50 reset', -2147483647, FLogic.FBound50);
    AssertEquals('bound 58 reset', -2147483647, FLogic.FBound58);
    AssertEquals('field 5C', 1, FLogic.FField5C);
  finally
    G.Free;
  end;
end;

initialization
  RegisterTest(TTestFormations);
end.
