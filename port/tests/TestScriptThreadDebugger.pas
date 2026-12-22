unit TestScriptThreadDebugger;

{ The debugger hooks of the compiled script code (DSProgram 0x51D010, 0x51D0C4, 0x51D174) reach the installed
  script debugger on the main thread only. The port compiles the hooks into every script for the script trace of
  its error reports, the scripts of EvaluateFileThread included; the debugger is a window that keeps the watcher
  of the last call, and a script thread that read the watcher of the main thread stopped on an access violation
  (a measuring thread of tools/port/bench.py stopped after one or two seconds). }

{$I oc3.inc}

interface

uses
  Classes, SysUtils, fpcunit, testregistry, DSDebugger, DSProgram;

type
  TTestScriptThreadDebugger = class(TTestCase)
  published
    procedure TestHooksOfAThreadSkipTheDebugger;
    procedure TestHooksOfTheMainThreadReachIt;
  end;

implementation

type
  TCountingDebugger = class(TInterfacedObject, IDSDebugger)
  public
    Calls: Integer;
    procedure EnterProgram(Watcher: TDSWatcher);
    procedure SourcePoint(Watcher: TDSWatcher);
    procedure LeaveProgram(Watcher: TDSWatcher);
  end;

  THookThread = class(TThread)
  protected
    procedure Execute; override;
  end;

procedure TCountingDebugger.EnterProgram(Watcher: TDSWatcher);
begin
  InterLockedIncrement(Calls);
end;

procedure TCountingDebugger.SourcePoint(Watcher: TDSWatcher);
begin
  InterLockedIncrement(Calls);
end;

procedure TCountingDebugger.LeaveProgram(Watcher: TDSWatcher);
begin
  InterLockedIncrement(Calls);
end;

procedure CallHooks;
begin
  Sub_0051D0C4(nil, nil);
  Sub_0051D010(nil, nil, 1, 1);
  Sub_0051D174(nil, nil);
end;

procedure THookThread.Execute;
begin
  CallHooks;
end;

function WithDebugger(InThread: Boolean): Integer;
var
  Saved: IDSDebugger;
  D: TCountingDebugger;
  Keep: IDSDebugger;
  T: THookThread;
begin
  Saved := Sub_0051B6E8;
  D := TCountingDebugger.Create;
  Keep := D;
  Sub_0051B69C(Keep);
  try
    if InThread then
    begin
      T := THookThread.Create(False);
      try
        T.WaitFor;
      finally
        T.Free;
      end;
    end
    else
      CallHooks;
    Result := D.Calls;
  finally
    Sub_0051B69C(Saved);
  end;
end;

procedure TTestScriptThreadDebugger.TestHooksOfAThreadSkipTheDebugger;
begin
  AssertEquals('debugger calls from a script thread', 0, WithDebugger(True));
end;

procedure TTestScriptThreadDebugger.TestHooksOfTheMainThreadReachIt;
begin
  AssertEquals('debugger calls from the main thread: enter, source point, leave', 3, WithDebugger(False));
end;

initialization
  RegisterTest(TTestScriptThreadDebugger);
end.
