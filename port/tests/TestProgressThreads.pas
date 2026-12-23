unit TestProgressThreads;

{ The threads of the interface and of the player machines run their scripts on the main thread (Synchronize). A script
  that saves the game or a replay stops both threads first. When it was started by one of them, the original waits
  there for a thread that waits for the script: it hangs for good. The port lets such a thread go
  (XGui.Sub_0076B830, XPlayer.Sub_0078FA64). }

{$I oc3.inc}

interface

uses
  Windows, Classes, SysUtils, fpcunit, testregistry, XGui, XPlayer, XProject, XStateMachine, XDMScript, XRenderer,
  XSpacePartition, XRecordManager, XDateTimeManager, OSWScene;

type
  { a state whose execution stops and starts the thread that runs it, as saving does }
  TStopState = class(TXBaseState)
  public
    Gui: TXBaseControl;
    Players: TXPlayers;
    Runs: Integer;
    procedure Sub_00864AEC; override;
    procedure Sub_00864B74(Machine: TXStateMachine); override;
    procedure Sub_00864BB8(Machine: TXStateMachine; AOwner: TObject); override;
    procedure Sub_00864C08(Machine: TXStateMachine); override;
    procedure Sub_00864C34(Machine: TXStateMachine; AOwner: TObject); override;
    procedure Sub_00864D68; override;
    procedure Sub_00864C6C; override;
    function Sub_00864DA0: Boolean; override;
    function Sub_00864F34: Boolean; override;
  end;

  { ends the thread that a wrong stop waits for, so that a failure is reported and does not hang the tests }
  TRescue = class(TThread)
  public
    Victim: THandle;
    Fired: Boolean;
    procedure Execute; override;
  end;

  TTestProgressThreads = class(TTestCase)
  private
    FProject, FOldProject: TXProject;
    FOldTime: TXDateTimeManager;
    FMachine: TXStateMachine;
    FState: TStopState;
    FRescue: TRescue;
  protected
    procedure SetUp; override;
    procedure TearDown; override;
  published
    procedure TestStopFromTheProgressState;
    procedure TestStopFromAPlayerScript;
  end;

implementation

procedure TRescue.Execute;
var
  I: Integer;
begin
  for I := 1 to 50 do
  begin
    if Terminated then
      Exit;
    Sleep(100);
  end;
  Fired := True;
  TerminateThread(Victim, 1);
end;

procedure TStopState.Sub_00864AEC;
begin
  Inc(Runs);
  if Gui <> nil then
  begin
    Gui.Sub_0076B884(False);
    Gui.Sub_0076B884(True);
  end;
  if Players <> nil then
  begin
    Players.Sub_0078FAB8(False);
    Players.Sub_0078FAB8(True);
  end;
end;

procedure TStopState.Sub_00864B74(Machine: TXStateMachine); begin end;
procedure TStopState.Sub_00864BB8(Machine: TXStateMachine; AOwner: TObject); begin end;
procedure TStopState.Sub_00864C08(Machine: TXStateMachine); begin end;
procedure TStopState.Sub_00864C34(Machine: TXStateMachine; AOwner: TObject); begin end;
procedure TStopState.Sub_00864D68; begin end;
procedure TStopState.Sub_00864C6C; begin end;
function TStopState.Sub_00864DA0: Boolean; begin Result := False; end;
function TStopState.Sub_00864F34: Boolean; begin Result := False; end;

{ runs the synchronized calls of the threads as the message loop of the game does }
procedure Pump(var Count: Integer; Wanted: Integer);
var
  T: QWord;
begin
  T := GetTickCount64;
  while (Count < Wanted) and (GetTickCount64 - T < 4000) do
    CheckSynchronize(20);
end;

