unit XCrashGuard;

{$IFDEF FPC}
  {$MODE DELPHI}
{$ENDIF}
{$H+}
{$W+} { Preserve stack frames so RtlCaptureStackBackTrace works reliably on i386 too }

{******************************************************************************
 * XCrashGuard - 64-bit Memory Telemetry & Crash Diagnostics Guard
 *
 * Cross-compiler production unit for Cossacks 3 (Act 2 Modernization):
 *   - Compiles cleanly under FPC 3.2.2 (x86_64-win64) and Delphi 7 (i386-win32)
 *   - Vectored Exception Handler (AddVectoredExceptionHandler) +
 *     SetUnhandledExceptionFilter for fatal hardware/OS exceptions
 *   - Full register dump (RAX..R15/RIP on Win64, EAX..ESP/EIP on Win32)
 *   - Best-effort stack trace via dynamic RtlCaptureStackBackTrace (kernel32)
 *     with module + RVA resolution via dynamic GetModuleHandleExA
 *   - Optional MiniDump generation via dynamic dbghelp.dll (MiniDumpWriteDump)
 *     with zero hard import dependency
 *   - 64-bit Memory Telemetry (GlobalMemoryStatusEx + GetProcessMemoryInfo)
 *     with UInt64 byte counters (>4 GB / >16 GB safe), peak tracking, and
 *     soft/critical memory warning thresholds
 ******************************************************************************}

interface

uses
  Windows, SysUtils;

const
  cCrashGuardVersion = '1.0.0';
  cCrashGuardMaxStackFrames = 64;

  {$IFDEF CPUX86_64}
  cCrashGuardArch = 'x86_64';
  cCrashGuardPointerBits = 64;
  {$ELSE}
  cCrashGuardArch = 'i386';
  cCrashGuardPointerBits = 32;
  {$ENDIF}

  { Standard MiniDump type flags (from dbghelp.h) }
  cMiniDumpNormal                         = $00000000;
  cMiniDumpWithDataSegs                   = $00000001;
  cMiniDumpWithFullMemory                 = $00000002;
  cMiniDumpWithHandleData                 = $00000004;
  cMiniDumpFilterMemory                   = $00000008;
  cMiniDumpScanMemory                     = $00000010;
  cMiniDumpWithUnloadedModules            = $00000020;
  cMiniDumpWithIndirectlyReferencedMemory = $00000040;
  cMiniDumpWithProcessThreadData          = $00000100;
  cMiniDumpWithThreadInfo                 = $00001000;

  { Default memory warning thresholds (bytes) }
  {$IFDEF CPUX86_64}
  cDefaultSoftMemoryWarningBytes: Int64     = Int64(4) * 1024 * 1024 * 1024;  { 4 GiB }
  cDefaultCriticalMemoryWarningBytes: Int64 = Int64(8) * 1024 * 1024 * 1024;  { 8 GiB }
  {$ELSE}
  cDefaultSoftMemoryWarningBytes: Int64     = Int64(1536) * 1024 * 1024;     { 1.5 GiB }
  cDefaultCriticalMemoryWarningBytes: Int64 = Int64(1800) * 1024 * 1024;     { 1.76 GiB }
  {$ENDIF}

type
  { Cross-compiler 64-bit unsigned, pointer-sized integer, and WinAPI aliases }
  {$IFNDEF FPC}
    {$IFDEF CONDITIONALEXPRESSIONS}
      {$IF not Declared(UInt64)}
  UInt64 = Int64;
      {$IFEND}
      {$IF not Declared(PtrUInt)}
  PtrUInt = Cardinal;
      {$IFEND}
      {$IF not Declared(PExceptionPointers)}
  PExceptionPointers = ^TExceptionPointers;
      {$IFEND}
    {$ELSE}
  UInt64 = Int64;
  PtrUInt = Cardinal;
  PExceptionPointers = ^TExceptionPointers;
    {$ENDIF}
  {$ENDIF}

  TMemoryWarningLevel = (
    mwlNormal,
    mwlSoftWarning,
    mwlCritical
  );

  TMemoryTelemetry = record
    { System-wide memory from GlobalMemoryStatusEx }
    MemoryLoadPercent: DWORD;
    TotalPhysicalBytes: UInt64;
    AvailablePhysicalBytes: UInt64;
    TotalPageFileBytes: UInt64;
    AvailablePageFileBytes: UInt64;
    TotalVirtualBytes: UInt64;
    AvailableVirtualBytes: UInt64;

    { Process memory from GetProcessMemoryInfo (PROCESS_MEMORY_COUNTERS_EX) }
    PageFaultCount: DWORD;
    WorkingSetBytes: UInt64;
    PeakWorkingSetBytes: UInt64;
    PrivateUsageBytes: UInt64;
    PagefileUsageBytes: UInt64;
    PeakPagefileUsageBytes: UInt64;
    QuotaPagedPoolBytes: UInt64;
    QuotaNonPagedPoolBytes: UInt64;

    { High-water marks & soft warning status }
    TrackedPeakWorkingSetBytes: UInt64;
    TrackedPeakPrivateBytes: UInt64;
    SoftWarningThresholdBytes: UInt64;
    CriticalThresholdBytes: UInt64;
    WarningLevel: TMemoryWarningLevel;
    UptimeMs: UInt64;
    HasSystemMemoryInfo: Boolean;
    HasProcessMemoryInfo: Boolean;
  end;

  TMemoryWarningCallback = procedure(const Telemetry: TMemoryTelemetry);

  TStackFrameInfo = record
    Address: PtrUInt;
    ModuleBase: PtrUInt;
    RvaOffset: PtrUInt;
    ModuleName: string;
    ModulePath: string;
  end;

  TStackTraceSnapshot = record
    FrameCount: Integer;
    Frames: array[0..cCrashGuardMaxStackFrames - 1] of TStackFrameInfo;
    CaptureSource: string;
  end;

  TCrashGuardConfig = record
    LogDirectory: string;             { Default: 'logs' }
    AppName: string;                  { Default: 'Cossacks 3' }
    AppVersion: string;               { Optional build/mod tag }
    EnableVectoredHandler: Boolean;   { Install AddVectoredExceptionHandler }
    VectoredHandlerFirst: Boolean;    { True = first VEH, False = last VEH }
    CatchFirstChanceFatal: Boolean;   { Log fatal faults in VEH before SEH }
    EnableUnhandledFilter: Boolean;   { Install SetUnhandledExceptionFilter }
    WriteMiniDump: Boolean;           { Try dynamic dbghelp.dll MiniDumpWriteDump }
    MiniDumpType: DWORD;              { Default: cMiniDumpNormal }
    MaxStackFrames: Cardinal;         { Default: 48, max cCrashGuardMaxStackFrames }
    SoftMemoryWarningBytes: UInt64;   { Process working-set/private soft threshold }
    CriticalMemoryWarningBytes: UInt64; { Process working-set/private critical threshold }
    SystemLoadSoftPercent: DWORD;     { System RAM load % soft warning (default 90) }
    SystemLoadCriticalPercent: DWORD; { System RAM load % critical warning (default 96) }
    ReserveStackGuaranteeBytes: DWORD;{ SetThreadStackGuarantee size (default 32768/16384) }
  end;

{ Configuration & Lifecycle }
function DefaultCrashGuardConfig: TCrashGuardConfig;
function InstallCrashGuard: Boolean; overload;
function InstallCrashGuard(const Config: TCrashGuardConfig): Boolean; overload;
procedure UninstallCrashGuard;
function IsCrashGuardInstalled: Boolean;
function GetCrashGuardConfig: TCrashGuardConfig;

{ 64-bit Memory Telemetry }
function GetMemoryTelemetry: TMemoryTelemetry;
procedure SetMemoryWarningThresholds(SoftBytes, CriticalBytes: UInt64);
procedure SetMemoryWarningCallback(Callback: TMemoryWarningCallback);
function CheckMemoryPressure(out Telemetry: TMemoryTelemetry): TMemoryWarningLevel;
procedure ResetPeakMemoryTracking;
function FormatByteSize(Bytes: UInt64): string;
function FormatMemoryTelemetry(const Telemetry: TMemoryTelemetry): string;
function MemoryWarningLevelToStr(Level: TMemoryWarningLevel): string;

{ Stack Trace & Module Resolution }
function CaptureCurrentStackTrace(SkipFrames: Cardinal = 0;
  MaxFrames: Cardinal = 32): TStackTraceSnapshot;
function ResolveAddressToModule(Address: PtrUInt;
  out Frame: TStackFrameInfo): Boolean;
function FormatStackTrace(const Trace: TStackTraceSnapshot): string;

{ Crash Report & MiniDump Generation }
function FormatCrashReport(ExceptionInfo: PExceptionPointers;
  const TriggerSource: string; const Trace: TStackTraceSnapshot;
  const Telemetry: TMemoryTelemetry): string;
function WriteCrashReportToFile(const ReportText: string;
  out OutFilePath: string; const CustomDir: string = ''): Boolean;
function WriteMiniDumpFile(ExceptionInfo: PExceptionPointers;
  const DumpFilePath: string; DumpType: DWORD = cMiniDumpNormal): Boolean;
function WriteDiagnosticSnapshot(const Reason: string;
  out OutFilePath: string): Boolean;

