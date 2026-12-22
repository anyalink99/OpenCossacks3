unit TestHandles;
{ Script handles of destroyed game objects (port/diag/OC3Handles.pas). A handle is the address of the object, checked
  by its class only (TXDMScript 0x706090): without the guard a handle can take a new object in the same memory for the
  old one; with it a destroyed object leaves a tombstone and its handle gives nil. }

{$I oc3.inc}

interface

uses
  Classes, SysUtils, fpcunit, testregistry;

type
  TTestHandles = class(TTestCase)
  protected
    procedure SetUp; override;
    procedure TearDown; override;
  published
    procedure TestOffByDefault;
    procedure TestValidAndInvalidHandles;
    procedure TestReusedMemoryPassesWithoutTheGuard;
    procedure TestGuardGivesNilAfterManyNewObjects;
    procedure TestGuardLimitGivesMemoryBack;
    procedure TestCheckCountsAndNamesTheUse;
    procedure TestCheckSeesADestroyedStateTarget;
    procedure TestChildrenOfADestroyedObject;
    procedure TestThreadsBuryAtOnce;
  end;

implementation

uses
  OC3Handles, OC3Diag, XDMScript, XGameObject, OSWScene;

function FromHandle(H: PtrInt): TObject;
begin
  Result := Sub_00705944.Sub_00706090(TObject(H));
end;

procedure TTestHandles.SetUp;
begin
  HandleReset;
  HandleGuard := False;
  HandleCheck := False;
  HandleGuardLimit := 65536;
end;

procedure TTestHandles.TearDown;
begin
  HandleReset;
  HandleGuard := False;
  HandleCheck := False;
  HandleGuardLimit := 65536;
end;

procedure TTestHandles.TestOffByDefault;
var
  O: TXGameObject;
begin
  AssertFalse('no guard', HandleGuard);
  AssertFalse('no check', HandleCheck);
  O := TXGameObject.Create(nil);
  O.Free;
  AssertEquals('memory given back at once', 0, HandleBuried);
end;

procedure TTestHandles.TestValidAndInvalidHandles;
var
  O: TXGameObject;
  L: TStringList;
begin
  HandleCheck := True;
  O := TXGameObject.Create(nil);
  L := TStringList.Create;
  try
    AssertTrue('a live object', FromHandle(PtrInt(O)) = O);
    AssertTrue('nil', FromHandle(0) = nil);
    AssertTrue('no address', FromHandle(1) = nil);
    AssertTrue('another class', FromHandle(PtrInt(L)) = nil);
    AssertEquals('none of them is a stale handle', 0, HandleStaleUses);
    AssertEquals('calls', 4, HandleCalls);
  finally
    L.Free;
    O.Free;
  end;
end;

procedure TTestHandles.TestReusedMemoryPassesWithoutTheGuard;
var
  Old: PtrInt;
  News: array[0..199] of TXGameObject;
  I: Integer;
  Taken: Boolean;
begin
  { the case the guard is for: a new object in the memory of the destroyed one passes the class check }
  News[0] := TXGameObject.Create(nil);
  Old := PtrInt(News[0]);
  News[0].Free;
  for I := 0 to High(News) do
    News[I] := TXGameObject.Create(nil);
  Taken := False;
  for I := 0 to High(News) do
    Taken := Taken or (PtrInt(News[I]) = Old);
  AssertTrue('the memory is used again', Taken);
  AssertTrue('the old handle is a new object', FromHandle(Old) <> nil);
  for I := 0 to High(News) do
    News[I].Free;
end;

procedure TTestHandles.TestGuardGivesNilAfterManyNewObjects;
var
  Old: PtrInt;
  News: array[0..199] of TXGameObject;
  I: Integer;
begin
  HandleGuard := True;
  News[0] := TXGameObject.Create(nil);
  Old := PtrInt(News[0]);
  News[0].Free;
  AssertEquals('kept', 1, HandleBuried);
  AssertTrue('nil at once', FromHandle(Old) = nil);
  for I := 0 to High(News) do
    News[I] := TXGameObject.Create(nil);
  for I := 0 to High(News) do
    AssertTrue('another address', PtrInt(News[I]) <> Old);
  AssertTrue('nil later', FromHandle(Old) = nil);
  AssertEquals('the guard alone counts nothing', 0, HandleStaleUses);
  for I := 0 to High(News) do
    News[I].Free;
  AssertEquals('all kept', 201, HandleBuried);
