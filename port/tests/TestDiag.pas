unit TestDiag;
{ OC3Diag, the error reports of the port: capture of Pascal and hardware exceptions, report and dump files,
  repeated errors, the cossacks.ini settings block, and the script side (compile errors with source excerpts,
  the script call stack of the trace hooks, a fault inside generated script code). }

{$I oc3.inc}

interface

uses
  Windows, Classes, SysUtils, fpcunit, testregistry, OC3Diag;

type
  TTestDiag = class(TTestCase)
  private
    FDir: string;
    function Files(const Mask: string): TStringList;
    function ReadText(const FileName: string): string;
    function AllReports: string;
  protected
    procedure SetUp; override;
    procedure TearDown; override;
  published
    procedure TestPascalExceptionReport;
    procedure TestHardwareFaultHasContext;
    procedure TestCriticalErrors;
    procedure TestRecursionFramesCollapsed;
    procedure TestDumpFile;
    procedure TestReportFilesAndRepeat;
    procedure TestHandledErrorGoesToSessionLog;
    procedure TestSettingsBlock;
    procedure TestPathsAreMasked;
    procedure TestSettingsReadByGameParser;
    procedure TestMissingIniGetsDefaults;
    procedure TestSecondCopySwitch;
    procedure TestScriptCompileErrorExcerpt;
    procedure TestScriptTraceAndFaultInScriptCode;
    procedure TestScriptTraceDropsReturnedRoutines;
    procedure TestErrorInStateFileCodeBlock;
    procedure TestErrorInIncludedScriptFile;
    procedure TestFaultInIncludedScriptFile;
    procedure TestSameScriptFaultReportedOnce;
    procedure TestWindowRulesAndIgnore;
    procedure TestSessionLimits;
    procedure TestSessionLogLimit;
    procedure TestFileOfAMod;
    procedure TestDefinitionErrorInGlobalFile;
    procedure TestSymbolsFastAndNamed;
    procedure TestSymbolsOfAFile;
    procedure TestSourcesKeptOnlyWithTrace;
    procedure TestDefinitionErrorInModCopy;
    procedure TestErrorWhileFirstMessageIsOpen;
  end;

implementation

uses
  Forms, StrUtils, OC3DiagLCL, dsBase, DSManager, DSProgram, OSWSerializer, OSWCrossPlatform, OC3DiagSymbols;

const
  cRaiseMessage = 'diag test exception';

{ kept apart so that the stack trace has a frame of its own }
procedure RaiseTestException;
begin
  raise EConvertError.Create(cRaiseMessage);
end;

procedure WriteFile(const FileName, Text: string);
var
  L: TStringList;
begin
  L := TStringList.Create;
  try
    L.Text := Text;
    L.SaveToFile(FileName);
  finally
    L.Free;
  end;
end;