{ Utilities & Diagnostics }
{ For reports players send: the game folder becomes a relative path
  (C:\...\Cossacks 3\logs\x.txt -> logs\x.txt) and the user profile
  folder %USERPROFILE%, so no report carries the player's paths or name. }
function AnonymizePaths(const S: string): string;
function GetLastCrashReportPath: string;
function GetLastMiniDumpPath: string;
function GetProcessUptimeMs: UInt64;
function GetOSVersionString: string;
function GetExceptionCodeName(Code: DWORD): string;
function IsFatalExceptionCode(Code: DWORD): Boolean;

{ Built-in Self-Test }
function RunCrashGuardSelfTest(out SummaryReport: string;
  const TempLogDir: string = ''): Boolean;

implementation

const
  {$IFDEF OC3_BUILDINFO}
  {$I oc3_buildinfo.inc}
  {$ELSE}
  cOC3BuildId = 'local';
  {$ENDIF}

const
  cCRLF = #13#10;

  cExceptionContinueSearch    = LongInt(0);
  cExceptionNoncontinuable    = DWORD($00000001);

  { NTSTATUS / Win32 Exception Codes }
  cStatusAccessViolation          = DWORD($C0000005);
  cStatusInPageError              = DWORD($C0000006);
  cStatusInvalidHandle            = DWORD($C0000008);
  cStatusNoMemory                 = DWORD($C0000017);
  cStatusIllegalInstruction       = DWORD($C000001D);
  cStatusNoncontinuableException  = DWORD($C0000025);
  cStatusInvalidDisposition       = DWORD($C0000026);
  cStatusArrayBoundsExceeded      = DWORD($C000008C);
  cStatusFloatDenormalOperand     = DWORD($C000008D);
  cStatusFloatDivideByZero        = DWORD($C000008E);
  cStatusFloatInexactResult       = DWORD($C000008F);
  cStatusFloatInvalidOperation    = DWORD($C0000090);
  cStatusFloatOverflow            = DWORD($C0000091);
  cStatusFloatStackCheck          = DWORD($C0000092);
  cStatusFloatUnderflow           = DWORD($C0000093);
  cStatusIntegerDivideByZero      = DWORD($C0000094);
  cStatusIntegerOverflow          = DWORD($C0000095);
  cStatusPrivilegedInstruction    = DWORD($C0000096);
  cStatusStackOverflow            = DWORD($C00000FD);
  cStatusHeapCorruption           = DWORD($C0000374);
  cStatusStackBufferOverrun       = DWORD($C0000409);
  cStatusFatalAppExit             = DWORD($40000015);
  cStatusBreakpoint               = DWORD($80000003);
  cStatusSingleStep               = DWORD($80000004);
  cStatusGuardPageViolation       = DWORD($80000001);
  cStatusDatatypeMisalignment     = DWORD($80000002);
  cDelphiExceptionCode            = DWORD($0EEDFADE);
  cMsvcCppExceptionCode           = DWORD($E06D7363);

  { GetModuleHandleExA flags }
  cGetModuleHandleExFlagUnchangedRefCount = DWORD($00000002);
  cGetModuleHandleExFlagFromAddress       = DWORD($00000004);

type
  PCrashPointer = ^Pointer;

  { Win32/Win64 MEMORYSTATUSEX (exact size: 64 bytes on both Win32 & Win64) }
  TWinMemoryStatusEx = record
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

  { Win32/Win64 PROCESS_MEMORY_COUNTERS_EX (44 bytes Win32, 80 bytes Win64) }
  TWinProcessMemoryCountersEx = record
    cb: DWORD;
    PageFaultCount: DWORD;
    PeakWorkingSetSize: PtrUInt;
    WorkingSetSize: PtrUInt;
    QuotaPeakPagedPoolUsage: PtrUInt;
    QuotaPagedPoolUsage: PtrUInt;
    QuotaPeakNonPagedPoolUsage: PtrUInt;
    QuotaNonPagedPoolUsage: PtrUInt;
    PagefileUsage: PtrUInt;
    PeakPagefileUsage: PtrUInt;
    PrivateUsage: PtrUInt;
  end;

  { dbghelp.h MINIDUMP_EXCEPTION_INFORMATION uses pshpack4.h (12 bytes Win32, 16 bytes Win64) }
  TMinidumpExceptionInformation = packed record
    ThreadId: DWORD;
    ExceptionPointers: PExceptionPointers;
    ClientPointers: BOOL;
  end;
  PMinidumpExceptionInformation = ^TMinidumpExceptionInformation;

  { ntdll.dll RTL_OSVERSIONINFOW (276 bytes on both Win32 & Win64) }
  TRtlOsVersionInfoW = record
    dwOSVersionInfoSize: DWORD;
    dwMajorVersion: DWORD;
    dwMinorVersion: DWORD;
    dwBuildNumber: DWORD;
    dwPlatformId: DWORD;
    szCSDVersion: array[0..127] of WideChar;
  end;

  { Dynamic WinAPI function pointer types (zero hard import issues on D7/Win64) }
  TVectoredExceptionHandlerFn = function(ExceptionInfo: PExceptionPointers): LongInt; stdcall;
  TUnhandledExceptionFilterFn = function(ExceptionInfo: PExceptionPointers): LongInt; stdcall;

  TAddVectoredExceptionHandlerFn = function(FirstHandler: ULONG;
    VectoredHandler: TVectoredExceptionHandlerFn): Pointer; stdcall;
  TRemoveVectoredExceptionHandlerFn = function(Handle: Pointer): ULONG; stdcall;
  TSetUnhandledExceptionFilterFn = function(
    lpTopLevelExceptionFilter: TUnhandledExceptionFilterFn): TUnhandledExceptionFilterFn; stdcall;
  TGlobalMemoryStatusExFn = function(var lpBuffer: TWinMemoryStatusEx): BOOL; stdcall;
  TGetProcessMemoryInfoFn = function(Process: THandle;
    ppsmemCounters: Pointer; cb: DWORD): BOOL; stdcall;
  TRtlCaptureStackBackTraceFn = function(FramesToSkip: DWORD;
    FramesToCapture: DWORD; BackTrace: PCrashPointer;
    BackTraceHash: PDWORD): Word; stdcall;
  TGetModuleHandleExAFn = function(dwFlags: DWORD; lpModuleName: PAnsiChar;
    out phModule: HMODULE): BOOL; stdcall;
  TMiniDumpWriteDumpFn = function(hProcess: THandle; ProcessId: DWORD;
    hFile: THandle; DumpType: DWORD;
    ExceptionParam: PMinidumpExceptionInformation;
    UserStreamParam: Pointer; CallbackParam: Pointer): BOOL; stdcall;
  TGetTickCount64Fn = function: UInt64; stdcall;
  TGetTickCount32Fn = function: DWORD; stdcall;
  TRtlGetVersionFn = function(var lpVersionInformation: TRtlOsVersionInfoW): LongInt; stdcall;
  TSetThreadStackGuaranteeFn = function(var StackSizeInBytes: ULONG): BOOL; stdcall;

var
  gLock: TRTLCriticalSection;
  gLockInitialized: Boolean = False;

  gInstalled: Boolean = False;
  gConfig: TCrashGuardConfig;
  gVehHandle: Pointer = nil;
  gPrevUnhandledFilter: TUnhandledExceptionFilterFn = nil;

  gStartTickMs: UInt64 = 0;
  gTrackedPeakWorkingSet: UInt64 = 0;
  gTrackedPeakPrivate: UInt64 = 0;
  gMemoryWarningCallback: TMemoryWarningCallback = nil;

  gLastCrashReportPath: string = '';
  gLastMiniDumpPath: string = '';

  { Re-entrancy guard and VEH->UEF deduplication state }
  gInCrashHandler: LongInt = 0;
  gLastCrashCode: DWORD = 0;
  gLastCrashAddr: PtrUInt = 0;
  gLastCrashThreadId: DWORD = 0;
  gLastCrashTickMs: UInt64 = 0;

  { Cached dynamic WinAPI bindings }
  gApiResolved: Boolean = False;
  gFnAddVeh: TAddVectoredExceptionHandlerFn = nil;
  gFnRemoveVeh: TRemoveVectoredExceptionHandlerFn = nil;
  gFnSetUnhandledFilter: TSetUnhandledExceptionFilterFn = nil;
  gFnGlobalMemoryStatusEx: TGlobalMemoryStatusExFn = nil;
  gFnGetProcessMemoryInfo: TGetProcessMemoryInfoFn = nil;
  gFnRtlCaptureStackBackTrace: TRtlCaptureStackBackTraceFn = nil;
  gFnGetModuleHandleExA: TGetModuleHandleExAFn = nil;
  gFnGetTickCount64: TGetTickCount64Fn = nil;
  gFnGetTickCount32: TGetTickCount32Fn = nil;
  gFnRtlGetVersion: TRtlGetVersionFn = nil;
  gFnSetThreadStackGuarantee: TSetThreadStackGuaranteeFn = nil;
  gPsapiModule: HMODULE = 0;

{------------------------------------------------------------------------------
  Atomic & Low-Level Helpers (Cross-Compiler: FPC Win64 + Delphi 7 Win32)
------------------------------------------------------------------------------}

function AtomicCompareExchange32(var Target: LongInt;
  NewValue, Comperand: LongInt): LongInt;
begin
  {$IFDEF FPC}
  Result := System.InterlockedCompareExchange(Target, NewValue, Comperand);
  {$ELSE}
  Result := LongInt(Windows.InterlockedCompareExchange(Pointer(Target),
    Pointer(NewValue), Pointer(Comperand)));
  {$ENDIF}
end;

function AtomicExchange32(var Target: LongInt; Value: LongInt): LongInt;
begin
  {$IFDEF FPC}
  Result := System.InterlockedExchange(Target, Value);
  {$ELSE}
  Result := Windows.InterlockedExchange(Target, Value);
  {$ENDIF}
end;

function GetMonotonicTickMs: UInt64;
begin
  if Assigned(gFnGetTickCount64) then
    Result := gFnGetTickCount64()
  else if Assigned(gFnGetTickCount32) then
    Result := UInt64(gFnGetTickCount32())
  else
    Result := 0;
end;

procedure ResolveDynamicApis;
var
  hKernel32: HMODULE;
  hNtDll: HMODULE;
begin
  if gApiResolved then
    Exit;

  hKernel32 := GetModuleHandleA('kernel32.dll');
  if hKernel32 <> 0 then
  begin
    @gFnAddVeh := GetProcAddress(hKernel32, 'AddVectoredExceptionHandler');
    @gFnRemoveVeh := GetProcAddress(hKernel32, 'RemoveVectoredExceptionHandler');
    @gFnSetUnhandledFilter := GetProcAddress(hKernel32, 'SetUnhandledExceptionFilter');
    @gFnGlobalMemoryStatusEx := GetProcAddress(hKernel32, 'GlobalMemoryStatusEx');
    @gFnRtlCaptureStackBackTrace := GetProcAddress(hKernel32, 'RtlCaptureStackBackTrace');
    @gFnGetModuleHandleExA := GetProcAddress(hKernel32, 'GetModuleHandleExA');
    @gFnGetTickCount64 := GetProcAddress(hKernel32, 'GetTickCount64');
    @gFnGetTickCount32 := GetProcAddress(hKernel32, 'GetTickCount');
    @gFnSetThreadStackGuarantee := GetProcAddress(hKernel32, 'SetThreadStackGuarantee');
    { Windows 7+ exports K32GetProcessMemoryInfo directly from kernel32.dll }
    @gFnGetProcessMemoryInfo := GetProcAddress(hKernel32, 'K32GetProcessMemoryInfo');
  end;

  { Fallback to psapi.dll if K32GetProcessMemoryInfo is not exported }
  if not Assigned(gFnGetProcessMemoryInfo) then
  begin
    gPsapiModule := LoadLibraryA('psapi.dll');
    if gPsapiModule <> 0 then
      @gFnGetProcessMemoryInfo := GetProcAddress(gPsapiModule, 'GetProcessMemoryInfo');
  end;

  hNtDll := GetModuleHandleA('ntdll.dll');
  if hNtDll <> 0 then
  begin
    @gFnRtlGetVersion := GetProcAddress(hNtDll, 'RtlGetVersion');
    if not Assigned(gFnRtlCaptureStackBackTrace) then
      @gFnRtlCaptureStackBackTrace := GetProcAddress(hNtDll, 'RtlCaptureStackBackTrace');
  end;

  gApiResolved := True;
end;

{------------------------------------------------------------------------------
  Formatting Helpers (Zero Locale/Overload Drift Between FPC & Delphi 7)
------------------------------------------------------------------------------}

function UInt64ToStrSafe(Value: UInt64): string;
const
  cDigits: array[0..9] of AnsiChar = '0123456789';
var
  Buf: array[0..23] of AnsiChar;
  PosIdx: Integer;
  Q, R: UInt64;
begin
  if Value = 0 then
  begin
    Result := '0';
    Exit;
  end;

  PosIdx := High(Buf);
  Q := Value;
  while (Q > 0) and (PosIdx >= 0) do
  begin
    R := Q mod 10;
    Q := Q div 10;
    Buf[PosIdx] := cDigits[Integer(R)];
    Dec(PosIdx);
  end;

  SetString(Result, PAnsiChar(@Buf[PosIdx + 1]), High(Buf) - PosIdx);
end;

function Pad2(Value: Word): string;
begin
  if Value < 10 then
    Result := '0' + IntToStr(Value)
  else
    Result := IntToStr(Value);
end;

function Pad3(Value: Word): string;
begin
  if Value < 10 then
    Result := '00' + IntToStr(Value)
  else if Value < 100 then
    Result := '0' + IntToStr(Value)
  else
    Result := IntToStr(Value);
end;

function Pad4(Value: Word): string;
begin
  Result := IntToStr(Value);
  while Length(Result) < 4 do
    Result := '0' + Result;
end;

function Hex64(Value: UInt64; Digits: Integer = 16): string;
const
  cHex: array[0..15] of AnsiChar = '0123456789ABCDEF';
var
  I: Integer;
begin
  if Digits < 1 then
    Digits := 1
  else if Digits > 16 then
    Digits := 16;

  SetLength(Result, Digits);
  for I := Digits downto 1 do
  begin
    Result[I] := Char(cHex[Value and $F]);
    Value := Value shr 4;
  end;
end;

function Hex32(Value: DWORD; Digits: Integer = 8): string;
begin
  Result := Hex64(UInt64(Value), Digits);
end;

function HexPtr(Value: PtrUInt): string;
begin
  {$IFDEF CPUX86_64}
  Result := '0x' + Hex64(UInt64(Value), 16);
  {$ELSE}
  Result := '0x' + Hex32(DWORD(Value), 8);
  {$ENDIF}
end;

function FormatUptime(UptimeMs: UInt64): string;
var
  TotalSec, Hours, Mins, Secs, Ms: UInt64;
begin
  Ms := UptimeMs mod 1000;
  TotalSec := UptimeMs div 1000;
  Secs := TotalSec mod 60;
  Mins := (TotalSec div 60) mod 60;
  Hours := TotalSec div 3600;
  Result := UInt64ToStrSafe(Hours) + ':' + Pad2(Word(Mins)) + ':' +
    Pad2(Word(Secs)) + '.' + Pad3(Word(Ms)) + ' (' +
    UInt64ToStrSafe(UptimeMs) + ' ms)';
end;

function FormatByteSize(Bytes: UInt64): string;
const
  cKiB: UInt64 = 1024;
  cMiB: UInt64 = 1024 * 1024;
  cGiB: UInt64 = UInt64(1024) * 1024 * 1024;
  cTiB: UInt64 = UInt64(1024) * 1024 * 1024 * 1024;
var
  Whole, Frac: UInt64;
begin
  if Bytes >= cTiB then
  begin
    Whole := Bytes div cTiB;
    Frac := ((Bytes mod cTiB) * 100) div cTiB;
    Result := UInt64ToStrSafe(Whole) + '.' + Pad2(Word(Frac)) + ' TiB';
  end
  else if Bytes >= cGiB then
  begin
    Whole := Bytes div cGiB;
    Frac := ((Bytes mod cGiB) * 100) div cGiB;
    Result := UInt64ToStrSafe(Whole) + '.' + Pad2(Word(Frac)) + ' GiB';
  end
  else if Bytes >= cMiB then
  begin
    Whole := Bytes div cMiB;
    Frac := ((Bytes mod cMiB) * 100) div cMiB;
    Result := UInt64ToStrSafe(Whole) + '.' + Pad2(Word(Frac)) + ' MiB';
  end
  else if Bytes >= cKiB then
  begin
    Whole := Bytes div cKiB;
    Frac := ((Bytes mod cKiB) * 100) div cKiB;
    Result := UInt64ToStrSafe(Whole) + '.' + Pad2(Word(Frac)) + ' KiB';
  end
  else
    Result := UInt64ToStrSafe(Bytes) + ' B';
end;

function FormatByteSizeWithRaw(Bytes: UInt64): string;
begin
  Result := FormatByteSize(Bytes) + ' (' + UInt64ToStrSafe(Bytes) + ' bytes)';
end;

function MemoryWarningLevelToStr(Level: TMemoryWarningLevel): string;
begin
  case Level of
    mwlNormal:      Result := 'NORMAL';
    mwlSoftWarning: Result := 'SOFT_WARNING';
    mwlCritical:    Result := 'CRITICAL';
  else
    Result := 'UNKNOWN';
  end;
end;

function DirectoryExistsWin(const Dir: string): Boolean;
var
  Attrs: DWORD;
begin
  if Dir = '' then
  begin
    Result := False;
    Exit;
  end;
  Attrs := GetFileAttributesA(PAnsiChar(Dir));
  Result := (Attrs <> DWORD($FFFFFFFF)) and
    ((Attrs and FILE_ATTRIBUTE_DIRECTORY) <> 0);
end;

function EnsureDirectoryExists(const Dir: string): Boolean;
var
  CleanDir, SubPath: string;
  I, Len: Integer;
begin
  CleanDir := Trim(Dir);
  if CleanDir = '' then
  begin
    Result := True;
    Exit;
  end;

  { Normalize forward slashes to backslashes }
  for I := 1 to Length(CleanDir) do
    if CleanDir[I] = '/' then
      CleanDir[I] := '\';

  while (Length(CleanDir) > 1) and (CleanDir[Length(CleanDir)] = '\') and
    not ((Length(CleanDir) = 3) and (CleanDir[2] = ':')) do
    Delete(CleanDir, Length(CleanDir), 1);

  if DirectoryExistsWin(CleanDir) then
  begin
    Result := True;
    Exit;
  end;

  Len := Length(CleanDir);
  I := 1;
  { Skip drive prefix like C:\ }
  if (Len >= 3) and (CleanDir[2] = ':') and (CleanDir[3] = '\') then
    I := 4
  else if (Len >= 2) and (CleanDir[1] = '\') and (CleanDir[2] = '\') then
    I := 3;

  while I <= Len do
  begin
    if (CleanDir[I] = '\') or (I = Len) then
    begin
      if CleanDir[I] = '\' then
        SubPath := Copy(CleanDir, 1, I - 1)
      else
        SubPath := CleanDir;

      if (SubPath <> '') and (SubPath <> '.') and (SubPath <> '..') and
        not ((Length(SubPath) = 2) and (SubPath[2] = ':')) then
      begin
        if not DirectoryExistsWin(SubPath) then
          CreateDirectoryA(PAnsiChar(SubPath), nil);
      end;
    end;
    Inc(I);
  end;

  Result := DirectoryExistsWin(CleanDir);
end;

var
  GAnonReady: Boolean = False;
  GAnonFind: array[0..5] of string;
  GAnonRepl: array[0..5] of string;

procedure InitAnonymizer;
var
  W: array[0..1023] of WideChar;
  Len, I, N: Integer;
  Dir, Prof: UnicodeString;

  procedure Add(const F: UnicodeString; const R: string);
  begin
    if Length(F) < 4 then
      Exit;
    { reports hold both ANSI (GetModuleFileNameA) and UTF-8 text }
    GAnonFind[N] := string(AnsiString(F));
    GAnonRepl[N] := R;
    Inc(N);
    if UTF8Encode(F) <> AnsiString(F) then
    begin
      GAnonFind[N] := string(UTF8Encode(F));
      GAnonRepl[N] := R;
      Inc(N);
    end;
  end;

begin
  N := 0;
  Len := GetModuleFileNameW(0, @W[0], Length(W) - 1);
  Dir := '';
  if Len > 0 then
  begin
    SetString(Dir, PWideChar(@W[0]), Len);
    I := Length(Dir);
    while (I > 0) and (Dir[I] <> '\') do
      Dec(I);
    Dir := Copy(Dir, 1, I);          { with the trailing backslash }
  end;
  Add(Dir, '');                       { ...\Cossacks 3\logs\x -> logs\x }
  Add(Copy(Dir, 1, Length(Dir) - 1), '.');
  Len := GetEnvironmentVariableW('USERPROFILE', @W[0], Length(W) - 1);
  if (Len > 0) and (Len < Length(W)) then
  begin
    SetString(Prof, PWideChar(@W[0]), Len);
    Add(Prof, '%USERPROFILE%');
  end;
  for I := N to High(GAnonFind) do
    GAnonFind[I] := '';
  GAnonReady := True;
end;

function AnonymizePaths(const S: string): string;
var
  I: Integer;
begin
  Result := S;
  try
    if not GAnonReady then
      InitAnonymizer;
    for I := 0 to High(GAnonFind) do
      if GAnonFind[I] <> '' then
        Result := StringReplace(Result, GAnonFind[I], GAnonRepl[I], [rfReplaceAll, rfIgnoreCase]);
  except
    Result := S;
  end;
end;

function GetCurrentExePath: string;
var
  Buf: array[0..MAX_PATH * 2 - 1] of AnsiChar;
  Len: DWORD;
begin
  FillChar(Buf, SizeOf(Buf), 0);
  Len := GetModuleFileNameA(0, Buf, SizeOf(Buf) - 1);
  if Len > 0 then
    SetString(Result, Buf, Len)
  else
    Result := '<unknown>';
end;

function ExtractBaseName(const Path: string): string;
var
  I: Integer;
begin
  Result := Path;
  for I := Length(Path) downto 1 do
  begin
    if (Path[I] = '\') or (Path[I] = '/') then
    begin
      Result := Copy(Path, I + 1, Length(Path) - I);
      Exit;
    end;
  end;
end;

{------------------------------------------------------------------------------
  Configuration & Lifecycle
------------------------------------------------------------------------------}

function DefaultCrashGuardConfig: TCrashGuardConfig;
begin
  Result.LogDirectory := 'logs';
  Result.AppName := 'Cossacks 3';
  Result.AppVersion := '';
  Result.EnableVectoredHandler := True;
  Result.VectoredHandlerFirst := True;
  Result.CatchFirstChanceFatal := True;
  Result.EnableUnhandledFilter := True;
  Result.WriteMiniDump := True;
  Result.MiniDumpType := cMiniDumpNormal;
  Result.MaxStackFrames := 48;
  Result.SoftMemoryWarningBytes := UInt64(cDefaultSoftMemoryWarningBytes);
  Result.CriticalMemoryWarningBytes := UInt64(cDefaultCriticalMemoryWarningBytes);
  Result.SystemLoadSoftPercent := 90;
  Result.SystemLoadCriticalPercent := 96;
  {$IFDEF CPUX86_64}
  Result.ReserveStackGuaranteeBytes := 32768;
  {$ELSE}
  Result.ReserveStackGuaranteeBytes := 16384;
  {$ENDIF}
end;

function GetProcessUptimeMs: UInt64;
var
  NowMs: UInt64;
begin
  ResolveDynamicApis;
  NowMs := GetMonotonicTickMs;
  if NowMs >= gStartTickMs then
    Result := NowMs - gStartTickMs
  else
    Result := 0;
end;

function GetOSVersionString: string;
var
  RtlVer: TRtlOsVersionInfoW;
  WinVer: TOSVersionInfoA;
  CSD: string;
  I: Integer;
begin
  ResolveDynamicApis;

  if Assigned(gFnRtlGetVersion) then
  begin
    FillChar(RtlVer, SizeOf(RtlVer), 0);
    RtlVer.dwOSVersionInfoSize := SizeOf(RtlVer);
    if gFnRtlGetVersion(RtlVer) = 0 then
    begin
      CSD := '';
      for I := 0 to High(RtlVer.szCSDVersion) do
      begin
        if RtlVer.szCSDVersion[I] = #0 then
          Break;
        if Word(RtlVer.szCSDVersion[I]) < 128 then
          CSD := CSD + Char(Byte(RtlVer.szCSDVersion[I]))
        else
          CSD := CSD + '?';
      end;

      Result := 'Windows ' +
        IntToStr(RtlVer.dwMajorVersion) + '.' +
        IntToStr(RtlVer.dwMinorVersion) + '.' +
        IntToStr(RtlVer.dwBuildNumber) +
        ' (Build ' + IntToStr(RtlVer.dwBuildNumber) + ')';
      if CSD <> '' then
        Result := Result + ' ' + CSD;
      Exit;
    end;
  end;

  FillChar(WinVer, SizeOf(WinVer), 0);
  WinVer.dwOSVersionInfoSize := SizeOf(WinVer);
  if GetVersionExA(WinVer) then
  begin
    Result := 'Windows ' +
      IntToStr(WinVer.dwMajorVersion) + '.' +
      IntToStr(WinVer.dwMinorVersion) + '.' +
      IntToStr(WinVer.dwBuildNumber);
  end
  else
    Result := 'Windows (version unavailable)';
end;

function GetExceptionCodeName(Code: DWORD): string;
begin
  case Code of
    cStatusAccessViolation:         Result := 'EXCEPTION_ACCESS_VIOLATION';
    cStatusInPageError:             Result := 'EXCEPTION_IN_PAGE_ERROR';
    cStatusInvalidHandle:           Result := 'EXCEPTION_INVALID_HANDLE';
    cStatusNoMemory:                Result := 'STATUS_NO_MEMORY';
    cStatusIllegalInstruction:      Result := 'EXCEPTION_ILLEGAL_INSTRUCTION';
    cStatusNoncontinuableException: Result := 'EXCEPTION_NONCONTINUABLE_EXCEPTION';
    cStatusInvalidDisposition:      Result := 'EXCEPTION_INVALID_DISPOSITION';
    cStatusArrayBoundsExceeded:     Result := 'EXCEPTION_ARRAY_BOUNDS_EXCEEDED';
    cStatusFloatDenormalOperand:    Result := 'EXCEPTION_FLT_DENORMAL_OPERAND';
    cStatusFloatDivideByZero:       Result := 'EXCEPTION_FLT_DIVIDE_BY_ZERO';
    cStatusFloatInexactResult:      Result := 'EXCEPTION_FLT_INEXACT_RESULT';
    cStatusFloatInvalidOperation:   Result := 'EXCEPTION_FLT_INVALID_OPERATION';
    cStatusFloatOverflow:           Result := 'EXCEPTION_FLT_OVERFLOW';
    cStatusFloatStackCheck:         Result := 'EXCEPTION_FLT_STACK_CHECK';
    cStatusFloatUnderflow:          Result := 'EXCEPTION_FLT_UNDERFLOW';
    cStatusIntegerDivideByZero:     Result := 'EXCEPTION_INT_DIVIDE_BY_ZERO';
    cStatusIntegerOverflow:         Result := 'EXCEPTION_INT_OVERFLOW';
    cStatusPrivilegedInstruction:   Result := 'EXCEPTION_PRIV_INSTRUCTION';
    cStatusStackOverflow:           Result := 'EXCEPTION_STACK_OVERFLOW';
    cStatusHeapCorruption:          Result := 'STATUS_HEAP_CORRUPTION';
    cStatusStackBufferOverrun:      Result := 'STATUS_STACK_BUFFER_OVERRUN';
    cStatusFatalAppExit:            Result := 'STATUS_FATAL_APP_EXIT';
    cStatusBreakpoint:              Result := 'EXCEPTION_BREAKPOINT';
    cStatusSingleStep:              Result := 'EXCEPTION_SINGLE_STEP';
    cStatusGuardPageViolation:      Result := 'EXCEPTION_GUARD_PAGE';
    cStatusDatatypeMisalignment:    Result := 'EXCEPTION_DATATYPE_MISALIGNMENT';
    cDelphiExceptionCode:           Result := 'DELPHI_LANGUAGE_EXCEPTION';
    cMsvcCppExceptionCode:          Result := 'MSVC_CPP_EXCEPTION';
  else
    Result := 'EXCEPTION_0x' + Hex32(Code);
  end;
end;

function IsFatalExceptionCode(Code: DWORD): Boolean;
begin
  case Code of
    cStatusAccessViolation,
    cStatusInPageError,
    cStatusIllegalInstruction,
    cStatusNoncontinuableException,
    cStatusInvalidDisposition,
    cStatusArrayBoundsExceeded,
    cStatusFloatDivideByZero,
    cStatusFloatInvalidOperation,
    cStatusFloatOverflow,
    cStatusFloatStackCheck,
    cStatusIntegerDivideByZero,
    cStatusIntegerOverflow,
    cStatusPrivilegedInstruction,
    cStatusStackOverflow,
    cStatusHeapCorruption,
    cStatusStackBufferOverrun,
    cStatusFatalAppExit,
    cStatusDatatypeMisalignment:
      Result := True;
  else
    Result := False;
  end;
end;

{------------------------------------------------------------------------------
  64-bit Memory Telemetry
------------------------------------------------------------------------------}

function EvaluateMemoryWarningLevel(const T: TMemoryTelemetry;
  const Cfg: TCrashGuardConfig): TMemoryWarningLevel;
var
  ProcessHighBytes: UInt64;
begin
  Result := mwlNormal;

  ProcessHighBytes := T.WorkingSetBytes;
  if T.PrivateUsageBytes > ProcessHighBytes then
    ProcessHighBytes := T.PrivateUsageBytes;

  if (Cfg.CriticalMemoryWarningBytes > 0) and
     (ProcessHighBytes >= Cfg.CriticalMemoryWarningBytes) then
  begin
    Result := mwlCritical;
    Exit;
  end;

  if T.HasSystemMemoryInfo and (Cfg.SystemLoadCriticalPercent > 0) and
     (T.MemoryLoadPercent >= Cfg.SystemLoadCriticalPercent) then
  begin
    Result := mwlCritical;
    Exit;
  end;

  if (Cfg.SoftMemoryWarningBytes > 0) and
     (ProcessHighBytes >= Cfg.SoftMemoryWarningBytes) then
  begin
    Result := mwlSoftWarning;
    Exit;
  end;

  if T.HasSystemMemoryInfo and (Cfg.SystemLoadSoftPercent > 0) and
     (T.MemoryLoadPercent >= Cfg.SystemLoadSoftPercent) then
  begin
    Result := mwlSoftWarning;
    Exit;
  end;
end;

function GetMemoryTelemetry: TMemoryTelemetry;
var
  MemEx: TWinMemoryStatusEx;
  ProcMem: TWinProcessMemoryCountersEx;
  Cfg: TCrashGuardConfig;
begin
  ResolveDynamicApis;
  FillChar(Result, SizeOf(Result), 0);
  Result.UptimeMs := GetProcessUptimeMs;

  { 1. System-wide 64-bit memory via GlobalMemoryStatusEx }
  if Assigned(gFnGlobalMemoryStatusEx) then
  begin
    FillChar(MemEx, SizeOf(MemEx), 0);
    MemEx.dwLength := SizeOf(MemEx);
    if gFnGlobalMemoryStatusEx(MemEx) then
    begin
      Result.HasSystemMemoryInfo := True;
      Result.MemoryLoadPercent := MemEx.dwMemoryLoad;
      Result.TotalPhysicalBytes := MemEx.ullTotalPhys;
      Result.AvailablePhysicalBytes := MemEx.ullAvailPhys;
      Result.TotalPageFileBytes := MemEx.ullTotalPageFile;
      Result.AvailablePageFileBytes := MemEx.ullAvailPageFile;
      Result.TotalVirtualBytes := MemEx.ullTotalVirtual;
      Result.AvailableVirtualBytes := MemEx.ullAvailVirtual;
    end;
  end;

  { 2. Process memory counters via GetProcessMemoryInfo (PROCESS_MEMORY_COUNTERS_EX) }
  if Assigned(gFnGetProcessMemoryInfo) then
  begin
    FillChar(ProcMem, SizeOf(ProcMem), 0);
    ProcMem.cb := SizeOf(ProcMem);
    if gFnGetProcessMemoryInfo(GetCurrentProcess, @ProcMem, SizeOf(ProcMem)) then
    begin
      Result.HasProcessMemoryInfo := True;
      Result.PageFaultCount := ProcMem.PageFaultCount;
      Result.WorkingSetBytes := UInt64(ProcMem.WorkingSetSize);
      Result.PeakWorkingSetBytes := UInt64(ProcMem.PeakWorkingSetSize);
      Result.PrivateUsageBytes := UInt64(ProcMem.PrivateUsage);
      Result.PagefileUsageBytes := UInt64(ProcMem.PagefileUsage);
      Result.PeakPagefileUsageBytes := UInt64(ProcMem.PeakPagefileUsage);
      Result.QuotaPagedPoolBytes := UInt64(ProcMem.QuotaPagedPoolUsage);
      Result.QuotaNonPagedPoolBytes := UInt64(ProcMem.QuotaNonPagedPoolUsage);
    end;
  end;

  { 3. Update tracked high-water marks and read thresholds }
  if gLockInitialized and (gInCrashHandler = 0) then
  begin
    EnterCriticalSection(gLock);
    try
      if Result.WorkingSetBytes > gTrackedPeakWorkingSet then
        gTrackedPeakWorkingSet := Result.WorkingSetBytes;
      if Result.PeakWorkingSetBytes > gTrackedPeakWorkingSet then
        gTrackedPeakWorkingSet := Result.PeakWorkingSetBytes;
      if Result.PrivateUsageBytes > gTrackedPeakPrivate then
        gTrackedPeakPrivate := Result.PrivateUsageBytes;

      Result.TrackedPeakWorkingSetBytes := gTrackedPeakWorkingSet;
      Result.TrackedPeakPrivateBytes := gTrackedPeakPrivate;
      Cfg := gConfig;
    finally
      LeaveCriticalSection(gLock);
    end;
  end
  else
  begin
    { Lock-free path inside crash handler to avoid any deadlock }
    Result.TrackedPeakWorkingSetBytes := gTrackedPeakWorkingSet;
    if Result.WorkingSetBytes > Result.TrackedPeakWorkingSetBytes then
      Result.TrackedPeakWorkingSetBytes := Result.WorkingSetBytes;
    Result.TrackedPeakPrivateBytes := gTrackedPeakPrivate;
    if Result.PrivateUsageBytes > Result.TrackedPeakPrivateBytes then
      Result.TrackedPeakPrivateBytes := Result.PrivateUsageBytes;
    Cfg := gConfig;
  end;

  Result.SoftWarningThresholdBytes := Cfg.SoftMemoryWarningBytes;
  Result.CriticalThresholdBytes := Cfg.CriticalMemoryWarningBytes;
  Result.WarningLevel := EvaluateMemoryWarningLevel(Result, Cfg);
end;

procedure SetMemoryWarningThresholds(SoftBytes, CriticalBytes: UInt64);
begin
  if gLockInitialized then
    EnterCriticalSection(gLock);
  try
    gConfig.SoftMemoryWarningBytes := SoftBytes;
    gConfig.CriticalMemoryWarningBytes := CriticalBytes;
  finally
    if gLockInitialized then
      LeaveCriticalSection(gLock);
  end;
end;

procedure SetMemoryWarningCallback(Callback: TMemoryWarningCallback);
begin
  if gLockInitialized then
    EnterCriticalSection(gLock);
  try
    gMemoryWarningCallback := Callback;
  finally
    if gLockInitialized then
      LeaveCriticalSection(gLock);
  end;
end;

function CheckMemoryPressure(out Telemetry: TMemoryTelemetry): TMemoryWarningLevel;
var
  Cb: TMemoryWarningCallback;
begin
  Telemetry := GetMemoryTelemetry;
  Result := Telemetry.WarningLevel;

  if Result <> mwlNormal then
  begin
    if gLockInitialized then
    begin
      EnterCriticalSection(gLock);
      try
        Cb := gMemoryWarningCallback;
      finally
        LeaveCriticalSection(gLock);
      end;
    end
    else
      Cb := gMemoryWarningCallback;

    if Assigned(Cb) then
      Cb(Telemetry);
  end;
end;

procedure ResetPeakMemoryTracking;
begin
  if gLockInitialized then
    EnterCriticalSection(gLock);
  try
    gTrackedPeakWorkingSet := 0;
    gTrackedPeakPrivate := 0;
  finally
    if gLockInitialized then
      LeaveCriticalSection(gLock);
  end;
end;

function FormatMemoryTelemetry(const Telemetry: TMemoryTelemetry): string;
begin
  Result :=
    'Status             : ' + MemoryWarningLevelToStr(Telemetry.WarningLevel) + cCRLF +
    'Process Uptime     : ' + FormatUptime(Telemetry.UptimeMs) + cCRLF;

  if Telemetry.HasSystemMemoryInfo then
  begin
    Result := Result +
      'System Memory Load : ' + IntToStr(Telemetry.MemoryLoadPercent) + '%' + cCRLF +
      'Physical RAM Total : ' + FormatByteSizeWithRaw(Telemetry.TotalPhysicalBytes) + cCRLF +
      'Physical RAM Avail : ' + FormatByteSizeWithRaw(Telemetry.AvailablePhysicalBytes) + cCRLF +
      'PageFile Total     : ' + FormatByteSizeWithRaw(Telemetry.TotalPageFileBytes) + cCRLF +
      'PageFile Avail     : ' + FormatByteSizeWithRaw(Telemetry.AvailablePageFileBytes) + cCRLF +
      'Virtual Addr Total : ' + FormatByteSizeWithRaw(Telemetry.TotalVirtualBytes) + cCRLF +
      'Virtual Addr Avail : ' + FormatByteSizeWithRaw(Telemetry.AvailableVirtualBytes) + cCRLF;
  end
  else
    Result := Result + 'System Memory Info : <unavailable>' + cCRLF;

  if Telemetry.HasProcessMemoryInfo then
  begin
    Result := Result +
      'Working Set        : ' + FormatByteSizeWithRaw(Telemetry.WorkingSetBytes) + cCRLF +
      'Peak Working Set   : ' + FormatByteSizeWithRaw(Telemetry.PeakWorkingSetBytes) + cCRLF +
      'Tracked Peak WS    : ' + FormatByteSizeWithRaw(Telemetry.TrackedPeakWorkingSetBytes) + cCRLF +
      'Private Commit     : ' + FormatByteSizeWithRaw(Telemetry.PrivateUsageBytes) + cCRLF +
      'Tracked Peak Priv  : ' + FormatByteSizeWithRaw(Telemetry.TrackedPeakPrivateBytes) + cCRLF +
      'Pagefile Usage     : ' + FormatByteSizeWithRaw(Telemetry.PagefileUsageBytes) + cCRLF +
      'Peak Pagefile Use  : ' + FormatByteSizeWithRaw(Telemetry.PeakPagefileUsageBytes) + cCRLF +
      'Page Fault Count   : ' + UInt64ToStrSafe(UInt64(Telemetry.PageFaultCount)) + cCRLF;
  end
  else
    Result := Result + 'Process Memory Info: <unavailable>' + cCRLF;

  Result := Result +
    'Soft Threshold     : ' + FormatByteSize(Telemetry.SoftWarningThresholdBytes) + cCRLF +
    'Critical Threshold : ' + FormatByteSize(Telemetry.CriticalThresholdBytes) + cCRLF;
end;

{------------------------------------------------------------------------------
  Stack Trace & Module + RVA Resolution
------------------------------------------------------------------------------}

function ResolveAddressToModule(Address: PtrUInt;
  out Frame: TStackFrameInfo): Boolean;
var
  hMod: HMODULE;
  Buf: array[0..MAX_PATH * 2 - 1] of AnsiChar;
  Len: DWORD;
  MBI: TMemoryBasicInformation;
begin
  ResolveDynamicApis;
  Frame.Address := Address;
  Frame.ModuleBase := 0;
  Frame.RvaOffset := 0;
  Frame.ModuleName := '<unknown>';
  Frame.ModulePath := '';
  Result := False;

  if Address = 0 then
    Exit;

  hMod := 0;
  if Assigned(gFnGetModuleHandleExA) then
  begin
    if not gFnGetModuleHandleExA(
      cGetModuleHandleExFlagFromAddress or cGetModuleHandleExFlagUnchangedRefCount,
      PAnsiChar(Pointer(Address)),
      hMod) then
      hMod := 0;
  end;

  { Fallback to VirtualQuery AllocationBase if GetModuleHandleExA unavailable/failed }
  if hMod = 0 then
  begin
    FillChar(MBI, SizeOf(MBI), 0);
    if VirtualQuery(Pointer(Address), MBI, SizeOf(MBI)) = SizeOf(MBI) then
      hMod := HMODULE(MBI.AllocationBase);
  end;

  if hMod <> 0 then
  begin
    Frame.ModuleBase := PtrUInt(hMod);
    if Address >= Frame.ModuleBase then
      Frame.RvaOffset := Address - Frame.ModuleBase
    else
      Frame.RvaOffset := 0;

    FillChar(Buf, SizeOf(Buf), 0);
    Len := GetModuleFileNameA(hMod, Buf, SizeOf(Buf) - 1);
    if Len > 0 then
    begin
      SetString(Frame.ModulePath, Buf, Len);
      Frame.ModuleName := ExtractBaseName(Frame.ModulePath);
      Result := True;
    end;
  end;
end;

function CaptureCurrentStackTrace(SkipFrames: Cardinal = 0;
  MaxFrames: Cardinal = 32): TStackTraceSnapshot;
var
  RawFrames: array[0..cCrashGuardMaxStackFrames - 1] of Pointer;
  CapturedCount: Word;
  EffectiveMax: DWORD;
  EffectiveSkip: DWORD;
  I: Integer;
begin
  ResolveDynamicApis;
  Result.FrameCount := 0;
  Result.CaptureSource := '';
  for I := 0 to cCrashGuardMaxStackFrames - 1 do
  begin
    Result.Frames[I].Address := 0;
    Result.Frames[I].ModuleBase := 0;
    Result.Frames[I].RvaOffset := 0;
    Result.Frames[I].ModuleName := '';
    Result.Frames[I].ModulePath := '';
  end;

  if MaxFrames = 0 then
    MaxFrames := 32;
  if MaxFrames > cCrashGuardMaxStackFrames then
    MaxFrames := cCrashGuardMaxStackFrames;

  { Skip CaptureCurrentStackTrace itself (+1) }
  EffectiveSkip := DWORD(SkipFrames + 1);
  EffectiveMax := DWORD(MaxFrames);

  {$IFNDEF CPUX86_64}
  { Guard WinXP/2003 63-frame combined limit on Win32 }
  if EffectiveSkip + EffectiveMax > 62 then
  begin
    if EffectiveSkip >= 62 then
      EffectiveMax := 0
    else
      EffectiveMax := 62 - EffectiveSkip;
  end;
  {$ENDIF}

  if Assigned(gFnRtlCaptureStackBackTrace) and (EffectiveMax > 0) then
  begin
    Result.CaptureSource := 'RtlCaptureStackBackTrace';
    FillChar(RawFrames, SizeOf(RawFrames), 0);
    CapturedCount := gFnRtlCaptureStackBackTrace(EffectiveSkip, EffectiveMax,
      @RawFrames[0], nil);

    if CapturedCount > EffectiveMax then
      CapturedCount := Word(EffectiveMax);

    Result.FrameCount := Integer(CapturedCount);
    for I := 0 to Result.FrameCount - 1 do
      ResolveAddressToModule(PtrUInt(RawFrames[I]), Result.Frames[I]);
  end
  else
    Result.CaptureSource := 'Unavailable';
end;

function FormatStackTrace(const Trace: TStackTraceSnapshot): string;
var
  I: Integer;
  IdxStr: string;
  F: TStackFrameInfo;
begin
  Result := 'Capture Source     : ' + Trace.CaptureSource +
    ' (' + IntToStr(Trace.FrameCount) + ' frames)' + cCRLF;

  if Trace.FrameCount <= 0 then
  begin
    Result := Result + '  <no stack frames captured>' + cCRLF;
    Exit;
  end;

  for I := 0 to Trace.FrameCount - 1 do
  begin
    F := Trace.Frames[I];
    IdxStr := Pad2(Word(I));
    if F.ModuleBase <> 0 then
    begin
      Result := Result + '  #' + IdxStr + '  ' + HexPtr(F.Address) + '  ' +
        F.ModuleName + ' + ' + HexPtr(F.RvaOffset);
      Result := Result + cCRLF;
    end
    else
      Result := Result + '  #' + IdxStr + '  ' + HexPtr(F.Address) +
        '  <unknown module>' + cCRLF;
  end;
end;

{------------------------------------------------------------------------------
  Crash Report Formatting & File Output
------------------------------------------------------------------------------}

function FormatRegisters(Context: PContext): string;
begin
  if Context = nil then
  begin
    Result := '  <CPU context unavailable>' + cCRLF;
    Exit;
  end;

  {$IFDEF CPUX86_64}
  Result :=
    '  RAX = 0x' + Hex64(Context^.Rax) + '   RBX = 0x' + Hex64(Context^.Rbx) + cCRLF +
    '  RCX = 0x' + Hex64(Context^.Rcx) + '   RDX = 0x' + Hex64(Context^.Rdx) + cCRLF +
    '  RSI = 0x' + Hex64(Context^.Rsi) + '   RDI = 0x' + Hex64(Context^.Rdi) + cCRLF +
    '  RBP = 0x' + Hex64(Context^.Rbp) + '   RSP = 0x' + Hex64(Context^.Rsp) + cCRLF +
    '  R8  = 0x' + Hex64(Context^.R8)  + '   R9  = 0x' + Hex64(Context^.R9)  + cCRLF +
    '  R10 = 0x' + Hex64(Context^.R10) + '   R11 = 0x' + Hex64(Context^.R11) + cCRLF +
    '  R12 = 0x' + Hex64(Context^.R12) + '   R13 = 0x' + Hex64(Context^.R13) + cCRLF +
    '  R14 = 0x' + Hex64(Context^.R14) + '   R15 = 0x' + Hex64(Context^.R15) + cCRLF +
    '  RIP = 0x' + Hex64(Context^.Rip) + '   EFL = 0x' + Hex32(Context^.EFlags) +
    '   MXCSR = 0x' + Hex32(Context^.MxCsr) + cCRLF +
    '  CS  = 0x' + Hex32(Context^.SegCs, 4) +
    '  DS = 0x' + Hex32(Context^.SegDs, 4) +
    '  ES = 0x' + Hex32(Context^.SegEs, 4) +
    '  FS = 0x' + Hex32(Context^.SegFs, 4) +
    '  GS = 0x' + Hex32(Context^.SegGs, 4) +
    '  SS = 0x' + Hex32(Context^.SegSs, 4) + cCRLF;
  {$ELSE}
  Result :=
    '  EAX = 0x' + Hex32(Context^.Eax) + '   EBX = 0x' + Hex32(Context^.Ebx) + cCRLF +
    '  ECX = 0x' + Hex32(Context^.Ecx) + '   EDX = 0x' + Hex32(Context^.Edx) + cCRLF +
    '  ESI = 0x' + Hex32(Context^.Esi) + '   EDI = 0x' + Hex32(Context^.Edi) + cCRLF +
    '  EBP = 0x' + Hex32(Context^.Ebp) + '   ESP = 0x' + Hex32(Context^.Esp) + cCRLF +
    '  EIP = 0x' + Hex32(Context^.Eip) + '   EFL = 0x' + Hex32(Context^.EFlags) + cCRLF +
    '  CS  = 0x' + Hex32(Context^.SegCs, 4) +
    '  DS = 0x' + Hex32(Context^.SegDs, 4) +
    '  ES = 0x' + Hex32(Context^.SegEs, 4) +
    '  FS = 0x' + Hex32(Context^.SegFs, 4) +
    '  GS = 0x' + Hex32(Context^.SegGs, 4) +
    '  SS = 0x' + Hex32(Context^.SegSs, 4) + cCRLF;
  {$ENDIF}
end;

function FormatTimestampIso(const ST: TSystemTime; const Suffix: string): string;
begin
  Result :=
    Pad4(ST.wYear) + '-' + Pad2(ST.wMonth) + '-' + Pad2(ST.wDay) + ' ' +
    Pad2(ST.wHour) + ':' + Pad2(ST.wMinute) + ':' + Pad2(ST.wSecond) + '.' +
    Pad3(ST.wMilliseconds) + Suffix;
end;

function FormatAccessViolationOp(OpCode: PtrUInt): string;
begin
  case OpCode of
    0: Result := 'READ';
    1: Result := 'WRITE';
    8: Result := 'DEP_EXECUTE';
  else
    Result := 'OP_' + HexPtr(OpCode);
  end;
end;

function FormatCrashReport(ExceptionInfo: PExceptionPointers;
  const TriggerSource: string; const Trace: TStackTraceSnapshot;
  const Telemetry: TMemoryTelemetry): string;
var
  LocalTime, UtcTime: TSystemTime;
  ExcRec: Windows.PExceptionRecord;
  Ctx: PContext;
  FaultIp: PtrUInt;
  IpFrame: TStackFrameInfo;
  I: Integer;
  CompilerTag: string;
  AppLine: string;
begin
  GetLocalTime(LocalTime);
  GetSystemTime(UtcTime);

  {$IFDEF FPC}
  CompilerTag := 'FPC ' + {$I %FPCVERSION%};
  {$ELSE}
  CompilerTag := 'Delphi 7 (DCC32)';
  {$ENDIF}

  AppLine := gConfig.AppName;
  if AppLine = '' then
    AppLine := 'Cossacks 3';
  if gConfig.AppVersion <> '' then
    AppLine := AppLine + ' ' + gConfig.AppVersion;

  Result :=
    '==============================================================================' + cCRLF +
    '  COSSACKS 3 ENGINE - CRASH & DIAGNOSTICS REPORT (XCrashGuard ' + cCrashGuardVersion + ')' + cCRLF +
    '==============================================================================' + cCRLF +
    cCRLF +
    '[SYSTEM & PROCESS]' + cCRLF +
    'Application        : ' + AppLine + cCRLF +
    'Executable         : ' + GetCurrentExePath + cCRLF +
    'Architecture       : ' + cCrashGuardArch + ' (' + IntToStr(cCrashGuardPointerBits) + '-bit)' + cCRLF +
    'Compiler           : ' + CompilerTag + cCRLF +
    'Build              : ' + cOC3BuildId + cCRLF +
    'OS Version         : ' + GetOSVersionString + cCRLF +
    'Process ID (PID)   : ' + IntToStr(GetCurrentProcessId) + cCRLF +
    'Thread ID (TID)    : ' + IntToStr(GetCurrentThreadId) + cCRLF +
    'Local Time         : ' + FormatTimestampIso(LocalTime, ' (Local)') + cCRLF +
    'UTC Time           : ' + FormatTimestampIso(UtcTime, ' (UTC)') + cCRLF +
    'Process Uptime     : ' + FormatUptime(Telemetry.UptimeMs) + cCRLF +
    'Trigger Source     : ' + TriggerSource + cCRLF +
    cCRLF;

  { Exception section }
  Result := Result + '[EXCEPTION]' + cCRLF;
  if (ExceptionInfo <> nil) and (ExceptionInfo^.ExceptionRecord <> nil) then
  begin
    ExcRec := ExceptionInfo^.ExceptionRecord;
    Ctx := ExceptionInfo^.ContextRecord;

    FaultIp := PtrUInt(ExcRec^.ExceptionAddress);
    if (FaultIp = 0) and (Ctx <> nil) then
    begin
      {$IFDEF CPUX86_64}
      FaultIp := PtrUInt(Ctx^.Rip);
      {$ELSE}
      FaultIp := PtrUInt(Ctx^.Eip);
      {$ENDIF}
    end;

    ResolveAddressToModule(FaultIp, IpFrame);

    Result := Result +
      'Exception Code     : 0x' + Hex32(ExcRec^.ExceptionCode) +
      ' (' + GetExceptionCodeName(ExcRec^.ExceptionCode) + ')' + cCRLF +
      'Exception Flags    : 0x' + Hex32(ExcRec^.ExceptionFlags);
    if (ExcRec^.ExceptionFlags and cExceptionNoncontinuable) <> 0 then
      Result := Result + ' (NONCONTINUABLE)';
    Result := Result + cCRLF;

    {$IFDEF CPUX86_64}
    Result := Result + 'Faulting IP (RIP)  : ' + HexPtr(FaultIp);
    {$ELSE}
    Result := Result + 'Faulting IP (EIP)  : ' + HexPtr(FaultIp);
    {$ENDIF}
    if IpFrame.ModuleBase <> 0 then
      Result := Result + ' (' + IpFrame.ModuleName + ' + ' + HexPtr(IpFrame.RvaOffset) + ')';
    Result := Result + cCRLF;

    if ((ExcRec^.ExceptionCode = cStatusAccessViolation) or
        (ExcRec^.ExceptionCode = cStatusInPageError)) and
       (ExcRec^.NumberParameters >= 2) then
    begin
      Result := Result +
        'Fault Access Type  : ' + FormatAccessViolationOp(PtrUInt(ExcRec^.ExceptionInformation[0])) + cCRLF +
        'Fault Address      : ' + HexPtr(PtrUInt(ExcRec^.ExceptionInformation[1])) + cCRLF;
    end
    else
      Result := Result + 'Fault Address      : ' + HexPtr(FaultIp) + cCRLF;

    if ExcRec^.NumberParameters > 0 then
    begin
      Result := Result + 'Parameters (' + IntToStr(ExcRec^.NumberParameters) + ')     : ';
      for I := 0 to Integer(ExcRec^.NumberParameters) - 1 do
      begin
        if I >= EXCEPTION_MAXIMUM_PARAMETERS then
          Break;
        if I > 0 then
          Result := Result + ', ';
        Result := Result + '[' + IntToStr(I) + ']=' +
          HexPtr(PtrUInt(ExcRec^.ExceptionInformation[I]));
      end;
      Result := Result + cCRLF;
    end;
  end
  else
  begin
    Ctx := nil;
    Result := Result + 'Exception Code     : <none - diagnostic snapshot>' + cCRLF;
  end;

  { Registers section }
  Result := Result + cCRLF + '[CPU REGISTERS (' + cCrashGuardArch + ')]' + cCRLF;
  if (ExceptionInfo <> nil) and (ExceptionInfo^.ContextRecord <> nil) then
    Result := Result + FormatRegisters(ExceptionInfo^.ContextRecord)
  else if Ctx <> nil then
    Result := Result + FormatRegisters(Ctx)
  else
    Result := Result + '  <not captured for non-exception snapshot>' + cCRLF;

  { Stack trace section }
  Result := Result + cCRLF + '[STACK BACKTRACE]' + cCRLF + FormatStackTrace(Trace);

  { 64-bit Memory Telemetry section }
  Result := Result + cCRLF + '[MEMORY TELEMETRY (64-BIT)]' + cCRLF +
    FormatMemoryTelemetry(Telemetry);

  Result := Result + cCRLF +
    '==============================================================================' + cCRLF;
end;

function BuildTimestampedCrashBasePath(const Dir: string): string;
var
  ST: TSystemTime;
  TargetDir, Stamp, Candidate: string;
  Suffix: Integer;
begin
  TargetDir := Trim(Dir);
  if TargetDir = '' then
    TargetDir := gConfig.LogDirectory;
  if TargetDir = '' then
    TargetDir := 'logs';

  EnsureDirectoryExists(TargetDir);

  if (TargetDir[Length(TargetDir)] <> '\') and
     (TargetDir[Length(TargetDir)] <> '/') then
    TargetDir := TargetDir + '\';

  GetLocalTime(ST);
  Stamp := Pad4(ST.wYear) + Pad2(ST.wMonth) + Pad2(ST.wDay) + '_' +
    Pad2(ST.wHour) + Pad2(ST.wMinute) + Pad2(ST.wSecond);

  Candidate := TargetDir + 'crash_' + Stamp;
  if GetFileAttributesA(PAnsiChar(Candidate + '.txt')) = DWORD($FFFFFFFF) then
  begin
    Result := Candidate;
    Exit;
  end;

  for Suffix := 1 to 99 do
  begin
    Candidate := TargetDir + 'crash_' + Stamp + '_' + Pad2(Word(Suffix));
    if GetFileAttributesA(PAnsiChar(Candidate + '.txt')) = DWORD($FFFFFFFF) then
    begin
      Result := Candidate;
      Exit;
    end;
  end;

  Result := TargetDir + 'crash_' + Stamp + '_' + IntToStr(GetCurrentThreadId);
end;

function WriteTextFileWin(const FilePath, TextData: string): Boolean;
var
  hFile: THandle;
  Written: DWORD;
  Len: DWORD;
begin
  Result := False;
  hFile := CreateFileA(PAnsiChar(FilePath), GENERIC_WRITE, FILE_SHARE_READ,
    nil, CREATE_ALWAYS, FILE_ATTRIBUTE_NORMAL, 0);
  if hFile = INVALID_HANDLE_VALUE then
    Exit;
  try
    Len := DWORD(Length(TextData));
    if Len = 0 then
    begin
      Result := True;
      Exit;
    end;
    Written := 0;
    Result := WriteFile(hFile, TextData[1], Len, Written, nil) and
      (Written = Len);
  finally
    CloseHandle(hFile);
  end;
end;

function WriteCrashReportToFile(const ReportText: string;
  out OutFilePath: string; const CustomDir: string = ''): Boolean;
var
  BasePath: string;
begin
  BasePath := BuildTimestampedCrashBasePath(CustomDir);
  OutFilePath := BasePath + '.txt';
  Result := WriteTextFileWin(OutFilePath, ReportText);
  if Result then
    gLastCrashReportPath := OutFilePath;
end;

function WriteMiniDumpFile(ExceptionInfo: PExceptionPointers;
  const DumpFilePath: string; DumpType: DWORD = cMiniDumpNormal): Boolean;
var
  hDbgHelp: HMODULE;
  FnMiniDump: TMiniDumpWriteDumpFn;
  hFile: THandle;
  DumpExcInfo: TMinidumpExceptionInformation;
  pDumpExc: PMinidumpExceptionInformation;
begin
  Result := False;
  if DumpFilePath = '' then
    Exit;

  { Zero hard import dependency: dynamically load dbghelp.dll only when needed }
  hDbgHelp := LoadLibraryA('dbghelp.dll');
  if hDbgHelp = 0 then
    Exit;
  try
    @FnMiniDump := GetProcAddress(hDbgHelp, 'MiniDumpWriteDump');
    if not Assigned(FnMiniDump) then
      Exit;

    hFile := CreateFileA(PAnsiChar(DumpFilePath), GENERIC_WRITE,
      FILE_SHARE_READ, nil, CREATE_ALWAYS, FILE_ATTRIBUTE_NORMAL, 0);
    if hFile = INVALID_HANDLE_VALUE then
      Exit;
    try
      if ExceptionInfo <> nil then
      begin
        DumpExcInfo.ThreadId := GetCurrentThreadId;
        DumpExcInfo.ExceptionPointers := ExceptionInfo;
        DumpExcInfo.ClientPointers := False;
        pDumpExc := @DumpExcInfo;
      end
      else
        pDumpExc := nil;

      Result := FnMiniDump(GetCurrentProcess, GetCurrentProcessId, hFile,
        DumpType, pDumpExc, nil, nil);
    finally
      CloseHandle(hFile);
    end;

    if Result then
      gLastMiniDumpPath := DumpFilePath
    else
      DeleteFileA(PAnsiChar(DumpFilePath));
  finally
    FreeLibrary(hDbgHelp);
  end;
end;

function WriteDiagnosticSnapshot(const Reason: string;
  out OutFilePath: string): Boolean;
var
  Trace: TStackTraceSnapshot;
  Telemetry: TMemoryTelemetry;
  Report: string;
begin
  Trace := CaptureCurrentStackTrace(1, gConfig.MaxStackFrames);
  Telemetry := GetMemoryTelemetry;
  Report := FormatCrashReport(nil, 'DiagnosticSnapshot: ' + Reason, Trace, Telemetry);
  Result := WriteCrashReportToFile(AnonymizePaths(Report), OutFilePath);
end;

{------------------------------------------------------------------------------
  Vectored Exception Handler & Unhandled Exception Filter
------------------------------------------------------------------------------}

procedure PrependFaultIpIfMissing(var Trace: TStackTraceSnapshot;
  ExceptionInfo: PExceptionPointers);
var
  FaultIp: PtrUInt;
  I: Integer;
begin
  if (ExceptionInfo = nil) or (ExceptionInfo^.ExceptionRecord = nil) then
    Exit;

  FaultIp := PtrUInt(ExceptionInfo^.ExceptionRecord^.ExceptionAddress);
  if (FaultIp = 0) and (ExceptionInfo^.ContextRecord <> nil) then
  begin
    {$IFDEF CPUX86_64}
    FaultIp := PtrUInt(ExceptionInfo^.ContextRecord^.Rip);
    {$ELSE}
    FaultIp := PtrUInt(ExceptionInfo^.ContextRecord^.Eip);
    {$ENDIF}
  end;

  if FaultIp = 0 then
    Exit;

  if (Trace.FrameCount > 0) and (Trace.Frames[0].Address = FaultIp) then
    Exit;

  if Trace.FrameCount >= cCrashGuardMaxStackFrames then
    Trace.FrameCount := cCrashGuardMaxStackFrames - 1;

  for I := Trace.FrameCount downto 1 do
    Trace.Frames[I] := Trace.Frames[I - 1];

  ResolveAddressToModule(FaultIp, Trace.Frames[0]);
  Inc(Trace.FrameCount);
end;

procedure HandleFatalException(ExceptionInfo: PExceptionPointers;
  const TriggerSource: string; IsUnhandledFilter: Boolean);
var
  ExcCode: DWORD;
  ExcAddr: PtrUInt;
  Tid: DWORD;
  NowMs: UInt64;
  Trace: TStackTraceSnapshot;
  Telemetry: TMemoryTelemetry;
  Report, BasePath, ReportPath, DumpPath: string;
  DumpOk: Boolean;
begin
  if (ExceptionInfo = nil) or (ExceptionInfo^.ExceptionRecord = nil) then
    Exit;

  ExcCode := ExceptionInfo^.ExceptionRecord^.ExceptionCode;
  ExcAddr := PtrUInt(ExceptionInfo^.ExceptionRecord^.ExceptionAddress);
  Tid := GetCurrentThreadId;
  NowMs := GetMonotonicTickMs;

  { Deduplicate same exception flowing from VEH -> UnhandledExceptionFilter }
  if IsUnhandledFilter and
     (gLastCrashCode = ExcCode) and
     (gLastCrashAddr = ExcAddr) and
     (gLastCrashThreadId = Tid) and
     (NowMs >= gLastCrashTickMs) and
     ((NowMs - gLastCrashTickMs) < 5000) then
    Exit;

  { Non-blocking re-entrancy guard }
  if AtomicCompareExchange32(gInCrashHandler, 1, 0) <> 0 then
    Exit;
  try
    gLastCrashCode := ExcCode;
    gLastCrashAddr := ExcAddr;
    gLastCrashThreadId := Tid;
    gLastCrashTickMs := NowMs;

    Trace := CaptureCurrentStackTrace(2, gConfig.MaxStackFrames);
    PrependFaultIpIfMissing(Trace, ExceptionInfo);
    Telemetry := GetMemoryTelemetry;
    Report := FormatCrashReport(ExceptionInfo, TriggerSource, Trace, Telemetry);

    BasePath := BuildTimestampedCrashBasePath(gConfig.LogDirectory);
    ReportPath := BasePath + '.txt';
    DumpPath := BasePath + '.dmp';

    if gConfig.WriteMiniDump then
    begin
      DumpOk := WriteMiniDumpFile(ExceptionInfo, DumpPath, gConfig.MiniDumpType);
      if DumpOk then
        Report := Report + 'MiniDump           : ' + DumpPath + cCRLF
      else
        Report := Report + 'MiniDump           : <skipped or dbghelp.dll failed>' + cCRLF;
    end
    else
      Report := Report + 'MiniDump           : <disabled by config>' + cCRLF;

    if WriteTextFileWin(ReportPath, AnonymizePaths(Report)) then
    begin
      gLastCrashReportPath := ReportPath;
      { the next start reads this marker and shows the crash in game (XErrorReport) }
      WriteTextFileWin(IncludeTrailingPathDelimiter(gConfig.LogDirectory) + 'last_crash.txt',
        ExpandFileName(ReportPath));
    end;
  finally
    AtomicExchange32(gInCrashHandler, 0);
  end;
end;

function CrashGuardVectoredHandler(ExceptionInfo: PExceptionPointers): LongInt; stdcall;
var
  Code: DWORD;
begin
  Result := cExceptionContinueSearch;

  if (ExceptionInfo = nil) or (ExceptionInfo^.ExceptionRecord = nil) then
    Exit;

  Code := ExceptionInfo^.ExceptionRecord^.ExceptionCode;
  if not IsFatalExceptionCode(Code) then
    Exit;

  if not gConfig.CatchFirstChanceFatal then
  begin
    { Even when first-chance logging is disabled, always capture unrecoverable
      stack overflow and heap/security corruption immediately in VEH }
    if (Code <> cStatusStackOverflow) and
       (Code <> cStatusHeapCorruption) and
       (Code <> cStatusStackBufferOverrun) then
      Exit;
  end;

  HandleFatalException(ExceptionInfo, 'VectoredExceptionHandler', False);
end;

function CrashGuardUnhandledFilter(ExceptionInfo: PExceptionPointers): LongInt; stdcall;
begin
  HandleFatalException(ExceptionInfo, 'SetUnhandledExceptionFilter', True);

  if Assigned(gPrevUnhandledFilter) then
    Result := gPrevUnhandledFilter(ExceptionInfo)
  else
    Result := cExceptionContinueSearch;
end;

function InstallCrashGuard: Boolean;
begin
  Result := InstallCrashGuard(DefaultCrashGuardConfig);
end;

function InstallCrashGuard(const Config: TCrashGuardConfig): Boolean;
var
  FirstFlag: ULONG;
  Guarantee: ULONG;
begin
  ResolveDynamicApis;

  if gLockInitialized then
    EnterCriticalSection(gLock);
  try
    if gInstalled then
      UninstallCrashGuard;

    gConfig := Config;
    if gConfig.LogDirectory = '' then
      gConfig.LogDirectory := 'logs';
    if gConfig.AppName = '' then
      gConfig.AppName := 'Cossacks 3';
    if (gConfig.MaxStackFrames = 0) or
       (gConfig.MaxStackFrames > cCrashGuardMaxStackFrames) then
      gConfig.MaxStackFrames := cCrashGuardMaxStackFrames;

    { Reserve thread stack space so crash reporting survives stack overflow }
    if (gConfig.ReserveStackGuaranteeBytes > 0) and
       Assigned(gFnSetThreadStackGuarantee) then
    begin
      Guarantee := ULONG(gConfig.ReserveStackGuaranteeBytes);
      gFnSetThreadStackGuarantee(Guarantee);
    end;

    Result := False;

    if gConfig.EnableVectoredHandler and Assigned(gFnAddVeh) then
    begin
      if gConfig.VectoredHandlerFirst then
        FirstFlag := 1
      else
        FirstFlag := 0;
      gVehHandle := gFnAddVeh(FirstFlag, @CrashGuardVectoredHandler);
      if gVehHandle <> nil then
        Result := True;
    end;

    if gConfig.EnableUnhandledFilter and Assigned(gFnSetUnhandledFilter) then
    begin
      gPrevUnhandledFilter := gFnSetUnhandledFilter(@CrashGuardUnhandledFilter);
      Result := True;
    end;

    gInstalled := Result;
  finally
    if gLockInitialized then
      LeaveCriticalSection(gLock);
  end;
end;

procedure UninstallCrashGuard;
begin
  if gLockInitialized then
    EnterCriticalSection(gLock);
  try
    if (gVehHandle <> nil) and Assigned(gFnRemoveVeh) then
    begin
      gFnRemoveVeh(gVehHandle);
      gVehHandle := nil;
    end;

    if gInstalled and gConfig.EnableUnhandledFilter and
       Assigned(gFnSetUnhandledFilter) then
    begin
      gFnSetUnhandledFilter(gPrevUnhandledFilter);
      gPrevUnhandledFilter := nil;
    end;

    gInstalled := False;
  finally
    if gLockInitialized then
      LeaveCriticalSection(gLock);
  end;
end;

function IsCrashGuardInstalled: Boolean;
begin
  Result := gInstalled;
end;

function GetCrashGuardConfig: TCrashGuardConfig;
begin
  if gLockInitialized then
    EnterCriticalSection(gLock);
  try
    Result := gConfig;
  finally
    if gLockInitialized then
      LeaveCriticalSection(gLock);
  end;
end;

function GetLastCrashReportPath: string;
begin
  Result := gLastCrashReportPath;
end;

function GetLastMiniDumpPath: string;
begin
  Result := gLastMiniDumpPath;
end;

{------------------------------------------------------------------------------
  Built-in Self-Test
------------------------------------------------------------------------------}

function RunCrashGuardSelfTest(out SummaryReport: string;
  const TempLogDir: string = ''): Boolean;
var
  Telemetry: TMemoryTelemetry;
  Trace: TStackTraceSnapshot;
  ExcRec: Windows.TExceptionRecord;
  Ctx: TContext;
  ExcPtrs: TExceptionPointers;
  FormattedReport: string;
  SavedSoft, SavedCrit: UInt64;
  BigThreshold64: UInt64;
  ReportPath: string;
  Passed, Failed: Integer;

  procedure Check(Condition: Boolean; const Name, Detail: string);
  begin
    if Condition then
    begin
      Inc(Passed);
      SummaryReport := SummaryReport + '[PASS] ' + Name;
    end
    else
    begin
      Inc(Failed);
      SummaryReport := SummaryReport + '[FAIL] ' + Name;
    end;
    if Detail <> '' then
      SummaryReport := SummaryReport + ' -- ' + Detail;
    SummaryReport := SummaryReport + cCRLF;
  end;

begin
  ResolveDynamicApis;
  Passed := 0;
  Failed := 0;
  SummaryReport := '=== XCrashGuard Self-Test (' + cCrashGuardArch + ') ===' + cCRLF;

  { 1. ABI structure size checks }
  Check(SizeOf(TWinMemoryStatusEx) = 64,
    'ABI.MEMORYSTATUSEX', 'SizeOf=' + IntToStr(SizeOf(TWinMemoryStatusEx)));
  {$IFDEF CPUX86_64}
  Check(SizeOf(TWinProcessMemoryCountersEx) = 80,
    'ABI.PROCESS_MEMORY_COUNTERS_EX', 'SizeOf=' + IntToStr(SizeOf(TWinProcessMemoryCountersEx)));
  Check(SizeOf(TMinidumpExceptionInformation) = 16,
    'ABI.MINIDUMP_EXCEPTION_INFORMATION', 'SizeOf=' + IntToStr(SizeOf(TMinidumpExceptionInformation)));
  {$ELSE}
  Check(SizeOf(TWinProcessMemoryCountersEx) = 44,
    'ABI.PROCESS_MEMORY_COUNTERS_EX', 'SizeOf=' + IntToStr(SizeOf(TWinProcessMemoryCountersEx)));
  Check(SizeOf(TMinidumpExceptionInformation) = 12,
    'ABI.MINIDUMP_EXCEPTION_INFORMATION', 'SizeOf=' + IntToStr(SizeOf(TMinidumpExceptionInformation)));
  {$ENDIF}

  { 2. 64-bit Memory Telemetry & >16 GiB UInt64 counter safety }
  SavedSoft := gConfig.SoftMemoryWarningBytes;
  SavedCrit := gConfig.CriticalMemoryWarningBytes;
  try
    BigThreshold64 := UInt64(18) * 1024 * 1024 * 1024; { 18 GiB - proves no 32-bit overflow }
    SetMemoryWarningThresholds(BigThreshold64, BigThreshold64 * 2);
    Telemetry := GetMemoryTelemetry;

    Check(Telemetry.HasSystemMemoryInfo and (Telemetry.TotalPhysicalBytes > 0),
      'Memory.GlobalMemoryStatusEx',
      'TotalPhys=' + FormatByteSize(Telemetry.TotalPhysicalBytes) +
      ', Avail=' + FormatByteSize(Telemetry.AvailablePhysicalBytes) +
      ', Load=' + IntToStr(Telemetry.MemoryLoadPercent) + '%');

    Check(Telemetry.HasProcessMemoryInfo and (Telemetry.WorkingSetBytes > 0),
      'Memory.GetProcessMemoryInfo',
      'WS=' + FormatByteSize(Telemetry.WorkingSetBytes) +
      ', PeakWS=' + FormatByteSize(Telemetry.PeakWorkingSetBytes) +
      ', Private=' + FormatByteSize(Telemetry.PrivateUsageBytes));

    Check((Telemetry.SoftWarningThresholdBytes = BigThreshold64) and
          (FormatByteSize(BigThreshold64) = '18.00 GiB'),
      'Memory.UInt64Past16GiB',
      'Threshold=' + FormatByteSize(Telemetry.SoftWarningThresholdBytes));

    Check(Telemetry.TrackedPeakWorkingSetBytes >= Telemetry.WorkingSetBytes,
      'Memory.PeakTracking',
      'TrackedPeakWS=' + FormatByteSize(Telemetry.TrackedPeakWorkingSetBytes));

    { Trigger soft warning via low threshold }
    SetMemoryWarningThresholds(1, BigThreshold64);
    Telemetry := GetMemoryTelemetry;
    Check(Telemetry.WarningLevel = mwlSoftWarning,
      'Memory.SoftWarningDetection',
      'Level=' + MemoryWarningLevelToStr(Telemetry.WarningLevel));

    { Trigger critical warning via low threshold }
    SetMemoryWarningThresholds(1, 1);
    Telemetry := GetMemoryTelemetry;
    Check(Telemetry.WarningLevel = mwlCritical,
      'Memory.CriticalWarningDetection',
      'Level=' + MemoryWarningLevelToStr(Telemetry.WarningLevel));
  finally
    SetMemoryWarningThresholds(SavedSoft, SavedCrit);
  end;

  { 3. Stack trace capture & module + RVA resolution }
  Trace := CaptureCurrentStackTrace(0, 16);
  Check((Trace.CaptureSource = 'RtlCaptureStackBackTrace') and (Trace.FrameCount > 0),
    'StackTrace.RtlCaptureStackBackTrace',
    'Frames=' + IntToStr(Trace.FrameCount));

  Check((Trace.FrameCount > 0) and (Trace.Frames[0].ModuleBase <> 0) and
        (Trace.Frames[0].ModuleName <> '<unknown>'),
    'StackTrace.ModuleRvaResolution',
    Trace.Frames[0].ModuleName + ' + ' + HexPtr(Trace.Frames[0].RvaOffset));

  { 4. Synthetic crash report formatting }
  FillChar(ExcRec, SizeOf(ExcRec), 0);
  FillChar(Ctx, SizeOf(Ctx), 0);
  ExcRec.ExceptionCode := cStatusAccessViolation;
  ExcRec.ExceptionFlags := 0;
  ExcRec.ExceptionAddress := @RunCrashGuardSelfTest;
  ExcRec.NumberParameters := 2;
  ExcRec.ExceptionInformation[0] := 1; { WRITE }
  ExcRec.ExceptionInformation[1] := $DEADBEEF;

  {$IFDEF CPUX86_64}
  Ctx.Rax := UInt64($1122334455667788);
  Ctx.R15 := UInt64($AABBCCDDEEFF0011);
  Ctx.Rip := UInt64(PtrUInt(@RunCrashGuardSelfTest));
  {$ELSE}
  Ctx.Eax := $11223344;
  Ctx.Esp := $0019FF00;
  Ctx.Eip := DWORD(PtrUInt(@RunCrashGuardSelfTest));
  {$ENDIF}

  ExcPtrs.ExceptionRecord := @ExcRec;
  ExcPtrs.ContextRecord := @Ctx;

  Telemetry := GetMemoryTelemetry;
  FormattedReport := FormatCrashReport(@ExcPtrs, 'SelfTestSyntheticFault', Trace, Telemetry);

  Check((Pos('EXCEPTION_ACCESS_VIOLATION', FormattedReport) > 0) and
        (Pos('WRITE', FormattedReport) > 0) and
        (Pos('DEADBEEF', FormattedReport) > 0) and
        (Pos('[STACK BACKTRACE]', FormattedReport) > 0) and
        (Pos('[MEMORY TELEMETRY (64-BIT)]', FormattedReport) > 0),
    'CrashReport.Formatting',
    'ReportLength=' + IntToStr(Length(FormattedReport)) + ' bytes');

  {$IFDEF CPUX86_64}
  Check((Pos('RAX = 0x1122334455667788', FormattedReport) > 0) and
        (Pos('R15 = 0xAABBCCDDEEFF0011', FormattedReport) > 0),
    'CrashReport.Win64Registers', 'RAX & R15 verified');
  {$ELSE}
  Check((Pos('EAX = 0x11223344', FormattedReport) > 0) and
        (Pos('ESP = 0x0019FF00', FormattedReport) > 0),
    'CrashReport.Win32Registers', 'EAX & ESP verified');
  {$ENDIF}

  { 5. Optional file write check if TempLogDir supplied }
  if TempLogDir <> '' then
  begin
    ReportPath := '';
    Check(WriteCrashReportToFile(FormattedReport, ReportPath, TempLogDir) and
          (GetFileAttributesA(PAnsiChar(ReportPath)) <> DWORD($FFFFFFFF)),
      'CrashReport.WriteToFile', ReportPath);
  end;

  SummaryReport := SummaryReport +
    'Summary: ' + IntToStr(Passed) + ' passed, ' + IntToStr(Failed) + ' failed.' + cCRLF;
  Result := (Failed = 0);
end;

initialization
  InitializeCriticalSection(gLock);
  gLockInitialized := True;
  gConfig := DefaultCrashGuardConfig;
  ResolveDynamicApis;
  gStartTickMs := GetMonotonicTickMs;

finalization
  if gInstalled then
    UninstallCrashGuard;
  if gPsapiModule <> 0 then
  begin
    FreeLibrary(gPsapiModule);
    gPsapiModule := 0;
  end;
  if gLockInitialized then
  begin
    DeleteCriticalSection(gLock);
    gLockInitialized := False;
  end;

end.
