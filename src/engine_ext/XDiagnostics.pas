unit XDiagnostics;

{===============================================================================
  OpenCossacks3 Engine Extension: General-Purpose Startup & Runtime Diagnostics
  File: src/engine_ext/XDiagnostics.pas

  Compatibility:
    - Free Pascal Compiler 3.2.2 (x86_64-win64, -Mdelphi, -O3)
    - Borland Delphi 7.1 (DCC32.EXE, i386-win32) via lightweight stubs

  Overview:
    Collects balanced startup and runtime diagnostics across all subsystems
    (environment, GPU/OpenGL, save directory, runtime dependency audit, audio,
    mods/hooks, Steam/Workshop, timeline events) and writes a single compact
    UTF-8 report `oc3_diag.log` next to the executable (overwritten each run
    so it never bloats disk). Uses Win32 wide-character APIs so non-ASCII and
    Cyrillic install directories work reliably.
===============================================================================}

{$IFDEF FPC}
  {$MODE DELPHI}
  {$H+}
{$ELSE}
  {$H+}
{$ENDIF}
{$R-}
{$Q-}

interface

uses
  SysUtils;

{$IFNDEF FPC}
  {$IFDEF CONDITIONALEXPRESSIONS}
    {$IF CompilerVersion < 20.0}
type
  UnicodeString = WideString;
    {$IFEND}
  {$ELSE}
type
  UnicodeString = WideString;
  {$ENDIF}
{$ENDIF}

const
  cOpenCossacks3Version = '0.5.5';
  cOpenCossacks3Repo    = 'anyalink99/OpenCossacks3';

{ Commit and build time of this exe ('local' when not built by
  tools/build_win64.py); matches buildid.txt next to the debug symbols. }
function DiagBuildId: AnsiString;

function DiagGetExeDirWide: UnicodeString;
function DiagGetExeDirUtf8: AnsiString;

procedure DiagLog(const Section, Msg: AnsiString);
procedure DiagSetGpuInfo(const Vendor, Renderer, Version: AnsiString);
procedure DiagSetSaveDir(const SaveDir: AnsiString);
procedure DiagSetAudioStatus(Active, VorbisOk: Boolean;
  const DllPath, DeviceName, ErrorMsg: AnsiString; Channels: Integer);
procedure DiagSetModsStatus(CoreHooksCount, PerfHooksCount, WorkshopActiveCount: Integer;
  const Detail: AnsiString);
procedure DiagSetSteamStatus(Available: Boolean; const Detail: AnsiString);
procedure DiagSetPerfSettingsSummary(const Summary: AnsiString);
procedure DiagRecordFrameSample(TotalMs, CullMs, ShadowMs, MainMs, TerrainMs,
  PostMs, GuiMs, FowMs, UiMs, SimMs, SceneSimMs, SwapMs: Single;
  DrawCalls, Tris: Integer);
procedure DiagResetFrameStats;

procedure DiagRecordInstallIssue(const ItemName, StatusTag, Detail: AnsiString;
  Critical: Boolean);
procedure DiagClearInstallIssues;
procedure DiagRunStartupAudit;

function DiagHasCriticalInstallIssues: Boolean;
function DiagGetInstallIssueCount: Integer;
function DiagGetInstallIssue(Index: Integer;
  out ItemName, StatusTag, Detail: AnsiString; out Critical: Boolean): Boolean;

procedure DiagFlushLog;

implementation

{$IFDEF CPUX86_64}
{$IFNDEF LINUX}
  {$DEFINE DIAG_WIN64}
{$ENDIF}
{$ENDIF}

{$IFDEF DIAG_WIN64}
uses
  Windows, XCrashGuard;

const
  cDiagCodePageUtf8         = 65001;
  cDiagPeMachineAmd64       = $8664;
  cDiagPeMachineI386        = $014C;
  cDiagMaxTimelineLines     = 256;
  cDiagMaxAuditLines        = 64;
  cDiagMaxIssues            = 64;
  cDiagHistBuckets          = 256;
  cDiagWorstSpikeCount      = 5;
  cDiagCRLF                 = #13#10;

  cStageNone                = 0;
  cStageCull                = 1;
  cStageShadow              = 2;
  cStageMain                = 3;
  cStageTerrain             = 4;
  cStagePost                = 5;
  cStageGui                 = 6;
  cStageFow                 = 7;
  cStageUi                  = 8;
  cStageSim                 = 9;
  cStageSceneSim            = 10;
  cStageSwap                = 11;
  cStageOther               = 12;

type
  TDiagFrameSpike = record
    ElapsedMs: QWord;
    TotalMs: Single;
    CulpritStage: Byte;
    CulpritMs: Single;
    SecondStage: Byte;
    SecondMs: Single;
    DrawCalls: Integer;
    Tris: Integer;
  end;

  TDiagFrameStats = record
    TotalFrames: QWord;
    TotalMsSum: Double;
    MinMs: Single;
    MaxMs: Single;
    SpikesOver33: QWord;
    SpikesOver50: QWord;
    SpikesOver100: QWord;
    SumCullMs: Double;
    SumShadowMs: Double;
    SumMainMs: Double;
    SumTerrainMs: Double;
    SumPostMs: Double;
    SumGuiMs: Double;
    SumFowMs: Double;
    SumUiMs: Double;
    SumSimMs: Double;
    SumSceneSimMs: Double;
    SumSwapMs: Double;
    Hist: array[0..cDiagHistBuckets - 1] of QWord;
    SpikeCount: Integer;
    WorstSpikes: array[0..cDiagWorstSpikeCount - 1] of TDiagFrameSpike;
  end;

  TDiagInstallIssue = record
    ItemName: AnsiString;
    StatusTag: AnsiString;
    Detail: AnsiString;
    Critical: Boolean;
  end;

  TDiagMemoryStatusEx = record
    dwLength: DWORD;
    dwMemoryLoad: DWORD;
    ullTotalPhys: UInt64;
    ullAvailPhys: UInt64;
    ullTotalPageFile: UInt64;
    ullAvailPageFile: UInt64;
    ullTotalVirtual: UInt64;
    ullAvailVirtual: UInt64;
    ullAvailExtendedVirtual: UInt64;
  end;
  PDiagMemoryStatusEx = ^TDiagMemoryStatusEx;

  TDiagGlobalMemoryStatusExFn = function(lpBuffer: PDiagMemoryStatusEx): BOOL; stdcall;

  TDiagRtlOsVersionInfoW = record
    dwOSVersionInfoSize: DWORD;
    dwMajorVersion: DWORD;
    dwMinorVersion: DWORD;
    dwBuildNumber: DWORD;
    dwPlatformId: DWORD;
    szCSDVersion: array[0..127] of WideChar;
  end;
  PDiagRtlOsVersionInfoW = ^TDiagRtlOsVersionInfoW;

  TDiagRtlGetVersionFn = function(lpVersionInformation: PDiagRtlOsVersionInfoW): LongInt; stdcall;

  TDiagPeKind = (
    dpkMissing,
    dpkNotPe,
    dpkPe32,
    dpkPe64,
    dpkOtherPe
  );