procedure TTestProgressThreads.SetUp;
begin
  FOldProject := XDMScript.Sub_00705944.F4C;
  FProject := TXProject(TXProject.NewInstance);
  FProject.FMode := pmRun;
  FOldTime := XDateTimeManager.Sub_00872CE4;
  XDateTimeManager.Sub_00873688(TXDateTimeManager.Create);
  FProject.FRender := TXRender(TXRender.NewInstance);
  FProject.FRender.FRenderTree := TXRenderTree(TXRenderTree.NewInstance);
  FProject.FRender.FRenderTree.FSpacePartition := TXSpacePartition(TXSpacePartition.NewInstance);
  FProject.FRecordManager := TXRecordManager.Create(FProject);
  FProject.FRecordManager.FField0328 := 0;                  { no match: every state may run }
  XDMScript.Sub_00705944.F4C := FProject;
  FMachine := TXStateMachine.Create;
  FState := TStopState.Create;
  FState.FName := 'Stop';
  FMachine.Sub_00863B5C(FState);
  FRescue := TRescue.Create(True);
end;

procedure TTestProgressThreads.TearDown;
begin
  FRescue.Terminate;
  FRescue.Start;
  FRescue.WaitFor;
  FRescue.Free;
  FMachine.Free;
  XDMScript.Sub_00705944.F4C := FOldProject;
  XDateTimeManager.Sub_00872CE4.Free;
  XDateTimeManager.Sub_00873688(FOldTime);
  FProject.FRecordManager.Free;
  FProject.FRender.FRenderTree.FSpacePartition.FreeInstance;
  FProject.FRender.FRenderTree.FreeInstance;
  FProject.FRender.FreeInstance;
  FProject.FreeInstance;
end;

procedure TTestProgressThreads.TestStopFromTheProgressState;
var
  Scn: TOSWScene;
  B: TXBaseControl;
begin
  Scn := TOSWScene.Create(nil);
  B := TXBaseControl.Create(nil);
  try
    B.FScene := Scn;
    B.FProject := FProject;
    B.FStateMachine := FMachine;
    B.FStateOnProgressGUI := 'Stop';
    B.FProgressEnabled := True;
    B.FProgressInterval := 100;
    B.FProgressTime := 1.5;
    FState.Gui := B;
    B.Sub_0076B884(True);
    FRescue.Victim := B.FProgressControl.Handle;
    FRescue.Start;
    Pump(FState.Runs, 1);
    AssertEquals('the state ran', 1, FState.Runs);
    AssertFalse('it did not wait for its own thread', FRescue.Fired);
    AssertEquals('the time of the beat was taken', 0.5, B.FProgressTime, 0);
    AssertTrue('a new thread', B.Sub_0076B894);
    B.FProgressTime := 1.5;
    Pump(FState.Runs, 2);
    AssertEquals('the new thread runs the state again', 2, FState.Runs);
  finally
    B.FStateMachine := nil;
    B.Free;                                                 { from outside: waits for the thread }
    Scn.Free;
  end;
end;

procedure TTestProgressThreads.TestStopFromAPlayerScript;
var
  L: TXPlayers;
  P: TXPlayer;
begin
  L := TXPlayers.Create(nil);
  P := TXPlayer(TXPlayer.NewInstance);
  try
    L.FProject := FProject;
    P.FPlayers := L;
    P.FRace := FProject;                                    { only asked for being there }
    P.FEnabled := True;
    P.FControlMode := 1;
    P.FProgressOnLan := True;
    P.FGlobalStateMachineEnabled := True;
    P.FProgressOnce := True;
    P.FStateMachineInterval := 100;
    P.FStateMachineAccumulator := 1.5;
    P.FStateMachine := FMachine;
    FMachine.Sub_00863A38('Stop');
    L.FItems.Sub_0089DD90(P);
    L.FTimes.newTime := 0.001;
    FState.Players := L;
    L.Sub_0078FAB8(True);
    FRescue.Victim := L.FProgressThread.Handle;
    FRescue.Start;
    Pump(FState.Runs, 1);
    AssertEquals('the state ran', 1, FState.Runs);
    AssertFalse('it did not wait for its own thread', FRescue.Fired);
    AssertTrue('a new thread', L.Sub_0078FAC8);
    P.FStateMachineAccumulator := 1.5;
    Pump(FState.Runs, 2);
    AssertEquals('the new thread runs the player again', 2, FState.Runs);
  finally
    L.Sub_0078FAB8(False);
    L.FItems.Clear;
    L.FProject := nil;
    L.Free;
    P.FreeInstance;
  end;
end;

initialization
  RegisterTest(TTestProgressThreads);
end.