end;

procedure TTestHandles.TestGuardLimitGivesMemoryBack;
var
  I: Integer;
begin
  HandleGuard := True;
  HandleGuardLimit := 10;
  for I := 1 to 35 do
    TXGameObject.Create(nil).Free;
  AssertEquals('at most the limit', 10, HandleBuried);
end;

procedure TTestHandles.TestCheckCountsAndNamesTheUse;
var
  O: TXGameObject;
  H: PtrInt;
  I: Integer;
  S: string;
begin
  HandleCheck := True;
  O := TXGameObject.Create(nil);
  O.FUniqueID := 4711;
  H := PtrInt(O);
  O.Free;
  for I := 1 to 3 do
    AssertTrue('nil', FromHandle(H) = nil);
  AssertEquals('uses', 3, HandleStaleUses);
  S := HandleReportText;
  AssertTrue('counts: ' + S, Pos('stale handles: 3 uses at', S) = 1);
  AssertTrue('the object is named', HandleIsStale(Pointer(H)) and (TDestroyedObject(H).FNote = 'TXGameObject'));
  AssertEquals('its unique id', 4711, TDestroyedObject(H).FUniqueID);
end;

procedure TTestHandles.TestCheckSeesADestroyedStateTarget;
var
  O, T: TXGameObject;
begin
  HandleCheck := True;
  O := TXGameObject.Create(nil);
  T := TXGameObject.Create(nil);
  try
    O.StateTargetObject := T;
    AssertTrue('live', O.StateTargetObject = T);
    AssertEquals('not counted', 0, HandleStaleUses);
    T.Free;
    AssertFalse('a destroyed target is no game object', O.StateTargetObject is TXGameObject);
    AssertEquals('counted', 1, HandleStaleUses);
  finally
    O.StateTargetObject := nil;
    O.Free;
  end;
end;

procedure TTestHandles.TestChildrenOfADestroyedObject;
var
  O, C: TXGameObject;
  HO, HC: PtrInt;
begin
  { the children end inside the end of their parent: each keeps its own note }
  HandleCheck := True;
  O := TXGameObject.Create(nil);
  C := TXGameObject.Create(nil);
  O.FUniqueID := 1;
  C.FUniqueID := 2;
  HO := PtrInt(O);
  HC := PtrInt(C);
  O.Sub_004C9E8C(C);
  O.Free;
  AssertTrue('parent', HandleIsStale(Pointer(HO)));
  AssertTrue('child', HandleIsStale(Pointer(HC)));
  AssertEquals('the note of the parent', 1, TDestroyedObject(HO).FUniqueID);
  AssertEquals('the note of the child', 2, TDestroyedObject(HC).FUniqueID);
end;

type
  TPlain = class(TObject)
    Data: array[0..127] of Byte;
    procedure FreeInstance; override;
  end;

  TBuryThread = class(TThread)
    procedure Execute; override;
  end;

procedure TPlain.FreeInstance;
begin
  if not HandleBury(Self) then
    inherited FreeInstance;
end;

procedure TBuryThread.Execute;
var
  I: Integer;
begin
  for I := 1 to 20000 do
    TPlain.Create.Free;
end;

procedure TTestHandles.TestThreadsBuryAtOnce;
var
  T: array[0..3] of TBuryThread;
  I: Integer;
begin
  HandleGuard := True;
  HandleGuardLimit := 500;
  for I := 0 to High(T) do
    T[I] := TBuryThread.Create(False);
  for I := 0 to High(T) do
  begin
    T[I].WaitFor;
    AssertTrue('no exception', T[I].FatalException = nil);
    T[I].Free;
  end;
  AssertEquals('the limit holds', 500, HandleBuried);
end;

initialization
  RegisterTest(TTestHandles);
end.