var
  GDiagLock: TRTLCriticalSection;
  GDiagLockReady: Boolean = False;
  GDiagStartTickMs: QWord = 0;

  GDiagExePathW: UnicodeString = '';
  GDiagExeDirW: UnicodeString = '';
  GDiagExePathUtf8: AnsiString = '';
  GDiagExeDirUtf8: AnsiString = '';
  GDiagPathsInit: Boolean = False;

  GDiagGpuVendor: AnsiString = '';
  GDiagGpuRenderer: AnsiString = '';
  GDiagGpuVersion: AnsiString = '';
  GDiagSaveDir: AnsiString = '';

  GDiagAudioRecorded: Boolean = False;
  GDiagAudioActive: Boolean = False;
  GDiagAudioVorbisOk: Boolean = False;
  GDiagAudioDllPath: AnsiString = '';
  GDiagAudioDevice: AnsiString = '';
  GDiagAudioError: AnsiString = '';
  GDiagAudioChannels: Integer = 0;

  GDiagModsRecorded: Boolean = False;
  GDiagModsCoreHooks: Integer = 0;
  GDiagModsPerfHooks: Integer = 0;
  GDiagModsWorkshopActive: Integer = 0;
  GDiagModsDetail: AnsiString = '';

  GDiagSteamRecorded: Boolean = False;
  GDiagSteamAvailable: Boolean = False;
  GDiagSteamDetail: AnsiString = '';

  GDiagPerfSettingsSummary: AnsiString = '';
  GDiagFrameStats: TDiagFrameStats;

  GDiagAuditLines: array[0..cDiagMaxAuditLines - 1] of AnsiString;
  GDiagAuditLineCount: Integer = 0;

  GDiagIssues: array[0..cDiagMaxIssues - 1] of TDiagInstallIssue;
  GDiagIssueCount: Integer = 0;

  GDiagTimeline: array[0..cDiagMaxTimelineLines - 1] of AnsiString;
  GDiagTimelineCount: Integer = 0;

function DiagWideToUtf8(const S: UnicodeString): AnsiString;
var
  Need: Integer;
begin
  Result := '';
  if S = '' then
    Exit;
  Need := WideCharToMultiByte(cDiagCodePageUtf8, 0, PWideChar(S), Length(S),
    nil, 0, nil, nil);
  if Need <= 0 then
    Exit;
  SetLength(Result, Need);
  WideCharToMultiByte(cDiagCodePageUtf8, 0, PWideChar(S), Length(S),
    PAnsiChar(Result), Need, nil, nil);
end;

procedure EnsureDiagLock;
begin
  if not GDiagLockReady then
  begin
    InitializeCriticalSection(GDiagLock);
    GDiagLockReady := True;
    GDiagStartTickMs := GetTickCount64;
  end;
end;

procedure EnsureExePathsUnlocked;
var
  Buf: array[0..1023] of WideChar;
  Len: DWORD;
  I, LastSep: Integer;
