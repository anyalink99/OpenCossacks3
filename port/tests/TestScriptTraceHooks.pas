unit TestScriptTraceHooks;

{ The hooks in compiled script code (DSProgram). The original compiles them only into a script that is debugged; the port
  also needs them for the script trace of the error reports. A script compiled for the trace only (DSManager.
  PortTraceOptions) must give the same reports as one with the debugger hooks and must not call the debugger: that call
  took a third to a half of the time of large scenes. }

{$I oc3.inc}

interface

uses
  Classes, SysUtils, fpcunit, testregistry, dsBase, DSDebugger, DSProgram, DSManager, X64_Command, OC3Diag;

type
  TTestScriptTraceHooks = class(TTestCase)
  published
    procedure TestOptions;
    procedure TestDebuggerCallsPerCompileOption;
    procedure TestMarkIsNotKept;
    procedure TestMarkAfterErrorsAndNestedCompile;
    procedure TestTwoThreadsCompileAtOnce;
    procedure TestSameReportForNestedCalls;
    procedure TestSameReportInAThread;
    procedure TestSameTraceAfterRoutinesReturned;
  end;

implementation

type
  TCountingDebugger = class(TInterfacedObject, IDSDebugger)
  public
    Enters, Points, Leaves: Integer;
    Lines: string;
    procedure EnterProgram(Watcher: TDSWatcher);
    procedure SourcePoint(Watcher: TDSWatcher);
    procedure LeaveProgram(Watcher: TDSWatcher);
  end;

procedure TCountingDebugger.EnterProgram(Watcher: TDSWatcher);
begin
  Inc(Enters);
end;

procedure TCountingDebugger.SourcePoint(Watcher: TDSWatcher);
begin
  Inc(Points);
  Lines := Lines + IntToStr(Watcher.Line) + ' ';
end;

procedure TCountingDebugger.LeaveProgram(Watcher: TDSWatcher);
begin
  Inc(Leaves);
end;

const
  cPlain = $180;                                 { a script that is not debugged }
  cDebug = $180 or $40;                          { one that is: the hooks of the original }
  cNested =
    'procedure Inner(n : Integer);'#13#10'begin'#13#10'  var b : Integer = 0;'#13#10'  if n > 0 then'#13#10 +
    '  Inner(n - 1)'#13#10'  else'#13#10'  b := 1 div b;'#13#10'end;'#13#10 +
    'procedure Outer();'#13#10'begin'#13#10'  Inner(3);'#13#10'end;'#13#10'Outer();';

{ compiles and runs Source, the debugger counts }
function RunCounted(const Source: string; Options: Cardinal; out Compiled: Boolean): TCountingDebugger;
var
  M: TDSManager;
  P: TDSProgram;
  Saved: IDSDebugger;
begin
  Saved := Sub_0051B6E8;
  Result := TCountingDebugger.Create;
  Result._AddRef;
  Sub_0051B69C(Result);
  M := TDSManager.Create('m', [], nil);
  try
    P := M.Sub_00534F30(Source, Options, '');
    Compiled := not M.F48;
    if Compiled then
      P.Sub_0051D464;
    P.Free;
  finally
    M.Free;
    Sub_0051B69C(Saved);
  end;
end;

{ the parts of a report that name the script: the call stack with files, lines, routines and excerpts }
function FaultReport(const Source, Context: string; Options: Cardinal): string;
var
  M: TDSManager;
  P: TDSProgram;
  E: TDiagError;
begin
  Result := '';
  DiagScriptTraceReset;
  M := TDSManager.Create('m', [], nil);
  try
    DiagCompileContext := Context;
    P := M.Sub_00534F30(Source, Options, '');
    DiagCompileContext := '';
    if M.F48 then
      Exit('not compiled: ' + M.F44.Text);
    try
      P.Sub_0051D464;
    except
      E := DiagCapture('test', dkError, ExceptObject, ExceptAddr, ExceptFrameCount, ExceptFrames);
      Result := Format('depth %d line %d column %d ', [DiagScriptTraceDepth, DiagScriptTraceTop.Line,
        DiagScriptTraceTop.Column]) + E.ExClass + sLineBreak + DiagScriptTraceText(nil);
    end;
    P.Free;
  finally
    M.Free;
    DiagScriptTraceReset;
  end;
end;

procedure TTestScriptTraceHooks.TestOptions;
begin
  AssertEquals('not debugged', Int64($80000000 or $40 or $80), Int64(PortTraceOptions($80)));
  AssertEquals('range checks kept', Int64($80010000 or $40 or $180), Int64(PortTraceOptions($10180)));
  AssertEquals('debugged: as asked', Int64($140), Int64(PortTraceOptions($140)));
