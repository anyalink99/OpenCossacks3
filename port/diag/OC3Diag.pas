unit OC3Diag;

{$I oc3.inc}

{ OpenCossacks3 port: error reports for players (port-only code, no counterpart in the original game).

  On a program error or a script error the game writes the details to the logs\ folder next to the executable
  and, with Diagnostics.ErrorDialog = true (off by default), shows a window with the error, the place and the
  stack trace (or %LOCALAPPDATA%\OpenCossacks3\logs
  when that folder is not writable):
    logs\crash_<time>_<pid>.txt     report of an error that reached the top level (main loop, unhandled)
    logs\crash_<time>_<pid>.dmp     minidump, for critical errors only (see DiagIsCritical)
    logs\session_<time>_<pid>.log   errors the game handles itself ("OnException: ..."), script compile errors
  Players can take a screenshot of the window and send the files to the developers.

  How errors arrive here:
    - Application main loop (LCL): OC3DiagLCL adds an exception handler to the application.
    - Exceptions nobody catches: ExceptProc (the RTL calls it before it stops the program).
    - OS faults the RTL cannot turn into exceptions: a top-level exception filter, installed in a chain in
      front of the RTL's own filter (win32 FPC converts hardware faults to exceptions in that filter).
    - A vectored exception handler only copies the CPU context of hardware faults for the report and the
      dump; it never changes how an exception is handled.
    - Script compiler errors: DSManager calls DiagScriptCompileErrors.
    - Script trace: the script code generator emits a debugger call at each statement and at the entry and
      exit of each routine (compile option bit 6, $40). DSProgram forwards them to DiagScriptPoint/Enter/Leave,
      which keep a small per-thread script call stack for the report.
    - Script definitions of dmscript.global (constants, variables, classes) that fail: XDMScript calls
      DiagScriptDefinitionError with the file and the name; the report shows the defining line of the file.

  Script lines and their files (DiagScriptLocation): the compiled text of a state is the "Code : struct.begin"
  block of its .inc file (or of the .aix of its machine); the global scripts are the code block of
  dmscript.source followed by the files of its "files" list, each after a line "//#include<name>". The callers
  name the file of the code block in DiagCompileCodeFile; included files are found from the marker lines. Files
  are read through DiagReadFile, which reads them as the game does (mods first) and names a mod that replaced
  one. Reports name the file, its line and the text around it.

  Addresses: OC3DiagSymbols reads the line table and the symbols of the executable (or of OpenCossacks3.dbg of a
  release build) once and answers by binary search; a report also gives module+offset of every frame, so a
  stack can be resolved later against the symbols of the same build (Build: line of the report).

  Paths in reports and in the window are relative to the game folder; other folders of the user are written as
  %USERPROFILE%, %LOCALAPPDATA%, %APPDATA% and %TEMP% (DiagMaskPaths), so that no user name is sent.

  Settings: keys Diagnostics.* in OpenCossacks3.ini (DiagEnsureSettingsText adds them with comments; WinMain reads
  them with the game's own parser and calls DiagApplySettings). Command line overrides for tests: -nodiag,
  -noscripttrace, -errordialog, -noerrordialog (also no message boxes), -fulldump; environment
  OC3_ERROR_DIALOG=1, OC3_NO_ERROR_DIALOG=1, OC3_FULL_DUMP=1. Development builds (OC3DEVBUILD, build.py
  --debug) show the error window by default; run.py passes -errordialog. }

interface

uses
  Windows, SysUtils, Classes;

type
  TDiagKind = (dkHandled, dkScript, dkError, dkFatal);
  TDiagAnswer = (daContinue, daQuit);

  { one captured error }
  TDiagError = record
    Kind: TDiagKind;
    Site: string;                  { where it was caught }
    ExClass: string;
    ExMessage: string;
    Address: Pointer;
    Frames: array of Pointer;      { return addresses, innermost first }
    ThreadId: DWORD;
    HasContext: Boolean;           { Rec and Ctx hold the OS exception of this error }
    Rec: TExceptionRecord;
    Ctx: TContext;
    Extra: string;                 { additional text for the report }
  end;
  PDiagError = ^TDiagError;

  TDiagScriptFrame = record
    Block: Pointer;                { TDSProgramBlock the code was generated for }
    Frame: Pointer;                { EBP of the generated routine }
    Line, Column: Integer;         { last statement reached (compiler: line from 0, column from 1); column 0: none yet }
  end;

  { the window; set by OC3DiagWindow (kept apart so that the core does not need the window code) }
  { CanContinue: the game goes on (the window does not stop it); Key: the error, for "Ignore this error" }
  TDiagWindowProc = function(const Title, Intro, Details: string; const Files: array of string;
    CanContinue: Boolean; const Key: string): TDiagAnswer;

const
  { the block DiagEnsureSettingsText adds to the ini (the game's parser skips lines starting with '/') }
  DiagSettingsBlock: array[0..16] of string = (
    '   // OpenCossacks3 port: error reports. On an error the game writes the details to the logs folder',
    '   // next to the game: crash_*.txt reports, crash_*.dmp dumps and session_*.log. Send these files',
    '   // to the developers.',
    '   // Diagnostics.Enabled: reports and dumps (true/false)',
    '   Diagnostics.Enabled = true',
    '   // Diagnostics.ScriptTrace: remember the script line being run, so that a report names the',
    '   // script, routine and line of an error in a script (a little slower scripts)',
    '   Diagnostics.ScriptTrace = true',
    '   // Diagnostics.ErrorDialog: true: a window with the error, the stack and the files to send;',
    '   // false: only the files are written and the game shows its usual messages',
    {$IFDEF OC3DEVBUILD}
    '   Diagnostics.ErrorDialog = true',
    {$ELSE}
    '   Diagnostics.ErrorDialog = false',
    {$ENDIF}
    '   // Diagnostics.FullDump: dumps with the whole game memory (large, 1 GB and more)',
    '   Diagnostics.FullDump = false',
    '   // Diagnostics.MaxDumps: how many dump files the logs folder keeps',
    '   Diagnostics.MaxDumps = 10',
    '   // end of the OpenCossacks3 diagnostics settings',
    '');

var
  DiagEnabled: Boolean = True;
  DiagScriptTrace: Boolean = True;
  DiagQuiet: Boolean = False;              { no message boxes at all (automated runs, tests) }
  { the error window: off by default for players (OpenCossacks3.ini turns it on); on in development builds
    (build.py --debug defines OC3DEVBUILD) and in run.py test runs (-errordialog) }
  DiagShowDialog: Boolean = {$IFDEF OC3DEVBUILD} True {$ELSE} False {$ENDIF};
  DiagFullDump: Boolean = False;
  DiagMaxDumps: Integer = 10;
  DiagMaxReports: Integer = 50;
  DiagLogDirOverride: string = '';         { tests }

  DiagWindow: TDiagWindowProc = nil;
  DiagQuitProc: procedure = nil;           { "Quit the game" in the window (OC3DiagLCL) }
  { after the player closed the error window, no new one for this long (ms): errors may come by the hundred }
  DiagWindowPauseMs: Cardinal = {$IFDEF OC3DEVBUILD} 10000 {$ELSE} 120000 {$ENDIF};
  { reports and dumps written in one session at most; later errors are lines in the session log }
  DiagSessionReportLimit: Integer = 50;
  DiagSessionDumpLimit: Integer = 3;
  { one session log is at most this big; the logs of the last sessions are kept }
  DiagMaxSessionLogBytes: Int64 = 50 shl 20;
  DiagMaxSessionLogs: Integer = 20;
  DiagGameLogFile: string = '';            { set by debug.pas when the game log is opened }
  DiagFlushGameLog: procedure = nil;       { set by debug.pas }
  DiagModsInfo: function: string = nil;    { set by WinMain: the active mods }
  { set by DSProgram: routine name of a block, and the root program it belongs to }
  DiagBlockInfo: function(ABlock: Pointer; out Root: Pointer): string = nil;
  DiagCompileContext: string = '';         { set around a script compilation (under the compiler lock) }
  { the file whose "Code : struct.begin" block holds the compiled code (state .inc/.aix, dmscript.source); the
    files added after "//#include<name>" lines of the source are found from those lines }
  DiagCompileCodeFile: string = '';
  { set by WinMain: reads a game file the way the game does (mods, DLCs, .pak) and names where it came from }
  DiagReadFile: function(const Name: string; out Text, Origin: string): Boolean = nil;
  { set by XDMScript while it loads a copy of dmscript.global that is not the file the game sees now (the
    copies of the mods): DiagScriptDefinitionError looks the names up in this text }
  DiagDefinitionText: string = '';
  DiagDefinitionOrigin: string = '';
  DiagStartupDone: Boolean = False;        { WinMain: start-up finished (later script errors show the window) }

procedure DiagInstall;
procedure DiagUninstall;
function DiagInstalled: Boolean;
procedure DiagReadSwitches;
procedure DiagApplySettings(Enabled, ScriptTrace, ErrorDialog, FullDump: Boolean; MaxDumps: Integer);
{ ini text with the Diagnostics.* block added before the first section.end; Text itself when it has it }
function DiagEnsureSettingsText(const Text: string): string;
{ the ini of a new installation: the keys of the game's own cossacks.ini (the save folder cossacks, as the original
  without the key) and the Diagnostics.* block }
function DiagDefaultSettingsText: string;
{ FileName with the Diagnostics.* block; a missing file is written with DiagDefaultSettingsText }
procedure DiagEnsureSettingsFile(const FileName: string);

function DiagLogDir: string;
function DiagSessionLogName: string;
{ paths for the player's eyes: relative to the game folder, user folders as %USERPROFILE% etc. }
function DiagMaskPaths(const Text: string): string;
procedure DiagSessionWrite(const Text: string);

{ inside an except block that keeps the game running (native "OnException: ..." sites): log only }
procedure DiagHandled(const Site: string);
{ report the exception being handled now; dkError may continue, dkFatal may not }
function DiagReportCurrent(const Site: string; Kind: TDiagKind): TDiagAnswer;
function DiagReport(const Site: string; Kind: TDiagKind; Obj: TObject; Addr: Pointer; FrameCount: Integer;
  Frames: PCodePointer): TDiagAnswer;

function DiagCapture(const Site: string; Kind: TDiagKind; Obj: TObject; Addr: Pointer; FrameCount: Integer;
  Frames: PCodePointer): TDiagError;
function DiagBuildReport(const E: TDiagError): string;
function DiagSummary(const E: TDiagError): string;
function DiagIsCritical(const E: TDiagError): Boolean;
function DiagWriteDump(const FileName: string; E: PDiagError): Boolean;
function DiagDescribeAddress(P: Pointer; IsReturn: Boolean): string;
function DiagIsGeneratedCode(P: Pointer): Boolean;
function DiagExceptionCodeName(Code: DWORD): string;
procedure DiagResetSeen;

{ scripts }
procedure DiagScriptCompileErrors(const Context, Source, CodeFile: string; Errors: TStrings);
{ an error of a script definition that is not compiled code (dmscript.global constants, variables, classes):
  the line of File that defines Name is looked up }
procedure DiagScriptDefinitionError(const Msg, FileName, Name: string);
{ file, file line and excerpt of compiler line Line0 (counted from 0) of Source }
function DiagScriptLocation(const Source, CodeFile: string; Line0, Column, Around: Integer): string;
function DiagScriptErrorCount: Integer;
function DiagScriptSourceCount: Integer;           { programs whose source is kept (tests) }
function DiagScriptErrorsText: string;
procedure DiagScriptErrorsDialog(const NativeMessage: string);

{ the error window: whether it may be shown now for this error (fatal errors always); the buttons of the window }
function DiagWindowAllowed(const Key: string; Fatal: Boolean): Boolean;
procedure DiagIgnoreError(const Key: string);
procedure DiagIgnoreAllErrors;
procedure DiagWindowClosed;
procedure DiagResetWindowState;                    { tests }
procedure DiagResetSessionLog;                     { tests: the session log counts from 0 again }
{ the game's own message box without the window (Diagnostics.ErrorDialog = false): only for the first error }
function DiagFirstNotice: Boolean;
function DiagErrorKey(const E: TDiagError): string;
procedure DiagScriptRegister(Prog: Pointer; const Source, Context, CodeFile: string);
procedure DiagScriptUnregister(Prog: Pointer);
function DiagScriptExcerpt(const Source: string; Line, Column: Integer; Around: Integer): string;
procedure DiagScriptPoint(ABlock, AFrame: Pointer; ALine, AColumn: Integer);
procedure DiagScriptEnter(ABlock, AFrame: Pointer);
procedure DiagScriptLeave(ABlock, AFrame: Pointer);
procedure DiagScriptTraceReset;
function DiagScriptTraceDepth: Integer;
function DiagScriptTraceTop: TDiagScriptFrame;
function DiagScriptTraceText(StackPointer: Pointer): string;

implementation

uses
  OC3DiagSymbols, OC3DiagBuild;

const
  cScriptStackSize = 64;
  cHandledFullLogs = 3;               { occurrences of one handled error written with the full stack }
  cMaxFrames = 64;

type
  TDiagScriptTrace = record
    Depth: Integer;                   { at most cScriptStackSize; deeper calls reuse the innermost slot }
    Stack: array[0..cScriptStackSize - 1] of TDiagScriptFrame;
  end;

  TDiagLastFault = record
    Valid: Boolean;
    Rec: TExceptionRecord;
    Ctx: TContext;
  end;

  TDiagSource = class
    Prog: Pointer;
    Source: string;
    Context: string;
    CodeFile: string;
  end;

  TDiagModuleEntry = record
    dwSize, th32ModuleID, th32ProcessID, GlblcntUsage, ProccntUsage: DWORD;
    modBaseAddr: PByte;
    modBaseSize: DWORD;
    hModule: HMODULE;
    szModule: array[0..255] of AnsiChar;
    szExePath: array[0..MAX_PATH - 1] of AnsiChar;
  end;

  TMiniDumpExceptionInformation = record
    ThreadId: DWORD;
    ExceptionPointers: PExceptionPointers;
    ClientPointers: BOOL;
  end;
  PMiniDumpExceptionInformation = ^TMiniDumpExceptionInformation;
  TMiniDumpWriteDump = function(hProcess: THandle; ProcessId: DWORD; hFile: THandle; DumpType: DWORD;
    ExceptionParam: PMiniDumpExceptionInformation; UserStreamParam, CallbackParam: Pointer): BOOL; stdcall;

  TDumpJob = record
    FileName: string;
    E: PDiagError;
    Ok: Boolean;
  end;
  PDumpJob = ^TDumpJob;

  TDiagHandlerFunc = function(Info: PExceptionPointers): LongInt; stdcall;

const
  TH32CS_SNAPMODULE = $00000008;
  MiniDumpWithDataSegs = $0001;
  MiniDumpWithFullMemory = $0002;
  MiniDumpWithHandleData = $0004;
  MiniDumpWithUnloadedModules = $0020;
  MiniDumpWithIndirectlyReferencedMemory = $0040;
  MiniDumpWithProcessThreadData = $0100;
  MiniDumpWithFullMemoryInfo = $0800;
  MiniDumpWithThreadInfo = $1000;

function GetUserDefaultUILanguage: Word; stdcall; external kernel32 name 'GetUserDefaultUILanguage';
function CreateToolhelp32Snapshot(dwFlags, th32ProcessID: DWORD): THandle; stdcall;
  external kernel32 name 'CreateToolhelp32Snapshot';
function Module32First(hSnapshot: THandle; var lpme: TDiagModuleEntry): BOOL; stdcall;
  external kernel32 name 'Module32First';
function Module32Next(hSnapshot: THandle; var lpme: TDiagModuleEntry): BOOL; stdcall;
  external kernel32 name 'Module32Next';
function SetFilter(F: TDiagHandlerFunc): TDiagHandlerFunc; stdcall;
  external kernel32 name 'SetUnhandledExceptionFilter';
function AddVectoredExceptionHandler(First: ULONG; Handler: TDiagHandlerFunc): Pointer; stdcall;
  external kernel32 name 'AddVectoredExceptionHandler';
function RemoveVectoredExceptionHandler(Handle: Pointer): ULONG; stdcall;
  external kernel32 name 'RemoveVectoredExceptionHandler';

threadvar
  Trace: TDiagScriptTrace;

var
  { the main thread runs nearly all scripts: its trace is a plain variable, as a threadvar costs a call per
    statement of a traced script }
  MainTrace: TDiagScriptTrace;

type
  PDiagScriptTrace = ^TDiagScriptTrace;

{$IFDEF CPUI386}
function FastThreadId: DWORD; assembler; nostackframe;
asm
  mov eax, fs:[$24]
end;
{$ELSE}
function FastThreadId: DWORD; inline;
begin
  Result := GetCurrentThreadId;
end;
{$ENDIF}

function TraceOfThread: PDiagScriptTrace; inline;
begin
  if FastThreadId = MainThreadID then
    Result := @MainTrace
  else
    Result := @Trace;
end;

threadvar
  LastFault: TDiagLastFault;
  InReport: Integer;                   { a report of this thread is being written (an error inside it) }

var
  Installed: Boolean;
  VehHandle: Pointer;
  PrevFilter: TDiagHandlerFunc;
  PrevExceptProc: TExceptProc;
  StartTick: QWord;
  Lock: TRTLCriticalSection;
  SessionName: string;
  ResolvedLogDir: string;
  Sources: TList;                      { TDiagSource, under Lock }
  ScriptErrors: TStringList;           { short lines for the window, under Lock }
  ScriptErrorTotal: Integer;
  ScriptDialogShown: Boolean;
  Seen: TStringList;                   { key -> count (Objects), under Lock }
  Ignored: TStringList;                { keys of "Ignore this error", under Lock }
  IgnoreAll: Boolean;
  WindowClosedAt: QWord;               { GetTickCount64 when the player closed the window; 0: not yet }
  NoticeGiven: LongInt;
  SessionReports, SessionDumps: Integer;

{ ---------------------------------------------------------------- helpers }

function Hex8(V: PtrUInt): string;
begin
  Result := IntToHex(V, 8);
end;

function TimeStamp(T: TDateTime): string;
begin
  Result := FormatDateTime('yyyymmdd"_"hhnnss', T);
end;

function NowUtc: TDateTime;
var
  ST: TSystemTime;
begin
  GetSystemTime(ST);
  Result := SystemTimeToDateTime(ST);
end;

function Tr(const En, Ru: string): string;
begin
  if (GetUserDefaultUILanguage and $3FF) = LANG_RUSSIAN then
    Result := Ru
  else
    Result := En;
end;

function ModuleFileName(M: HMODULE): string;
var
  Buf: array[0..MAX_PATH] of AnsiChar;
begin
  Buf[0] := #0;
  GetModuleFileNameA(M, Buf, MAX_PATH);
  Result := Buf;
end;

function DirWritable(const Dir: string): Boolean;
var
  F: string;
  H: THandle;
begin
  Result := False;
  if not ForceDirectories(Dir) then Exit;
  F := IncludeTrailingPathDelimiter(Dir) + '.write-test-' + IntToStr(GetCurrentProcessId);
  H := CreateFileA(PAnsiChar(F), GENERIC_WRITE, 0, nil, CREATE_ALWAYS,
    FILE_ATTRIBUTE_TEMPORARY or FILE_FLAG_DELETE_ON_CLOSE, 0);
  if H <> INVALID_HANDLE_VALUE then
  begin
    CloseHandle(H);
    Result := True;
  end;
end;

function DiagLogDir: string;
var
  Buf: array[0..MAX_PATH] of AnsiChar;
begin
  if DiagLogDirOverride <> '' then
  begin
    ForceDirectories(DiagLogDirOverride);
    Exit(IncludeTrailingPathDelimiter(DiagLogDirOverride));
  end;
  if ResolvedLogDir <> '' then Exit(ResolvedLogDir);
  Result := ExtractFilePath(ModuleFileName(0)) + 'logs\';
  if not DirWritable(Result) then
  begin
    Buf[0] := #0;
    GetEnvironmentVariableA('LOCALAPPDATA', Buf, MAX_PATH);
    if Buf[0] = #0 then
      GetTempPathA(MAX_PATH, Buf);
    Result := IncludeTrailingPathDelimiter(string(Buf)) + 'OpenCossacks3\logs\';
    ForceDirectories(Result);
  end;
  ResolvedLogDir := Result;
end;

function DiagSessionLogName: string;
begin
  Result := DiagLogDir + 'session_' + SessionName + '.log';
end;

function EnvDir(const Name: string): string;
begin
  Result := GetEnvironmentVariable(Name);
  if Result <> '' then
    Result := IncludeTrailingPathDelimiter(Result);
end;

function DiagMaskPaths(const Text: string): string;

  procedure Mask(const Dir, Replacement: string);
  begin
    if Length(Dir) > 3 then
      Result := StringReplace(Result, Dir, Replacement, [rfReplaceAll, rfIgnoreCase]);
  end;

var
  Game: string;
begin
  Result := Text;
  Game := ExtractFilePath(ModuleFileName(0));
  Mask(Game, '');                                  { game folder first: it may lie in the user folder }
  Mask(ExcludeTrailingPathDelimiter(Game), '.');
  Mask(EnvDir('TEMP'), '%TEMP%\');
  Mask(EnvDir('LOCALAPPDATA'), '%LOCALAPPDATA%\');
  Mask(EnvDir('APPDATA'), '%APPDATA%\');
  Mask(EnvDir('USERPROFILE'), '%USERPROFILE%\');
  Mask(ExcludeTrailingPathDelimiter(EnvDir('USERPROFILE')), '%USERPROFILE%');
end;

procedure AppendFile(const FileName, Text: string);
var
  H: THandle;
  W: DWORD;
begin
  H := CreateFileA(PAnsiChar(FileName), FILE_APPEND_DATA, FILE_SHARE_READ or FILE_SHARE_WRITE, nil,
    OPEN_ALWAYS, FILE_ATTRIBUTE_NORMAL, 0);
  if H = INVALID_HANDLE_VALUE then Exit;
  if Text <> '' then
    WriteFile(H, Text[1], Length(Text), W, nil);
  CloseHandle(H);
end;

procedure WriteWholeFile(const FileName, Text: string);
var
  H: THandle;
  W: DWORD;
begin
  H := CreateFileA(PAnsiChar(FileName), GENERIC_WRITE, FILE_SHARE_READ, nil, CREATE_ALWAYS,
    FILE_ATTRIBUTE_NORMAL, 0);
  if H = INVALID_HANDLE_VALUE then Exit;
  if Text <> '' then
    WriteFile(H, Text[1], Length(Text), W, nil);
  FlushFileBuffers(H);
  CloseHandle(H);
end;

var
  SessionLogBytes: Int64 = -1;         { -1: nothing written yet in this session }
  SessionLogFull: Boolean;

procedure Prune(const Mask: string; Keep: Integer); forward;

procedure DiagSessionWrite(const Text: string);
var
  Line: string;
begin
  if SessionLogFull then Exit;
  Line := FormatDateTime('hh:nn:ss.zzz', Now) + '  ' + DiagMaskPaths(Text) + sLineBreak;
  if SessionLogBytes < 0 then
  begin
    { the first line of the session: the logs of old sessions go, the newest stay }
    SessionLogBytes := 0;
    try
      Prune('session_*.log', DiagMaxSessionLogs - 1);
    except
    end;
  end;
  if SessionLogBytes + Length(Line) > DiagMaxSessionLogBytes then
  begin
    SessionLogFull := True;
    Line := FormatDateTime('hh:nn:ss.zzz', Now) + '  the session log reached ' +
      IntToStr(DiagMaxSessionLogBytes shr 20) + ' MB: the later lines are not written' + sLineBreak;
  end;
  Inc(SessionLogBytes, Length(Line));
  AppendFile(DiagSessionLogName, Line);
end;

procedure DiagResetSessionLog;
begin
  SessionLogBytes := -1;
  SessionLogFull := False;
end;

{ keep the newest Keep files matching Mask (the names carry a sortable time stamp) }
procedure Prune(const Mask: string; Keep: Integer);
var
  SR: TSearchRec;
  Names: TStringList;
  I: Integer;
begin
  Names := TStringList.Create;
  try
    if FindFirst(DiagLogDir + Mask, faAnyFile, SR) = 0 then
    begin
      repeat
        Names.Add(SR.Name);
      until FindNext(SR) <> 0;
      FindClose(SR);
    end;
    Names.Sort;
    for I := 0 to Names.Count - 1 - Keep do
      DeleteFile(DiagLogDir + Names[I]);
  finally
    Names.Free;
  end;
end;

function ReadTail(const FileName: string; MaxBytes, MaxLines: Integer): string;
var
  H: THandle;
  Size, R: DWORD;
  S: string;
  Lines: TStringList;
  I: Integer;
begin
  Result := '';
  H := CreateFileA(PAnsiChar(FileName), GENERIC_READ, FILE_SHARE_READ or FILE_SHARE_WRITE or FILE_SHARE_DELETE,
    nil, OPEN_EXISTING, FILE_ATTRIBUTE_NORMAL, 0);
  if H = INVALID_HANDLE_VALUE then Exit;
  try
    Size := GetFileSize(H, nil);
    if Size = INVALID_FILE_SIZE then Exit;
    if Size > DWORD(MaxBytes) then
      SetFilePointer(H, -MaxBytes, nil, FILE_END)
    else
      MaxBytes := Size;
    S := '';
    if MaxBytes > 0 then
    begin
      SetLength(S, MaxBytes);
      if ReadFile(H, S[1], MaxBytes, R, nil) then
        SetLength(S, R)
      else
        S := '';
    end;
  finally
    CloseHandle(H);
  end;
  Lines := TStringList.Create;
  try
    Lines.Text := S;
    for I := 0 to Lines.Count - 1 do
      if Lines.Count - I <= MaxLines then
        Result := Result + '  ' + Lines[I] + sLineBreak;
  finally
    Lines.Free;
  end;
end;

{ ---------------------------------------------------------------- settings }

function DiagEnsureSettingsText(const Text: string): string;
var
  Lines: TStringList;
  I, At: Integer;
begin
  Result := Text;
  if Pos('diagnostics.enabled', LowerCase(Text)) > 0 then Exit;
  Lines := TStringList.Create;
  try
    Lines.Text := Text;
    At := -1;
    for I := 0 to Lines.Count - 1 do
      if LowerCase(Trim(Lines[I])) = 'section.end' then
      begin
        At := I;
        Break;                                   { the first section is the one the game reads }
      end;
    if At < 0 then Exit;
    for I := High(DiagSettingsBlock) - 1 downto 0 do
      Lines.Insert(At, DiagSettingsBlock[I]);
    Result := Lines.Text;
  finally
    Lines.Free;
  end;
end;

function DiagDefaultSettingsText: string;
begin
  Result := DiagEnsureSettingsText('section.begin' + sLineBreak +
    '   GameSaveDirectoryPath=cossacks' + sLineBreak +
    '   LogFileEnabled = true' + sLineBreak +
    '   LogFileRoot = true' + sLineBreak +
    '   LogFileName = cos' + sLineBreak +
    '   HideHelloScreen = true' + sLineBreak +
    '   // AllowSecondCopy: true lets one more copy of the game start while one runs (as -secondcopy)' + sLineBreak +
    '   AllowSecondCopy = false' + sLineBreak +
    'section.end' + sLineBreak);
end;

procedure DiagEnsureSettingsFile(const FileName: string);
var
  Lines: TStringList;
  Old, New: string;
begin
  Lines := TStringList.Create;
  try
    try
      if not FileExists(FileName) then
      begin
        Lines.Text := DiagDefaultSettingsText;
        Lines.SaveToFile(FileName);
        Exit;
      end;
      Lines.LoadFromFile(FileName);
      Old := Lines.Text;
      New := DiagEnsureSettingsText(Old);
      if New <> Old then
      begin
        Lines.Text := New;
        Lines.SaveToFile(FileName);
      end;
    except
      { a read-only game folder: the defaults stay }
    end;
  finally
    Lines.Free;
  end;
end;

procedure DiagApplySettings(Enabled, ScriptTrace, ErrorDialog, FullDump: Boolean; MaxDumps: Integer);
begin
  DiagEnabled := Enabled;
  DiagScriptTrace := ScriptTrace;
  DiagShowDialog := ErrorDialog;
  DiagFullDump := FullDump;
  if MaxDumps >= 0 then
    DiagMaxDumps := MaxDumps;
  DiagReadSwitches;                             { the command line overrides the file }
  if DiagEnabled then
    DiagInstall
  else
    DiagUninstall;
end;

{ ---------------------------------------------------------------- addresses }

function DiagIsGeneratedCode(P: Pointer): Boolean;
var
  MBI: TMemoryBasicInformation;
begin
  Result := False;
  if (P = nil) or (VirtualQuery(P, MBI, SizeOf(MBI)) = 0) then Exit;
  Result := (MBI.State = MEM_COMMIT) and (MBI._Type <> MEM_IMAGE);
end;

function DiagDescribeAddress(P: Pointer; IsReturn: Boolean): string;
var
  MBI: TMemoryBasicInformation;
  Info: TSymbolInfo;
  Q: PtrUInt;
begin
  Result := '$' + Hex8(PtrUInt(P));
  if P = nil then Exit(Result + '  (nil: call through an empty pointer)');
  if VirtualQuery(P, MBI, SizeOf(MBI)) = 0 then Exit(Result + '  (no memory)');
  if MBI.State <> MEM_COMMIT then Exit(Result + '  (not committed memory)');
  if MBI._Type = MEM_IMAGE then
  begin
    Result := Result + '  ' + ExtractFileName(ModuleFileName(HMODULE(MBI.AllocationBase))) + '+$' +
      IntToHex(PtrUInt(P) - PtrUInt(MBI.AllocationBase), 6);
    Q := PtrUInt(P);
    if IsReturn then
      Dec(Q);                                   { the call instruction, not the return point }
    try
      if SymbolsLookup(Pointer(Q), Info) then
      begin
        if Info.Source <> '' then
          Result := Result + '  ' + Info.Source + ':' + IntToStr(Info.Line);
        if Info.Routine <> '' then
          Result := Result + '  ' + Info.Routine;
      end;
    except
    end;
  end
  else
    Result := Result + '  (generated script code, block $' + Hex8(PtrUInt(MBI.AllocationBase)) + ')';
end;

function DiagExceptionCodeName(Code: DWORD): string;
begin
  case Code of
    $C0000005: Result := 'ACCESS_VIOLATION';
    $C00000FD: Result := 'STACK_OVERFLOW';
    $C000001D: Result := 'ILLEGAL_INSTRUCTION';
    $C0000096: Result := 'PRIVILEGED_INSTRUCTION';
    $C0000094: Result := 'INTEGER_DIVIDE_BY_ZERO';
    $C0000095: Result := 'INTEGER_OVERFLOW';
    $C000008C: Result := 'ARRAY_BOUNDS_EXCEEDED';
    $C000008D: Result := 'FLOAT_DENORMAL_OPERAND';
    $C000008E: Result := 'FLOAT_DIVIDE_BY_ZERO';
    $C000008F: Result := 'FLOAT_INEXACT_RESULT';
    $C0000090: Result := 'FLOAT_INVALID_OPERATION';
    $C0000091: Result := 'FLOAT_OVERFLOW';
    $C0000092: Result := 'FLOAT_STACK_CHECK';
    $C0000093: Result := 'FLOAT_UNDERFLOW';
    $C0000006: Result := 'IN_PAGE_ERROR';
    $C0000374: Result := 'HEAP_CORRUPTION';
    $C0000409: Result := 'STACK_BUFFER_OVERRUN';
    $80000003: Result := 'BREAKPOINT';
  else
    Result := 'code $' + Hex8(Code);
  end;
end;

function IsHardwareCode(Code: DWORD): Boolean;
begin
  Result := (Code and $F0000000) = $C0000000;
end;

{ ---------------------------------------------------------------- OS hooks }

function DiagVeh(Info: PExceptionPointers): LongInt; stdcall;
begin
  { copy only: no allocation, no locks, no change to the exception }
  if (Info <> nil) and (Info^.ExceptionRecord <> nil) and (Info^.ContextRecord <> nil) and
    IsHardwareCode(Info^.ExceptionRecord^.ExceptionCode) then
  begin
    LastFault.Rec := Info^.ExceptionRecord^;
    LastFault.Ctx := Info^.ContextRecord^;
    LastFault.Valid := True;
  end;
  Result := 0;                                   { EXCEPTION_CONTINUE_SEARCH }
end;

procedure ShowFallback(const Text: string);
begin
  if DiagQuiet then Exit;
  MessageBoxA(0, PAnsiChar(Text), 'Cossacks III - error', MB_OK or MB_ICONERROR or MB_TOPMOST or MB_SETFOREGROUND);
end;

function ReportError(var E: TDiagError): TDiagAnswer; forward;

{ after a fatal error the process ends at once: the RTL's normal exit would run the finalization of the units on
  this thread while the main thread still draws frames with the objects being freed (it then faults on them
  and hangs in the finalization) }
procedure EndProcessNow;
begin
  if Assigned(DiagQuitProc) then
    DiagQuitProc();
  if Assigned(DiagFlushGameLog) then
    try
      DiagFlushGameLog();
    except
    end;
  TerminateProcess(GetCurrentProcess, 217);
end;

function DiagFilter(Info: PExceptionPointers): LongInt; stdcall;
var
  E: TDiagError;
begin
  if Assigned(PrevFilter) then
  begin
    Result := PrevFilter(Info);
    if Result <> 0 then Exit;                   { the RTL turned it into an exception, or handled it }
  end;
  if not DiagEnabled then Exit(0);
  E := Default(TDiagError);
  E.Kind := dkFatal;
  E.Site := 'operating system (a fault the program could not handle)';
  E.ThreadId := GetCurrentThreadId;
  if (Info <> nil) and (Info^.ExceptionRecord <> nil) and (Info^.ContextRecord <> nil) then
  begin
    E.Rec := Info^.ExceptionRecord^;
    E.Ctx := Info^.ContextRecord^;
    E.HasContext := True;
    E.Address := E.Rec.ExceptionAddress;
    E.ExClass := 'OS exception';
    E.ExMessage := DiagExceptionCodeName(E.Rec.ExceptionCode);
  end;
  ReportError(E);
  EndProcessNow;
  Result := 1;                                   { EXCEPTION_EXECUTE_HANDLER: the process ends }
end;

procedure DiagExceptProc(Obj: TObject; Addr: CodePointer; FrameCount: LongInt; Frame: PCodePointer);
begin
  if DiagEnabled then
  begin
    DiagReport('unhandled exception (the program stops)', dkFatal, Obj, Addr, FrameCount, Frame);
    EndProcessNow;
  end
  else if Assigned(PrevExceptProc) then
    PrevExceptProc(Obj, Addr, FrameCount, Frame);
end;

procedure SetStackGuarantee;
type
  TSetThreadStackGuarantee = function(var Size: ULONG): BOOL; stdcall;
var
  P: TSetThreadStackGuarantee;
  Size: ULONG;
begin
  P := TSetThreadStackGuarantee(GetProcAddress(GetModuleHandle(kernel32), 'SetThreadStackGuarantee'));
  if Assigned(P) then
  begin
    Size := 64 * 1024;
    P(Size);
  end;
end;

procedure DiagReadSwitches;
var
  I: Integer;
  S: string;
begin
  for I := 1 to ParamCount do
  begin
    S := LowerCase(ParamStr(I));
    if S = '-nodiag' then DiagEnabled := False
    else if S = '-noscripttrace' then DiagScriptTrace := False
    else if S = '-errordialog' then
    begin
      DiagShowDialog := True;
      DiagQuiet := False;
    end
    else if S = '-noerrordialog' then
    begin
      DiagShowDialog := False;
      DiagQuiet := True;
    end
    else if S = '-fulldump' then DiagFullDump := True;
  end;
  if GetEnvironmentVariable('OC3_NO_ERROR_DIALOG') = '1' then
  begin
    DiagShowDialog := False;
    DiagQuiet := True;
  end;
  if GetEnvironmentVariable('OC3_ERROR_DIALOG') = '1' then DiagShowDialog := True;
  if GetEnvironmentVariable('OC3_FULL_DUMP') = '1' then DiagFullDump := True;
end;

procedure DiagInstall;
begin
  if Installed or not DiagEnabled then Exit;
  Installed := True;
  SetStackGuarantee;
  VehHandle := AddVectoredExceptionHandler(1, @DiagVeh);
  PrevFilter := SetFilter(@DiagFilter);
  PrevExceptProc := ExceptProc;
  ExceptProc := @DiagExceptProc;
end;

procedure DiagUninstall;
begin
  if not Installed then Exit;
  Installed := False;
  if VehHandle <> nil then
    RemoveVectoredExceptionHandler(VehHandle);
  VehHandle := nil;
  SetFilter(PrevFilter);
  if @ExceptProc = @DiagExceptProc then
    ExceptProc := PrevExceptProc;
end;

function DiagInstalled: Boolean;
begin
  Result := Installed;
end;

{ ---------------------------------------------------------------- capture and report }

function DiagCapture(const Site: string; Kind: TDiagKind; Obj: TObject; Addr: Pointer; FrameCount: Integer;
  Frames: PCodePointer): TDiagError;
var
  I: Integer;
begin
  Result := Default(TDiagError);
  Result.Kind := Kind;
  Result.Site := Site;
  Result.Address := Addr;
  Result.ThreadId := GetCurrentThreadId;
  if Obj <> nil then
  begin
    try
      Result.ExClass := Obj.ClassName;
      if Obj is Exception then
        Result.ExMessage := Exception(Obj).Message;
    except
      Result.ExClass := '(damaged exception object)';
    end;
  end;
  if FrameCount > cMaxFrames then
    FrameCount := cMaxFrames;
  if (Frames <> nil) and (FrameCount > 0) then
  begin
    SetLength(Result.Frames, FrameCount);
    for I := 0 to FrameCount - 1 do
      Result.Frames[I] := Frames[I];
  end;
  { the vectored handler saw a hardware fault at this address: its context belongs to this error }
  if LastFault.Valid and (Addr <> nil) and (LastFault.Rec.ExceptionAddress = Addr) then
  begin
    Result.Rec := LastFault.Rec;
    Result.Ctx := LastFault.Ctx;
    Result.HasContext := True;
  end;
end;

function DiagIsCritical(const E: TDiagError): Boolean;
begin
  if E.Kind = dkFatal then Exit(True);
  if E.Kind in [dkHandled, dkScript] then Exit(False);
  { hardware faults: memory access, stack, invalid code; and any fault in generated script code }
  if E.HasContext then
    case E.Rec.ExceptionCode of
      $C0000005, $C00000FD, $C000001D, $C0000096, $C0000006, $C0000374, $C0000409: Exit(True);
    end;
  if DiagIsGeneratedCode(E.Address) then Exit(True);
  { classes that mean a broken heap, a broken stack or a failed memory access }
  Result := (E.ExClass = 'EAccessViolation') or (E.ExClass = 'EStackOverflow') or
    (E.ExClass = 'EInvalidPointer') or (E.ExClass = 'EOutOfMemory') or (E.ExClass = 'EPrivilege') or
    (E.ExClass = 'EHeapMemoryError') or (E.ExClass = 'EExternalException');
end;

function CpuCount: Integer;
var
  SI: TSystemInfo;
begin
  GetSystemInfo(SI);
  Result := SI.dwNumberOfProcessors;
end;

function OsVersionText: string;
type
  TOsVer = record
    dwOSVersionInfoSize, dwMajorVersion, dwMinorVersion, dwBuildNumber, dwPlatformId: DWORD;
    szCSDVersion: array[0..127] of WideChar;
    wServicePackMajor, wServicePackMinor, wSuiteMask: Word;
    wProductType, wReserved: Byte;
  end;
  TRtlGetVersion = function(var V: TOsVer): LongInt; stdcall;
  TIsWow64Process = function(H: THandle; var R: BOOL): BOOL; stdcall;
var
  P: TRtlGetVersion;
  V: TOsVer;
  W64: BOOL;
  IsWow: TIsWow64Process;
begin
  Result := 'Windows';
  FillChar(V, SizeOf(V), 0);
  V.dwOSVersionInfoSize := SizeOf(V);
  P := TRtlGetVersion(GetProcAddress(GetModuleHandle('ntdll.dll'), 'RtlGetVersion'));
  if Assigned(P) and (P(V) = 0) then
    Result := Format('Windows %d.%d.%d', [V.dwMajorVersion, V.dwMinorVersion, V.dwBuildNumber]);
  IsWow := TIsWow64Process(GetProcAddress(GetModuleHandle(kernel32), 'IsWow64Process'));
  W64 := False;
  if Assigned(IsWow) and IsWow(GetCurrentProcess, W64) and W64 then
    Result := Result + ' (64-bit system, 32-bit game)';
end;

function MemoryText: string;
type
  TMemStatusEx = record
    dwLength, dwMemoryLoad: DWORD;
    ullTotalPhys, ullAvailPhys, ullTotalPageFile, ullAvailPageFile, ullTotalVirtual, ullAvailVirtual,
      ullAvailExtendedVirtual: QWord;
  end;
  TGlobalMemoryStatusEx = function(var M: TMemStatusEx): BOOL; stdcall;
var
  F: TGlobalMemoryStatusEx;
  M: TMemStatusEx;
begin
  Result := '';
  F := TGlobalMemoryStatusEx(GetProcAddress(GetModuleHandle(kernel32), 'GlobalMemoryStatusEx'));
  FillChar(M, SizeOf(M), 0);
  M.dwLength := SizeOf(M);
  if Assigned(F) and F(M) then
    Result := Format('load %d%%, physical %d of %d MB free, address space %d of %d MB free',
      [M.dwMemoryLoad, M.ullAvailPhys shr 20, M.ullTotalPhys shr 20, M.ullAvailVirtual shr 20,
       M.ullTotalVirtual shr 20]);
end;

function ModulesText: string;
var
  H: THandle;
  M: TDiagModuleEntry;
begin
  Result := '';
  H := CreateToolhelp32Snapshot(TH32CS_SNAPMODULE, GetCurrentProcessId);
  if H = INVALID_HANDLE_VALUE then Exit;
  try
    FillChar(M, SizeOf(M), 0);
    M.dwSize := SizeOf(M);
    if Module32First(H, M) then
      repeat
        Result := Result + Format('  %s  %10d  %s', [Hex8(PtrUInt(M.modBaseAddr)), M.modBaseSize,
          string(M.szExePath)]) + sLineBreak;
        M.dwSize := SizeOf(M);
      until not Module32Next(H, M);
  finally
    CloseHandle(H);
  end;
end;

function KindText(K: TDiagKind): string;
begin
  case K of
    dkHandled: Result := 'handled by the game (it went on)';
    dkScript: Result := 'script error';
    dkError: Result := 'error (the game may go on)';
  else
    Result := 'fatal (the game stops)';
  end;
end;

function FaultDetail(const E: TDiagError): string;
begin
  Result := 'OS exception: ' + DiagExceptionCodeName(E.Rec.ExceptionCode) + ' ($' + Hex8(E.Rec.ExceptionCode) + ')';
  if (E.Rec.ExceptionCode = $C0000005) and (E.Rec.NumberParameters >= 2) then
  begin
    case E.Rec.ExceptionInformation[0] of
      0: Result := Result + ', reading';
      1: Result := Result + ', writing';
      8: Result := Result + ', executing';
    end;
    Result := Result + ' address $' + Hex8(E.Rec.ExceptionInformation[1]);
  end;
end;

function RegistersText(const C: TContext): string;
begin
  Result := '  EAX=' + Hex8(C.Eax) + ' EBX=' + Hex8(C.Ebx) + ' ECX=' + Hex8(C.Ecx) + ' EDX=' + Hex8(C.Edx) +
    sLineBreak + '  ESI=' + Hex8(C.Esi) + ' EDI=' + Hex8(C.Edi) + ' EBP=' + Hex8(C.Ebp) + ' ESP=' + Hex8(C.Esp) +
    sLineBreak + '  EIP=' + Hex8(C.Eip) + ' EFLAGS=' + Hex8(C.EFlags) + '  FPU control=' +
    IntToHex(C.FloatSave.ControlWord and $FFFF, 4) + ' status=' + IntToHex(C.FloatSave.StatusWord and $FFFF, 4) +
    sLineBreak;
end;

function StackText(const E: TDiagError; MaxFrames: Integer): string;
var
  I, N, R: Integer;
begin
  Result := '  #0  ' + DiagDescribeAddress(E.Address, False) + sLineBreak;
  N := Length(E.Frames);
  if N > MaxFrames then N := MaxFrames;
  I := 0;
  while I < N do
  begin
    Result := Result + '  #' + IntToStr(I + 1) + '  ' + DiagDescribeAddress(E.Frames[I], True) + sLineBreak;
    { recursion (a stack overflow): one line for a run of the same return address }
    R := 0;
    while (I + R + 1 < Length(E.Frames)) and (E.Frames[I + R + 1] = E.Frames[I]) do
      Inc(R);
    if R > 0 then
    begin
      Result := Result + '      (the frame above repeats ' + IntToStr(R) + ' more times: recursion)' + sLineBreak;
      Inc(N, R);
      if N > Length(E.Frames) then N := Length(E.Frames);
    end;
    Inc(I, R + 1);
  end;
  if Length(E.Frames) > N then
    Result := Result + '  ... ' + IntToStr(Length(E.Frames) - N) + ' more in the report file' + sLineBreak;
end;

function ErrorLine(const E: TDiagError): string;
begin
  Result := E.ExClass;
  if E.ExMessage <> '' then
    Result := Result + ': ' + E.ExMessage;
end;

function FaultStackPointer(const E: TDiagError): Pointer;
begin
  if E.HasContext then
    Result := Pointer(PtrUInt(E.Ctx.Esp))
  else
    Result := nil;
end;

function DiagSummary(const E: TDiagError): string;
var
  S: string;
begin
  Result := ErrorLine(E) + sLineBreak + 'Where: ' + DiagDescribeAddress(E.Address, False) + sLineBreak;
  if E.HasContext then
    Result := Result + FaultDetail(E) + sLineBreak;
  if DiagIsGeneratedCode(E.Address) then
    Result := Result + 'The fault is inside compiled script code.' + sLineBreak;
  Result := Result + 'Caught: ' + E.Site + sLineBreak;
  S := DiagScriptTraceText(FaultStackPointer(E));
  if S <> '' then
    Result := Result + sLineBreak + 'Script call stack:' + sLineBreak + S;
  Result := Result + sLineBreak + 'Stack trace:' + sLineBreak + StackText(E, 24);
  if E.Extra <> '' then
    Result := Result + sLineBreak + E.Extra;
  { a screenshot of the window must say which build it shows, so that the offsets can be resolved }
  Result := Result + sLineBreak + 'Build: ' + OC3BuildText + sLineBreak;
  if SymbolsBuildId <> '' then
    Result := Result + 'Symbols: ' + SymbolsBuildId + sLineBreak;
end;

function CommandArgs: string;
var
  I: Integer;
begin
  Result := '';
  for I := 1 to ParamCount do
    Result := Result + ' ' + ParamStr(I);
  Result := Trim(Result);
  if Result = '' then Result := '(none)';
end;

function DiagBuildReport(const E: TDiagError): string;
var
  R, S: string;

  procedure Line(const X: string);
  begin
    R := R + X + sLineBreak;
  end;

begin
  R := '';
  Line('Cossacks III (OpenCossacks3 port) error report');
  Line('==============================================');
  Line('Build:      ' + OC3BuildText);
  Line('Symbols:    ' + SymbolsSummary);
  if SymbolsBuildId <> '' then
    Line('Build id:   ' + SymbolsBuildId + '  (tools: OC3Symbolize <this report> <symbols folder>)');
  Line('Time:       ' + FormatDateTime('yyyy-mm-dd hh:nn:ss', Now) + ' local, ' +
    FormatDateTime('yyyy-mm-dd hh:nn:ss', NowUtc) + ' UTC; running for ' +
    IntToStr((GetTickCount64 - StartTick) div 1000) + ' s');
  Line('Executable: ' + ExtractFileName(ModuleFileName(0)));
  Line('Command:    ' + CommandArgs);
  Line('Process:    ' + IntToStr(GetCurrentProcessId) + ', thread ' + IntToStr(E.ThreadId) +
    BoolToStr(E.ThreadId = MainThreadID, ' (main thread)', ''));
  Line('System:     ' + OsVersionText + ', ' + IntToStr(CpuCount) + ' CPUs');
  Line('Memory:     ' + MemoryText);
  Line('Kind:       ' + KindText(E.Kind));
  Line('');
  Line('Error:      ' + ErrorLine(E));
  Line('Caught:     ' + E.Site);
  Line('Address:    ' + DiagDescribeAddress(E.Address, False));
  if E.HasContext then
  begin
    Line(FaultDetail(E));
    Line('Registers:');
    R := R + RegistersText(E.Ctx);
  end;
  if DiagIsGeneratedCode(E.Address) then
    Line('The fault is inside compiled script code (see the script call stack).');
  Line('');
  Line('Stack trace (innermost first):');
  R := R + StackText(E, cMaxFrames);
  if E.Extra <> '' then
  begin
    Line('');
    R := R + E.Extra + sLineBreak;
  end;
  Line('');
  S := DiagScriptTraceText(FaultStackPointer(E));
  if S <> '' then
  begin
    Line('Script call stack (innermost first):');
    R := R + S;
    Line('');
  end;
  if DiagScriptErrorCount > 0 then
  begin
    Line('Script compile errors in this session: ' + IntToStr(DiagScriptErrorCount) +
      ' (details in the session log)');
    R := R + DiagScriptErrorsText;
    Line('');
  end;
  if Assigned(DiagModsInfo) then
  begin
    try
      S := DiagModsInfo();
    except
      S := '(not available)';
    end;
    Line('Active mods: ' + S);
    Line('');
  end;
  if DiagGameLogFile <> '' then
  begin
    if Assigned(DiagFlushGameLog) then
      try
        DiagFlushGameLog();
      except
      end;
    Line('Game log (last lines of ' + DiagGameLogFile + '):');
    R := R + ReadTail(DiagGameLogFile, 16384, 80);
    Line('');
  end;
  Line('Modules (base, size, file):');
  R := R + ModulesText;
  Result := DiagMaskPaths(R);
end;

{ ---------------------------------------------------------------- dump }

function DumpThread(P: Pointer): DWORD; stdcall;
var
  Job: PDumpJob;
  Lib: HMODULE;
  Fn: TMiniDumpWriteDump;
  H: THandle;
  Info: TMiniDumpExceptionInformation;
  EP: TExceptionPointers;
  PInfo: PMiniDumpExceptionInformation;
  DumpType: DWORD;
begin
  Result := 0;
  Job := PDumpJob(P);
  Job^.Ok := False;
  Lib := LoadLibrary('dbghelp.dll');
  if Lib = 0 then Exit;
  Fn := TMiniDumpWriteDump(GetProcAddress(Lib, 'MiniDumpWriteDump'));
  if Assigned(Fn) then
  begin
    H := CreateFileA(PAnsiChar(Job^.FileName), GENERIC_WRITE, 0, nil, CREATE_ALWAYS, FILE_ATTRIBUTE_NORMAL, 0);
    if H <> INVALID_HANDLE_VALUE then
    begin
      PInfo := nil;
      if (Job^.E <> nil) and Job^.E^.HasContext then
      begin
        EP.ExceptionRecord := @Job^.E^.Rec;
        EP.ContextRecord := @Job^.E^.Ctx;
        Info.ThreadId := Job^.E^.ThreadId;
        Info.ExceptionPointers := @EP;
        Info.ClientPointers := False;
        PInfo := @Info;
      end;
      if DiagFullDump then
        DumpType := MiniDumpWithFullMemory or MiniDumpWithHandleData or MiniDumpWithUnloadedModules or
          MiniDumpWithFullMemoryInfo or MiniDumpWithThreadInfo
      else
        DumpType := MiniDumpWithDataSegs or MiniDumpWithHandleData or MiniDumpWithUnloadedModules or
          MiniDumpWithIndirectlyReferencedMemory or MiniDumpWithProcessThreadData or MiniDumpWithThreadInfo;
      Job^.Ok := Fn(GetCurrentProcess, GetCurrentProcessId, H, DumpType, PInfo, nil, nil);
      CloseHandle(H);
      if not Job^.Ok then
        DeleteFile(Job^.FileName);
    end;
  end;
  FreeLibrary(Lib);
end;

function DiagWriteDump(const FileName: string; E: PDiagError): Boolean;
var
  Job: TDumpJob;
  T: THandle;
  Id: DWORD;
begin
  Job.FileName := FileName;
  Job.E := E;
  Job.Ok := False;
  { a separate thread with a fresh stack: the faulting thread may have little stack left }
  T := CreateThread(nil, 256 * 1024, @DumpThread, @Job, 0, Id);
  if T = 0 then
    DumpThread(@Job)
  else
  begin
    WaitForSingleObject(T, 120000);
    CloseHandle(T);
  end;
  Result := Job.Ok;
end;

{ ---------------------------------------------------------------- reporting }

function ErrorKey(const E: TDiagError): string;
var
  S: string;
  P: Integer;
begin
  Result := E.Site + '|' + E.ExClass + '|' + Hex8(PtrUInt(E.Address));
  { compiled script code gets a new address on each compile: the same script place is the same error }
  if DiagIsGeneratedCode(E.Address) then
  begin
    S := DiagScriptTraceText(FaultStackPointer(E));
    P := Pos(sLineBreak, S);
    if P > 0 then
      S := Copy(S, 1, P - 1);
    if S <> '' then
      Result := E.Site + '|' + E.ExClass + '|' + Trim(S);
  end;
end;

{ number of reports with this key so far, this one included (under Lock) }
function CountSeen(const Key: string): Integer;
var
  I: Integer;
begin
  I := Seen.IndexOf(Key);
  if I < 0 then
    I := Seen.AddObject(Key, TObject(PtrInt(0)));
  Result := Integer(PtrInt(Seen.Objects[I])) + 1;
  Seen.Objects[I] := TObject(PtrInt(Result));
end;

procedure DiagResetSeen;
begin
  EnterCriticalSection(Lock);
  try
    Seen.Clear;
  finally
    LeaveCriticalSection(Lock);
  end;
end;

function DiagWindowAllowed(const Key: string; Fatal: Boolean): Boolean;
begin
  if Fatal then Exit(True);
  EnterCriticalSection(Lock);
  try
    Result := not IgnoreAll and (Ignored.IndexOf(Key) < 0) and
      ((WindowClosedAt = 0) or (GetTickCount64 - WindowClosedAt >= DiagWindowPauseMs));
  finally
    LeaveCriticalSection(Lock);
  end;
end;

procedure DiagIgnoreError(const Key: string);
begin
  EnterCriticalSection(Lock);
  try
    if (Key <> '') and (Ignored.IndexOf(Key) < 0) then
      Ignored.Add(Key);
  finally
    LeaveCriticalSection(Lock);
  end;
  DiagSessionWrite('the player ignores this error for the session: ' + Key);
end;

procedure DiagIgnoreAllErrors;
begin
  IgnoreAll := True;
  DiagSessionWrite('the player ignores all errors for the session (reports are still written)');
end;

procedure DiagWindowClosed;
begin
  WindowClosedAt := GetTickCount64;
end;

procedure DiagResetWindowState;
begin
  EnterCriticalSection(Lock);
  try
    Ignored.Clear;
    IgnoreAll := False;
    WindowClosedAt := 0;
    NoticeGiven := 0;
    SessionReports := 0;
    SessionDumps := 0;
  finally
    LeaveCriticalSection(Lock);
  end;
end;

function DiagFirstNotice: Boolean;
begin
  Result := InterLockedExchange(NoticeGiven, 1) = 0;
end;

function DiagErrorKey(const E: TDiagError): string;
begin
  Result := ErrorKey(E);
end;

function ReportError(var E: TDiagError): TDiagAnswer;
var
  Base, ReportFile, DumpFile, Text, Intro, Details, Title, Fallback, Key: string;
  Critical, ShowWindow, Shown, MainThread: Boolean;
  N: Integer;
begin
  if E.Kind = dkFatal then Result := daQuit else Result := daContinue;
  Inc(InReport);
  try
    if InReport > 1 then
    begin
      { an error while this thread writes a report: a line, and the game goes on }
      try
        DiagSessionWrite('error while an error was being reported: ' + ErrorLine(E));
      except
      end;
      Exit;
    end;
    ShowWindow := False;
    Fallback := '';
    MainThread := GetCurrentThreadId = MainThreadID;
    Key := ErrorKey(E);
    { the files are written under the lock; the window is shown after it is left, so that other threads that
      log or compile scripts do not wait for the player }
    EnterCriticalSection(Lock);
    try
      try
        N := CountSeen(Key);
        if N > 1 then
        begin
          { the same error again: no new files and no window; a line in the session log for the first few and
            then every hundredth, as an error of a frame comes sixty times a second }
          if (N <= 10) or (N mod 100 = 0) then
            DiagSessionWrite('again (' + IntToStr(N) + ' times): ' + ErrorLine(E) + ' at ' +
              DiagDescribeAddress(E.Address, False) + ' [' + E.Site + ']');
          Exit;
        end;
        if (SessionReports >= DiagSessionReportLimit) and (E.Kind <> dkFatal) then
        begin
          { many different errors: the first ones are on disk, the rest are lines }
          DiagSessionWrite(KindText(E.Kind) + ': ' + ErrorLine(E) + ' at ' + DiagDescribeAddress(E.Address, False) +
            ' [' + E.Site + '] (no report: ' + IntToStr(DiagSessionReportLimit) + ' written in this session)');
          Exit;
        end;
        Inc(SessionReports);
        Base := DiagLogDir + 'crash_' + TimeStamp(Now) + '_' + IntToStr(GetCurrentProcessId);
        { several errors in one second: numbered, none overwrites another }
        if FileExists(Base + '.txt') then
        begin
          N := 2;
          while FileExists(Base + '_' + IntToStr(N) + '.txt') do
            Inc(N);
          Base := Base + '_' + IntToStr(N);
        end;
        ReportFile := Base + '.txt';
        Text := DiagBuildReport(E);
        Critical := DiagIsCritical(E);
        DumpFile := '';
        if Critical and ((SessionDumps < DiagSessionDumpLimit) or (E.Kind = dkFatal)) then
        begin
          Inc(SessionDumps);
          DumpFile := Base + '.dmp';
          if not DiagWriteDump(DumpFile, @E) then
            DumpFile := '';
        end;
        Text := Text + sLineBreak + 'Files:' + sLineBreak + '  ' + ReportFile + sLineBreak;
        if DumpFile <> '' then
          Text := Text + '  ' + DumpFile + sLineBreak
        else if Critical and (SessionDumps >= DiagSessionDumpLimit) and (E.Kind <> dkFatal) then
          Text := Text + '  (no dump: ' + IntToStr(DiagSessionDumpLimit) + ' written in this session)' + sLineBreak
        else if Critical then
          Text := Text + '  (the dump could not be written)' + sLineBreak;
        Text := DiagMaskPaths(Text);
        WriteWholeFile(ReportFile, Text);
        DiagSessionWrite(KindText(E.Kind) + ': ' + ErrorLine(E) + ' -> ' + ReportFile);
        Prune('crash_*.txt', DiagMaxReports);
        Prune('crash_*.dmp', DiagMaxDumps);
      except
        Fallback := 'Cossacks III: the error report could not be written.' + sLineBreak + ErrorLine(E);
      end;
    finally
      LeaveCriticalSection(Lock);
    end;
    if Fallback = '' then
    begin
      { the window: for an error the game goes on after only on the main thread (its message loop runs the
        window), not for an error the player ignores, and not again soon after the player closed it }
      ShowWindow := DiagShowDialog and Assigned(DiagWindow) and ((E.Kind = dkFatal) or MainThread) and
        DiagWindowAllowed(Key, E.Kind = dkFatal);
      if ShowWindow then
      begin
        if E.Kind = dkFatal then
          Intro := Tr('The game has stopped because of an error.', 'Игра остановлена из-за ошибки.')
        else
          Intro := Tr('The game ran into an error and goes on.', 'В игре произошла ошибка, игра продолжается.');
        Intro := Intro + ' ' + Tr('Please take a screenshot of this window, or send the files listed below ' +
          'to the developers: they hold the details of the error.',
          'Сделайте снимок этого окна или отправьте разработчикам файлы из списка ниже: в них подробности ошибки.');
        Details := DiagSummary(E) + sLineBreak + 'Files:' + sLineBreak + '  ' + ReportFile + sLineBreak;
        if DumpFile <> '' then
          Details := Details + '  ' + DumpFile + sLineBreak;
        Details := DiagMaskPaths(Details);
        Title := 'Cossacks III - ' + Tr('error', 'ошибка');
      end;
      { a fatal error says why the game ends even without the window (the RTL would show a box too); other
        errors without the window are shown by the caller as the game itself would }
      if ShowWindow or (E.Kind = dkFatal) then
        Fallback := ErrorLine(E) + sLineBreak + sLineBreak + 'Report: ' + DiagMaskPaths(ReportFile);
    end;
    Shown := False;
    if ShowWindow then
      try
        if DumpFile <> '' then
          Result := DiagWindow(Title, Intro, Details, [ReportFile, DumpFile], E.Kind <> dkFatal, Key)
        else
          Result := DiagWindow(Title, Intro, Details, [ReportFile], E.Kind <> dkFatal, Key);
        Shown := True;
      except
        Shown := False;
      end;
    if not Shown and (Fallback <> '') and ((E.Kind = dkFatal) or DiagFirstNotice) then
      ShowFallback(Fallback);
    if E.Kind = dkFatal then
      Result := daQuit;
  finally
    Dec(InReport);
  end;
end;

function DiagReport(const Site: string; Kind: TDiagKind; Obj: TObject; Addr: Pointer; FrameCount: Integer;
  Frames: PCodePointer): TDiagAnswer;
var
  E: TDiagError;
begin
  if not DiagEnabled then
  begin
    if Kind = dkFatal then Exit(daQuit) else Exit(daContinue);
  end;
  E := DiagCapture(Site, Kind, Obj, Addr, FrameCount, Frames);
  Result := ReportError(E);
end;

function DiagReportCurrent(const Site: string; Kind: TDiagKind): TDiagAnswer;
begin
  Result := DiagReport(Site, Kind, ExceptObject, ExceptAddr, ExceptFrameCount, ExceptFrames);
end;

procedure DiagHandled(const Site: string);
var
  E: TDiagError;
  N: Integer;
  S: string;
begin
  if not DiagEnabled then Exit;
  try
    E := DiagCapture(Site, dkHandled, ExceptObject, ExceptAddr, ExceptFrameCount, ExceptFrames);
    EnterCriticalSection(Lock);
    try
      N := CountSeen(ErrorKey(E));
      if N <= cHandledFullLogs then
      begin
        S := 'handled error [' + Site + '] ' + DiagSummary(E);
        if E.HasContext then
          S := S + 'Registers:' + sLineBreak + RegistersText(E.Ctx);
        DiagSessionWrite(S);
      end
      else if (N mod 100) = 0 then
        DiagSessionWrite('handled error [' + Site + '] repeated ' + IntToStr(N) + ' times: ' + ErrorLine(E));
    finally
      LeaveCriticalSection(Lock);
    end;
  except
  end;
end;

{ ---------------------------------------------------------------- scripts }

function DiagScriptExcerpt(const Source: string; Line, Column: Integer; Around: Integer): string;
var
  SL: TStringList;
  I: Integer;
begin
  Result := '';
  if (Source = '') or (Line <= 0) then Exit;
  SL := TStringList.Create;
  try
    SL.Text := Source;
    for I := Line - Around to Line + Around do
      if (I >= 1) and (I <= SL.Count) then
      begin
        Result := Result + Format('    %5d%s %s', [I, BoolToStr(I = Line, '>', '|'), SL[I - 1]]) + sLineBreak;
        if (I = Line) and (Column > 0) then
          Result := Result + '          ' + StringOfChar(' ', Column - 1) + '^' + sLineBreak;
      end;
  finally
    SL.Free;
  end;
end;

{ "Line: %d, Column: %d" as the script compiler writes its messages }
function NumberAfter(const Msg, Key: string; out V: Integer): Boolean;
var
  P, Q: Integer;
  S: string;
begin
  V := 0;
  Result := False;
  P := Pos(Key, LowerCase(Msg));
  if P = 0 then Exit;
  Q := P + Length(Key);
  while (Q <= Length(Msg)) and (Msg[Q] in [' ', ':', '=']) do Inc(Q);
  S := '';
  while (Q <= Length(Msg)) and (Msg[Q] in ['0'..'9']) do
  begin
    S := S + Msg[Q];
    Inc(Q);
  end;
  Result := TryStrToInt(S, V);
end;

{ ---- where a line of compiled script source comes from

  The compiled source is either the code of one "Code : struct.begin" block of a game file (one "[*] = ;text"
  entry per line), or (the global scripts) such a block followed by whole files, each after a line
  "//#include<name>". The block is found by its content, so the file names come from the source itself and
  from DiagCompileCodeFile, and nothing has to be recorded while the game loads. }

type
  TDiagFileCache = record
    Name, Text, Origin: string;
    Ok: Boolean;
    Time: QWord;                       { GetTickCount64 when read }
  end;

const
  { files may change while the game runs (the scripts can be reloaded): a copy serves one burst of errors only }
  cFileCacheMs = 5000;

var
  FileCache: array[0..3] of TDiagFileCache;
  FileCacheNext: Integer;

function CachedFile(const Name: string; out Text, Origin: string): Boolean;
var
  I: Integer;
  L: TStringList;
begin
  for I := 0 to High(FileCache) do
    if (FileCache[I].Name <> '') and SameText(FileCache[I].Name, Name) and
      (GetTickCount64 - FileCache[I].Time < cFileCacheMs) then
    begin
      Text := FileCache[I].Text;
      Origin := FileCache[I].Origin;
      Exit(FileCache[I].Ok);
    end;
  Text := '';
  Origin := '';
  Result := False;
  try
    if Assigned(DiagReadFile) then
      Result := DiagReadFile(Name, Text, Origin)
    else if FileExists(Name) then
    begin
      L := TStringList.Create;
      try
        L.LoadFromFile(Name);
        Text := L.Text;
      finally
        L.Free;
      end;
      Origin := 'file';
      Result := True;
    end;
  except
    Result := False;
  end;
  I := FileCacheNext;
  FileCacheNext := (FileCacheNext + 1) mod Length(FileCache);
  FileCache[I].Name := Name;
  FileCache[I].Text := Text;
  FileCache[I].Origin := Origin;
  FileCache[I].Ok := Result;
  FileCache[I].Time := GetTickCount64;
end;

function IncludeName(const Line: string): string;
var
  T: string;
  P: Integer;
begin
  Result := '';
  T := Trim(Line);
  if Copy(T, 1, 11) <> '//#include<' then Exit;
  P := Pos('>', T);
  if P > 12 then
    Result := Copy(T, 12, P - 12);
end;

{ the code text of a "[*] = ;text" line, as the game's parser gives it }
function CodeEntry(const FileLine: string; out Value: string): Boolean;
var
  T: string;
  P: Integer;
begin
  Result := False;
  T := Trim(FileLine);
  if Copy(T, 1, 3) <> '[*]' then Exit;
  P := Pos('=', T);
  if P = 0 then Exit;
  Value := Trim(Copy(T, P + 1, MaxInt));
  if (Value <> '') and (Value[1] = ';') then
    Delete(Value, 1, 1);
  Result := True;
end;

{ file lines (from 1) of the code lines Code[First..Last] (0-based): the run of "[*]" entries that matches best }
function FindCodeBlock(FileLines, Code: TStrings; First, Last: Integer; out Map: array of Integer): Boolean;
var
  I, J, K, N, Score, Best: Integer;
  V: string;
  Runs: array of Integer;          { first file line index of every run of entries }
  RunLen: array of Integer;
begin
  Result := False;
  N := Last - First + 1;
  if (N <= 0) or (Length(Map) < N) then Exit;
  SetLength(Runs, 0);
  SetLength(RunLen, 0);
  I := 0;
  while I < FileLines.Count do
  begin
    if CodeEntry(FileLines[I], V) then
    begin
      J := I;
      while (J < FileLines.Count) and CodeEntry(FileLines[J], V) do
        Inc(J);
      SetLength(Runs, Length(Runs) + 1);
      SetLength(RunLen, Length(RunLen) + 1);
      Runs[High(Runs)] := I;
      RunLen[High(RunLen)] := J - I;
      I := J;
    end
    else
      Inc(I);
  end;
  Best := -1;
  K := -1;
  for I := 0 to High(Runs) do
  begin
    if RunLen[I] <> N then Continue;
    Score := 0;
    for J := 0 to N - 1 do
      if CodeEntry(FileLines[Runs[I] + J], V) and (TrimRight(V) = TrimRight(Code[First + J])) then
        Inc(Score);
    if Score > Best then
    begin
      Best := Score;
      K := I;
    end;
  end;
  { the parser may change some lines (references in braces); most of them must match }
  if (K < 0) or (Best * 10 < N * 7) then Exit;
  for J := 0 to N - 1 do
    Map[J] := Runs[K] + J + 1;
  Result := True;
end;

{ the only line of the file with this text (as code entry or as it is), or 0 }
function FindUniqueLine(FileLines: TStrings; const Text: string): Integer;
var
  I, Found: Integer;
  V, T: string;
begin
  Result := 0;
  T := Trim(Text);
  if Length(T) < 4 then Exit;
  Found := 0;
  for I := 0 to FileLines.Count - 1 do
  begin
    if not CodeEntry(FileLines[I], V) then
      V := FileLines[I];
    if Trim(V) = T then
    begin
      if Found <> 0 then Exit(0);
      Found := I + 1;
    end;
  end;
  Result := Found;
end;

function LocationExcerpt(Code: TStrings; Line, Column, Around: Integer; const FileLineOf: array of Integer): string;
var
  I, N: Integer;
begin
  Result := '';
  for I := Line - Around to Line + Around do
    if (I >= 0) and (I < Code.Count) then
    begin
      N := FileLineOf[I - (Line - Around)];
      Result := Result + Format('    %5s%s %s', [BoolToStr(N > 0, IntToStr(N), '?'), BoolToStr(I = Line, '>', '|'),
        Code[I]]) + sLineBreak;
      if (I = Line) and (Column > 0) then
        Result := Result + '          ' + StringOfChar(' ', Column - 1) + '^' + sLineBreak;
    end;
end;

function DiagScriptLocation(const Source, CodeFile: string; Line0, Column, Around: Integer): string;
var
  Code, FileLines: TStringList;
  I, Marker, First, Last, FileLine: Integer;
  Name, Text, Origin, How: string;
  Map: array of Integer;
  Nums: array of Integer;
begin
  Result := '';
  Code := TStringList.Create;
  FileLines := TStringList.Create;
  try
    Code.Text := Source;
    if (Line0 < 0) or (Line0 >= Code.Count) or ((CodeFile = '') and (Pos('//#include<', Source) = 0)) then
      Exit(DiagScriptExcerpt(Source, Line0 + 1, Column, Around));
    { the nearest "//#include<name>" line above: the line belongs to that file }
    Marker := -1;
    for I := Line0 downto 0 do
      if IncludeName(Code[I]) <> '' then
      begin
        Marker := I;
        Break;
      end;
    SetLength(Nums, 2 * Around + 1);
    for I := 0 to High(Nums) do
      Nums[I] := 0;
    FileLine := 0;
    How := '';
    if Marker >= 0 then
    begin
      Name := IncludeName(Code[Marker]);
      if Line0 = Marker then
        How := 'line added by the script loader'
      else
      begin
        FileLine := Line0 - Marker;
        for I := 0 to High(Nums) do
          if Line0 - Around + I > Marker then
            Nums[I] := Line0 - Around + I - Marker;
      end;
      if not CachedFile(Name, Text, Origin) then
        Origin := 'file not readable now';
    end
    else
    begin
      Name := CodeFile;
      First := 0;
      Last := Code.Count - 1;
      for I := 0 to Code.Count - 1 do
        if IncludeName(Code[I]) <> '' then
        begin
          Last := I - 1;
          Break;
        end;
      if (Name <> '') and CachedFile(Name, Text, Origin) then
      begin
        FileLines.Text := Text;
        SetLength(Map, Last - First + 1);
        if FindCodeBlock(FileLines, Code, First, Last, Map) then
        begin
          FileLine := Map[Line0 - First];
          for I := 0 to High(Nums) do
            if (Line0 - Around + I >= First) and (Line0 - Around + I <= Last) then
              Nums[I] := Map[Line0 - Around + I - First];
          How := 'code block of the file';
        end
        else
        begin
          FileLine := FindUniqueLine(FileLines, Code[Line0]);
          if FileLine > 0 then
          begin
            Nums[Around] := FileLine;
            How := 'found by its text';
          end
          else
            How := 'line not found in the file';
        end;
      end
      else if Name <> '' then
        Origin := 'file not readable now';
    end;
    if Name <> '' then
    begin
      Result := '    file ' + Name;
      if FileLine > 0 then
        Result := Result + ', line ' + IntToStr(FileLine);
      if Column > 0 then
        Result := Result + ', column ' + IntToStr(Column) + ' of the code';
      if Origin <> '' then
        Result := Result + ' (' + Origin + ')';
      if (How <> '') and (How <> 'code block of the file') then
        Result := Result + ' [' + How + ']';
      Result := Result + sLineBreak;
    end
    else
      Result := '    compiled text, line ' + IntToStr(Line0 + 1) + sLineBreak;
    Result := Result + LocationExcerpt(Code, Line0, Column, Around, Nums);
  finally
    FileLines.Free;
    Code.Free;
  end;
end;

procedure DiagScriptDefinitionError(const Msg, FileName, Name: string);
var
  Text, Origin, X, T, N: string;
  Lines: TStringList;
  I, Found: Integer;
begin
  if not DiagEnabled then Exit;
  X := '';
  Found := 0;
  N := LowerCase(Trim(Name));
  if DiagDefinitionText <> '' then
  begin
    Text := DiagDefinitionText;
    Origin := DiagDefinitionOrigin;
  end;
  if (FileName <> '') and (N <> '') and ((DiagDefinitionText <> '') or CachedFile(FileName, Text, Origin)) then
  begin
    Lines := TStringList.Create;
    try
      Lines.Text := Text;
      for I := 0 to Lines.Count - 1 do
      begin
        T := LowerCase(TrimLeft(Lines[I]));
        if (Copy(T, 1, Length(N)) = N) and ((Length(T) = Length(N)) or (T[Length(N) + 1] in [' ', #9, '=', ':', ';', '('])) then
        begin
          Found := I + 1;
          Break;
        end;
      end;
      X := '    file ' + FileName;
      if Found > 0 then
        X := X + ', line ' + IntToStr(Found);
      X := X + ' (' + Origin + ')' + sLineBreak;
      for I := Found - 3 to Found + 1 do
        if (Found > 0) and (I >= 0) and (I < Lines.Count) then
          X := X + Format('    %5d%s %s', [I + 1, BoolToStr(I = Found - 1, '>', '|'), Lines[I]]) + sLineBreak;
    finally
      Lines.Free;
    end;
  end;
  EnterCriticalSection(Lock);
  try
    Inc(ScriptErrorTotal);
    if ScriptErrors.Count < 20 then
      ScriptErrors.Add('  ' + Msg + sLineBreak + X)
    else if ScriptErrors.Count < 200 then
      ScriptErrors.Add('  ' + Msg);
    DiagSessionWrite('script definition error: ' + Msg + sLineBreak + X);
  finally
    LeaveCriticalSection(Lock);
  end;
end;

procedure DiagScriptCompileErrors(const Context, Source, CodeFile: string; Errors: TStrings);
var
  I, Line, Column: Integer;
  X, Ctx: string;
  ShowNow: Boolean;
begin
  if not DiagEnabled or (Errors = nil) or (Errors.Count = 0) then Exit;
  Ctx := Context;
  if Ctx = '' then Ctx := '(script)';
  EnterCriticalSection(Lock);
  try
    for I := 0 to Errors.Count - 1 do
    begin
      Inc(ScriptErrorTotal);
      X := '';
      { the compiler counts lines from 0 and columns from 1 }
      if NumberAfter(Errors[I], 'line', Line) then
      begin
        NumberAfter(Errors[I], 'column', Column);
        if I < 50 then
          X := DiagScriptLocation(Source, CodeFile, Line, Column, 3)
        else
          X := DiagScriptExcerpt(Source, Line + 1, Column, 0);
      end;
      if ScriptErrors.Count < 20 then
        ScriptErrors.Add('  ' + Ctx + ': ' + Errors[I] + sLineBreak + X)
      else if ScriptErrors.Count < 200 then
        ScriptErrors.Add('  ' + Ctx + ': ' + Errors[I]);
      DiagSessionWrite('script compile error [' + Ctx + ']: ' + Errors[I] + sLineBreak + X);
    end;
    ShowNow := DiagStartupDone and not ScriptDialogShown;
  finally
    LeaveCriticalSection(Lock);
  end;
  if ShowNow then
    DiagScriptErrorsDialog('');
end;

function DiagScriptErrorCount: Integer;
begin
  Result := ScriptErrorTotal;
end;

function DiagScriptErrorsText: string;
begin
  EnterCriticalSection(Lock);
  try
    Result := ScriptErrors.Text;
    if ScriptErrorTotal > ScriptErrors.Count then
      Result := Result + '  ... ' + IntToStr(ScriptErrorTotal - ScriptErrors.Count) + ' more' + sLineBreak;
  finally
    LeaveCriticalSection(Lock);
  end;
end;

procedure DiagScriptErrorsDialog(const NativeMessage: string);
var
  Intro: string;
begin
  ScriptDialogShown := True;
  if not DiagEnabled or not Assigned(DiagWindow) then
  begin
    if NativeMessage <> '' then
      ShowFallback(NativeMessage);
    Exit;
  end;
  if not DiagShowDialog then Exit;
  { the window is run by the main thread's message loop }
  if (GetCurrentThreadId <> MainThreadID) or not DiagWindowAllowed('script compile errors', False) then Exit;
  Intro := NativeMessage;
  if Intro = '' then
    Intro := Tr('Errors in the game scripts.', 'Ошибки в скриптах игры.');
  Intro := Intro + ' ' + Tr('The details are in the session log listed below; please send it to the developers.',
    'Подробности в журнале сессии (файл ниже); отправьте его разработчикам.');
  try
    DiagWindow('Cossacks III - ' + Tr('script errors', 'ошибки скриптов'), Intro, DiagMaskPaths(
      'Script compile errors: ' + IntToStr(ScriptErrorTotal) + sLineBreak + DiagScriptErrorsText + sLineBreak +
      'Session log:' + sLineBreak + '  ' + DiagSessionLogName), [DiagSessionLogName], True, 'script compile errors');
  except
  end;
end;

procedure DiagScriptRegister(Prog: Pointer; const Source, Context, CodeFile: string);
var
  S: TDiagSource;
begin
  { the sources serve only the script call stack, which needs the trace }
  if not DiagEnabled or not DiagScriptTrace or (Prog = nil) then Exit;
  S := TDiagSource.Create;
  S.Prog := Prog;
  S.Source := Source;
  S.Context := Context;
  S.CodeFile := CodeFile;
  EnterCriticalSection(Lock);
  try
    Sources.Add(S);
  finally
    LeaveCriticalSection(Lock);
  end;
end;

function DiagScriptSourceCount: Integer;
begin
  EnterCriticalSection(Lock);
  try
    Result := Sources.Count;
  finally
    LeaveCriticalSection(Lock);
  end;
end;

procedure DiagScriptUnregister(Prog: Pointer);
var
  I: Integer;
begin
  if (Prog = nil) or (Sources = nil) then Exit;
  EnterCriticalSection(Lock);
  try
    for I := Sources.Count - 1 downto 0 do
      if TDiagSource(Sources[I]).Prog = Prog then
      begin
        TDiagSource(Sources[I]).Free;
        Sources.Delete(I);
      end;
  finally
    LeaveCriticalSection(Lock);
  end;
end;

function FindSource(Prog: Pointer): TDiagSource;
var
  I: Integer;
begin
  Result := nil;
  if Prog = nil then Exit;
  for I := Sources.Count - 1 downto 0 do
    if TDiagSource(Sources[I]).Prog = Prog then
      Exit(TDiagSource(Sources[I]));
end;

{ the hot path: called by generated script code at every statement (small, no FPU, no allocation) }
procedure DiagScriptPoint(ABlock, AFrame: Pointer; ALine, AColumn: Integer);
var
  T: ^TDiagScriptTrace;
  D: Integer;
begin
  T := TraceOfThread;
  D := T^.Depth;
  { entries of routines that have returned, or were left by an exception, lie below this frame }
  while (D > 0) and (PtrUInt(T^.Stack[D - 1].Frame) < PtrUInt(AFrame)) do
    Dec(D);
  if (D = 0) or (T^.Stack[D - 1].Frame <> AFrame) then
  begin
    if D = cScriptStackSize then
      Dec(D);                                    { full: the innermost slot is reused }
    T^.Stack[D].Frame := AFrame;
    Inc(D);
  end;
  with T^.Stack[D - 1] do
  begin
    Block := ABlock;
    Line := ALine;
    Column := AColumn;
  end;
  T^.Depth := D;
end;

procedure DiagScriptEnter(ABlock, AFrame: Pointer);
var
  T: ^TDiagScriptTrace;
  D: Integer;
begin
  T := TraceOfThread;
  D := T^.Depth;
  while (D > 0) and (PtrUInt(T^.Stack[D - 1].Frame) <= PtrUInt(AFrame)) do
    Dec(D);
  if D = cScriptStackSize then
    Dec(D);
  with T^.Stack[D] do
  begin
    Block := ABlock;
    Frame := AFrame;
    Line := 0;
    Column := 0;
  end;
  T^.Depth := D + 1;
end;

procedure DiagScriptLeave(ABlock, AFrame: Pointer);
var
  T: ^TDiagScriptTrace;
  D: Integer;
begin
  T := TraceOfThread;
  D := T^.Depth;
  while (D > 0) and (PtrUInt(T^.Stack[D - 1].Frame) <= PtrUInt(AFrame)) do
    Dec(D);
  T^.Depth := D;
end;

procedure DiagScriptTraceReset;
begin
  TraceOfThread^.Depth := 0;
end;

function DiagScriptTraceDepth: Integer;
begin
  Result := TraceOfThread^.Depth;
end;

function DiagScriptTraceTop: TDiagScriptFrame;
begin
  Result := Default(TDiagScriptFrame);
  with TraceOfThread^ do
    if Depth > 0 then
      Result := Stack[Depth - 1];
end;

function FrameText(const F: TDiagScriptFrame; WithSource: Boolean): string;
var
  Name, Ctx: string;
  Root: Pointer;
  Src: TDiagSource;
begin
  Name := '';
  Root := nil;
  Ctx := '';
  if Assigned(DiagBlockInfo) then
    try
      Name := DiagBlockInfo(F.Block, Root);
    except
      Name := '?';
    end;
  Src := FindSource(Root);
  if Src <> nil then
    Ctx := Src.Context;
  if (Name = '') or (Pos('unnamed', Name) = 1) then Name := '(main block)';
  Result := Name;
  if Ctx <> '' then
    Result := Result + ' in ' + Ctx;
  { the compiler counts lines from 0 and columns from 1; column 0: no statement reached yet }
  if F.Column > 0 then
    Result := Result + ', compiled text line ' + IntToStr(F.Line + 1) + ', column ' + IntToStr(F.Column)
  else
    Result := Result + ', at entry';
  Result := Result + sLineBreak;
  if WithSource and (Src <> nil) and (F.Column > 0) then
    Result := Result + DiagScriptLocation(Src.Source, Src.CodeFile, F.Line, F.Column, 2);
end;

function DiagScriptTraceText(StackPointer: Pointer): string;
var
  I, D, N: Integer;
  Trace: PDiagScriptTrace;
begin
  Result := '';
  Trace := TraceOfThread;
  D := Trace^.Depth;
  { with a fault context, entries below the faulting stack pointer are stale }
  if StackPointer <> nil then
    while (D > 0) and (PtrUInt(Trace^.Stack[D - 1].Frame) < PtrUInt(StackPointer)) do
      Dec(D);
  if D = 0 then Exit;
  EnterCriticalSection(Lock);
  try
    N := 0;
    for I := D - 1 downto 0 do
    begin
      Result := Result + '  #' + IntToStr(N) + '  ' + FrameText(Trace^.Stack[I], N < 3);
      Inc(N);
    end;
  finally
    LeaveCriticalSection(Lock);
  end;
end;

initialization
  InitCriticalSection(Lock);
  StartTick := GetTickCount64;
  SessionName := TimeStamp(Now) + '_' + IntToStr(GetCurrentProcessId);
  Sources := TList.Create;
  ScriptErrors := TStringList.Create;
  Seen := TStringList.Create;
  Ignored := TStringList.Create;
  Ignored.Sorted := True;
  Seen.Sorted := True;
  DiagReadSwitches;
  DiagInstall;

finalization
  DiagUninstall;
  FreeAndNil(Ignored);

end.