{ a mod's copy of every file: the reader of the game is replaced by this one in TestFileOfAMod }
function ModReader(const Name: string; out Text, Origin: string): Boolean;
var
  L: TStringList;
begin
  Result := FileExists(Name);
  Text := '';
  Origin := 'mod testmod';
  if not Result then Exit;
  L := TStringList.Create;
  try
    L.LoadFromFile(Name);
    Text := L.Text;
  finally
    L.Free;
  end;
end;

const
  cWriteNilLine = {$I %LINENUM%} + 4;      { the line of the write below }

procedure WriteNil;
begin
  PInteger(PtrUInt($10))^ := 1;
end;

procedure TTestDiag.SetUp;
begin
  FDir := IncludeTrailingPathDelimiter(GetTempDir(False)) + 'oc3diag-test-' + IntToStr(GetCurrentProcessId) + '\';
  ForceDirectories(FDir);
  DiagLogDirOverride := FDir;
  DiagShowDialog := False;
  DiagQuiet := True;
  DiagEnabled := True;
  DiagScriptTrace := True;
  DiagResetSeen;
  DiagResetWindowState;
  DiagResetSessionLog;
  DiagScriptTraceReset;
end;

procedure TTestDiag.TearDown;
var
  SR: TSearchRec;
begin
  if FindFirst(FDir + '*', faAnyFile, SR) = 0 then
  begin
    repeat
      if (SR.Attr and faDirectory) = 0 then
        DeleteFile(FDir + SR.Name);
    until FindNext(SR) <> 0;
    FindClose(SR);
  end;
  RemoveDir(FDir);
  DiagLogDirOverride := '';
end;

function TTestDiag.Files(const Mask: string): TStringList;
var
  SR: TSearchRec;
begin
  Result := TStringList.Create;
  if FindFirst(FDir + Mask, faAnyFile, SR) = 0 then
  begin
    repeat
      Result.Add(SR.Name);
    until FindNext(SR) <> 0;
    FindClose(SR);
  end;
  Result.Sort;
end;

function TTestDiag.AllReports: string;
var
  L: TStringList;
  I: Integer;
begin
  Result := '';
  L := Files('crash_*.txt');
  try
    for I := 0 to L.Count - 1 do
      Result := Result + ReadText(FDir + L[I]);
  finally
    L.Free;
  end;
end;

function TTestDiag.ReadText(const FileName: string): string;
var
  L: TStringList;
begin
  L := TStringList.Create;
  try
    L.LoadFromFile(FileName);
    Result := L.Text;
  finally
    L.Free;
  end;
end;

procedure TTestDiag.TestPascalExceptionReport;
var
  E: TDiagError;
  R: string;
begin
  try
    RaiseTestException;
    Fail('no exception');
  except
    E := DiagCapture('test', dkError, ExceptObject, ExceptAddr, ExceptFrameCount, ExceptFrames);
  end;
  AssertEquals('EConvertError', E.ExClass);
  AssertEquals(cRaiseMessage, E.ExMessage);
  AssertFalse('a Pascal raise has no OS context', E.HasContext);
  AssertFalse('not critical', DiagIsCritical(E));
  R := DiagBuildReport(E);
  AssertTrue('error line', Pos('EConvertError: ' + cRaiseMessage, R) > 0);
  { line info of the test build (-gl): the raise and its caller }
  AssertTrue('raise site named: ' + R, Pos('TestDiag.pas:', R) > 0);
  AssertTrue('routines of the RTL named from the symbol table: ' + R, Pos('FPCUNIT.TTESTCASE.', UpperCase(R)) > 0);
  AssertTrue('symbols read: ' + R, Pos('Symbols:    OC3Tests.exe, ', R) > 0);
  AssertTrue('build line', Pos('Build:', R) > 0);
  AssertTrue('module list', Pos('OC3Tests.exe', R) > 0);
  AssertEquals('no full path of the game folder', 0, Pos(LowerCase(ExtractFilePath(ParamStr(0))), LowerCase(R)));
  AssertEquals('no user folder', 0, Pos(LowerCase(GetEnvironmentVariable('USERPROFILE')), LowerCase(R)));
end;

procedure TTestDiag.TestHardwareFaultHasContext;
var
  E: TDiagError;
begin
  try
    WriteNil;
    Fail('no fault');
  except
    E := DiagCapture('test', dkError, ExceptObject, ExceptAddr, ExceptFrameCount, ExceptFrames);
  end;
  AssertEquals('EAccessViolation', E.ExClass);
  AssertTrue('context from the vectored handler', E.HasContext);
  AssertEquals('access violation code', Int64($C0000005), Int64(E.Rec.ExceptionCode));
  AssertEquals('a write', 1, Integer(E.Rec.ExceptionInformation[0]));
  AssertEquals('to $10', $10, Integer(E.Rec.ExceptionInformation[1]));
  AssertEquals('EIP is the fault address', PtrUInt(E.Address), PtrUInt(E.Ctx.Eip));
  AssertTrue('critical', DiagIsCritical(E));
  AssertTrue('report says writing', Pos('writing address $00000010', DiagBuildReport(E)) > 0);
  AssertTrue('fault in WriteNil: ' + DiagSummary(E), Pos('TestDiag.pas:' + IntToStr(cWriteNilLine), DiagSummary(E)) > 0);
end;

procedure TTestDiag.TestCriticalErrors;
var
  E: TDiagError;
begin
  E := Default(TDiagError);
  E.Kind := dkError;
  E.ExClass := 'EConvertError';
  AssertFalse('convert error', DiagIsCritical(E));
  E.ExClass := 'EInvalidPointer';
  AssertTrue('invalid pointer (heap)', DiagIsCritical(E));
  E.ExClass := 'EOutOfMemory';
  AssertTrue('out of memory', DiagIsCritical(E));
  E.ExClass := 'EStackOverflow';
  AssertTrue('stack overflow', DiagIsCritical(E));
  E.ExClass := 'EAccessViolation';
  E.Kind := dkHandled;
  AssertFalse('handled errors get no dump', DiagIsCritical(E));
  E.Kind := dkFatal;
  E.ExClass := 'EConvertError';
  AssertTrue('every fatal error', DiagIsCritical(E));
end;

{ a stack overflow fills the trace with one return address: one line and a count, the callers stay visible }
procedure TTestDiag.TestRecursionFramesCollapsed;
var
  E: TDiagError;
  S: string;
  I: Integer;
begin
  E := Default(TDiagError);
  E.Kind := dkError;
  E.ExClass := 'EStackOverflow';
  E.Address := @TTestDiag.TestCriticalErrors;
  SetLength(E.Frames, 40);
  for I := 0 to 36 do
    E.Frames[I] := @TTestDiag.TestDumpFile;
  for I := 37 to 39 do
    E.Frames[I] := Pointer(PtrUInt(@TTestDiag.TestPathsAreMasked) + PtrUInt(I));
  S := DiagBuildReport(E);
  AssertTrue('one line for the run: ' + S, Pos('(the frame above repeats 36 more times: recursion)', S) > 0);
  AssertTrue('the frames after it are listed: ' + S, Pos('  #38  ', S) > 0);
  AssertTrue('and numbered by their place on the stack: ' + S, Pos('  #40  ', S) > 0);
  AssertEquals('the repeated frame is not listed again', 0, Pos('  #3  ', S));
end;

procedure TTestDiag.TestDumpFile;
var
  F: TFileStream;
  Sig: array[0..3] of AnsiChar;
  E: TDiagError;
begin
  try
    WriteNil;
  except
    E := DiagCapture('test', dkError, ExceptObject, ExceptAddr, ExceptFrameCount, ExceptFrames);
  end;
  AssertTrue('dump written', DiagWriteDump(FDir + 'test.dmp', @E));
  F := TFileStream.Create(FDir + 'test.dmp', fmOpenRead or fmShareDenyNone);
  try
    F.ReadBuffer(Sig, 4);
    AssertEquals('minidump signature', 'MDMP', string(Sig));
    AssertTrue('not empty', F.Size > 10000);
  finally
    F.Free;
  end;
end;

procedure TTestDiag.TestReportFilesAndRepeat;
var
  L: TStringList;
  Answer: TDiagAnswer;
  I: Integer;
begin
  for I := 1 to 2 do
    try
      WriteNil;
    except
      Answer := DiagReportCurrent('test loop', dkError);
      AssertTrue('may go on', Answer = daContinue);
    end;
  L := Files('crash_*.txt');
  try
    AssertEquals('one report for the same error twice', 1, L.Count);
    AssertTrue('report text', Pos('ACCESS_VIOLATION', ReadText(FDir + L[0])) > 0);
    AssertTrue('report lists its dump', Pos('.dmp', ReadText(FDir + L[0])) > 0);
  finally
    L.Free;
  end;
  L := Files('crash_*.dmp');
  try
    AssertEquals('a dump for an access violation', 1, L.Count);
  finally
    L.Free;
  end;
  AssertTrue('the repeat is in the session log', Pos('again (2 times):', ReadText(DiagSessionLogName)) > 0);
  { a Pascal error: a report without a dump }
  try
    RaiseTestException;
  except
    DiagReportCurrent('test loop', dkError);
  end;
  L := Files('crash_*.dmp');
  try
    AssertEquals('no dump for a convert error', 1, L.Count);
  finally
    L.Free;
  end;
end;

procedure TTestDiag.TestHandledErrorGoesToSessionLog;
var
  L: TStringList;
  S: string;
begin
  try
    RaiseTestException;
  except
    DiagHandled('OnException: Test');
  end;
  L := Files('crash_*');
  try
    AssertEquals('handled errors make no report files', 0, L.Count);
  finally
    L.Free;
  end;
  S := ReadText(DiagSessionLogName);
  AssertTrue('site', Pos('OnException: Test', S) > 0);
  AssertTrue('message', Pos(cRaiseMessage, S) > 0);
  AssertTrue('stack trace', Pos('Stack trace:', S) > 0);
end;

const
  cIni = 'section.begin'#13#10'   GameSaveDirectoryPath=oc3port'#13#10'   LogFileName = cos'#13#10 +
    'section.end'#13#10;

procedure TTestDiag.TestSettingsBlock;
var
  S, S2: string;
begin
  S := DiagEnsureSettingsText(cIni);
  AssertTrue('keys added', Pos('Diagnostics.Enabled = true', S) > 0);
  {$IFDEF OC3DEVBUILD}
  AssertTrue('development build: the error window is on', Pos('Diagnostics.ErrorDialog = true', S) > 0);
  {$ELSE}
  AssertTrue('the error window is off by default', Pos('Diagnostics.ErrorDialog = false', S) > 0);
  {$ENDIF}
  AssertTrue('inside the section', Pos('Diagnostics.MaxDumps', S) < Pos('section.end', S));
  AssertTrue('the old keys stay', Pos('LogFileName = cos', S) > 0);
  S2 := DiagEnsureSettingsText(S);
  AssertEquals('added once', S, S2);
  AssertEquals('no section: unchanged', 'abc', DiagEnsureSettingsText('abc'));
end;

procedure TTestDiag.TestPathsAreMasked;
var
  Game, Profile, S: string;
begin
  Game := ExtractFilePath(ParamStr(0));
  Profile := GetEnvironmentVariable('USERPROFILE');
  S := DiagMaskPaths('report ' + Game + 'logs\crash_1.txt; log ' + UpperCase(Game) + 'log\cos.log; save ' +
    Profile + '\Documents\oc3port\x.sav');
  AssertTrue('game folder relative: ' + S, Pos('report logs\crash_1.txt', S) > 0);
  AssertTrue('case of the drive letter does not matter: ' + S, Pos('log log\cos.log', S) > 0);
  AssertTrue('user folder hidden: ' + S, Pos('%USERPROFILE%\Documents\oc3port\x.sav', S) > 0);
  AssertEquals('no user name left', 0, Pos(Profile, S));
end;

procedure TTestDiag.TestSettingsReadByGameParser;
var
  Doc: TOSWParserEx;
  St: TStringStream;
  S: string;
begin
  S := DiagEnsureSettingsText(cIni);
  S := StringReplace(S, 'Diagnostics.FullDump = false', 'Diagnostics.FullDump = true', []);
  S := StringReplace(S, 'Diagnostics.MaxDumps = 10', 'Diagnostics.MaxDumps = 3', []);
  St := TStringStream.Create(S);
  Doc := TOSWParserEx.Create;
  try
    AssertTrue('parsed', Doc.Sub_0089917C(St));
    AssertTrue('one section', Doc.Sub_0089909C > 0);
    with Doc.Sub_008990A4(0) do
    begin
      AssertEquals('old key still read', 'cos', Sub_00896BAC('LogFileName', ''));
      AssertTrue('Enabled', Sub_008967B4('Diagnostics.Enabled', False));
      AssertTrue('FullDump', Sub_008967B4('Diagnostics.FullDump', False));
      AssertEquals('MaxDumps', 3, Sub_00896A8C('Diagnostics.MaxDumps', 10));
    end;
  finally
    Doc.Free;
    St.Free;
  end;
end;

{ OpenCossacks3.ini: a missing one is written with the defaults (the original's save folder, the log switches,
  the Diagnostics block); an existing one keeps its keys and gets the block once }
procedure TTestDiag.TestMissingIniGetsDefaults;
var
  Name: string;
  L: TStringList;
  Doc: TOSWParserEx;
begin
  Name := GetTempDir + 'oc3-test-ini-' + IntToStr(GetCurrentProcessId) + '.ini';
  DeleteFile(Name);
  L := TStringList.Create;
  Doc := TOSWParserEx.Create;
  try
    DiagEnsureSettingsFile(Name);
    AssertTrue('written', FileExists(Name));
    AssertTrue('read by the game''s parser', Doc.Sub_008990CC(Name) and (Doc.Sub_0089909C > 0));
    with Doc.Sub_008990A4(0) do
    begin
      AssertEquals('the save folder of the original', 'cossacks', Sub_00896BAC('GameSaveDirectoryPath', ''));
      AssertTrue('log on', Sub_008967B4('LogFileEnabled', False));
      AssertEquals('log name', 'cos', Sub_00896BAC('LogFileName', ''));
      AssertTrue('Diagnostics.Enabled', Sub_008967B4('Diagnostics.Enabled', False));
    end;
    L.Text := cIni;
    L.SaveToFile(Name);
    DiagEnsureSettingsFile(Name);
    L.LoadFromFile(Name);
    AssertTrue('own save folder kept', Pos('GameSaveDirectoryPath=oc3port', L.Text) > 0);
    AssertTrue('block added', Pos('Diagnostics.Enabled', L.Text) > 0);
    AssertEquals('added once', L.Text, DiagEnsureSettingsText(L.Text));
  finally
    Doc.Free;
    L.Free;
    DeleteFile(Name);
  end;
end;

{ the start-up mutex of the original: AllowSecondCopy in the ini of the exe lets another copy start (OC3Tests.ini
  here, read from the current folder as the game reads its own) }
procedure TTestDiag.TestSecondCopySwitch;
var
  Name: string;
  L: TStringList;
begin
  Name := OSWCrossPlatform.Sub_0089208C;
  if FileExists(Name) then
    Exit;                                         { not ours to change }
  L := TStringList.Create;
  try
    AssertFalse('no ini, no switch: not allowed', OSWCrossPlatform.PortSecondCopyAllowed);
    L.Text := 'section.begin'#13#10'   AllowSecondCopy = true'#13#10'section.end'#13#10;
    L.SaveToFile(Name);
    AssertTrue('AllowSecondCopy = true', OSWCrossPlatform.PortSecondCopyAllowed);
    L.Text := DiagDefaultSettingsText;
    L.SaveToFile(Name);
    AssertFalse('the default ini: not allowed', OSWCrossPlatform.PortSecondCopyAllowed);
  finally
    L.Free;
    DeleteFile(Name);
  end;
end;

procedure TTestDiag.TestScriptCompileErrorExcerpt;
var
  M: TDSManager;
  P: TDSProgram;
  S, Log: string;
  N: Integer;
begin
  N := DiagScriptErrorCount;
  M := TDSManager.Create('m', [], nil);
  try
    DiagCompileContext := 'test script';
    { "Unknown Name" at qq: the compiler counts lines from 0 and columns from 1 }
    S := 'var a: Integer;'#13#10'begin'#13#10'  a := 1;'#13#10'  qq := 2;'#13#10'end';
    P := M.Sub_00534F30(S, Cardinal($180), '');
    DiagCompileContext := '';
    AssertTrue('an error', M.F48);
    AssertEquals('counted', N + 1, DiagScriptErrorCount);
    Log := ReadText(DiagSessionLogName);
    AssertTrue('context', Pos('[test script]', Log) > 0);
    AssertTrue('compiler message: ' + Log, Pos('Line: 3, Column: 3', Log) > 0);
    AssertTrue('excerpt marks the 4th line of the file: ' + Log, Pos('4> ' + '  qq := 2;', Log) > 0);
    AssertTrue('window text', Pos('test script', DiagScriptErrorsText) > 0);
    P.Free;
  finally
    M.Free;
  end;
end;

procedure TTestDiag.TestScriptTraceAndFaultInScriptCode;
var
  M: TDSManager;
  P: TDSProgram;
  S, T: string;
  E: TDiagError;
  Raised: Boolean;
begin
  M := TDSManager.Create('m', [], nil);
  try
    DiagCompileContext := 'fault script';
    S := 'var a, b: Integer;'#13#10'begin'#13#10'  a := 1;'#13#10'  b := 0;'#13#10'  a := a div b;'#13#10'end';
    P := M.Sub_00534F30(S, Cardinal($180 or $40), '');
    DiagCompileContext := '';
    AssertFalse('compiled: ' + M.F44.Text, M.F48);
    Raised := False;
    try
      P.Sub_0051D464;
    except
      Raised := True;
      E := DiagCapture('test', dkError, ExceptObject, ExceptAddr, ExceptFrameCount, ExceptFrames);
    end;
    AssertTrue('the division faults', Raised);
    AssertEquals('EDivByZero', E.ExClass);
    AssertTrue('the fault is in generated code', DiagIsGeneratedCode(E.Address));
    AssertTrue('critical', DiagIsCritical(E));
    AssertTrue('a script frame', DiagScriptTraceDepth > 0);
    AssertEquals('statement line of the division (compiler count from 0)', 4, DiagScriptTraceTop.Line);
    T := DiagSummary(E);
    AssertTrue('script stack in the summary: ' + T, Pos('Script call stack:', T) > 0);
    AssertTrue('context named: ' + T, Pos('fault script', T) > 0);
    AssertTrue('source line marked: ' + T, Pos('5> ' + '  a := a div b;', T) > 0);
    AssertTrue('generated code named: ' + T, Pos('generated script code', T) > 0);
    P.Free;
  finally
    M.Free;
  end;
end;

procedure TTestDiag.TestScriptTraceDropsReturnedRoutines;
var
  F: TDiagScriptFrame;
begin
  DiagScriptTraceReset;
  { frames: the caller has the higher EBP }
  DiagScriptEnter(nil, Pointer($5000));
  DiagScriptPoint(nil, Pointer($5000), 1, 1);
  DiagScriptEnter(nil, Pointer($4000));
  DiagScriptPoint(nil, Pointer($4000), 7, 2);
  AssertEquals('two routines', 2, DiagScriptTraceDepth);
  F := DiagScriptTraceTop;
  AssertEquals(7, F.Line);
  DiagScriptLeave(nil, Pointer($4000));
  AssertEquals('callee left', 1, DiagScriptTraceDepth);
  { an exception skipped the leave of a callee: the next statement of the caller drops it }
  DiagScriptEnter(nil, Pointer($4000));
  DiagScriptPoint(nil, Pointer($5000), 3, 1);
  AssertEquals('stale callee dropped', 1, DiagScriptTraceDepth);
  AssertEquals(3, DiagScriptTraceTop.Line);
  DiagScriptTraceReset;
end;

{ the code of a state comes from the "Code : struct.begin" block of its .inc file: the error names the file
  line of the block, not the line of the compiled text }
procedure TTestDiag.TestErrorInStateFileCodeBlock;
var
  M: TDSManager;
  P: TDSProgram;
  F, Log: string;
begin
  F := FDir + 'onstate_a.inc';
  WriteFile(F,
    'section.begin'#13#10 +
    '   Name = OnTest'#13#10 +
    '   Code : struct.begin'#13#10 +
    '      [*] = ;var x: Integer;'#13#10 +
    '      [*] = ;begin'#13#10 +
    '      [*] = ;  x := ;'#13#10 +
    '      [*] = ;end'#13#10 +
    '   struct.end'#13#10 +
    'section.end');
  M := TDSManager.Create('m', [], nil);
  try
    DiagCompileContext := 'script state ''OnTest''';
    DiagCompileCodeFile := F;
    P := M.Sub_00534F30('var x: Integer;'#13#10'begin'#13#10'  x := ;'#13#10'end', Cardinal($180), '');
    DiagCompileContext := '';
    DiagCompileCodeFile := '';
    AssertTrue('an error', M.F48);
    Log := ReadText(DiagSessionLogName);
    AssertTrue('file and its line: ' + Log, Pos('onstate_a.inc, line 7', Log) > 0);
    AssertEquals('found through the code block, no note: ' + Log, 0, Pos('[line not found', Log));
    AssertTrue('line of the file marked: ' + Log, Pos('7> end', Log) > 0);
    AssertTrue('lines around it numbered as in the file: ' + Log, Pos('6|   x := ;', Log) > 0);
    AssertTrue('in the text of the window: ' + DiagScriptErrorsText, Pos('onstate_a.inc, line 7', DiagScriptErrorsText) > 0);
    P.Free;
  finally
    M.Free;
  end;
end;

{ the global scripts: the code block of dmscript.source, then each file of its "files" list after a line
  "//#include<name>"; a line of an included file is counted from that marker }
procedure TTestDiag.TestErrorInIncludedScriptFile;
var
  Src, T: string;
begin
  WriteFile(FDir + 'lib_b.script', 'procedure A;'#13#10'begin'#13#10'  qq := 1;'#13#10'end;');
  Src := 'gint := 0;'#13#10'//#include<' + FDir + 'lib_b.script>'#13#10 +
    'procedure A;'#13#10'begin'#13#10'  qq := 1;'#13#10'end;';
  { compiler line 4 (from 0) = third line of lib_b.script }
  T := DiagScriptLocation(Src, FDir + 'dmscript_b.source', 4, 3, 1);
  AssertTrue('file of the include: ' + T, Pos('lib_b.script, line 3, column 3', T) > 0);
  AssertTrue('origin: ' + T, Pos('(file)', T) > 0);
  AssertTrue('line marked with its number in the file: ' + T, Pos('3>   qq := 1;', T) > 0);
  AssertTrue('caret under the column: ' + T, Pos(sLineBreak + '            ^', T) > 0);
  { the marker line itself is added by the loader }
  T := DiagScriptLocation(Src, '', 1, 0, 0);
  AssertTrue('marker line: ' + T, Pos('line added by the script loader', T) > 0);
end;

{ a fault at run time inside a routine of an included file: the script call stack names the file and line }
procedure TTestDiag.TestFaultInIncludedScriptFile;
var
  M: TDSManager;
  P: TDSProgram;
  Lib, Src, T: string;
  E: TDiagError;
  Raised: Boolean;
begin
  Lib := 'procedure Divide();'#13#10'begin'#13#10'  var a : Integer = 1;'#13#10'  var b : Integer = 0;'#13#10 +
    '  a := 2;'#13#10'  a := a div b;'#13#10'end;';
  WriteFile(FDir + 'lib_c.script', Lib);
  Src := 'var gint : Integer = 0;'#13#10'//#include<' + FDir + 'lib_c.script>'#13#10 + Lib + #13#10'Divide();';
  M := TDSManager.Create('m', [], nil);
  try
    DiagCompileContext := 'global scripts (test)';
    DiagCompileCodeFile := FDir + 'dmscript_c.source';
    P := M.Sub_00534F30(Src, Cardinal($180 or $40), '');
    DiagCompileContext := '';
    DiagCompileCodeFile := '';
    AssertFalse('compiled: ' + M.F44.Text, M.F48);
    Raised := False;
    try
      P.Sub_0051D464;
    except
      Raised := True;
      E := DiagCapture('test', dkError, ExceptObject, ExceptAddr, ExceptFrameCount, ExceptFrames);
    end;
    AssertTrue('the division faults', Raised);
    T := DiagSummary(E);
    AssertTrue('routine named: ' + T, Pos('DIVIDE', UpperCase(T)) > 0);
    AssertTrue('file and line: ' + T, Pos('lib_c.script, line 6', T) > 0);
    AssertTrue('line marked: ' + T, Pos('6>   a := a div b;', T) > 0);
    P.Free;
  finally
    M.Free;
  end;
end;

{ a script compiled again has its code at a new address: the same fault in it is still one report }
procedure TTestDiag.TestSameScriptFaultReportedOnce;
var
  M: TDSManager;
  P: TDSProgram;
  I, N: Integer;
  L: TStringList;
begin
  L := Files('crash_*.txt');
  N := L.Count;
  L.Free;
  M := TDSManager.Create('m', [], nil);
  try
    for I := 1 to 2 do
    begin
      DiagCompileContext := 'state (repeat test)';
      P := M.Sub_00534F30('var a, b: Integer;'#13#10'begin'#13#10'  a := 1;'#13#10'  b := 0;'#13#10 +
        '  a := a div b;'#13#10'end', Cardinal($80 or $40), '');
      DiagCompileContext := '';
      AssertFalse('compiled: ' + M.F44.Text, M.F48);
      try
        try
          P.Sub_0051D464;
        except
          DiagReportCurrent('test loop', dkError);
        end;
      finally
        P.Free;
      end;
    end;
  finally
    M.Free;
  end;
  L := Files('crash_*.txt');
  try
    AssertEquals('one report for both compiles', N + 1, L.Count);
  finally
    L.Free;
  end;
  AssertTrue('the second one is a line in the session log',
    Pos('again (2 times): EDivByZero', ReadText(DiagSessionLogName)) > 0);
end;

var
  WindowCalls: Integer;
  WindowKey: string;
  WindowCanContinue: Boolean;

function FakeWindow(const Title, Intro, Details: string; const Files: array of string; CanContinue: Boolean;
  const Key: string): TDiagAnswer;
begin
  Inc(WindowCalls);
  WindowKey := Key;
  WindowCanContinue := CanContinue;
  Result := daContinue;
end;

procedure FaultAt(N: Integer);
var
  M: string;
begin
  { a different place for each N: a different error (the place makes an error, not its text) }
  M := 'test error ' + IntToStr(N);
  case N of
    1: raise EConvertError.Create(M);
    2: raise EConvertError.Create(M);
    3: raise EConvertError.Create(M);
    4: raise EConvertError.Create(M);
    5: raise EConvertError.Create(M);
    6: raise EConvertError.Create(M);
    7: raise EConvertError.Create(M);
    8: raise EConvertError.Create(M);
  else
    raise EConvertError.Create(M);
  end;
end;

{ the window is not shown for an error the player ignores, nor for any after "Ignore all errors", nor again
  soon after the player closed it; the reports are written all the same }
procedure TTestDiag.TestWindowRulesAndIgnore;
var
  Old: TDiagWindowProc;
  L: TStringList;
  E: TDiagError;
  Key: string;
begin
  Old := DiagWindow;
  DiagWindow := @FakeWindow;
  DiagShowDialog := True;
  WindowCalls := 0;
  try
    try
      WriteNil;
    except
      DiagReportCurrent('test loop', dkError);
      E := DiagCapture('test loop', dkError, ExceptObject, ExceptAddr, ExceptFrameCount, ExceptFrames);
    end;
    Key := DiagErrorKey(E);
    AssertEquals('shown for the first error', 1, WindowCalls);
    AssertTrue('the game goes on behind the window', WindowCanContinue);
    AssertEquals('the window knows the error', Key, WindowKey);
    AssertTrue('allowed before the player answers', DiagWindowAllowed('other', False));
    DiagIgnoreError(Key);
    AssertFalse('an ignored error: no window', DiagWindowAllowed(Key, False));
    AssertTrue('other errors still may', DiagWindowAllowed('other', False));
    AssertTrue('a fatal error always', DiagWindowAllowed(Key, True));
    DiagWindowClosed;
    DiagWindowPauseMs := 60000;
    AssertFalse('closed just now: no new window', DiagWindowAllowed('other', False));
    DiagWindowPauseMs := 0;
    AssertTrue('after the pause: a new window', DiagWindowAllowed('other', False));
    DiagIgnoreAllErrors;
    AssertFalse('ignore all', DiagWindowAllowed('other', False));
    try
      FaultAt(1);
    except
      DiagReportCurrent('test loop', dkError);
    end;
    AssertEquals('no window after "ignore all"', 1, WindowCalls);
    L := Files('crash_*.txt');
    try
      AssertEquals('the reports are written all the same', 2, L.Count);
    finally
      L.Free;
    end;
    AssertTrue('the answer is in the session log',
      Pos('the player ignores all errors', ReadText(DiagSessionLogName)) > 0);
  finally
    DiagWindow := Old;
    DiagShowDialog := False;
    DiagWindowPauseMs := 10000;
  end;
end;

{ hundreds of errors: at most DiagSessionReportLimit reports and DiagSessionDumpLimit dumps in a session; the
  rest are lines in the session log; a repeated error is a line for the first few times and then every 100th }
procedure TTestDiag.TestSessionLimits;
var
  L: TStringList;
  I, N: Integer;
  S: string;
begin
  DiagSessionReportLimit := 5;
  try
    for I := 1 to 8 do
      try
        FaultAt(I);
      except
        DiagReportCurrent('test site ' + IntToStr(I), dkError);   { a different error each time }
      end;
  finally
    DiagSessionReportLimit := 50;
  end;
  L := Files('crash_*.txt');
  try
    AssertEquals('reports up to the limit', 5, L.Count);
  finally
    L.Free;
  end;
  S := ReadText(DiagSessionLogName);
  AssertTrue('the others are lines: ' + S, Pos('test error 8', S) > 0);
  AssertTrue('with the reason: ' + S, Pos('no report: 5 written in this session', S) > 0);
  DiagResetWindowState;
  DiagResetSeen;
  for I := 1 to 5 do
    try
      WriteNil;
    except
      DiagReportCurrent('test site ' + IntToStr(I), dkError);   { five different access violations }
    end;
  L := Files('crash_*.dmp');
  try
    AssertEquals('dumps up to the limit', DiagSessionDumpLimit, L.Count);
  finally
    L.Free;
  end;
  AssertTrue('a report says why it has no dump', Pos('no dump: 3 written in this session',
    ReadText(DiagSessionLogName) + AllReports) > 0);
  { a repeated error: lines for 2..10, then every hundredth }
  DiagResetSeen;
  for I := 1 to 250 do
    try
      FaultAt(0);
    except
      DiagReportCurrent('test loop', dkError);
    end;
  S := ReadText(DiagSessionLogName);
  N := 0;
  I := Pos('again (', S);
  while I > 0 do
  begin
    Inc(N);
    I := PosEx('again (', S, I + 1);
  end;
  AssertEquals('lines for 2..10, 100, 200', 11, N);
end;

{ the session log stops at its size limit with a line that says so; the logs of old sessions are removed }
procedure TTestDiag.TestSessionLogLimit;
var
  I: Integer;
  S: string;
  L: TStringList;
begin
  for I := 1 to 30 do
    WriteFile(FDir + 'session_2000010' + Format('%.2d', [I]) + '_000000_1.log', 'old');
  DiagResetSessionLog;
  DiagMaxSessionLogBytes := 2000;
  try
    for I := 1 to 100 do
      DiagSessionWrite('line ' + IntToStr(I) + ' of the session log, long enough to fill it soon');
  finally
    DiagMaxSessionLogBytes := 50 shl 20;
  end;
  S := ReadText(DiagSessionLogName);
  AssertTrue('stopped near the limit: ' + IntToStr(Length(S)), Length(S) < 2200);
  AssertTrue('says why', Pos('the session log reached', S) > 0);
  AssertEquals('no line after it', 0, Pos('line 100 ', S));
  L := Files('session_*.log');
  try
    AssertEquals('the last sessions are kept', DiagMaxSessionLogs, L.Count);
  finally
    L.Free;
  end;
end;

{ files are read the way the game reads them; a file a mod replaces is named as the mod's }
procedure TTestDiag.TestFileOfAMod;
var
  T: string;
begin
  WriteFile(FDir + 'lib_d.script', 'x := 1;'#13#10'y := ;');
  DiagReadFile := @ModReader;
  try
    T := DiagScriptLocation('//#include<' + FDir + 'lib_d.script>'#13#10'x := 1;'#13#10'y := ;', '', 2, 6, 0);
  finally
    DiagReadFile := nil;
  end;
  AssertTrue('mod named: ' + T, Pos('lib_d.script, line 2, column 6 of the code (mod testmod)', T) > 0);
end;

{ dmscript.global holds constants, variables and classes that are not compiled as code: their errors name the
  line that defines the name }
procedure TTestDiag.TestDefinitionErrorInGlobalFile;
var
  F, Log: string;
  N: Integer;
begin
  F := FDir + 'dmscript_e.global';
  WriteFile(F, '// constants'#13#10'section.begin'#13#10'   gc_badx = 2;'#13#10'   gc_bad = 1 +;'#13#10 +
    'section.end');
  N := DiagScriptErrorCount;
  DiagScriptDefinitionError('dmscript.global: failed to create constant: gc_bad = 1 +', F, 'gc_bad');
  AssertEquals('counted', N + 1, DiagScriptErrorCount);
  Log := ReadText(DiagSessionLogName);
  AssertTrue('message: ' + Log, Pos('failed to create constant: gc_bad = 1 +', Log) > 0);
  AssertTrue('file and line, not the longer name above: ' + Log, Pos('dmscript_e.global, line 4', Log) > 0);
  AssertTrue('line marked: ' + Log, Pos('4>    gc_bad = 1 +;', Log) > 0);
end;

{ OC3DiagSymbols: lines from .debug_line, routine names from the COFF symbol table (also of the RTL, which has
  no line information), and every lookup fast (the RTL reader took about a second per address) }
procedure TTestDiag.TestSymbolsFastAndNamed;
var
  T0: QWord;
  I: Integer;
  S: string;
begin
  AssertTrue('loaded', SymbolsLoad);
  T0 := GetTickCount64;
  for I := 1 to 20 do
    S := DiagDescribeAddress(Pointer(PtrUInt(@SysUtils.Format) + PtrUInt(I)), False);
  AssertTrue('20 lookups in well under a second', GetTickCount64 - T0 < 500);
  AssertTrue('RTL routine named: ' + S, Pos('SYSUTILS.FORMAT', S) > 0);
  S := DiagDescribeAddress(@WriteNil, False);
  AssertTrue('test unit line: ' + S, Pos('TestDiag.pas:', S) > 0);
  AssertTrue('a routine without a symbol is not given the name of another one: ' + S, Pos('(local routine)', S) > 0);
  S := DiagDescribeAddress(@DSProgram.Sub_0051D010, False);
  AssertTrue('method of a game unit: ' + S, Pos('DSProgram.pas:', S) > 0);
  AssertTrue('its symbol: ' + S, Pos('DSPROGRAM.SUB_0051D010', S) > 0);
  AssertEquals('demangle a method', 'WINMAIN.TDIAGSELFTEST.RUN', SymbolsDemangle('WINMAIN$_$TDIAGSELFTEST_$__$$_RUN$TOBJECT'));
  AssertEquals('demangle a routine', 'SYSUTILS.FORMAT', SymbolsDemangle('SYSUTILS_$$_FORMAT$ANSISTRING$array_of_const$$ANSISTRING'));
  AssertEquals('other names kept', 'fpc_raiseexception', SymbolsDemangle('fpc_raiseexception'));
end;

{ OC3Symbolize reads the symbols of a file (a release .dbg) and resolves module offsets of a report with them;
  here the test exe itself stands in for the .dbg }
procedure TTestDiag.TestSymbolsOfAFile;
var
  S: string;
  Rva: PtrUInt;
  Info: TSymbolInfo;
begin
  Rva := PtrUInt(@SysUtils.Format) + 3 - PtrUInt(GetModuleHandle(nil));
  AssertTrue('loaded from the file', SymbolsLoadFile(ParamStr(0)));
  AssertTrue('offset resolved', SymbolsLookup(Pointer(SymbolsImageBase + Rva), Info));
  AssertEquals('SYSUTILS.FORMAT (nearest symbol)', Info.Routine);
  AssertEquals('a build with debug information inside the exe has no .dbg build id', '', SymbolsBuildId);
  S := SymbolsSummary;
  AssertTrue('loaded again', SymbolsLoadFile(ParamStr(0)));
  AssertEquals('a second load replaces the tables, it does not add to them', S, SymbolsSummary);
end;

{ the sources of compiled programs serve only the script call stack: without the trace none is kept }
procedure TTestDiag.TestSourcesKeptOnlyWithTrace;
var
  N: Integer;
begin
  N := DiagScriptSourceCount;
  DiagScriptTrace := False;
  DiagScriptRegister(Pointer($1234), 'a := 1;', 'test', '');
  AssertEquals('not kept without the trace', N, DiagScriptSourceCount);
  DiagScriptTrace := True;
  DiagScriptRegister(Pointer($1234), 'a := 1;', 'test', '');
  AssertEquals('kept with the trace', N + 1, DiagScriptSourceCount);
  DiagScriptUnregister(Pointer($1234));
  AssertEquals('dropped with the program', N, DiagScriptSourceCount);
end;

{ the copies of dmscript.global in mods are loaded from the mod, not from the file the game sees: the error is
  looked up in the text of the copy and names the mod }
procedure TTestDiag.TestDefinitionErrorInModCopy;
var
  Log: string;
begin
  DiagDefinitionText := 'section.begin'#13#10'   gc_mod_a = 1;'#13#10'   gc_mod_bad = 2 shl;'#13#10'section.end';
  DiagDefinitionOrigin := 'mod testmod';
  try
    DiagScriptDefinitionError('dmscript.global: failed to create constant: gc_mod_bad = 2 shl', FDir + 'none.global',
      'gc_mod_bad');
  finally
    DiagDefinitionText := '';
    DiagDefinitionOrigin := '';
  end;
  Log := ReadText(DiagSessionLogName);
  AssertTrue('line of the copy, mod named: ' + Log, Pos('none.global, line 3 (mod testmod)', Log) > 0);
  AssertTrue('its text: ' + Log, Pos('3>    gc_mod_bad = 2 shl;', Log) > 0);
end;

var
  Notices: string;

procedure MainLoopError(const Msg: string);
begin
  try
    raise EConvertError.Create(Msg);
  except
    Application.HandleException(nil);
  end;
end;

{ in place of the message box: a timer of the game makes errors while it is open }
procedure NoticeWithErrors(const Msg: string);
begin
  Notices := Notices + Msg + ';';
  MainLoopError('second error');
  MainLoopError('third error');
end;

{ without the error window the first error shows a message box. The LCL ends the program without a word at an error
  that comes while HandleException handles another one, so the box must not be open inside HandleException: with it
  there this test program ends here }
procedure TTestDiag.TestErrorWhileFirstMessageIsOpen;
var
  S: string;
begin
  Notices := '';
  DiagNotice := NoticeWithErrors;
  DiagHookApplication;
  try
    MainLoopError('first error');
    AssertEquals('the message waits for the message loop', '', Notices);
    Application.ProcessMessages;
    AssertEquals('one message, for the first error', 'first error;', Notices);
    MainLoopError('fourth error');
    Application.ProcessMessages;
    AssertEquals('no message for later errors', 'first error;', Notices);
  finally
    DiagUnhookApplication;
    DiagNotice := nil;
  end;
  { one place in the program: one report file, and a line for each later error }
  AssertTrue('the report of the first error', Pos('EConvertError: first error', AllReports) > 0);
  S := ReadText(DiagSessionLogName);
  AssertTrue('the second error: ' + S, Pos('again (2 times): EConvertError: second error', S) > 0);
  AssertTrue('the third error: ' + S, Pos('again (3 times): EConvertError: third error', S) > 0);
  AssertTrue('the fourth error: ' + S, Pos('again (4 times): EConvertError: fourth error', S) > 0);
end;

initialization
  RegisterTest(TTestDiag);

end.