begin
  if GDiagPathsInit then
    Exit;
  FillChar(Buf, SizeOf(Buf), 0);
  Len := GetModuleFileNameW(0, @Buf[0], Length(Buf) - 1);
  if (Len > 0) and (Len < DWORD(Length(Buf))) then
  begin
    SetString(GDiagExePathW, PWideChar(@Buf[0]), Len);
    LastSep := 0;
    for I := Length(GDiagExePathW) downto 1 do
    begin
      if (GDiagExePathW[I] = '\') or (GDiagExePathW[I] = '/') then
      begin
        LastSep := I;
        Break;
      end;
    end;
    if LastSep > 0 then
      GDiagExeDirW := Copy(GDiagExePathW, 1, LastSep)
    else
      GDiagExeDirW := '';
  end
  else
  begin
    GDiagExePathW := '';
    GDiagExeDirW := '';
  end;
  GDiagExePathUtf8 := DiagWideToUtf8(GDiagExePathW);
  GDiagExeDirUtf8 := DiagWideToUtf8(GDiagExeDirW);
  GDiagPathsInit := True;
end;

function DiagGetExeDirWide: UnicodeString;
begin
  EnsureDiagLock;
  EnterCriticalSection(GDiagLock);
  try
    EnsureExePathsUnlocked;
    Result := GDiagExeDirW;
  finally
    LeaveCriticalSection(GDiagLock);
  end;
end;

function DiagGetExeDirUtf8: AnsiString;
begin
  EnsureDiagLock;
  EnterCriticalSection(GDiagLock);
  try
    EnsureExePathsUnlocked;
    Result := GDiagExeDirUtf8;
  finally
    LeaveCriticalSection(GDiagLock);
  end;
end;

function DiagFileExistsW(const FullPath: UnicodeString; out SizeBytes: Int64): Boolean;
var
  Attr, LoSize, HiSize: DWORD;
  hFile: THandle;
begin
  Result := False;
  SizeBytes := 0;
  if FullPath = '' then
    Exit;
  Attr := GetFileAttributesW(PWideChar(FullPath));
  if (Attr = DWORD($FFFFFFFF)) or ((Attr and FILE_ATTRIBUTE_DIRECTORY) <> 0) then
    Exit;
  Result := True;
  hFile := CreateFileW(
    PWideChar(FullPath),
    GENERIC_READ,
    FILE_SHARE_READ or FILE_SHARE_WRITE or FILE_SHARE_DELETE,
    nil,
    OPEN_EXISTING,
    FILE_ATTRIBUTE_NORMAL,
    0
  );
  if hFile <> INVALID_HANDLE_VALUE then
  begin
    try
      HiSize := 0;
      LoSize := GetFileSize(hFile, @HiSize);
      if (LoSize <> DWORD($FFFFFFFF)) or (GetLastError = NO_ERROR) then
        SizeBytes := (Int64(HiSize) shl 32) or Int64(LoSize);
    finally
      CloseHandle(hFile);
    end;
  end;
end;

function DiagInspectPeFileW(const FullPath: UnicodeString; out SizeBytes: Int64): TDiagPeKind;
var
  hFile: THandle;
  DosHeader: array[0..63] of Byte;
  PeHeader: array[0..7] of Byte;
  BytesRead: DWORD;
  PeOffset: LongInt;
  Machine: Word;
begin
  Result := dpkMissing;
  SizeBytes := 0;
  if not DiagFileExistsW(FullPath, SizeBytes) then
    Exit;

  Result := dpkNotPe;
  hFile := CreateFileW(
    PWideChar(FullPath),
    GENERIC_READ,
    FILE_SHARE_READ or FILE_SHARE_WRITE or FILE_SHARE_DELETE,
    nil,
    OPEN_EXISTING,
    FILE_ATTRIBUTE_NORMAL,
    0
  );
  if hFile = INVALID_HANDLE_VALUE then
    Exit;
  try
    BytesRead := 0;
    if (not ReadFile(hFile, DosHeader, SizeOf(DosHeader), BytesRead, nil)) or
       (BytesRead < SizeOf(DosHeader)) then
      Exit;
    if (DosHeader[0] <> Ord('M')) or (DosHeader[1] <> Ord('Z')) then
      Exit;
    PeOffset := PLongInt(@DosHeader[$3C])^;
    if (PeOffset < 64) or (PeOffset > $1000000) then
      Exit;
    if SetFilePointer(hFile, PeOffset, nil, FILE_BEGIN) = DWORD($FFFFFFFF) then
      Exit;
    BytesRead := 0;
    if (not ReadFile(hFile, PeHeader, SizeOf(PeHeader), BytesRead, nil)) or
       (BytesRead < 6) then
      Exit;
    if (PeHeader[0] <> Ord('P')) or (PeHeader[1] <> Ord('E')) or
       (PeHeader[2] <> 0) or (PeHeader[3] <> 0) then
      Exit;
    Machine := PWord(@PeHeader[4])^;
    if Machine = cDiagPeMachineAmd64 then
      Result := dpkPe64
    else if Machine = cDiagPeMachineI386 then
      Result := dpkPe32
    else
      Result := dpkOtherPe;
  finally
    CloseHandle(hFile);
  end;
end;

function DiagQueryOsVersionString: AnsiString;
var
  hNtDll: HMODULE;
  FnRtlGetVersion: TDiagRtlGetVersionFn;
  Info: TDiagRtlOsVersionInfoW;
  Ver: DWORD;
begin
  Result := 'Windows (unknown)';
  hNtDll := GetModuleHandleA('ntdll.dll');
  if hNtDll <> 0 then
  begin
    @FnRtlGetVersion := GetProcAddress(hNtDll, 'RtlGetVersion');
    if Assigned(FnRtlGetVersion) then
    begin
      FillChar(Info, SizeOf(Info), 0);
      Info.dwOSVersionInfoSize := SizeOf(Info);
      if FnRtlGetVersion(@Info) = 0 then
      begin
        Result := AnsiString(Format('Windows %d.%d (Build %d)',
          [Info.dwMajorVersion, Info.dwMinorVersion, Info.dwBuildNumber]));
        Exit;
      end;
    end;
  end;
  Ver := GetVersion;
  Result := AnsiString(Format('Windows %d.%d (Build %d)',
    [Ver and $FF, (Ver shr 8) and $FF, (Ver shr 16) and $FFFF]));
end;

function DiagQueryCpuCount: Integer;
var
  SysInfo: TSystemInfo;
begin
  FillChar(SysInfo, SizeOf(SysInfo), 0);
  GetSystemInfo(SysInfo);
  Result := Integer(SysInfo.dwNumberOfProcessors);
  if Result < 1 then
    Result := 1;
end;

function DiagQueryTotalRamMB: Int64;
var
  hKernel: HMODULE;
  FnMemEx: TDiagGlobalMemoryStatusExFn;
  MemEx: TDiagMemoryStatusEx;
begin
  Result := 0;
  hKernel := GetModuleHandleA('kernel32.dll');
  if hKernel = 0 then
    Exit;
  @FnMemEx := GetProcAddress(hKernel, 'GlobalMemoryStatusEx');
  if not Assigned(FnMemEx) then
    Exit;
  FillChar(MemEx, SizeOf(MemEx), 0);
  MemEx.dwLength := SizeOf(MemEx);
  if FnMemEx(@MemEx) then
    Result := Int64(MemEx.ullTotalPhys div (1024 * 1024));
end;

function DiagFormatTimestampLocal: AnsiString;
var
  ST: TSystemTime;
begin
  FillChar(ST, SizeOf(ST), 0);
  GetLocalTime(ST);
  Result := AnsiString(Format('%.4d-%.2d-%.2d %.2d:%.2d:%.2d',
    [ST.wYear, ST.wMonth, ST.wDay, ST.wHour, ST.wMinute, ST.wSecond]));
end;

function DiagFormatElapsedMs(ElapsedMs: QWord): AnsiString;
var
  TotalSec, Mins, Secs, Ms: QWord;
begin
  TotalSec := ElapsedMs div 1000;
  Mins := TotalSec div 60;
  Secs := TotalSec mod 60;
  Ms := ElapsedMs mod 1000;
  Result := AnsiString(Format('%.2d:%.2d.%.3d',
    [Integer(Mins), Integer(Secs), Integer(Ms)]));
end;

function DiagFormatElapsedStamp: AnsiString;
begin
  if GDiagStartTickMs = 0 then
    GDiagStartTickMs := GetTickCount64;
  Result := DiagFormatElapsedMs(GetTickCount64 - GDiagStartTickMs);
end;

function DiagFormatFloat1(V: Double): AnsiString;
var
  Tenths, Whole, Frac: Int64;
begin
  if V < 0.0 then
    V := 0.0;
  Tenths := Round(V * 10.0);
  Whole := Tenths div 10;
  Frac := Tenths mod 10;
  Result := AnsiString(IntToStr(Whole) + '.' + IntToStr(Frac));
end;

function DiagFormatPct2(Part, Total: QWord): AnsiString;
var
  Hundredths, Whole, Frac: Int64;
begin
  if (Total = 0) or (Part = 0) then
  begin
    Result := '0.00%';
    Exit;
  end;
  Hundredths := Round((Part * 10000.0) / Total);
  Whole := Hundredths div 100;
  Frac := Hundredths mod 100;
  Result := AnsiString(Format('%d.%.2d%%', [Whole, Frac]));
end;

function DiagStageName(StageId: Byte): AnsiString;
begin
  case StageId of
    cStageCull:     Result := 'Cull';
    cStageShadow:   Result := 'Shadow';
    cStageMain:     Result := 'Main';
    cStageTerrain:  Result := 'Terrain';
    cStagePost:     Result := 'Post';
    cStageGui:      Result := 'Gui';
    cStageFow:      Result := 'Fow';
    cStageUi:       Result := 'Ui';
    cStageSim:      Result := 'Sim';
    cStageSceneSim: Result := 'SceneSim';
    cStageSwap:     Result := 'Swap (VSync/driver)';
    cStageOther:    Result := 'Other/OS';
  else
    Result := 'Unknown';
  end;
end;

function DiagHistBucketForMs(Ms: Single): Integer;
begin
  if Ms <= 0.0 then
    Result := 0
  else if Ms < 100.0 then
    Result := Trunc(Ms * 2.0)
  else if Ms < 300.0 then
    Result := 200 + Trunc((Ms - 100.0) * 0.2)
  else if Ms < 600.0 then
    Result := 240 + Trunc((Ms - 300.0) * 0.05)
  else
    Result := cDiagHistBuckets - 1;
  if Result < 0 then
    Result := 0
  else if Result >= cDiagHistBuckets then
    Result := cDiagHistBuckets - 1;
end;

function DiagHistBucketMidMs(Bucket: Integer): Double;
begin
  if Bucket < 200 then
    Result := (Bucket + 0.5) * 0.5
  else if Bucket < 240 then
    Result := 100.0 + ((Bucket - 200) + 0.5) * 5.0
  else if Bucket < 255 then
    Result := 300.0 + ((Bucket - 240) + 0.5) * 20.0
  else
    Result := 650.0;
end;

procedure DiagComputeTailStatsUnlocked(out P99Ms, OnePctLowFps: Double);
var
  Target99, Cum, TailFrames, Take: QWord;
  TailMsSum: Double;
  B: Integer;
begin
  P99Ms := 0.0;
  OnePctLowFps := 0.0;
  if GDiagFrameStats.TotalFrames = 0 then
    Exit;

  Target99 := (GDiagFrameStats.TotalFrames * 99 + 99) div 100;
  if Target99 < 1 then
    Target99 := 1;
  Cum := 0;
  for B := 0 to cDiagHistBuckets - 1 do
  begin
    Inc(Cum, GDiagFrameStats.Hist[B]);
    if Cum >= Target99 then
    begin
      P99Ms := DiagHistBucketMidMs(B);
      Break;
    end;
  end;

  { True 1% low FPS = 1000 / mean frame time of the slowest 1% of frames }
  TailFrames := GDiagFrameStats.TotalFrames div 100;
  if TailFrames < 1 then
    TailFrames := 1;
  Cum := 0;
  TailMsSum := 0.0;
  for B := cDiagHistBuckets - 1 downto 0 do
  begin
    if GDiagFrameStats.Hist[B] = 0 then
      Continue;
    if Cum + GDiagFrameStats.Hist[B] >= TailFrames then
      Take := TailFrames - Cum
    else
      Take := GDiagFrameStats.Hist[B];
    TailMsSum := TailMsSum + Take * DiagHistBucketMidMs(B);
    Inc(Cum, Take);
    if Cum >= TailFrames then
      Break;
  end;
  if (Cum > 0) and (TailMsSum > 0.0) then
    OnePctLowFps := 1000.0 / (TailMsSum / Cum)
  else if P99Ms > 0.0 then
    OnePctLowFps := 1000.0 / P99Ms;
end;

function DiagBoolStr(V: Boolean): AnsiString;
begin
  if V then
    Result := 'true'
  else
    Result := 'false';
end;

function DiagFormatKB(SizeBytes: Int64): AnsiString;
begin
  if SizeBytes <= 0 then
    Result := '0 KB'
  else
    Result := AnsiString(IntToStr((SizeBytes + 1023) div 1024) + ' KB');
end;

procedure AppendTimelineUnlocked(const Section, Msg: AnsiString);
var
  Line: AnsiString;
  I: Integer;
begin
  Line := DiagFormatElapsedStamp + ' [' + Section + '] ' + Msg;
  if GDiagTimelineCount < cDiagMaxTimelineLines then
  begin
    GDiagTimeline[GDiagTimelineCount] := Line;
    Inc(GDiagTimelineCount);
  end
  else
  begin
    for I := 0 to cDiagMaxTimelineLines - 2 do
      GDiagTimeline[I] := GDiagTimeline[I + 1];
    GDiagTimeline[cDiagMaxTimelineLines - 1] := Line;
  end;
end;

procedure AppendAuditLineUnlocked(const Line: AnsiString);
begin
  if GDiagAuditLineCount < cDiagMaxAuditLines then
  begin
    GDiagAuditLines[GDiagAuditLineCount] := Line;
    Inc(GDiagAuditLineCount);
  end;
end;

procedure RecordIssueUnlocked(const ItemName, StatusTag, Detail: AnsiString;
  Critical: Boolean);
var
  I: Integer;
begin
  for I := 0 to GDiagIssueCount - 1 do
  begin
    if AnsiCompareText(GDiagIssues[I].ItemName, ItemName) = 0 then
    begin
      GDiagIssues[I].StatusTag := StatusTag;
      GDiagIssues[I].Detail := Detail;
      GDiagIssues[I].Critical := Critical;
      Exit;
    end;
  end;
  if GDiagIssueCount < cDiagMaxIssues then
  begin
    GDiagIssues[GDiagIssueCount].ItemName := ItemName;
    GDiagIssues[GDiagIssueCount].StatusTag := StatusTag;
    GDiagIssues[GDiagIssueCount].Detail := Detail;
    GDiagIssues[GDiagIssueCount].Critical := Critical;
    Inc(GDiagIssueCount);
  end;
end;

function BuildLogPayloadUnlocked: AnsiString;
var
  I: Integer;
  S, TrisStr: AnsiString;
  AvgMs, AvgFps, P99Ms, Low1Fps, InvFrames, AvgSimMs: Double;
  Sp: TDiagFrameSpike;
begin
  EnsureExePathsUnlocked;
  S := '=== OpenCossacks3 Win64 Diagnostic Log ===' + cDiagCRLF +
       'Version    : ' + cOpenCossacks3Version + ' (' + cOpenCossacks3Repo + ')' + cDiagCRLF +
       'Build      : ' + DiagBuildId + cDiagCRLF +
       'Timestamp  : ' + DiagFormatTimestampLocal + cDiagCRLF +
       'Executable : ' + GDiagExePathUtf8 + cDiagCRLF +
       'OS         : ' + DiagQueryOsVersionString + cDiagCRLF +
       'CPU        : ' + AnsiString(IntToStr(DiagQueryCpuCount)) + ' logical cores' + cDiagCRLF +
       'RAM        : ' + AnsiString(IntToStr(DiagQueryTotalRamMB)) + ' MB' + cDiagCRLF;

  if (GDiagGpuVendor <> '') or (GDiagGpuRenderer <> '') or (GDiagGpuVersion <> '') then
    S := S + 'GPU        : ' + GDiagGpuVendor + ' / ' + GDiagGpuRenderer +
         ' / OpenGL ' + GDiagGpuVersion + cDiagCRLF
  else
    S := S + 'GPU        : (not reported yet)' + cDiagCRLF;

  if GDiagSaveDir <> '' then
    S := S + 'SaveDir    : ' + GDiagSaveDir + cDiagCRLF
  else
    S := S + 'SaveDir    : (not reported yet)' + cDiagCRLF;

  S := S + cDiagCRLF + '[Startup Audit]' + cDiagCRLF;
  if GDiagAuditLineCount = 0 then
    S := S + '  (audit not run yet)' + cDiagCRLF
  else
    for I := 0 to GDiagAuditLineCount - 1 do
      S := S + '  ' + GDiagAuditLines[I] + cDiagCRLF;

  S := S + cDiagCRLF + '[Subsystems]' + cDiagCRLF;
  if GDiagAudioRecorded then
  begin
    S := S + '  Audio : active=' + DiagBoolStr(GDiagAudioActive) +
         ', vorbis=' + DiagBoolStr(GDiagAudioVorbisOk) +
         ', channels=' + AnsiString(IntToStr(GDiagAudioChannels));
    if GDiagAudioDllPath <> '' then
      S := S + ', dll=' + GDiagAudioDllPath;
    if GDiagAudioDevice <> '' then
      S := S + ', device=' + GDiagAudioDevice;
    if GDiagAudioError <> '' then
      S := S + ', error=' + GDiagAudioError;
    S := S + cDiagCRLF;
  end
  else
    S := S + '  Audio : (not initialized yet)' + cDiagCRLF;

  if GDiagModsRecorded then
  begin
    S := S + '  Mods  : core_hooks=' + AnsiString(IntToStr(GDiagModsCoreHooks)) +
         ', perf_hooks=' + AnsiString(IntToStr(GDiagModsPerfHooks)) +
         ', workshop_active=' + AnsiString(IntToStr(GDiagModsWorkshopActive));
    if GDiagModsDetail <> '' then
      S := S + ', detail=' + GDiagModsDetail;
    S := S + cDiagCRLF;
  end
  else
    S := S + '  Mods  : (not reported yet)' + cDiagCRLF;

  if GDiagSteamRecorded then
  begin
    S := S + '  Steam : available=' + DiagBoolStr(GDiagSteamAvailable);
    if GDiagSteamDetail <> '' then
      S := S + ', detail=' + GDiagSteamDetail;
    S := S + cDiagCRLF;
  end
  else
    S := S + '  Steam : (not reported yet)' + cDiagCRLF;

  if GDiagIssueCount > 0 then
  begin
    S := S + cDiagCRLF + '[Install Issues]' + cDiagCRLF;
    for I := 0 to GDiagIssueCount - 1 do
    begin
      if GDiagIssues[I].Critical then
        S := S + '  [CRITICAL] '
      else
        S := S + '  [WARNING]  ';
      S := S + GDiagIssues[I].ItemName + ' [' + GDiagIssues[I].StatusTag + ']';
      if GDiagIssues[I].Detail <> '' then
        S := S + ' - ' + GDiagIssues[I].Detail;
      S := S + cDiagCRLF;
    end;
  end;

  if (GDiagPerfSettingsSummary <> '') or (GDiagFrameStats.TotalFrames > 0) then
  begin
    S := S + cDiagCRLF + '[FRAME TIMING & FPS STABILITY]' + cDiagCRLF;
    if GDiagPerfSettingsSummary <> '' then
      S := S + '  Settings  : ' + GDiagPerfSettingsSummary + cDiagCRLF;
    if GDiagFrameStats.TotalFrames > 0 then
    begin
      InvFrames := 1.0 / GDiagFrameStats.TotalFrames;
      AvgMs := GDiagFrameStats.TotalMsSum * InvFrames;
      if AvgMs > 0.001 then
        AvgFps := 1000.0 / AvgMs
      else
        AvgFps := 0.0;
      DiagComputeTailStatsUnlocked(P99Ms, Low1Fps);

      S := S + '  Frames    : ' + AnsiString(IntToStr(GDiagFrameStats.TotalFrames)) +
           ' | Avg: ' + DiagFormatFloat1(AvgFps) + ' FPS (' + DiagFormatFloat1(AvgMs) + ' ms)' +
           ' | 1% Low: ' + DiagFormatFloat1(Low1Fps) + ' FPS (p99: ' + DiagFormatFloat1(P99Ms) + ' ms)' +
           ' | Min/Max: ' + DiagFormatFloat1(GDiagFrameStats.MinMs) + ' / ' +
           DiagFormatFloat1(GDiagFrameStats.MaxMs) + ' ms' + cDiagCRLF;

      S := S + '  Hitches   : >33ms: ' + AnsiString(IntToStr(GDiagFrameStats.SpikesOver33)) +
           ' (' + DiagFormatPct2(GDiagFrameStats.SpikesOver33, GDiagFrameStats.TotalFrames) + ')' +
           ' | >50ms: ' + AnsiString(IntToStr(GDiagFrameStats.SpikesOver50)) +
           ' (' + DiagFormatPct2(GDiagFrameStats.SpikesOver50, GDiagFrameStats.TotalFrames) + ')' +
           ' | >100ms: ' + AnsiString(IntToStr(GDiagFrameStats.SpikesOver100)) +
           ' (' + DiagFormatPct2(GDiagFrameStats.SpikesOver100, GDiagFrameStats.TotalFrames) + ')' + cDiagCRLF;

      if GDiagFrameStats.SumSceneSimMs > GDiagFrameStats.SumSimMs then
        AvgSimMs := GDiagFrameStats.SumSceneSimMs * InvFrames
      else
        AvgSimMs := GDiagFrameStats.SumSimMs * InvFrames;
      S := S + '  AvgStages : Cull=' + DiagFormatFloat1(GDiagFrameStats.SumCullMs * InvFrames) +
           ' Shdw=' + DiagFormatFloat1(GDiagFrameStats.SumShadowMs * InvFrames) +
           ' Main=' + DiagFormatFloat1(GDiagFrameStats.SumMainMs * InvFrames) +
           ' Terr=' + DiagFormatFloat1(GDiagFrameStats.SumTerrainMs * InvFrames) +
           ' Post=' + DiagFormatFloat1(GDiagFrameStats.SumPostMs * InvFrames) +
           ' Fow=' + DiagFormatFloat1(GDiagFrameStats.SumFowMs * InvFrames) +
           ' UI=' + DiagFormatFloat1(GDiagFrameStats.SumUiMs * InvFrames) +
           ' Gui=' + DiagFormatFloat1(GDiagFrameStats.SumGuiMs * InvFrames) +
           ' Sim=' + DiagFormatFloat1(AvgSimMs) +
           ' Swap=' + DiagFormatFloat1(GDiagFrameStats.SumSwapMs * InvFrames) + ' ms' + cDiagCRLF;

      if GDiagFrameStats.SpikeCount > 0 then
      begin
        S := S + '  Worst Spikes:' + cDiagCRLF;
        for I := 0 to GDiagFrameStats.SpikeCount - 1 do
        begin
          Sp := GDiagFrameStats.WorstSpikes[I];
          if Sp.Tris >= 1000 then
            TrisStr := AnsiString(IntToStr(Sp.Tris div 1000) + 'k')
          else
            TrisStr := AnsiString(IntToStr(Sp.Tris));
          S := S + '    #' + AnsiString(IntToStr(I + 1)) + '  ' +
               DiagFormatElapsedMs(Sp.ElapsedMs) +
               '  Total=' + DiagFormatFloat1(Sp.TotalMs) + 'ms' +
               '  Culprit=' + DiagStageName(Sp.CulpritStage) + '=' + DiagFormatFloat1(Sp.CulpritMs) + 'ms';
          if (Sp.SecondStage <> cStageNone) and (Sp.SecondMs >= 2.0) then
            S := S + ' (+' + DiagStageName(Sp.SecondStage) + '=' + DiagFormatFloat1(Sp.SecondMs) + 'ms)';
          S := S + '  DC=' + AnsiString(IntToStr(Sp.DrawCalls)) +
               '  Tris=' + TrisStr + cDiagCRLF;
        end;
      end;
    end;
  end;

  S := S + cDiagCRLF + '[Timeline]' + cDiagCRLF;
  for I := 0 to GDiagTimelineCount - 1 do
    S := S + '  ' + GDiagTimeline[I] + cDiagCRLF;

  Result := S;
end;

procedure WriteLogFileW(const LogPathW: UnicodeString; const Payload: AnsiString);
var
  hFile: THandle;
  Written: DWORD;
begin
  if (LogPathW = '') or (Payload = '') then
    Exit;
  hFile := CreateFileW(
    PWideChar(LogPathW),
    GENERIC_WRITE,
    FILE_SHARE_READ,
    nil,
    CREATE_ALWAYS,
    FILE_ATTRIBUTE_NORMAL,
    0
  );
  if hFile = INVALID_HANDLE_VALUE then
    Exit;
  try
    Written := 0;
    WriteFile(hFile, Pointer(PAnsiChar(Payload))^, DWORD(Length(Payload)), Written, nil);
  finally
    CloseHandle(hFile);
  end;
end;

procedure DiagFlushLog;
var
  LogPathW: UnicodeString;
  Payload: AnsiString;
begin
  try
    EnsureDiagLock;
    EnterCriticalSection(GDiagLock);
    try
      EnsureExePathsUnlocked;
      if GDiagExeDirW = '' then
        Exit;
      LogPathW := GDiagExeDirW + 'oc3_diag.log';
      Payload := AnonymizePaths(BuildLogPayloadUnlocked);
    finally
      LeaveCriticalSection(GDiagLock);
    end;
    WriteLogFileW(LogPathW, Payload);
  except
    { Diagnostics must never interrupt engine execution. }
  end;
end;

procedure DiagLog(const Section, Msg: AnsiString);
begin
  try
    EnsureDiagLock;
    EnterCriticalSection(GDiagLock);
    try
      AppendTimelineUnlocked(Section, Msg);
    finally
      LeaveCriticalSection(GDiagLock);
    end;
    DiagFlushLog;
  except
  end;
end;

procedure DiagSetGpuInfo(const Vendor, Renderer, Version: AnsiString);
begin
  try
    EnsureDiagLock;
    EnterCriticalSection(GDiagLock);
    try
      GDiagGpuVendor := Vendor;
      GDiagGpuRenderer := Renderer;
      GDiagGpuVersion := Version;
      AppendTimelineUnlocked('GPU', Vendor + ' / ' + Renderer + ' / OpenGL ' + Version);
    finally
      LeaveCriticalSection(GDiagLock);
    end;
    DiagFlushLog;
  except
  end;
end;

procedure DiagSetSaveDir(const SaveDir: AnsiString);
var
  Utf8Dir: AnsiString;
  WLen, U8Len: Integer;
  WBuf: UnicodeString;
begin
  try
    Utf8Dir := SaveDir;
    if (Length(SaveDir) > 0) and
       (MultiByteToWideChar(CP_UTF8, $00000008, PAnsiChar(SaveDir), Length(SaveDir), nil, 0) <= 0) then
    begin
      WLen := MultiByteToWideChar(CP_ACP, 0, PAnsiChar(SaveDir), Length(SaveDir), nil, 0);
      if WLen > 0 then
      begin
        SetLength(WBuf, WLen);
        MultiByteToWideChar(CP_ACP, 0, PAnsiChar(SaveDir), Length(SaveDir), PWideChar(WBuf), WLen);
        U8Len := WideCharToMultiByte(CP_UTF8, 0, PWideChar(WBuf), WLen, nil, 0, nil, nil);
        if U8Len > 0 then
        begin
          SetLength(Utf8Dir, U8Len);
          WideCharToMultiByte(CP_UTF8, 0, PWideChar(WBuf), WLen, PAnsiChar(Utf8Dir), U8Len, nil, nil);
        end;
      end;
    end;
    EnsureDiagLock;
    EnterCriticalSection(GDiagLock);
    try
      GDiagSaveDir := Utf8Dir;
      AppendTimelineUnlocked('PATHS', 'SaveDir=' + Utf8Dir);
    finally
      LeaveCriticalSection(GDiagLock);
    end;
    DiagFlushLog;
  except
  end;
end;

procedure DiagSetAudioStatus(Active, VorbisOk: Boolean;
  const DllPath, DeviceName, ErrorMsg: AnsiString; Channels: Integer);
begin
  try
    EnsureDiagLock;
    EnterCriticalSection(GDiagLock);
    try
      GDiagAudioRecorded := True;
      GDiagAudioActive := Active;
      GDiagAudioVorbisOk := VorbisOk;
      GDiagAudioDllPath := DllPath;
      GDiagAudioDevice := DeviceName;
      GDiagAudioError := ErrorMsg;
      GDiagAudioChannels := Channels;
    finally
      LeaveCriticalSection(GDiagLock);
    end;
    DiagFlushLog;
  except
  end;
end;

procedure DiagSetModsStatus(CoreHooksCount, PerfHooksCount, WorkshopActiveCount: Integer;
  const Detail: AnsiString);
begin
  try
    EnsureDiagLock;
    EnterCriticalSection(GDiagLock);
    try
      GDiagModsRecorded := True;
      GDiagModsCoreHooks := CoreHooksCount;
      GDiagModsPerfHooks := PerfHooksCount;
      GDiagModsWorkshopActive := WorkshopActiveCount;
      GDiagModsDetail := Detail;
      AppendTimelineUnlocked('MODS',
        'core=' + AnsiString(IntToStr(CoreHooksCount)) +
        ', perf=' + AnsiString(IntToStr(PerfHooksCount)) +
        ', workshop=' + AnsiString(IntToStr(WorkshopActiveCount)) +
        ' (' + Detail + ')');
    finally
      LeaveCriticalSection(GDiagLock);
    end;
    DiagFlushLog;
  except
  end;
end;

procedure DiagSetSteamStatus(Available: Boolean; const Detail: AnsiString);
begin
  try
    EnsureDiagLock;
    EnterCriticalSection(GDiagLock);
    try
      GDiagSteamRecorded := True;
      GDiagSteamAvailable := Available;
      GDiagSteamDetail := Detail;
      AppendTimelineUnlocked('STEAM', 'available=' + DiagBoolStr(Available) + ' (' + Detail + ')');
    finally
      LeaveCriticalSection(GDiagLock);
    end;
    DiagFlushLog;
  except
  end;
end;

procedure DiagSetPerfSettingsSummary(const Summary: AnsiString);
begin
  try
    EnsureDiagLock;
    EnterCriticalSection(GDiagLock);
    try
      GDiagPerfSettingsSummary := Summary;
    finally
      LeaveCriticalSection(GDiagLock);
    end;
    DiagFlushLog;
  except
  end;
end;

procedure DiagResetFrameStats;
begin
  try
    EnsureDiagLock;
    EnterCriticalSection(GDiagLock);
    try
      FillChar(GDiagFrameStats, SizeOf(GDiagFrameStats), 0);
    finally
      LeaveCriticalSection(GDiagLock);
    end;
  except
  end;
end;

procedure DiagRecordFrameSample(TotalMs, CullMs, ShadowMs, MainMs, TerrainMs,
  PostMs, GuiMs, FowMs, UiMs, SimMs, SceneSimMs, SwapMs: Single;
  DrawCalls, Tris: Integer);
var
  Bucket, InsIdx, J: Integer;
  EffSimMs, MeasuredSum, OtherMs: Single;
  BestStage, SecondStage: Byte;
  BestMs, SecondMs: Single;
  Spike: TDiagFrameSpike;
  procedure CheckStage(StageId: Byte; StageMs: Single); inline;
  begin
    if StageMs > BestMs then
    begin
      SecondStage := BestStage;
      SecondMs := BestMs;
      BestStage := StageId;
      BestMs := StageMs;
    end
    else if StageMs > SecondMs then
    begin
      SecondStage := StageId;
      SecondMs := StageMs;
    end;
  end;
begin
  { Zero-allocation, zero-disk-I/O per-frame telemetry recorder }
  if (TotalMs <= 0.0) or (TotalMs > 60000.0) then
    Exit;
  if CullMs < 0.0 then CullMs := 0.0;
  if ShadowMs < 0.0 then ShadowMs := 0.0;
  if MainMs < 0.0 then MainMs := 0.0;
  if TerrainMs < 0.0 then TerrainMs := 0.0;
  if PostMs < 0.0 then PostMs := 0.0;
  if GuiMs < 0.0 then GuiMs := 0.0;
  if FowMs < 0.0 then FowMs := 0.0;
  if UiMs < 0.0 then UiMs := 0.0;
  if SimMs < 0.0 then SimMs := 0.0;
  if SceneSimMs < 0.0 then SceneSimMs := 0.0;
  if SwapMs < 0.0 then SwapMs := 0.0;

  EnsureDiagLock;
  EnterCriticalSection(GDiagLock);
  try
    if GDiagFrameStats.TotalFrames = 0 then
    begin
      GDiagFrameStats.MinMs := TotalMs;
      GDiagFrameStats.MaxMs := TotalMs;
    end
    else
    begin
      if TotalMs < GDiagFrameStats.MinMs then GDiagFrameStats.MinMs := TotalMs;
      if TotalMs > GDiagFrameStats.MaxMs then GDiagFrameStats.MaxMs := TotalMs;
    end;

    Inc(GDiagFrameStats.TotalFrames);
    GDiagFrameStats.TotalMsSum := GDiagFrameStats.TotalMsSum + TotalMs;
    if TotalMs > 33.0 then Inc(GDiagFrameStats.SpikesOver33);
    if TotalMs > 50.0 then Inc(GDiagFrameStats.SpikesOver50);
    if TotalMs > 100.0 then Inc(GDiagFrameStats.SpikesOver100);

    GDiagFrameStats.SumCullMs     := GDiagFrameStats.SumCullMs + CullMs;
    GDiagFrameStats.SumShadowMs   := GDiagFrameStats.SumShadowMs + ShadowMs;
    GDiagFrameStats.SumMainMs     := GDiagFrameStats.SumMainMs + MainMs;
    GDiagFrameStats.SumTerrainMs  := GDiagFrameStats.SumTerrainMs + TerrainMs;
    GDiagFrameStats.SumPostMs     := GDiagFrameStats.SumPostMs + PostMs;
    GDiagFrameStats.SumGuiMs      := GDiagFrameStats.SumGuiMs + GuiMs;
    GDiagFrameStats.SumFowMs      := GDiagFrameStats.SumFowMs + FowMs;
    GDiagFrameStats.SumUiMs       := GDiagFrameStats.SumUiMs + UiMs;
    GDiagFrameStats.SumSimMs      := GDiagFrameStats.SumSimMs + SimMs;
    GDiagFrameStats.SumSceneSimMs := GDiagFrameStats.SumSceneSimMs + SceneSimMs;
    GDiagFrameStats.SumSwapMs     := GDiagFrameStats.SumSwapMs + SwapMs;

    Bucket := DiagHistBucketForMs(TotalMs);
    Inc(GDiagFrameStats.Hist[Bucket]);

    { Maintain top-5 worst spikes in descending TotalMs order }
    if (GDiagFrameStats.SpikeCount < cDiagWorstSpikeCount) or
       (TotalMs > GDiagFrameStats.WorstSpikes[cDiagWorstSpikeCount - 1].TotalMs) then
    begin
      BestStage := cStageNone;
      BestMs := 0.0;
      SecondStage := cStageNone;
      SecondMs := 0.0;

      CheckStage(cStageCull, CullMs);
      CheckStage(cStageShadow, ShadowMs);
      CheckStage(cStageMain, MainMs);
      CheckStage(cStageTerrain, TerrainMs);
      CheckStage(cStagePost, PostMs);
      CheckStage(cStageGui, GuiMs);
      CheckStage(cStageFow, FowMs);
      CheckStage(cStageUi, UiMs);
      if SceneSimMs > SimMs then
      begin
        EffSimMs := SceneSimMs;
        CheckStage(cStageSceneSim, SceneSimMs);
      end
      else
      begin
        EffSimMs := SimMs;
        CheckStage(cStageSim, SimMs);
      end;
      CheckStage(cStageSwap, SwapMs);

      MeasuredSum := CullMs + ShadowMs + MainMs + TerrainMs + PostMs +
                     GuiMs + FowMs + UiMs + EffSimMs + SwapMs;
      OtherMs := TotalMs - MeasuredSum;
      if OtherMs > 1.0 then
        CheckStage(cStageOther, OtherMs);

      if GDiagStartTickMs = 0 then
        GDiagStartTickMs := GetTickCount64;
      Spike.ElapsedMs := GetTickCount64 - GDiagStartTickMs;
      Spike.TotalMs := TotalMs;
      Spike.CulpritStage := BestStage;
      Spike.CulpritMs := BestMs;
      Spike.SecondStage := SecondStage;
      Spike.SecondMs := SecondMs;
      Spike.DrawCalls := DrawCalls;
      Spike.Tris := Tris;

      InsIdx := GDiagFrameStats.SpikeCount;
      if InsIdx >= cDiagWorstSpikeCount then
        InsIdx := cDiagWorstSpikeCount - 1
      else
        Inc(GDiagFrameStats.SpikeCount);

      while (InsIdx > 0) and
            (Spike.TotalMs > GDiagFrameStats.WorstSpikes[InsIdx - 1].TotalMs) do
        Dec(InsIdx);

      for J := GDiagFrameStats.SpikeCount - 1 downto InsIdx + 1 do
        GDiagFrameStats.WorstSpikes[J] := GDiagFrameStats.WorstSpikes[J - 1];
      GDiagFrameStats.WorstSpikes[InsIdx] := Spike;
    end;
  finally
    LeaveCriticalSection(GDiagLock);
  end;
end;

procedure DiagRecordInstallIssue(const ItemName, StatusTag, Detail: AnsiString;
  Critical: Boolean);
begin
  try
    EnsureDiagLock;
    EnterCriticalSection(GDiagLock);
    try
      RecordIssueUnlocked(ItemName, StatusTag, Detail, Critical);
    finally
      LeaveCriticalSection(GDiagLock);
    end;
    DiagFlushLog;
  except
  end;
end;

procedure DiagClearInstallIssues;
begin
  try
    EnsureDiagLock;
    EnterCriticalSection(GDiagLock);
    try
      GDiagIssueCount := 0;
    finally
      LeaveCriticalSection(GDiagLock);
    end;
  except
  end;
end;

procedure AuditDllComponent(const ExeDirW: UnicodeString;
  const DisplayName, Win64RelW, RootRelW: AnsiString;
  Critical: Boolean; var OkCount, CritCount, WarnCount: Integer);
var
  Win64PathW, RootPathW: UnicodeString;
  KindW64, KindRoot: TDiagPeKind;
  SizeW64, SizeRoot: Int64;
begin
  Win64PathW := ExeDirW + UnicodeString(Win64RelW);
  RootPathW := ExeDirW + UnicodeString(RootRelW);

  KindW64 := DiagInspectPeFileW(Win64PathW, SizeW64);
  if KindW64 = dpkPe64 then
  begin
    Inc(OkCount);
    AppendAuditLineUnlocked('OK       ' + DisplayName + ' (PE32+ x64, ' + DiagFormatKB(SizeW64) + ')');
    Exit;
  end;

  if KindW64 = dpkPe32 then
  begin
    if Critical then Inc(CritCount) else Inc(WarnCount);
    AppendAuditLineUnlocked('FAIL     ' + DisplayName + ' [32-BIT DLL] - found 32-bit PE in win64\');
    RecordIssueUnlocked(DisplayName, '32-BIT DLL', '32-bit DLL found in win64\ (x64 required)', Critical);
    Exit;
  end;

  if KindW64 <> dpkMissing then
  begin
    if Critical then Inc(CritCount) else Inc(WarnCount);
    AppendAuditLineUnlocked('FAIL     ' + DisplayName + ' [INVALID] - corrupt or non-x64 binary');
    RecordIssueUnlocked(DisplayName, 'INVALID', 'Invalid or non-x64 binary in win64\', Critical);
    Exit;
  end;

  { Not found in win64\ - check exe root to detect legacy 32-bit or flat dev layout }
  KindRoot := DiagInspectPeFileW(RootPathW, SizeRoot);
  if KindRoot = dpkPe64 then
  begin
    Inc(OkCount);
    AppendAuditLineUnlocked('OK       ' + DisplayName + ' (PE32+ x64 in root dir, ' + DiagFormatKB(SizeRoot) + ')');
    Exit;
  end;

  if KindRoot = dpkPe32 then
  begin
    if Critical then Inc(CritCount) else Inc(WarnCount);
    AppendAuditLineUnlocked('FAIL     ' + DisplayName + ' [32-BIT DLL] - win64\ missing, root DLL is 32-bit');
    RecordIssueUnlocked(DisplayName, '32-BIT DLL', 'Missing in win64\ (only 32-bit copy in root)', Critical);
    Exit;
  end;

  if Critical then
  begin
    Inc(CritCount);
    AppendAuditLineUnlocked('MISSING  ' + DisplayName + ' [MISSING] - required x64 runtime file not found');
    RecordIssueUnlocked(DisplayName, 'MISSING', 'Required file missing from win64\', True);
  end
  else
  begin
    Inc(WarnCount);
    AppendAuditLineUnlocked('OPTIONAL ' + DisplayName + ' [OPTIONAL] - not present (non-Steam / offline mode)');
    RecordIssueUnlocked(DisplayName, 'OPTIONAL', 'Optional for Steam/Workshop features', False);
  end;
end;

procedure AuditDataFileComponent(const ExeDirW: UnicodeString;
  const DisplayName, Win64RelW, FallbackRelW, MissingDetail: AnsiString;
  Critical: Boolean; var OkCount, CritCount, WarnCount: Integer);
var
  SizeBytes: Int64;
begin
  if DiagFileExistsW(ExeDirW + UnicodeString(Win64RelW), SizeBytes) then
  begin
    Inc(OkCount);
    AppendAuditLineUnlocked('OK       ' + DisplayName + ' (' + DiagFormatKB(SizeBytes) + ')');
    Exit;
  end;

  if (FallbackRelW <> '') and DiagFileExistsW(ExeDirW + UnicodeString(FallbackRelW), SizeBytes) then
  begin
    Inc(OkCount);
    AppendAuditLineUnlocked('OK       ' + DisplayName + ' (found at ' + FallbackRelW + ', ' + DiagFormatKB(SizeBytes) + ')');
    Exit;
  end;

  if Critical then
  begin
    Inc(CritCount);
    AppendAuditLineUnlocked('MISSING  ' + DisplayName + ' [MISSING] - ' + MissingDetail);
    RecordIssueUnlocked(DisplayName, 'MISSING', MissingDetail, True);
  end
  else
  begin
    Inc(WarnCount);
    AppendAuditLineUnlocked('WARN     ' + DisplayName + ' [MISSING] - ' + MissingDetail);
    RecordIssueUnlocked(DisplayName, 'MISSING', MissingDetail, False);
  end;
end;

procedure DiagRunStartupAudit;
var
  ExeDirW: UnicodeString;
  OkCount, CritCount, WarnCount: Integer;
begin
  try
    EnsureDiagLock;
    EnterCriticalSection(GDiagLock);
    try
      EnsureExePathsUnlocked;
      ExeDirW := GDiagExeDirW;
      GDiagAuditLineCount := 0;
      GDiagIssueCount := 0;
      OkCount := 0;
      CritCount := 0;
      WarnCount := 0;

      AuditDllComponent(ExeDirW, 'win64\OpenAL32.dll',
        'win64\OpenAL32.dll', 'OpenAL32.dll', True, OkCount, CritCount, WarnCount);
      AuditDllComponent(ExeDirW, 'win64\ogg.dll',
        'win64\ogg.dll', 'ogg.dll', True, OkCount, CritCount, WarnCount);
      AuditDllComponent(ExeDirW, 'win64\vorbis.dll',
        'win64\vorbis.dll', 'vorbis.dll', True, OkCount, CritCount, WarnCount);
      AuditDllComponent(ExeDirW, 'win64\vorbisfile.dll',
        'win64\vorbisfile.dll', 'vorbisfile.dll', True, OkCount, CritCount, WarnCount);

      AuditDataFileComponent(ExeDirW, 'win64\alsoft.ini',
        'win64\alsoft.ini', 'alsoft.ini',
        'Runtime configuration file missing', True, OkCount, CritCount, WarnCount);

      AuditDataFileComponent(ExeDirW, 'win64\oc3_mods\oc3_core_ui\showsettings.oc3hook',
        'win64\oc3_mods\oc3_core_ui\showsettings.oc3hook',
        'oc3_mods\oc3_core_ui\showsettings.oc3hook',
        'Core UI hook missing (Port Settings UI unavailable)', True, OkCount, CritCount, WarnCount);

      AuditDllComponent(ExeDirW, 'win64\steam_api64.dll',
        'win64\steam_api64.dll', 'steam_api64.dll', False, OkCount, CritCount, WarnCount);

      AppendTimelineUnlocked('AUDIT',
        'Startup audit complete: ok=' + AnsiString(IntToStr(OkCount)) +
        ', critical=' + AnsiString(IntToStr(CritCount)) +
        ', warnings=' + AnsiString(IntToStr(WarnCount)));
    finally
      LeaveCriticalSection(GDiagLock);
    end;
    DiagFlushLog;
  except
  end;
end;

function DiagHasCriticalInstallIssues: Boolean;
var
  I: Integer;
begin
  Result := False;
  if not GDiagLockReady then
    Exit;
  EnterCriticalSection(GDiagLock);
  try
    for I := 0 to GDiagIssueCount - 1 do
      if GDiagIssues[I].Critical then
      begin
        Result := True;
        Exit;
      end;
  finally
    LeaveCriticalSection(GDiagLock);
  end;
end;

function DiagGetInstallIssueCount: Integer;
begin
  Result := 0;
  if not GDiagLockReady then
    Exit;
  EnterCriticalSection(GDiagLock);
  try
    Result := GDiagIssueCount;
  finally
    LeaveCriticalSection(GDiagLock);
  end;
end;

function DiagGetInstallIssue(Index: Integer;
  out ItemName, StatusTag, Detail: AnsiString; out Critical: Boolean): Boolean;
begin
  Result := False;
  ItemName := '';
  StatusTag := '';
  Detail := '';
  Critical := False;
  if not GDiagLockReady then
    Exit;
  EnterCriticalSection(GDiagLock);
  try
    if (Index >= 0) and (Index < GDiagIssueCount) then
    begin
      ItemName := GDiagIssues[Index].ItemName;
      StatusTag := GDiagIssues[Index].StatusTag;
      Detail := GDiagIssues[Index].Detail;
      Critical := GDiagIssues[Index].Critical;
      Result := True;
    end;
  finally
    LeaveCriticalSection(GDiagLock);
  end;
end;


const
  {$IFDEF OC3_BUILDINFO}
  {$I oc3_buildinfo.inc}
  {$ELSE}
  cOC3BuildId = 'local';
  {$ENDIF}

function DiagBuildId: AnsiString;
begin
  Result := cOC3BuildId;
end;

initialization
  EnsureDiagLock;

finalization
  if GDiagLockReady then
  begin
    DeleteCriticalSection(GDiagLock);
    GDiagLockReady := False;
  end;

{$ELSE}
{ ============================================================================
  WIN32 / NON-WIN64 LIGHTWEIGHT NO-OP STUB (Delphi 7.1 compatible, 0 warnings)
  ============================================================================ }

function DiagGetExeDirWide: UnicodeString;
begin
  Result := UnicodeString(ExtractFilePath(ParamStr(0)));
end;

function DiagGetExeDirUtf8: AnsiString;
begin
  Result := AnsiString(ExtractFilePath(ParamStr(0)));
end;

procedure DiagLog(const Section, Msg: AnsiString);
begin
  if (Section = '') and (Msg = '') then Exit;
end;

procedure DiagSetGpuInfo(const Vendor, Renderer, Version: AnsiString);
begin
  if (Vendor = '') and (Renderer = '') and (Version = '') then Exit;
end;

procedure DiagSetSaveDir(const SaveDir: AnsiString);
begin
  if SaveDir = '' then Exit;
end;

procedure DiagSetAudioStatus(Active, VorbisOk: Boolean;
  const DllPath, DeviceName, ErrorMsg: AnsiString; Channels: Integer);
begin
  if Active and VorbisOk and (DllPath = '') and (DeviceName = '') and
     (ErrorMsg = '') and (Channels = -1) then Exit;
end;

procedure DiagSetModsStatus(CoreHooksCount, PerfHooksCount, WorkshopActiveCount: Integer;
  const Detail: AnsiString);
begin
  if (CoreHooksCount = -1) and (PerfHooksCount = -1) and
     (WorkshopActiveCount = -1) and (Detail = '') then Exit;
end;

procedure DiagSetSteamStatus(Available: Boolean; const Detail: AnsiString);
begin
  if Available and (Detail = '') then Exit;
end;

procedure DiagSetPerfSettingsSummary(const Summary: AnsiString);
begin
  if Summary = '' then Exit;
end;

procedure DiagRecordFrameSample(TotalMs, CullMs, ShadowMs, MainMs, TerrainMs,
  PostMs, GuiMs, FowMs, UiMs, SimMs, SceneSimMs, SwapMs: Single;
  DrawCalls, Tris: Integer);
begin
  if (TotalMs + CullMs + ShadowMs + MainMs + TerrainMs + PostMs +
      GuiMs + FowMs + UiMs + SimMs + SceneSimMs + SwapMs < -1e30) and
     (DrawCalls = -1) and (Tris = -1) then
    Exit;
end;

procedure DiagResetFrameStats;
begin
end;

procedure DiagRecordInstallIssue(const ItemName, StatusTag, Detail: AnsiString;
  Critical: Boolean);
begin
  if (ItemName = '') and (StatusTag = '') and (Detail = '') and Critical then Exit;
end;

procedure DiagClearInstallIssues;
begin
end;

procedure DiagRunStartupAudit;
begin
end;

function DiagHasCriticalInstallIssues: Boolean;
begin
  Result := False;
end;

function DiagGetInstallIssueCount: Integer;
begin
  Result := 0;
end;

function DiagGetInstallIssue(Index: Integer;
  out ItemName, StatusTag, Detail: AnsiString; out Critical: Boolean): Boolean;
begin
  ItemName := '';
  StatusTag := '';
  Detail := '';
  Critical := False;
  Result := (Index < -999999);
end;

procedure DiagFlushLog;
begin
end;

function DiagBuildId: AnsiString;
begin
  Result := 'local';
end;

{$ENDIF}

end.