end;

procedure TTestScriptTraceHooks.TestDebuggerCallsPerCompileOption;
const
  S = 'procedure P();'#13#10'begin'#13#10'  var a : Integer = 1;'#13#10'  a := a + 1;'#13#10'end;'#13#10 +
    'P();'#13#10'P();';
var
  D, T: TCountingDebugger;
  Ok: Boolean;
begin
  D := RunCounted(S, cDebug, Ok);
  AssertTrue('compiled', Ok);
  AssertEquals('debugged: the program and two calls entered', 3, D.Enters);
  AssertEquals('and left', 3, D.Leaves);
  AssertTrue('statements ' + D.Lines, D.Points >= 6);
  T := RunCounted(S, PortTraceOptions(cPlain), Ok);
  AssertTrue('compiled for the trace', Ok);
  AssertEquals('trace only: no call', 0, T.Enters + T.Points + T.Leaves);
  D._Release;
  T._Release;
end;

{ no object of the script has option bit 31, and the thread's value is as before }
procedure TTestScriptTraceHooks.TestMarkIsNotKept;
var
  M: TDSManager;
  P: TDSProgram;
  Routines: Integer;
  Seen: TList;

  procedure Check(O: TDSBaseObject; const Name: string);
  begin
    if O <> nil then
      AssertFalse(Name + ': bit 31', 31 in O.FFlags);
  end;

  { everything a script object owns: routines, blocks inside blocks, variables, constants, types }
  procedure Walk(O: TDSBaseObject; const Name: string);

    procedure List(L: TDSBaseObjectList; const Kind: string);
    var
      I: Integer;
    begin
      if L <> nil then
        for I := 0 to L.Count - 1 do
          if L.Sub_0051FDF4(I) <> nil then
            Walk(L.Sub_0051FDF4(I), Name + '.' + Kind + IntToStr(I));
    end;

  begin
    if Seen.IndexOf(O) >= 0 then
      Exit;
    Seen.Add(O);
    Check(O, Name);
    if O is TDSProgram then
    begin
      Inc(Routines);
      Walk(TDSProgram(O).F64, Name + '.block');
    end;
    if O is TDSProgramBlock then
      List(TDSProgramBlock(O).F60, 'symbol');
    if O is TDSTypeBase then
    begin
      List(TDSTypeBase(O).FFunctions, 'routine');
      List(TDSTypeBase(O).FInitializers, 'initializer');
      List(TDSTypeBase(O).FConstants, 'constant');
      List(TDSTypeBase(O).FTypes, 'type');
    end;
  end;

begin
  AssertFalse('before', X64_Command.PortTraceOnly);
  Routines := 0;
  Seen := TList.Create;
  M := TDSManager.Create('m', [], nil);
  try
    P := M.Sub_00534F30(cNested, PortTraceOptions(cPlain), '');
    AssertFalse('compiled: ' + M.F44.Text, M.F48);
    AssertFalse('after', X64_Command.PortTraceOnly);
    AssertTrue('bit 6 is there, as before', 6 in P.FFlags);
    Walk(P, 'program');
    AssertEquals('the program and two routines looked at', 3, Routines);
    P.Free;
  finally
    Seen.Free;
    M.Free;
  end;
end;

procedure TTestScriptTraceHooks.TestMarkAfterErrorsAndNestedCompile;
var
  M, N: TDSManager;
  P: TDSProgram;
  D: TCountingDebugger;
  Ok: Boolean;
begin
  M := TDSManager.Create('m', [], nil);
  N := TDSManager.Create('n', [], nil);
  try
    P := M.Sub_00534F30('var a : Integer; a := ;', PortTraceOptions(cPlain), '');
    AssertTrue('an error', M.F48);
    AssertFalse('after an error', X64_Command.PortTraceOnly);
    P.Free;
    P := M.Sub_00534F30('', PortTraceOptions(cPlain), 'nonsense');        { leaves the routine by Exit }
    AssertFalse('after an early exit', X64_Command.PortTraceOnly);
    P.Free;
    { a compilation inside another one of the same thread: each value is put back }
    X64_Command.PortTraceOnly := True;
    P := N.Sub_00534F30('var a : Integer; a := 1;', Cardinal(cDebug), '');
    AssertTrue('the outer value is back after an inner debugged script', X64_Command.PortTraceOnly);
    P.Free;
    X64_Command.PortTraceOnly := False;
  finally
    X64_Command.PortTraceOnly := False;
    N.Free;
    M.Free;
  end;
  D := RunCounted('var a : Integer; a := 1;', cDebug, Ok);
  AssertTrue('a debugged script after a traced one calls the debugger', Ok and (D.Points > 0));
  D._Release;
end;

type
  TCompileThread = class(TThread)
  public
    Options: Cardinal;
    Wrong: Integer;
    Want: Pointer;
  protected
    procedure Execute; override;
  end;

{ which of the two addresses stands in the code of the program }
function CodeCalls(P: TDSProgram; Hook: Pointer): Boolean;
var
  B: PByte;
  I: Integer;
begin
  Result := False;
  B := PByte(P.Address);
  for I := 0 to 200 do
    if (B[I] = $E8) and (PtrUInt(@B[I + 5]) + PtrUInt(PLongInt(@B[I + 1])^) = PtrUInt(Hook)) then
      Exit(True);
end;

procedure TCompileThread.Execute;
var
  M: TDSManager;
  P: TDSProgram;
  I: Integer;
begin
  M := TDSManager.Create('t', [], nil);
  for I := 1 to 300 do
  begin
    P := M.Sub_00534F30('var a : Integer; a := 1; a := 2; a := 3;', Options, '');
    if M.F48 or not CodeCalls(P, Want) then
      Inc(Wrong);
    P.Free;
  end;
  M.Free;
end;

{ two managers, two threads: the lock of one does not hold the other back }
procedure TTestScriptTraceHooks.TestTwoThreadsCompileAtOnce;
var
  A, B: TCompileThread;
begin
  A := TCompileThread.Create(True);
  B := TCompileThread.Create(True);
  try
    A.Options := PortTraceOptions(cPlain);
    A.Want := @PortTracePoint;
    B.Options := cDebug;
    B.Want := @Sub_0051D010;
    A.Start;
    B.Start;
    A.WaitFor;
    B.WaitFor;
    AssertEquals('scripts for the trace with other hooks', 0, A.Wrong);
    AssertEquals('scripts for the debugger with other hooks', 0, B.Wrong);
  finally
    A.Free;
    B.Free;
  end;
end;

procedure TTestScriptTraceHooks.TestSameReportForNestedCalls;
var
  D, T: string;
begin
  D := FaultReport(cNested, 'nested', cDebug);
  T := FaultReport(cNested, 'nested', PortTraceOptions(cPlain));
  AssertTrue('six levels: ' + D, Pos('depth 6 line 6 ', D) = 1);
  AssertTrue('routines named: ' + D, (Pos('INNER', UpperCase(D)) > 0) and (Pos('OUTER', UpperCase(D)) > 0));
  AssertEquals('the same report', D, T);
end;

type
  TReportThread = class(TThread)
  public
    Options: Cardinal;
    Text: string;
  protected
    procedure Execute; override;
  end;

procedure TReportThread.Execute;
begin
  Text := FaultReport(cNested, 'thread', Options);
end;

function ReportOfThread(Options: Cardinal): string;
var
  T: TReportThread;
begin
  T := TReportThread.Create(True);
  try
    T.Options := Options;
    T.Start;
    T.WaitFor;
    Result := T.Text;
  finally
    T.Free;
  end;
end;

procedure TTestScriptTraceHooks.TestSameReportInAThread;
var
  D: string;
begin
  D := ReportOfThread(cDebug);
  AssertTrue('six levels: ' + D, Pos('depth 6 line 6 ', D) = 1);
  AssertEquals('the same report', D, ReportOfThread(PortTraceOptions(cPlain)));
end;

{ the fault comes after calls that returned: they must not be in the call stack }
procedure TTestScriptTraceHooks.TestSameTraceAfterRoutinesReturned;
const
  S = 'procedure P(n : Integer);'#13#10'begin'#13#10'  if n > 0 then'#13#10'  P(n - 1);'#13#10'end;'#13#10 +
    'P(5);'#13#10'var z : Integer = 0;'#13#10'z := 1 div z;';
var
  D: string;
begin
  D := FaultReport(S, 'returned', cDebug);
  AssertTrue('only the program is left: ' + D, Pos('depth 1 line 7 ', D) = 1);
  AssertEquals('the same report', D, FaultReport(S, 'returned', PortTraceOptions(cPlain)));
end;

initialization
  RegisterTest(TTestScriptTraceHooks);
end.
