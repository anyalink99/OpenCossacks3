unit XErrorReport;

{******************************************************************************
  XErrorReport - one place that collects every error the Win64 build catches
  =============================================================================
  Script compile errors, script runtime errors (VM/JIT, host callbacks),
  failed debug.Assert checks, engine exceptions caught in handlers, and a
  crash of the previous session all go through ErrReport.

  - Identical errors are merged into one entry with a counter. Numbers and
    addresses are ignored when comparing, so a flood of the same failure with
    different packet sizes or PCs stays one entry.
  - Every error goes to logs\errors_<date>_<time>.log next to the exe,
    whether or not LogFileEnabled is set: in full the first time, then one
    line at 10, 100, 1000... repeats.
  - Engine errors (not scripts) also write a minidump, one per new error and
    at most MAX_DUMPS per session. A real crash is dumped by XCrashGuard.
  - The overlay (XReplayLiveOverlay) reads the entries and shows them in game.

  Thread-safe: errors may come from worker threads.
******************************************************************************}

{$IFDEF FPC}
  {$MODE DELPHI}
{$ENDIF}
{$H+}

interface

uses
  SysUtils;

type
  TErrSource = (esScript, esScriptCompile, esModCompile, esAssert, esEngine, esCrash);

  TErrEntry = record
    Source: TErrSource;
    Title: AnsiString;       { one line, English }
    Subject: AnsiString;     { script name, so the overlay can word the title in the game's language }
    Detail: AnsiString;      { full text, may span lines }
    Count: Integer;
    FirstTime: TDateTime;
    LastTime: TDateTime;
    DumpPath: AnsiString;    { full path; shown and logged as logs\<name> }
    ReportPath: AnsiString;  { crash report of the previous session (esCrash) }
  end;

procedure ErrReport(Source: TErrSource; const Title, Detail: AnsiString;
  const Subject: AnsiString = '');
{ Engine error from inside an except block: adds the exception class, message,
  address and the raise backtrace, and may write a minidump. }
procedure ErrReportCurrentException(const Where: AnsiString);
{ A failed debug.Assert: the message plus the current call stack. }
procedure ErrReportAssert(const Msg: AnsiString);
{ XCrashGuard leaves logs\last_crash.txt with the crash report path; this
  turns it into an entry. Call once at startup. }
procedure ErrCheckPreviousCrash;

function ErrSerial: Integer;          { changes on every report }
function ErrEntryCount: Integer;
function ErrGetEntry(Index: Integer; out Entry: TErrEntry): Boolean;
function ErrLogFilePath: AnsiString;  { '' until the first error }
function ErrLogDir: AnsiString;
function ErrSourceName(Source: TErrSource): AnsiString;   { English }
function ErrEntryReportText(const Entry: TErrEntry): AnsiString;
{ 'Class: message', plus for an access violation whether it read or wrote
  and which address (near zero = a nil object), plus where in the code.
  Call from inside the except block. }
function ErrDescribeException(Obj: TObject; Addr: Pointer): AnsiString;

implementation

uses
  Windows, Classes
  {$IFDEF FPC}{$IFNDEF LINUX}, XCrashGuard, XDiagnostics{$ENDIF}{$ENDIF}
  {$IFDEF FPC}{$IFDEF CPUX86_64}{$IFNDEF LINUX}, XScriptBytecodeVM{$ENDIF}{$ENDIF}{$ENDIF};

const
  MAX_ENTRIES = 64;
  MAX_LOG_WRITES = 4000;
  MAX_DUMPS = 3;
  MAX_DETAIL_LEN = 8000;
  CRASH_MARKER = 'last_crash.txt';

type
  TErrSlot = record
    Key: AnsiString;
    Entry: TErrEntry;
  end;

var
  GLock: TRTLCriticalSection;
  GSlots: array of TErrSlot;
  GSerial: Integer = 0;
  GOverflow: Integer = 0;
  GLogPath: AnsiString = '';
  GLogWrites: Integer = 0;
  GDumps: Integer = 0;
  GInReport: Integer = 0;
  GStartTime: TDateTime;

{ No full paths in anything a player sends: game folder -> relative,
  user profile -> %USERPROFILE% (XCrashGuard.AnonymizePaths). }
function Anon(const S: AnsiString): AnsiString;
begin
  {$IFDEF FPC}{$IFNDEF LINUX}
  Result := AnonymizePaths(S);
  {$ELSE}
  Result := S;
  {$ENDIF}{$ELSE}
  Result := S;
  {$ENDIF}
end;

function VersionText: AnsiString;
begin
  {$IFDEF FPC}{$IFNDEF LINUX}
  Result := cOpenCossacks3Version + ' (build ' + DiagBuildId + ')';
  {$ELSE}
  Result := '?';
  {$ENDIF}{$ELSE}
  Result := '?';
  {$ENDIF}
end;

function ErrLogDir: AnsiString;
begin
  Result := ExtractFilePath(ParamStr(0)) + 'logs\';
end;

function ErrSourceName(Source: TErrSource): AnsiString;
begin
  case Source of
    esScript:        Result := 'Script error';
    esScriptCompile: Result := 'Script compile error';
    esModCompile:    Result := 'Mod script error';
    esAssert:        Result := 'Engine check failed';
    esEngine:        Result := 'Engine error';
    esCrash:         Result := 'Game crashed';
  else
    Result := 'Error';
  end;
end;

{ Numbers, hex values and addresses become '#', so repeats of one failure
  with different sizes, PCs or pointers share a key. }
function NormalizeKey(Source: TErrSource; const S: AnsiString): AnsiString;
var
  I, N, Len: Integer;
  C: AnsiChar;
begin
  N := Length(S);
  SetLength(Result, N + 1);
  Result[1] := AnsiChar(Ord('A') + Ord(Source));
  Len := 1;
  I := 1;
  while I <= N do
  begin
    C := S[I];
    if (C in ['0'..'9']) or ((C = '$') and (I < N) and (S[I + 1] in ['0'..'9', 'A'..'F', 'a'..'f'])) then
    begin
      Inc(I);
      while (I <= N) and (S[I] in ['0'..'9', 'A'..'Z', 'a'..'z']) do
        Inc(I);
      C := '#';
    end
    else
      Inc(I);
    Inc(Len);
    Result[Len] := C;
  end;
  SetLength(Result, Len);
end;

procedure AppendBytes(const Path, Text: AnsiString);
var
  H: THandle;
  Written: DWORD;
begin
  H := CreateFileA(PAnsiChar(Path), FILE_APPEND_DATA, FILE_SHARE_READ or FILE_SHARE_WRITE, nil,
    OPEN_ALWAYS, FILE_ATTRIBUTE_NORMAL, 0);
  if H = INVALID_HANDLE_VALUE then
    Exit;
  try
    if Text <> '' then
      WriteFile(H, Text[1], Length(Text), Written, nil);
  finally
    CloseHandle(H);
  end;
end;

function IndentLines(const S, Indent: AnsiString): AnsiString;
begin
  Result := Indent + StringReplace(StringReplace(S, #13#10, #10, [rfReplaceAll]),
    #10, #13#10 + Indent, [rfReplaceAll]);
end;

{ Caller holds GLock. }
procedure EnsureLogFile;
var
  Head: AnsiString;
begin
  if GLogPath <> '' then
    Exit;
  ForceDirectories(ErrLogDir);
  GLogPath := ErrLogDir + 'errors_' + FormatDateTime('yyyymmdd_hhnnss', Now) + '.log';
  Head := 'OpenCossacks3 ' + VersionText + ' error log' + #13#10 +
    'Game start : ' + FormatDateTime('yyyy-mm-dd hh:nn:ss', GStartTime) + #13#10 +
    'Executable : ' + Anon(ParamStr(0)) + #13#10 +
    'Each error is written in full once, then a line at 10, 100, 1000... repeats.' + #13#10#13#10;
  AppendBytes(GLogPath, Head);
end;

function IsRepeatMilestone(Count: Integer): Boolean;
var
  M: Integer;
begin
  M := 10;
  while M < Count do
    M := M * 10;
  Result := M = Count;
end;

{ Caller holds GLock. }
procedure LogOccurrence(const E: TErrEntry; IsNew: Boolean);
var
  Line: AnsiString;
begin
  if GLogWrites >= MAX_LOG_WRITES then
    Exit;
  if IsNew then
  begin
    Line := '[' + FormatDateTime('hh:nn:ss', Now) + '] ' + UpperCase(ErrSourceName(E.Source));
    Line := Line + #13#10 + '  ' + E.Title + #13#10;
    if (E.Detail <> '') and (E.Detail <> E.Title) then
      Line := Line + IndentLines(E.Detail, '    ') + #13#10;
    if E.ReportPath <> '' then
      Line := Line + '  Crash report: ' + Anon(E.ReportPath) + #13#10;
    if E.DumpPath <> '' then
      Line := Line + '  Dump: ' + Anon(E.DumpPath) + #13#10;
    Line := Line + #13#10;
  end
  else if IsRepeatMilestone(E.Count) then
    Line := '[' + FormatDateTime('hh:nn:ss', Now) + '] repeated ' + IntToStr(E.Count) +
      ' times: ' + E.Title + #13#10#13#10
  else
    Exit;
  Inc(GLogWrites);
  EnsureLogFile;
  AppendBytes(GLogPath, Line);
  if GLogWrites = MAX_LOG_WRITES then
    AppendBytes(GLogPath, '[log limit reached, further errors are only counted]' + #13#10);
end;

function TryWriteDump: AnsiString;
var
  Path: AnsiString;
begin
  Result := '';
  {$IFDEF FPC}{$IFNDEF LINUX}
  if GDumps >= MAX_DUMPS then
    Exit;
  Inc(GDumps);
  ForceDirectories(ErrLogDir);
  Path := ErrLogDir + 'error_' + FormatDateTime('yyyymmdd_hhnnss', Now) + '_' + IntToStr(GDumps) + '.dmp';
  if WriteMiniDumpFile(nil, Path, cMiniDumpNormal) then
    Result := Path;
  {$ENDIF}{$ENDIF}
end;

type
  { Builds the full text of a new entry only; repeats are just counted. }
  TErrDetailFn = function(const Msg: AnsiString): AnsiString;

{ KeyText identifies the error together with Title; Detail (or DetailFn,
  called only for a new entry) is what is shown and logged. }
procedure ReportInternal(Source: TErrSource; const Title, KeyText, Detail: AnsiString;
  DetailFn: TErrDetailFn; WantDump: Boolean; const Subject: AnsiString = '';
  const DumpFile: AnsiString = ''; const ReportFile: AnsiString = '');
var
  Key, D: AnsiString;
  I, Idx: Integer;
  IsNew: Boolean;
begin
  { an error inside the reporter itself must not recurse }
  if InterlockedIncrement(GInReport) > 8 then
  begin
    InterlockedDecrement(GInReport);
    Exit;
  end;
  try
    Key := NormalizeKey(Source, Title + #1 + Copy(KeyText, 1, MAX_DETAIL_LEN));
    EnterCriticalSection(GLock);
    try
      Idx := -1;
      for I := 0 to High(GSlots) do
        if GSlots[I].Key = Key then
        begin
          Idx := I;
          Break;
        end;
      IsNew := Idx < 0;
      if IsNew then
      begin
        if Length(GSlots) >= MAX_ENTRIES then
        begin
          Inc(GOverflow);
          Inc(GSerial);
          Exit;
        end;
        if Assigned(DetailFn) then
          D := DetailFn(KeyText)
        else
          D := Detail;
        D := Anon(D);
        if Length(D) > MAX_DETAIL_LEN then
          D := Copy(D, 1, MAX_DETAIL_LEN) + ' ...';
        Idx := Length(GSlots);
        SetLength(GSlots, Idx + 1);
        GSlots[Idx].Key := Key;
        GSlots[Idx].Entry.Source := Source;
        GSlots[Idx].Entry.Title := Anon(Title);
        GSlots[Idx].Entry.Subject := Subject;
        GSlots[Idx].Entry.Detail := D;
        GSlots[Idx].Entry.Count := 0;
        GSlots[Idx].Entry.FirstTime := Now;
        GSlots[Idx].Entry.DumpPath := DumpFile;
        GSlots[Idx].Entry.ReportPath := ReportFile;
        if WantDump and (DumpFile = '') then
          GSlots[Idx].Entry.DumpPath := TryWriteDump;
      end;
      Inc(GSlots[Idx].Entry.Count);
      GSlots[Idx].Entry.LastTime := Now;
      Inc(GSerial);
      LogOccurrence(GSlots[Idx].Entry, IsNew);
    finally
      LeaveCriticalSection(GLock);
    end;
  finally
    InterlockedDecrement(GInReport);
  end;
end;

procedure ErrReport(Source: TErrSource; const Title, Detail: AnsiString;
  const Subject: AnsiString);
begin
  try
    ReportInternal(Source, Title, Detail, Detail, nil, False, Subject);
  except
    { never let error reporting raise }
  end;
end;

function FormatCodeAddress(Addr: Pointer): AnsiString;
{$IFDEF FPC}{$IFNDEF LINUX}
var
  Frame: TStackFrameInfo;
{$ENDIF}{$ENDIF}
begin
  Result := '$' + IntToHex(PtrUInt(Addr), SizeOf(Pointer) * 2);
  {$IFDEF FPC}{$IFNDEF LINUX}
  if (Addr <> nil) and ResolveAddressToModule(PtrUInt(Addr), Frame) and (Frame.ModuleName <> '') then
    Result := Frame.ModuleName + '+$' + IntToHex(Frame.RvaOffset, 6);
  {$ENDIF}{$ENDIF}
end;

{ Windows tells which address an access violation touched only to exception
  handlers; FPC's EAccessViolation drops it. A vectored handler that runs
  first and only records it (never handles anything) keeps it per thread. }
type
  TErrExceptionRecord = record
    ExceptionCode: DWORD;
    ExceptionFlags: DWORD;
    ExceptionRecord: Pointer;
    ExceptionAddress: Pointer;
    NumberParameters: DWORD;
    ExceptionInformation: array[0..14] of PtrUInt;
  end;
  PErrExceptionRecord = ^TErrExceptionRecord;
  TErrExceptionPointers = record
    ExceptionRecord: PErrExceptionRecord;
    ContextRecord: Pointer;
  end;
  PErrExceptionPointers = ^TErrExceptionPointers;

threadvar
  GAVValid: Boolean;
  GAVWrite: PtrUInt;     { 0 read, 1 write, 8 execute }
  GAVTarget: PtrUInt;
  GAVCode: Pointer;

function AddVectoredExceptionHandler(First: ULONG; Handler: Pointer): Pointer; stdcall;
  external 'kernel32.dll' name 'AddVectoredExceptionHandler';
function RemoveVectoredExceptionHandler(Handle: Pointer): ULONG; stdcall;
  external 'kernel32.dll' name 'RemoveVectoredExceptionHandler';

var
  GAVHandler: Pointer = nil;

function AVRecorder(Info: PErrExceptionPointers): LongInt; stdcall;
begin
  if (Info <> nil) and (Info^.ExceptionRecord <> nil) and
     (Info^.ExceptionRecord^.ExceptionCode = $C0000005) and
     (Info^.ExceptionRecord^.NumberParameters >= 2) then
  begin
    GAVWrite := Info^.ExceptionRecord^.ExceptionInformation[0];
    GAVTarget := Info^.ExceptionRecord^.ExceptionInformation[1];
    GAVCode := Info^.ExceptionRecord^.ExceptionAddress;
    GAVValid := True;
  end;
  Result := 0;   { EXCEPTION_CONTINUE_SEARCH }
end;

function ErrDescribeException(Obj: TObject; Addr: Pointer): AnsiString;
begin
  Result := '';
  if Obj = nil then
    Exit;
  if Obj is Exception then
    Result := Obj.ClassName + ': ' + Exception(Obj).Message
  else
    Result := Obj.ClassName;
  if (Obj is EAccessViolation) and GAVValid then
  begin
    GAVValid := False;
    case GAVWrite of
      1: Result := Result + ' writing to address ';
      8: Result := Result + ' executing address ';
    else
      Result := Result + ' reading address ';
    end;
    Result := Result + '$' + IntToHex(GAVTarget, SizeOf(Pointer) * 2);
    if GAVTarget < $10000 then
      Result := Result + ' (an empty, nil object)';
    if GAVCode <> nil then
      Addr := GAVCode;
  end;
  if Addr <> nil then
    Result := Result + ' at ' + FormatCodeAddress(Addr);
end;

{$IFDEF FPC}{$IFDEF CPUX86_64}{$IFNDEF LINUX}
function DescribeForScript(E: Exception): AnsiString;
begin
  Result := ErrDescribeException(E, ExceptAddr);
end;
{$ENDIF}{$ENDIF}{$ENDIF}

{ Called from inside the except block (via ReportInternal), so ExceptObject,
  ExceptAddr and the raise backtrace are still those of the exception. }
function ExceptionDetail(const Msg: AnsiString): AnsiString;
var
  Obj: TObject;
  {$IFDEF FPC}
  Frames: PCodePointer;
  I, N: Integer;
  {$ENDIF}
begin
  Result := Msg;
  Obj := ExceptObject;
  if Obj = nil then
    Exit;
  Result := Result + #13#10 + 'Address: ' + FormatCodeAddress(ExceptAddr);
  {$IFDEF FPC}
  N := ExceptFrameCount;
  Frames := ExceptFrames;
  if (N > 0) and (Frames <> nil) then
  begin
    Result := Result + #13#10 + 'Stack:';
    if N > 24 then
      N := 24;
    for I := 0 to N - 1 do
      Result := Result + #13#10 + '  ' + FormatCodeAddress(Frames[I]);
  end;
  {$ENDIF}
end;

procedure ErrReportCurrentException(const Where: AnsiString);
var
  Obj: TObject;
  Title, Msg, What: AnsiString;
begin
  try
    Obj := ExceptObject;
    What := ErrDescribeException(Obj, ExceptAddr);

    Title := Trim(Where);
    if Copy(Title, 1, 11) = 'OnException' then
    begin
      Delete(Title, 1, 11);
      Title := Trim(Title);
      if (Title <> '') and (Title[1] = ':') then
        Title := Trim(Copy(Title, 2, MaxInt));
    end;
    if Title = '' then
      Title := What;

    Msg := Trim(Where);
    if (What <> '') and (Pos(What, Msg) = 0) then
      Msg := Msg + #13#10 + What;
    ReportInternal(esEngine, Title, Msg, '', ExceptionDetail, Obj <> nil);
  except
  end;
end;

function AssertDetail(const Msg: AnsiString): AnsiString;
{$IFDEF FPC}{$IFNDEF LINUX}
var
  Trace: TStackTraceSnapshot;
  I: Integer;
{$ENDIF}{$ENDIF}
begin
  Result := Msg;
  {$IFDEF FPC}{$IFNDEF LINUX}
  Trace := CaptureCurrentStackTrace(3, 20);
  if Trace.FrameCount > 0 then
  begin
    Result := Result + #13#10 + 'Stack:';
    for I := 0 to Trace.FrameCount - 1 do
      Result := Result + #13#10 + '  ' + FormatCodeAddress(Pointer(Trace.Frames[I].Address));
  end;
  {$ENDIF}{$ENDIF}
end;

procedure ErrReportAssert(const Msg: AnsiString);
begin
  try
    ReportInternal(esAssert, Msg, Msg, '', AssertDetail, False);
  except
  end;
end;

procedure ErrCheckPreviousCrash;
var
  Marker, ReportPath, DumpFile, Detail, L: AnsiString;
  Lines: TStringList;
  I: Integer;
  InSection: Boolean;
begin
  try
    Marker := ErrLogDir + CRASH_MARKER;
    if not FileExists(Marker) then
      Exit;
    Lines := TStringList.Create;
    try
      Lines.LoadFromFile(Marker);
      if Lines.Count > 0 then
        ReportPath := Trim(Lines[0])
      else
        ReportPath := '';
      SysUtils.DeleteFile(Marker);
      { the useful part of the report: build, the exception, the stack }
      Detail := '';
      if (ReportPath <> '') and FileExists(ReportPath) then
      begin
        Lines.LoadFromFile(ReportPath);
        InSection := False;
        for I := 0 to Lines.Count - 1 do
        begin
          L := TrimRight(Lines[I]);
          if Copy(L, 1, 1) = '[' then
            InSection := (L = '[EXCEPTION]') or (L = '[STACK BACKTRACE]')
          else if Copy(L, 1, 6) = 'Build ' then
            Detail := Detail + L + #13#10
          else if InSection and (Trim(L) <> '') and
                  (Copy(L, 1, 15) <> 'Exception Flags') and (Copy(L, 1, 10) <> 'Parameters') and
                  (Copy(L, 1, 14) <> 'Capture Source') then
          begin
            { older reports end stack lines with the module's full path }
            if (L[Length(L)] = ']') and (Pos('  [', L) > 0) then
              L := TrimRight(Copy(L, 1, LastDelimiter('[', L) - 1));
            Detail := Detail + L + #13#10;
          end;
        end;
      end;
      Detail := TrimRight(Detail);
    finally
      Lines.Free;
    end;
    DumpFile := ChangeFileExt(ReportPath, '.dmp');
    if (ReportPath = '') or not FileExists(DumpFile) then
      DumpFile := '';
    ReportInternal(esCrash, 'The game crashed during the previous session', ReportPath, Detail,
      nil, False, '', DumpFile, ReportPath);
  except
  end;
end;

function ErrSerial: Integer;
begin
  Result := GSerial;
end;

function ErrEntryCount: Integer;
begin
  EnterCriticalSection(GLock);
  try
    Result := Length(GSlots);
  finally
    LeaveCriticalSection(GLock);
  end;
end;

function ErrGetEntry(Index: Integer; out Entry: TErrEntry): Boolean;
begin
  EnterCriticalSection(GLock);
  try
    Result := (Index >= 0) and (Index < Length(GSlots));
    if Result then
    begin
      Entry := GSlots[Index].Entry;
      UniqueString(Entry.Title);
      UniqueString(Entry.Subject);
      UniqueString(Entry.Detail);
      UniqueString(Entry.DumpPath);
      UniqueString(Entry.ReportPath);
    end;
  finally
    LeaveCriticalSection(GLock);
  end;
end;

function ErrLogFilePath: AnsiString;
begin
  EnterCriticalSection(GLock);
  try
    Result := GLogPath;
    UniqueString(Result);
  finally
    LeaveCriticalSection(GLock);
  end;
end;

function ErrEntryReportText(const Entry: TErrEntry): AnsiString;
var
  LogPath: AnsiString;
begin
  Result := 'OpenCossacks3 v' + VersionText + ' - ' + ErrSourceName(Entry.Source) + #13#10 +
    Entry.Title + #13#10 +
    'Count: ' + IntToStr(Entry.Count) +
    ', first: ' + FormatDateTime('yyyy-mm-dd hh:nn:ss', Entry.FirstTime) +
    ', last: ' + FormatDateTime('hh:nn:ss', Entry.LastTime) + #13#10;
  if (Entry.Detail <> '') and (Entry.Detail <> Entry.Title) then
    Result := Result + Entry.Detail + #13#10;
  LogPath := ErrLogFilePath;
  if Entry.ReportPath <> '' then
    Result := Result + 'Crash report: ' + Entry.ReportPath + #13#10
  else if LogPath <> '' then
    Result := Result + 'Log: ' + LogPath + #13#10;
  if Entry.DumpPath <> '' then
    Result := Result + 'Dump: ' + Entry.DumpPath + #13#10;
  Result := Anon(Result);
end;

initialization
  InitializeCriticalSection(GLock);
  GStartTime := Now;
  GAVHandler := AddVectoredExceptionHandler(1, @AVRecorder);
  {$IFDEF FPC}{$IFDEF CPUX86_64}{$IFNDEF LINUX}
  ScriptExceptionDescriber := DescribeForScript;
  {$ENDIF}{$ENDIF}{$ENDIF}

finalization
  {$IFDEF FPC}{$IFDEF CPUX86_64}{$IFNDEF LINUX}
  ScriptExceptionDescriber := nil;
  {$ENDIF}{$ENDIF}{$ENDIF}
  if GAVHandler <> nil then
    RemoveVectoredExceptionHandler(GAVHandler);
  DeleteCriticalSection(GLock);

end.
