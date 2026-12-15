unit XEngineExtHub;

{===============================================================================
  Cossacks 3 Engine Extension: Master Engine Extensions Hub
  File: src/engine_ext/XEngineExtHub.pas

  Compatibility:
    - Free Pascal Compiler 3.2.2 (x86_64-win64, -Mdelphi)
    - Borland Delphi 7.1 (DCC32.EXE, i386-win32)

  Overview:
    Unified master lifecycle controller, telemetry aggregator, and external
    plugin-hook registry wiring together all 13 core Act 2 engine extension
    modules:
      1.  XDisplayModern     - Per-Monitor v2 DPI awareness, monitors & FramePacer
      2.  XCrashGuard        - VEH/Unhandled crash guard & 64-bit RAM watchdog
      3.  XPerfProfiler      - Hierarchical QPC frame/zone profiler & HUD stats
      4.  XAssetCache        - 64-bit thread-safe LRU asset & VFS memory cache
      5.  XPathfindMT        - Multi-threaded deterministic A*/JPS worker pool
      6.  XCameraModern      - Unlocked RTS camera & ultrawide FOV controller
      7.  XAudioModern       - OpenAL Soft polyphony mixer & focus/voice ramps
      8.  XInputModern       - Remappable hotkeys, control groups & bookmarks
      9.  XDesyncInspector   - Lockstep dual-hash desync ring buffer & reports
      10. XModManager        - Semantic-version manifest, load-order & VFS index
      11. XScriptHandleTable - Win64 31-bit generational script handle registry
      12. XScriptWin64FFI    - Microsoft x64 ABI script host callback trampoline
      13. XModBridgeAPI      - Optional Named-Pipe JSON-Line AI/mod RPC server

    Plus an extensible external plugin-hook registry (RegisterExternalHook /
    RegisterExternalHookEx / UnregisterExternalHook) so future Act 2 modules
    (XReplayScrubber, XFastBoot, XHardwareScaler, XBatchRenderer, etc.) plug
    directly into Initialize, EndFrame, and reverse-order Shutdown without
    creating compile-time coupling.
===============================================================================}

{$IFDEF FPC}
  {$MODE DELPHI}
{$ENDIF}
{$H+}
{$R-}
{$Q-}

interface

uses
  Windows, SysUtils, Classes, SyncObjs, IniFiles,
  XAssetCache,
  XAudioModern,
  XCameraModern,
  XCrashGuard,
  XDesyncInspector,
  XDisplayModern,
  XInputModern,
  XModBridgeAPI,
  XModManager,
  XPathfindMT,
  XPerfProfiler,
  XScriptHandleTable,
  XScriptWin64FFI;

const
  cEngineExtHubVersion           = '1.0.0';
  cEngineExtBuiltInModuleCount   = 13;

  {$IFDEF CPUX86_64}
  cEngineExtHubArch              = 'x86_64';
  {$ELSE}
  cEngineExtHubArch              = 'i386';
  {$ENDIF}

  { INI section names read by TEngineExtHub }
  cEngineExtIniSection           = 'EngineExt';
  cEngineExtDisplayIniSection    = 'Display';
  cEngineExtCrashGuardIniSection = 'CrashGuard';
  cEngineExtModBridgeIniSection  = 'ModBridge';

  { Default watchdog & trimming parameters }
  cDefaultWatchdogIntervalFrames = 60;
  cDefaultSoftTrimTargetPct      = 50;
  cDefaultCriticalTrimTargetPct  = 10;

type
  {$IFDEF FPC}
  THubUInt64 = UInt64;
  {$ELSE}
  THubUInt64 = Int64;
  {$ENDIF}

  TEngineExtStringArray = array of string;

  { Simple procedural external module lifecycle hooks }
  TEngineExtSimpleInitProc     = procedure(const IniFileName: string);
  TEngineExtSimpleFrameProc    = procedure(DeltaSec: Single);
  TEngineExtSimpleShutdownProc = procedure;

  { Extended procedural external module lifecycle hooks with UserData }
  TEngineExtInitProc     = procedure(const IniFileName: string; UserData: Pointer);
  TEngineExtFrameProc    = procedure(DeltaSec: Single; UserData: Pointer);
  TEngineExtShutdownProc = procedure(UserData: Pointer);

  TEngineExtHookEntry = record
    Name: string;
    Priority: Integer;
    UseUserData: Boolean;
    SimpleInit: TEngineExtSimpleInitProc;
    SimpleFrame: TEngineExtSimpleFrameProc;
    SimpleShutdown: TEngineExtSimpleShutdownProc;
    ExInit: TEngineExtInitProc;
    ExFrame: TEngineExtFrameProc;
    ExShutdown: TEngineExtShutdownProc;
    UserData: Pointer;
    Initialized: Boolean;
    FrameCalls: Int64;
    ErrorCount: Int64;
    LastError: string;
  end;
  TEngineExtHookArray = array of TEngineExtHookEntry;

  { Unified configuration for TEngineExtHub }
  TEngineExtHubConfig = record
    { Display & Frame Pacing ([Display] / [EngineExt]) }
    EnableDpiAwareness: Boolean;
    FramePacerEnabled: Boolean;
    TargetFps: Double;
    FramePacerSpinTailMs: Double;
    FramePacerUseHighResTimer: Boolean;

    { CrashGuard & Memory-Pressure Watchdog ([CrashGuard] / [EngineExt]) }
    EnableCrashGuard: Boolean;
    CrashLogDirectory: string;
    CrashWriteMiniDump: Boolean;
    CrashEnableVectoredHandler: Boolean;
    CrashEnableUnhandledFilter: Boolean;
    SoftMemoryWarningMB: Integer;     { 0 = use XCrashGuard arch default }
    CriticalMemoryWarningMB: Integer; { 0 = use XCrashGuard arch default }
    MemoryWatchdogEnabled: Boolean;
    MemoryWatchdogIntervalFrames: Integer;
    MemoryTrimSoftTargetPct: Integer;     { 0..95 (% of current cache kept on soft warning) }
    MemoryTrimCriticalTargetPct: Integer; { 0..95 (% of current cache kept on critical) }

    { Performance Profiler ([EngineExt]) }
    EnablePerfProfiler: Boolean;
    PerfTraceCaptureEnabled: Boolean;
    PerfFrameHistory: Integer;
    PerfTraceCapacity: Integer;
    PerfFrameBudgetMs: Double;

    { Core Subsystems ([EngineExt] + per-subsystem INI sections) }
    EnableAssetCache: Boolean;
    EnablePathfindMT: Boolean;
    PathfindInitialGridCells: Integer;
    EnableModernCamera: Boolean;
    AutoUpdateCameraInEndFrame: Boolean;
    EnableModernAudio: Boolean;
    EnableModernInput: Boolean;
    EnableDesyncInspector: Boolean;
    DesyncRingCapacity: Integer;
    EnableModManager: Boolean;
    ModsDirectory: string;
    EnableScriptHandleTable: Boolean;
    ScriptHandleInitialCapacity: LongWord;
    VerifyScriptFFIOnInit: Boolean;

    { ModBridge Named-Pipe RPC Server ([ModBridge]) }
    ModBridgeEnabled: Boolean;
    ModBridgePipeName: AnsiString;
    ModBridgeControlledPlayerMask: LongWord;
    ModBridgeMaxCommandsPerSecond: Integer;
    ModBridgeMaxCommandsPerTick: Integer;
    ModBridgeAllowNetworkCommands: Boolean;
    ModBridgeAllowPausedCommands: Boolean;
    ModBridgeAllowReplayCommands: Boolean;
  end;

  { Aggregated telemetry snapshot across all subsystems }
  TEngineExtHubStats = record
    Initialized: Boolean;
    FrameCount: Int64;
    DpiAwareness: TDpiAwarenessLevel;
    MonitorCount: Integer;
    CrashGuardInstalled: Boolean;
    MemoryTelemetry: TMemoryTelemetry;
    MemoryWarningCount: Int64;
    MemoryTrimCount: Int64;
    MemoryTrimBytesFreed: Int64;
    PerfStats: TPerfFrameStats;
    FramePacerStats: TFramePacerStats;
    AssetCacheStats: TAssetCacheStats;
    PathfindWorkers: Integer;
    PathfindPending: Integer;
    AudioStats: TModernAudioStats;
    ScriptHandleStats: TScriptHandleTableStats;
    ScriptFFIVerified: Boolean;
    DesyncRingCount: Integer;
    DesyncHasDesync: Boolean;
    ModCount: Integer;
    ModLoadOrderOk: Boolean;
    ModBridgeRunning: Boolean;
    ModBridgeStats: TC3BridgeStats;
    ExternalHookCount: Integer;
    HookErrorCount: Int64;
  end;

  { Master Engine Extensions Hub }
  TEngineExtHub = class(TObject)
  private
    FInitialized: Boolean;
    FInFrame: Boolean;
    FFrameCount: Int64;
    FIniFileName: string;
    FConfig: TEngineExtHubConfig;

    { Display & DPI (XDisplayModern) }
    FDpiAwareness: TDpiAwarenessLevel;
    FMonitors: TDisplayMonitorArray;
    FFramePacer: TFramePacer;

    { CrashGuard & Memory Watchdog (XCrashGuard) }
    FCrashGuardOwnedByHub: Boolean;
    FLastMemoryTelemetry: TMemoryTelemetry;
    FMemoryWarningCount: Int64;
    FMemoryTrimCount: Int64;
    FMemoryTrimBytesFreed: Int64;
    FWarningHandledInCallback: Boolean;

    { Profiler (XPerfProfiler) }
    FPerfProfiler: TPerfProfiler;
    FHubZoneId: Integer;
    FRamWorkingSetCounterId: Integer;
    FCacheUsedMBCounterId: Integer;

    { Core Subsystems }
    FAssetCache: TAssetMemoryCache;
    FPathfindPool: TPathWorkerPool;
    FPathConfig: TPathConfig;
    FCamera: TModernCameraController;
    FAudio: TModernAudioManager;
    FHotkeyMap: THotkeyMap;
    FControlGroups: TControlGroupManager;
    FIdleWorkerCycler: TIdleWorkerCycler;
    FCameraBookmarks: TCameraBookmarkManager;
    FDesyncInspector: TDesyncInspector;
    FModManager: TModManager;
    FLastModLoadOrder: TModLoadOrderResult;
    FScriptHandles: TScriptHandleTable;
    FScriptFFIVerified: Boolean;
    FModBridge: TC3ModBridgeServer;

    { External Plugin-Hook Registry }
    FHookLock: TCriticalSection;
    FHooks: TEngineExtHookArray;
    FHookErrorCount: Int64;
    FLastHookError: string;

    procedure ClearSubsystemRefs;
    function FindHookIndexLocked(const Name: string): Integer;
    procedure SortHooksByPriorityLocked;
    procedure InvokeHookInit(var Hook: TEngineExtHookEntry);
    procedure InvokeHookFrame(var Hook: TEngineExtHookEntry; DeltaSec: Single);
    procedure InvokeHookShutdown(var Hook: TEngineExtHookEntry);
    procedure ShutdownAllHooks;
    function GetCrashGuardInstalled: Boolean;
    function GetExternalHookCount: Integer;
  public
    constructor Create;
    destructor Destroy; override;

    { Master Lifecycle }
    function Initialize(const IniFileName: string = ''): Boolean;
    function InitializeWithConfig(const ACfg: TEngineExtHubConfig;
      const IniFileName: string = ''): Boolean;
    procedure Shutdown;

    { Per-Frame Update Loop }
    procedure BeginFrame;
    procedure EndFrame(DeltaSec: Single);

    { Memory-Pressure Watchdog & Auto-Trim }
    function CheckMemoryPressureNow: TMemoryWarningLevel;
    procedure HandleMemoryWarning(const Telemetry: TMemoryTelemetry);
    function TrimAssetCacheForPressure(Level: TMemoryWarningLevel): Int64;

    { External Module Plugin-Hook Registry }
    function RegisterExternalHook(const Name: string;
      OnInit: TEngineExtSimpleInitProc;
      OnFrame: TEngineExtSimpleFrameProc;
      OnShutdown: TEngineExtSimpleShutdownProc): Boolean;
    function RegisterExternalHookEx(const Name: string;
      OnInit: TEngineExtInitProc;
      OnFrame: TEngineExtFrameProc;
      OnShutdown: TEngineExtShutdownProc;
      UserData: Pointer = nil;
      Priority: Integer = 0): Boolean;
    function UnregisterExternalHook(const Name: string): Boolean;
    procedure ClearExternalHooks;
    function HasExternalHook(const Name: string): Boolean;
    function GetExternalHookNames: TEngineExtStringArray;

    { Convenience Bridge Helpers }
    procedure SetWindowFocused(Focused: Boolean; Immediate: Boolean = False);
    procedure SetViewportSize(Width, Height: Integer);
    function VerifyScriptFFI: Boolean;

    { Diagnostics & Single-Glance Telemetry }
    function GetStats: TEngineExtHubStats;
    function FormatStatusSummary: string;

    { Read-only Properties }
    property Initialized: Boolean read FInitialized;
    property InFrame: Boolean read FInFrame;
    property FrameCount: Int64 read FFrameCount;
    property IniFileName: string read FIniFileName;
    property Config: TEngineExtHubConfig read FConfig;

    property DpiAwareness: TDpiAwarenessLevel read FDpiAwareness;
    property Monitors: TDisplayMonitorArray read FMonitors;
    property FramePacer: TFramePacer read FFramePacer;

    property CrashGuardInstalled: Boolean read GetCrashGuardInstalled;
    property LastMemoryTelemetry: TMemoryTelemetry read FLastMemoryTelemetry;
    property MemoryWarningCount: Int64 read FMemoryWarningCount;
    property MemoryTrimCount: Int64 read FMemoryTrimCount;
    property MemoryTrimBytesFreed: Int64 read FMemoryTrimBytesFreed;

    property PerfProfiler: TPerfProfiler read FPerfProfiler;
    property AssetCache: TAssetMemoryCache read FAssetCache;
    property PathfindPool: TPathWorkerPool read FPathfindPool;
    property PathConfig: TPathConfig read FPathConfig;
    property Camera: TModernCameraController read FCamera;
    property Audio: TModernAudioManager read FAudio;
    property HotkeyMap: THotkeyMap read FHotkeyMap;
    property ControlGroups: TControlGroupManager read FControlGroups;
    property IdleWorkerCycler: TIdleWorkerCycler read FIdleWorkerCycler;
    property CameraBookmarks: TCameraBookmarkManager read FCameraBookmarks;
    property DesyncInspector: TDesyncInspector read FDesyncInspector;
    property ModManager: TModManager read FModManager;
    property LastModLoadOrder: TModLoadOrderResult read FLastModLoadOrder;
    property ScriptHandles: TScriptHandleTable read FScriptHandles;
    property ScriptFFIVerified: Boolean read FScriptFFIVerified;
    property ModBridge: TC3ModBridgeServer read FModBridge;

    property ExternalHookCount: Integer read GetExternalHookCount;
    property HookErrorCount: Int64 read FHookErrorCount;
    property LastHookError: string read FLastHookError;
  end;

{ Global Singleton Accessors }
function EngineExt: TEngineExtHub;
function HasEngineExtHub: Boolean;
procedure ShutdownEngineExtHub;

{ Configuration Helpers }
function DefaultEngineExtHubConfig: TEngineExtHubConfig;
procedure SanitizeEngineExtHubConfig(var Cfg: TEngineExtHubConfig);
function LoadEngineExtHubConfigFromIni(const IniFileName: string): TEngineExtHubConfig;
procedure SaveEngineExtHubConfigToIni(const IniFileName: string;
  const Cfg: TEngineExtHubConfig);

{ Built-In Self-Test Suite }
function RunEngineExtHubSelfTest(out Report: string): Boolean; overload;
function RunEngineExtHubSelfTest: Boolean; overload;

implementation

const
  cCRLF = #13#10;

var
  GGlobalHubLock: TCriticalSection = nil;
  GGlobalHub: TEngineExtHub = nil;
  GActiveMemoryWarningHub: TEngineExtHub = nil;

{===============================================================================
  Internal Utilities (Locale-Invariant Float & Safe Helpers)
===============================================================================}

function ParseInvariantFloat(const S: string; DefaultVal: Double): Double;
var
  Trimmed: string;
  Code: Integer;
  Parsed: Double;
begin
  Trimmed := Trim(S);
  if Trimmed = '' then
  begin
    Result := DefaultVal;
    Exit;
  end;
  Val(Trimmed, Parsed, Code);
  if Code = 0 then
    Result := Parsed
  else
    Result := DefaultVal;
end;

function FormatFixed(Value: Double; Decimals: Integer): string;
var
  S: string;
begin
  if Decimals < 0 then
    Decimals := 0
  else if Decimals > 6 then
    Decimals := 6;
  if (Value <> Value) or (Value > 1.0e12) or (Value < -1.0e12) then
    Value := 0.0;
  Str(Value:0:Decimals, S);
  Result := Trim(S);
end;

function ClampInt(Value, MinVal, MaxVal: Integer): Integer;
begin
  if Value < MinVal then
    Result := MinVal
  else if Value > MaxVal then
    Result := MaxVal
  else
    Result := Value;
end;

function BoolToOnOff(B: Boolean): string;
begin
  if B then
    Result := 'ON'
  else
    Result := 'OFF';
end;

function BoolToYesNo(B: Boolean): string;
begin
  if B then
    Result := 'Yes'
  else
    Result := 'No';
end;

function PathAlgorithmToStr(Alg: TPathAlgorithm): string;
begin
  case Alg of
    paAStar: Result := 'A*';
    paJPS:   Result := 'JPS';
  else
    Result := 'Unknown';
  end;
end;

function ReadIniBoolMulti(Ini: TCustomIniFile; const PrimarySec, FallbackSec,
  Key: string; DefaultVal: Boolean): Boolean;
begin
  if (PrimarySec <> '') and Ini.ValueExists(PrimarySec, Key) then
    Result := Ini.ReadBool(PrimarySec, Key, DefaultVal)
  else if (FallbackSec <> '') and Ini.ValueExists(FallbackSec, Key) then
    Result := Ini.ReadBool(FallbackSec, Key, DefaultVal)
  else
    Result := DefaultVal;
end;

function ReadIniIntMulti(Ini: TCustomIniFile; const PrimarySec, FallbackSec,
  Key: string; DefaultVal: Integer): Integer;
begin
  if (PrimarySec <> '') and Ini.ValueExists(PrimarySec, Key) then
    Result := Ini.ReadInteger(PrimarySec, Key, DefaultVal)
  else if (FallbackSec <> '') and Ini.ValueExists(FallbackSec, Key) then
    Result := Ini.ReadInteger(FallbackSec, Key, DefaultVal)
  else
    Result := DefaultVal;
end;

function ReadIniFloatMulti(Ini: TCustomIniFile; const PrimarySec, FallbackSec,
  Key: string; DefaultVal: Double): Double;
begin
  if (PrimarySec <> '') and Ini.ValueExists(PrimarySec, Key) then
    Result := ParseInvariantFloat(Ini.ReadString(PrimarySec, Key, ''), DefaultVal)
  else if (FallbackSec <> '') and Ini.ValueExists(FallbackSec, Key) then
    Result := ParseInvariantFloat(Ini.ReadString(FallbackSec, Key, ''), DefaultVal)
  else
    Result := DefaultVal;
end;

function ReadIniStrMulti(Ini: TCustomIniFile; const PrimarySec, FallbackSec,
  Key, DefaultVal: string): string;
begin
  if (PrimarySec <> '') and Ini.ValueExists(PrimarySec, Key) then
    Result := Ini.ReadString(PrimarySec, Key, DefaultVal)
  else if (FallbackSec <> '') and Ini.ValueExists(FallbackSec, Key) then
    Result := Ini.ReadString(FallbackSec, Key, DefaultVal)
  else
    Result := DefaultVal;
end;

{ Tiny stdcall callback used to verify XScriptWin64FFI trampoline live }
function HubFFISmokeCallback(A, B: Integer): Integer; stdcall;
begin
  Result := A * 100 + B;
end;

{ Global callback bridged from XCrashGuard.SetMemoryWarningCallback }
procedure HubMemoryWarningCallback(const Telemetry: TMemoryTelemetry);
var
  Hub: TEngineExtHub;
begin
  Hub := GActiveMemoryWarningHub;
  if (Hub <> nil) and Hub.Initialized then
  begin
    Hub.FWarningHandledInCallback := True;
    Hub.HandleMemoryWarning(Telemetry);
  end;
end;

{===============================================================================
  Configuration Defaults, Sanitization & INI Persistence
===============================================================================}

function DefaultEngineExtHubConfig: TEngineExtHubConfig;
begin
  { Display & Frame Pacing }
  Result.EnableDpiAwareness := True;
  Result.FramePacerEnabled := False;
  Result.TargetFps := 0.0;
  Result.FramePacerSpinTailMs := DISPLAY_DEFAULT_SPIN_TAIL_MS;
  Result.FramePacerUseHighResTimer := False;

  { CrashGuard & Memory-Pressure Watchdog }
  Result.EnableCrashGuard := True;
  Result.CrashLogDirectory := 'logs';
  Result.CrashWriteMiniDump := True;
  Result.CrashEnableVectoredHandler := True;
  Result.CrashEnableUnhandledFilter := True;
  Result.SoftMemoryWarningMB := 0;     { 0 = arch default }
  Result.CriticalMemoryWarningMB := 0; { 0 = arch default }
  Result.MemoryWatchdogEnabled := True;
  Result.MemoryWatchdogIntervalFrames := cDefaultWatchdogIntervalFrames;
  Result.MemoryTrimSoftTargetPct := cDefaultSoftTrimTargetPct;
  Result.MemoryTrimCriticalTargetPct := cDefaultCriticalTrimTargetPct;

  { Performance Profiler }
  Result.EnablePerfProfiler := True;
  Result.PerfTraceCaptureEnabled := False;
  Result.PerfFrameHistory := PERF_DEFAULT_FRAME_HISTORY;
  Result.PerfTraceCapacity := 4096;
  Result.PerfFrameBudgetMs := PERF_DEFAULT_BUDGET_MS;

  { Core Subsystems }
  Result.EnableAssetCache := True;
  Result.EnablePathfindMT := True;
  Result.PathfindInitialGridCells := 0;
  Result.EnableModernCamera := True;
  Result.AutoUpdateCameraInEndFrame := False;
  Result.EnableModernAudio := True;
  Result.EnableModernInput := True;
  Result.EnableDesyncInspector := True;
  Result.DesyncRingCapacity := cDefaultDesyncRingCapacity;
  Result.EnableModManager := True;
  Result.ModsDirectory := '';
  Result.EnableScriptHandleTable := True;
  Result.ScriptHandleInitialCapacity := SCRIPT_HANDLE_DEFAULT_CAPACITY;
  Result.VerifyScriptFFIOnInit := True;

  { ModBridge (strictly opt-in via [ModBridge] Enabled=true) }
  Result.ModBridgeEnabled := False;
  Result.ModBridgePipeName := C3_BRIDGE_DEFAULT_PIPE;
  Result.ModBridgeControlledPlayerMask := 0;
  Result.ModBridgeMaxCommandsPerSecond := 120;
  Result.ModBridgeMaxCommandsPerTick := 16;
  Result.ModBridgeAllowNetworkCommands := False;
  Result.ModBridgeAllowPausedCommands := False;
  Result.ModBridgeAllowReplayCommands := False;
end;

procedure SanitizeEngineExtHubConfig(var Cfg: TEngineExtHubConfig);
begin
  if Cfg.TargetFps < 0.0 then
    Cfg.TargetFps := 0.0;
  if Cfg.FramePacerSpinTailMs < 0.0 then
    Cfg.FramePacerSpinTailMs := 0.0
  else if Cfg.FramePacerSpinTailMs > 10.0 then
    Cfg.FramePacerSpinTailMs := 10.0;

  if Cfg.CrashLogDirectory = '' then
    Cfg.CrashLogDirectory := 'logs';
  if Cfg.SoftMemoryWarningMB < 0 then
    Cfg.SoftMemoryWarningMB := 0;
  if Cfg.CriticalMemoryWarningMB < 0 then
    Cfg.CriticalMemoryWarningMB := 0;
  if (Cfg.SoftMemoryWarningMB > 0) and (Cfg.CriticalMemoryWarningMB > 0) and
     (Cfg.CriticalMemoryWarningMB < Cfg.SoftMemoryWarningMB) then
    Cfg.CriticalMemoryWarningMB := Cfg.SoftMemoryWarningMB;

  if Cfg.MemoryWatchdogIntervalFrames < 1 then
    Cfg.MemoryWatchdogIntervalFrames := 1;
  Cfg.MemoryTrimSoftTargetPct := ClampInt(Cfg.MemoryTrimSoftTargetPct, 0, 95);
  Cfg.MemoryTrimCriticalTargetPct := ClampInt(Cfg.MemoryTrimCriticalTargetPct, 0, 95);
  if Cfg.MemoryTrimCriticalTargetPct > Cfg.MemoryTrimSoftTargetPct then
    Cfg.MemoryTrimCriticalTargetPct := Cfg.MemoryTrimSoftTargetPct;

  if Cfg.PerfFrameHistory < 16 then
    Cfg.PerfFrameHistory := 16;
  if Cfg.PerfTraceCapacity < 64 then
    Cfg.PerfTraceCapacity := 64;
  if Cfg.PerfFrameBudgetMs <= 0.1 then
    Cfg.PerfFrameBudgetMs := PERF_DEFAULT_BUDGET_MS;

  if Cfg.PathfindInitialGridCells < 0 then
    Cfg.PathfindInitialGridCells := 0;
  if Cfg.DesyncRingCapacity < 16 then
    Cfg.DesyncRingCapacity := 16;
  if Cfg.ScriptHandleInitialCapacity < SCRIPT_HANDLE_MIN_CAPACITY then
    Cfg.ScriptHandleInitialCapacity := SCRIPT_HANDLE_MIN_CAPACITY;

  if Trim(string(Cfg.ModBridgePipeName)) = '' then
    Cfg.ModBridgePipeName := C3_BRIDGE_DEFAULT_PIPE;
  if Cfg.ModBridgeMaxCommandsPerSecond < 1 then
    Cfg.ModBridgeMaxCommandsPerSecond := 120;
  if Cfg.ModBridgeMaxCommandsPerTick < 1 then
    Cfg.ModBridgeMaxCommandsPerTick := 16;
end;

function LoadEngineExtHubConfigFromIni(const IniFileName: string): TEngineExtHubConfig;
var
  Ini: TIniFile;
  MaskInt: Integer;
begin
  Result := DefaultEngineExtHubConfig;
  if (IniFileName = '') or (not FileExists(IniFileName)) then
  begin
    SanitizeEngineExtHubConfig(Result);
    Exit;
  end;

  Ini := TIniFile.Create(IniFileName);
  try
    { Display & Frame Pacing }
    Result.EnableDpiAwareness := ReadIniBoolMulti(Ini,
      cEngineExtDisplayIniSection, cEngineExtIniSection,
      'EnableDpiAwareness', Result.EnableDpiAwareness);
    Result.TargetFps := ReadIniFloatMulti(Ini,
      cEngineExtDisplayIniSection, cEngineExtIniSection,
      'TargetFps', Result.TargetFps);
    if Result.TargetFps <= 0.0 then
      Result.TargetFps := ReadIniFloatMulti(Ini,
        cEngineExtDisplayIniSection, cEngineExtIniSection,
        'MaxFps', Result.TargetFps);
    Result.FramePacerEnabled := ReadIniBoolMulti(Ini,
      cEngineExtDisplayIniSection, cEngineExtIniSection,
      'FramePacerEnabled', Result.TargetFps > 0.0);
    Result.FramePacerSpinTailMs := ReadIniFloatMulti(Ini,
      cEngineExtDisplayIniSection, cEngineExtIniSection,
      'SpinTailMs', Result.FramePacerSpinTailMs);
    Result.FramePacerUseHighResTimer := ReadIniBoolMulti(Ini,
      cEngineExtDisplayIniSection, cEngineExtIniSection,
      'UseHighResTimer', Result.FramePacerEnabled);

    { CrashGuard & Memory-Pressure Watchdog }
    Result.EnableCrashGuard := ReadIniBoolMulti(Ini,
      cEngineExtCrashGuardIniSection, cEngineExtIniSection,
      'EnableCrashGuard',
      Ini.ReadBool(cEngineExtCrashGuardIniSection, 'Enabled', Result.EnableCrashGuard));
    Result.CrashLogDirectory := ReadIniStrMulti(Ini,
      cEngineExtCrashGuardIniSection, cEngineExtIniSection,
      'LogDirectory',
      Ini.ReadString(cEngineExtIniSection, 'CrashLogDirectory', Result.CrashLogDirectory));
    Result.CrashWriteMiniDump := ReadIniBoolMulti(Ini,
      cEngineExtCrashGuardIniSection, cEngineExtIniSection,
      'WriteMiniDump', Result.CrashWriteMiniDump);
    Result.CrashEnableVectoredHandler := ReadIniBoolMulti(Ini,
      cEngineExtCrashGuardIniSection, cEngineExtIniSection,
      'EnableVectoredHandler', Result.CrashEnableVectoredHandler);
    Result.CrashEnableUnhandledFilter := ReadIniBoolMulti(Ini,
      cEngineExtCrashGuardIniSection, cEngineExtIniSection,
      'EnableUnhandledFilter', Result.CrashEnableUnhandledFilter);
    Result.SoftMemoryWarningMB := ReadIniIntMulti(Ini,
      cEngineExtCrashGuardIniSection, cEngineExtIniSection,
      'SoftMemoryWarningMB', Result.SoftMemoryWarningMB);
    Result.CriticalMemoryWarningMB := ReadIniIntMulti(Ini,
      cEngineExtCrashGuardIniSection, cEngineExtIniSection,
      'CriticalMemoryWarningMB', Result.CriticalMemoryWarningMB);

    Result.MemoryWatchdogEnabled := Ini.ReadBool(cEngineExtIniSection,
      'MemoryWatchdogEnabled', Result.MemoryWatchdogEnabled);
    Result.MemoryWatchdogIntervalFrames := Ini.ReadInteger(cEngineExtIniSection,
      'MemoryWatchdogIntervalFrames', Result.MemoryWatchdogIntervalFrames);
    Result.MemoryTrimSoftTargetPct := Ini.ReadInteger(cEngineExtIniSection,
      'MemoryTrimSoftTargetPct', Result.MemoryTrimSoftTargetPct);
    Result.MemoryTrimCriticalTargetPct := Ini.ReadInteger(cEngineExtIniSection,
      'MemoryTrimCriticalTargetPct', Result.MemoryTrimCriticalTargetPct);

    { Performance Profiler }
    Result.EnablePerfProfiler := Ini.ReadBool(cEngineExtIniSection,
      'EnablePerfProfiler', Result.EnablePerfProfiler);
    Result.PerfTraceCaptureEnabled := Ini.ReadBool(cEngineExtIniSection,
      'PerfTraceCaptureEnabled', Result.PerfTraceCaptureEnabled);
    Result.PerfFrameHistory := Ini.ReadInteger(cEngineExtIniSection,
      'PerfFrameHistory', Result.PerfFrameHistory);
    Result.PerfTraceCapacity := Ini.ReadInteger(cEngineExtIniSection,
      'PerfTraceCapacity', Result.PerfTraceCapacity);
    Result.PerfFrameBudgetMs := ParseInvariantFloat(
      Ini.ReadString(cEngineExtIniSection, 'PerfFrameBudgetMs', ''),
      Result.PerfFrameBudgetMs);

    { Core Subsystem Toggles }
    Result.EnableAssetCache := Ini.ReadBool(cEngineExtIniSection,
      'EnableAssetCache', Result.EnableAssetCache);
    Result.EnablePathfindMT := Ini.ReadBool(cEngineExtIniSection,
      'EnablePathfindMT', Result.EnablePathfindMT);
    Result.PathfindInitialGridCells := Ini.ReadInteger(cEngineExtIniSection,
      'PathfindInitialGridCells', Result.PathfindInitialGridCells);
    Result.EnableModernCamera := Ini.ReadBool(cEngineExtIniSection,
      'EnableModernCamera', Result.EnableModernCamera);
    Result.AutoUpdateCameraInEndFrame := Ini.ReadBool(cEngineExtIniSection,
      'AutoUpdateCameraInEndFrame', Result.AutoUpdateCameraInEndFrame);
    Result.EnableModernAudio := Ini.ReadBool(cEngineExtIniSection,
      'EnableModernAudio', Result.EnableModernAudio);
    Result.EnableModernInput := Ini.ReadBool(cEngineExtIniSection,
      'EnableModernInput', Result.EnableModernInput);
    Result.EnableDesyncInspector := Ini.ReadBool(cEngineExtIniSection,
      'EnableDesyncInspector', Result.EnableDesyncInspector);
    Result.DesyncRingCapacity := Ini.ReadInteger(cEngineExtIniSection,
      'DesyncRingCapacity', Result.DesyncRingCapacity);
    Result.EnableModManager := Ini.ReadBool(cEngineExtIniSection,
      'EnableModManager', Result.EnableModManager);
    Result.ModsDirectory := Ini.ReadString(cEngineExtIniSection,
      'ModsDirectory', Result.ModsDirectory);
    Result.EnableScriptHandleTable := Ini.ReadBool(cEngineExtIniSection,
      'EnableScriptHandleTable', Result.EnableScriptHandleTable);
    Result.ScriptHandleInitialCapacity := LongWord(ClampInt(
      Ini.ReadInteger(cEngineExtIniSection, 'ScriptHandleInitialCapacity',
        Integer(Result.ScriptHandleInitialCapacity)),
      Integer(SCRIPT_HANDLE_MIN_CAPACITY), Integer(SCRIPT_HANDLE_MAX_SLOTS)));
    Result.VerifyScriptFFIOnInit := Ini.ReadBool(cEngineExtIniSection,
      'VerifyScriptFFIOnInit', Result.VerifyScriptFFIOnInit);

    { [ModBridge] }
    Result.ModBridgeEnabled := Ini.ReadBool(cEngineExtModBridgeIniSection,
      'Enabled', Result.ModBridgeEnabled);
    Result.ModBridgePipeName := AnsiString(Ini.ReadString(cEngineExtModBridgeIniSection,
      'PipeName', string(Result.ModBridgePipeName)));
    MaskInt := Ini.ReadInteger(cEngineExtModBridgeIniSection,
      'ControlledPlayerMask', Integer(Result.ModBridgeControlledPlayerMask));
    if MaskInt < 0 then
      MaskInt := 0;
    Result.ModBridgeControlledPlayerMask := LongWord(MaskInt);
    Result.ModBridgeMaxCommandsPerSecond := Ini.ReadInteger(cEngineExtModBridgeIniSection,
      'MaxCommandsPerSecond', Result.ModBridgeMaxCommandsPerSecond);
    Result.ModBridgeMaxCommandsPerTick := Ini.ReadInteger(cEngineExtModBridgeIniSection,
      'MaxCommandsPerTick', Result.ModBridgeMaxCommandsPerTick);
    Result.ModBridgeAllowNetworkCommands := Ini.ReadBool(cEngineExtModBridgeIniSection,
      'AllowNetworkCommands', Result.ModBridgeAllowNetworkCommands);
    Result.ModBridgeAllowPausedCommands := Ini.ReadBool(cEngineExtModBridgeIniSection,
      'AllowPausedCommands', Result.ModBridgeAllowPausedCommands);
    Result.ModBridgeAllowReplayCommands := Ini.ReadBool(cEngineExtModBridgeIniSection,
      'AllowReplayCommands', Result.ModBridgeAllowReplayCommands);
  finally
    Ini.Free;
  end;

  SanitizeEngineExtHubConfig(Result);
end;

procedure SaveEngineExtHubConfigToIni(const IniFileName: string;
  const Cfg: TEngineExtHubConfig);
var
  Ini: TIniFile;
  Clean: TEngineExtHubConfig;
begin
  if IniFileName = '' then
    Exit;

  Clean := Cfg;
  SanitizeEngineExtHubConfig(Clean);

  Ini := TIniFile.Create(IniFileName);
  try
    Ini.WriteBool(cEngineExtIniSection, 'MemoryWatchdogEnabled', Clean.MemoryWatchdogEnabled);
    Ini.WriteInteger(cEngineExtIniSection, 'MemoryWatchdogIntervalFrames', Clean.MemoryWatchdogIntervalFrames);
    Ini.WriteInteger(cEngineExtIniSection, 'MemoryTrimSoftTargetPct', Clean.MemoryTrimSoftTargetPct);
    Ini.WriteInteger(cEngineExtIniSection, 'MemoryTrimCriticalTargetPct', Clean.MemoryTrimCriticalTargetPct);
    Ini.WriteBool(cEngineExtIniSection, 'EnablePerfProfiler', Clean.EnablePerfProfiler);
    Ini.WriteBool(cEngineExtIniSection, 'PerfTraceCaptureEnabled', Clean.PerfTraceCaptureEnabled);
    Ini.WriteInteger(cEngineExtIniSection, 'PerfFrameHistory', Clean.PerfFrameHistory);
    Ini.WriteInteger(cEngineExtIniSection, 'PerfTraceCapacity', Clean.PerfTraceCapacity);
    Ini.WriteString(cEngineExtIniSection, 'PerfFrameBudgetMs', FormatFixed(Clean.PerfFrameBudgetMs, 4));
    Ini.WriteBool(cEngineExtIniSection, 'EnableAssetCache', Clean.EnableAssetCache);
    Ini.WriteBool(cEngineExtIniSection, 'EnablePathfindMT', Clean.EnablePathfindMT);
    Ini.WriteBool(cEngineExtIniSection, 'EnableModernCamera', Clean.EnableModernCamera);
    Ini.WriteBool(cEngineExtIniSection, 'AutoUpdateCameraInEndFrame', Clean.AutoUpdateCameraInEndFrame);
    Ini.WriteBool(cEngineExtIniSection, 'EnableModernAudio', Clean.EnableModernAudio);
    Ini.WriteBool(cEngineExtIniSection, 'EnableModernInput', Clean.EnableModernInput);
    Ini.WriteBool(cEngineExtIniSection, 'EnableDesyncInspector', Clean.EnableDesyncInspector);
    Ini.WriteInteger(cEngineExtIniSection, 'DesyncRingCapacity', Clean.DesyncRingCapacity);
    Ini.WriteBool(cEngineExtIniSection, 'EnableModManager', Clean.EnableModManager);
    Ini.WriteString(cEngineExtIniSection, 'ModsDirectory', Clean.ModsDirectory);
    Ini.WriteBool(cEngineExtIniSection, 'EnableScriptHandleTable', Clean.EnableScriptHandleTable);
    Ini.WriteInteger(cEngineExtIniSection, 'ScriptHandleInitialCapacity', Integer(Clean.ScriptHandleInitialCapacity));
    Ini.WriteBool(cEngineExtIniSection, 'VerifyScriptFFIOnInit', Clean.VerifyScriptFFIOnInit);

    Ini.WriteBool(cEngineExtDisplayIniSection, 'EnableDpiAwareness', Clean.EnableDpiAwareness);
    Ini.WriteBool(cEngineExtDisplayIniSection, 'FramePacerEnabled', Clean.FramePacerEnabled);
    Ini.WriteString(cEngineExtDisplayIniSection, 'TargetFps', FormatFixed(Clean.TargetFps, 2));
    Ini.WriteString(cEngineExtDisplayIniSection, 'SpinTailMs', FormatFixed(Clean.FramePacerSpinTailMs, 2));
    Ini.WriteBool(cEngineExtDisplayIniSection, 'UseHighResTimer', Clean.FramePacerUseHighResTimer);

    Ini.WriteBool(cEngineExtCrashGuardIniSection, 'Enabled', Clean.EnableCrashGuard);
    Ini.WriteString(cEngineExtCrashGuardIniSection, 'LogDirectory', Clean.CrashLogDirectory);
    Ini.WriteBool(cEngineExtCrashGuardIniSection, 'WriteMiniDump', Clean.CrashWriteMiniDump);
    Ini.WriteBool(cEngineExtCrashGuardIniSection, 'EnableVectoredHandler', Clean.CrashEnableVectoredHandler);
    Ini.WriteBool(cEngineExtCrashGuardIniSection, 'EnableUnhandledFilter', Clean.CrashEnableUnhandledFilter);
    Ini.WriteInteger(cEngineExtCrashGuardIniSection, 'SoftMemoryWarningMB', Clean.SoftMemoryWarningMB);
    Ini.WriteInteger(cEngineExtCrashGuardIniSection, 'CriticalMemoryWarningMB', Clean.CriticalMemoryWarningMB);

    Ini.WriteBool(cEngineExtModBridgeIniSection, 'Enabled', Clean.ModBridgeEnabled);
    Ini.WriteString(cEngineExtModBridgeIniSection, 'PipeName', string(Clean.ModBridgePipeName));
    Ini.WriteInteger(cEngineExtModBridgeIniSection, 'ControlledPlayerMask', Integer(Clean.ModBridgeControlledPlayerMask));
    Ini.WriteInteger(cEngineExtModBridgeIniSection, 'MaxCommandsPerSecond', Clean.ModBridgeMaxCommandsPerSecond);
    Ini.WriteInteger(cEngineExtModBridgeIniSection, 'MaxCommandsPerTick', Clean.ModBridgeMaxCommandsPerTick);
    Ini.WriteBool(cEngineExtModBridgeIniSection, 'AllowNetworkCommands', Clean.ModBridgeAllowNetworkCommands);
    Ini.WriteBool(cEngineExtModBridgeIniSection, 'AllowPausedCommands', Clean.ModBridgeAllowPausedCommands);
    Ini.WriteBool(cEngineExtModBridgeIniSection, 'AllowReplayCommands', Clean.ModBridgeAllowReplayCommands);
  finally
    Ini.Free;
  end;
end;

{===============================================================================
  TEngineExtHub Implementation
===============================================================================}

constructor TEngineExtHub.Create;
begin
  inherited Create;
  FHookLock := TCriticalSection.Create;
  FConfig := DefaultEngineExtHubConfig;
  FHubZoneId := PERF_ZONE_INVALID;
  FRamWorkingSetCounterId := -1;
  FCacheUsedMBCounterId := -1;
  FDpiAwareness := dalUnaware;
  ClearSubsystemRefs;
end;

destructor TEngineExtHub.Destroy;
begin
  Shutdown;
  ClearExternalHooks;
  FreeAndNil(FHookLock);
  inherited Destroy;
end;

procedure TEngineExtHub.ClearSubsystemRefs;
begin
  FFramePacer := nil;
  FPerfProfiler := nil;
  FAssetCache := nil;
  FPathfindPool := nil;
  FCamera := nil;
  FAudio := nil;
  FHotkeyMap := nil;
  FControlGroups := nil;
  FIdleWorkerCycler := nil;
  FCameraBookmarks := nil;
  FDesyncInspector := nil;
  FModManager := nil;
  FScriptHandles := nil;
  FModBridge := nil;
  FMonitors := nil;
  FScriptFFIVerified := False;
  FCrashGuardOwnedByHub := False;
  FHubZoneId := PERF_ZONE_INVALID;
  FRamWorkingSetCounterId := -1;
  FCacheUsedMBCounterId := -1;
end;

function TEngineExtHub.Initialize(const IniFileName: string): Boolean;
var
  Cfg: TEngineExtHubConfig;
begin
  Cfg := LoadEngineExtHubConfigFromIni(IniFileName);
  Result := InitializeWithConfig(Cfg, IniFileName);
end;

function TEngineExtHub.InitializeWithConfig(const ACfg: TEngineExtHubConfig;
  const IniFileName: string): Boolean;
var
  CrashCfg: TCrashGuardConfig;
  CacheCfg: TAssetCacheConfig;
  CamCfg: TModernCameraConfig;
  AudioCfg: TModernAudioConfig;
  BridgeGuard: TC3BridgeGuardConfig;
  I: Integer;
  PrimaryIdx: Integer;
  HasIni: Boolean;
begin
  if FInitialized then
    Shutdown;

  FConfig := ACfg;
  SanitizeEngineExtHubConfig(FConfig);
  FIniFileName := IniFileName;
  HasIni := (IniFileName <> '') and FileExists(IniFileName);

  FFrameCount := 0;
  FInFrame := False;
  FMemoryWarningCount := 0;
  FMemoryTrimCount := 0;
  FMemoryTrimBytesFreed := 0;
  FHookErrorCount := 0;
  FLastHookError := '';
  FillChar(FLastMemoryTelemetry, SizeOf(FLastMemoryTelemetry), 0);
  FLastModLoadOrder.Success := False;
  FLastModLoadOrder.OrderedIndices := nil;
  FLastModLoadOrder.OrderedIds := nil;
  FLastModLoadOrder.CycleModIds := nil;
  FLastModLoadOrder.Diagnostics := nil;

  try
    { 1. Display, DPI Awareness & Frame Pacer (XDisplayModern) }
    if FConfig.EnableDpiAwareness then
      FDpiAwareness := EnableModernDpiAwareness
    else
      FDpiAwareness := GetCurrentDpiAwareness;

    FMonitors := EnumDisplayMonitorsInfo;
    FFramePacer := TFramePacer.Create(
      FConfig.TargetFps,
      FConfig.FramePacerSpinTailMs,
      FConfig.FramePacerEnabled and FConfig.FramePacerUseHighResTimer
    );

    { 2. Crash & 64-bit Memory Guard (XCrashGuard) }
    if FConfig.EnableCrashGuard then
    begin
      CrashCfg := DefaultCrashGuardConfig;
      CrashCfg.LogDirectory := FConfig.CrashLogDirectory;
      CrashCfg.WriteMiniDump := FConfig.CrashWriteMiniDump;
      CrashCfg.EnableVectoredHandler := FConfig.CrashEnableVectoredHandler;
      CrashCfg.EnableUnhandledFilter := FConfig.CrashEnableUnhandledFilter;
      if FConfig.SoftMemoryWarningMB > 0 then
        CrashCfg.SoftMemoryWarningBytes :=
          THubUInt64(FConfig.SoftMemoryWarningMB) * 1024 * 1024;
      if FConfig.CriticalMemoryWarningMB > 0 then
        CrashCfg.CriticalMemoryWarningBytes :=
          THubUInt64(FConfig.CriticalMemoryWarningMB) * 1024 * 1024;

      if not IsCrashGuardInstalled then
      begin
        FCrashGuardOwnedByHub := InstallCrashGuard(CrashCfg);
      end
      else
      begin
        FCrashGuardOwnedByHub := False;
        if (FConfig.SoftMemoryWarningMB > 0) or (FConfig.CriticalMemoryWarningMB > 0) then
          SetMemoryWarningThresholds(
            CrashCfg.SoftMemoryWarningBytes,
            CrashCfg.CriticalMemoryWarningBytes
          );
      end;

      GActiveMemoryWarningHub := Self;
      SetMemoryWarningCallback(HubMemoryWarningCallback);
    end;
    FLastMemoryTelemetry := GetMemoryTelemetry;

    { 3. Hierarchical Performance Profiler (XPerfProfiler) }
    FPerfProfiler := TPerfProfiler.Create(
      FConfig.PerfFrameHistory,
      FConfig.PerfTraceCapacity
    );
    FPerfProfiler.Enabled := FConfig.EnablePerfProfiler;
    FPerfProfiler.TraceCaptureEnabled := FConfig.PerfTraceCaptureEnabled;
    FPerfProfiler.FrameBudgetMs := FConfig.PerfFrameBudgetMs;
    FHubZoneId := FPerfProfiler.RegisterCustomZone('EngineExtHub', 'engine_ext');
    FRamWorkingSetCounterId := FPerfProfiler.RegisterCounter('WorkingSetMB');
    FCacheUsedMBCounterId := FPerfProfiler.RegisterCounter('AssetCacheMB');

    { 4. 64-bit LRU Asset & VFS Memory Cache (XAssetCache) }
    if HasIni then
      CacheCfg := LoadAssetCacheConfigFromIni(AnsiString(IniFileName))
    else
      CacheCfg := DefaultAssetCacheConfig;
    if not FConfig.EnableAssetCache then
      CacheCfg.Enabled := False;
    FAssetCache := TAssetMemoryCache.Create(CacheCfg);

    { 5. Multi-Threaded Deterministic Pathfinding Pool (XPathfindMT) }
    if HasIni then
      FPathConfig := LoadPathfindConfigFromIni(IniFileName)
    else
      FPathConfig := DefaultPathConfig;
    if FConfig.EnablePathfindMT then
      FPathfindPool := TPathWorkerPool.Create(
        FPathConfig.ThreadCount,
        FConfig.PathfindInitialGridCells
      );

    { 6. Modern RTS Camera Controller (XCameraModern) }
    if FConfig.EnableModernCamera then
    begin
      if HasIni then
        LoadModernCameraConfig(IniFileName, CamCfg)
      else
        CamCfg := DefaultModernCameraConfig;
      FCamera := TModernCameraController.CreateWithConfig(CamCfg);
      if Length(FMonitors) > 0 then
      begin
        PrimaryIdx := 0;
        for I := 0 to Length(FMonitors) - 1 do
          if FMonitors[I].IsPrimary then
          begin
            PrimaryIdx := I;
            Break;
          end;
        if (FMonitors[PrimaryIdx].Width > 0) and (FMonitors[PrimaryIdx].Height > 0) then
          FCamera.SetViewportSize(FMonitors[PrimaryIdx].Width, FMonitors[PrimaryIdx].Height);
      end;
    end;

    { 7. Modern OpenAL Soft Audio Manager & Mixer (XAudioModern) }
    if FConfig.EnableModernAudio then
    begin
      if HasIni then
        LoadModernAudioConfig(AnsiString(IniFileName), AudioCfg)
      else
        AudioCfg := DefaultModernAudioConfig;
      FAudio := TModernAudioManager.CreateWithConfig(AudioCfg);
    end;

    { 8. Modern RTS Input: Hotkeys, Control Groups, Idle Worker Cycler, Bookmarks }
    if FConfig.EnableModernInput then
    begin
      FHotkeyMap := THotkeyMap.Create(hpClassic);
      if HasIni then
        FHotkeyMap.LoadFromFile(AnsiString(IniFileName));
      FControlGroups := TControlGroupManager.Create(FHotkeyMap.DoubleTapWindowMs);
      FIdleWorkerCycler := TIdleWorkerCycler.Create;
      FCameraBookmarks := TCameraBookmarkManager.Create;
    end;

    { 9. Multiplayer & Replay Desync Inspector (XDesyncInspector) }
    if FConfig.EnableDesyncInspector then
    begin
      FDesyncInspector := TDesyncInspector.Create(FConfig.DesyncRingCapacity);
      FDesyncInspector.SetSessionMetadata(DefaultDesyncSessionMetadata);
    end;

    { 10. Modern Mod Manager (XModManager) }
    if FConfig.EnableModManager then
    begin
      FModManager := TModManager.Create(DefaultEngineVersion);
      if (FConfig.ModsDirectory <> '') and DirectoryExists(FConfig.ModsDirectory) then
      begin
        FModManager.DiscoverModsInDirectory(AnsiString(FConfig.ModsDirectory));
        FLastModLoadOrder := FModManager.ResolveLoadOrder;
      end
      else
        FLastModLoadOrder.Success := True;
    end;

    { 11. Win64 31-bit Script Handle Table (XScriptHandleTable) }
    if FConfig.EnableScriptHandleTable then
      FScriptHandles := TScriptHandleTable.Create(
        FConfig.ScriptHandleInitialCapacity,
        True
      );

    { 12. Win64 Script Host Callback FFI Verification (XScriptWin64FFI) }
    if FConfig.VerifyScriptFFIOnInit then
      FScriptFFIVerified := VerifyScriptFFI
    else
      FScriptFFIVerified := False;

    { 13. Optional External AI & Native Mod Bridge Server (XModBridgeAPI) }
    if FConfig.ModBridgeEnabled then
    begin
      FModBridge := TC3ModBridgeServer.Create(FConfig.ModBridgePipeName);
      C3BridgeDefaultGuardConfig(BridgeGuard);
      BridgeGuard.ControlledPlayerMask := FConfig.ModBridgeControlledPlayerMask;
      BridgeGuard.MaxCommandsPerSecond := FConfig.ModBridgeMaxCommandsPerSecond;
      BridgeGuard.MaxCommandsPerTick := FConfig.ModBridgeMaxCommandsPerTick;
      BridgeGuard.AllowNetworkCommands := FConfig.ModBridgeAllowNetworkCommands;
      BridgeGuard.AllowPausedCommands := FConfig.ModBridgeAllowPausedCommands;
      BridgeGuard.AllowReplayCommands := FConfig.ModBridgeAllowReplayCommands;
      FModBridge.SetGuardConfig(BridgeGuard);
      FModBridge.Start;
    end;

    FInitialized := True;

    { 14. Initialize Registered External Plugin Hooks in Priority/Registration Order }
    FHookLock.Enter;
    try
      SortHooksByPriorityLocked;
      for I := 0 to Length(FHooks) - 1 do
        InvokeHookInit(FHooks[I]);
    finally
      FHookLock.Leave;
    end;

    Result := True;
  except
    Shutdown;
    raise;
  end;
end;

procedure TEngineExtHub.Shutdown;
begin
  { Reverse-order teardown of all hooks and 13 built-in subsystems }
  ShutdownAllHooks;

  { 13. ModBridge }
  if FModBridge <> nil then
  begin
    FModBridge.Stop;
    FreeAndNil(FModBridge);
  end;

  { 12. Script FFI }
  FScriptFFIVerified := False;

  { 11. Script Handle Table }
  FreeAndNil(FScriptHandles);

  { 10. Mod Manager }
  FreeAndNil(FModManager);
  FLastModLoadOrder.Success := False;
  FLastModLoadOrder.OrderedIndices := nil;
  FLastModLoadOrder.OrderedIds := nil;
  FLastModLoadOrder.CycleModIds := nil;
  FLastModLoadOrder.Diagnostics := nil;

  { 9. Desync Inspector }
  FreeAndNil(FDesyncInspector);

  { 8. Modern Input }
  FreeAndNil(FCameraBookmarks);
  FreeAndNil(FIdleWorkerCycler);
  FreeAndNil(FControlGroups);
  FreeAndNil(FHotkeyMap);

  { 7. Modern Audio }
  FreeAndNil(FAudio);

  { 6. Modern Camera }
  FreeAndNil(FCamera);

  { 5. Multithreaded Pathfinding Pool }
  FreeAndNil(FPathfindPool);

  { 4. Asset Cache }
  FreeAndNil(FAssetCache);

  { 3. Performance Profiler }
  FreeAndNil(FPerfProfiler);
  FHubZoneId := PERF_ZONE_INVALID;
  FRamWorkingSetCounterId := -1;
  FCacheUsedMBCounterId := -1;

  { 2. CrashGuard }
  if GActiveMemoryWarningHub = Self then
  begin
    SetMemoryWarningCallback(nil);
    GActiveMemoryWarningHub := nil;
  end;
  if FCrashGuardOwnedByHub then
  begin
    UninstallCrashGuard;
    FCrashGuardOwnedByHub := False;
  end;

  { 1. Display / FramePacer }
  FreeAndNil(FFramePacer);
  FMonitors := nil;

  FInitialized := False;
  FInFrame := False;
end;

procedure TEngineExtHub.BeginFrame;
begin
  if not FInitialized then
    Exit;

  if (FPerfProfiler <> nil) and FPerfProfiler.Enabled then
    FPerfProfiler.BeginFrame;

  if (FFramePacer <> nil) and FConfig.FramePacerEnabled and
     (FFramePacer.TargetFps > 0.0) then
    FFramePacer.BeginFrame;

  FInFrame := True;
end;

procedure TEngineExtHub.EndFrame(DeltaSec: Single);
var
  ClampedDt: Single;
  Interval: Integer;
  I: Integer;
  WorkingSetMB, CacheUsedMB: Double;
begin
  if not FInitialized then
    Exit;

  if DeltaSec < 0.0 then
    ClampedDt := 0.0
  else
    ClampedDt := DeltaSec;

  Inc(FFrameCount);

  if (FPerfProfiler <> nil) and FPerfProfiler.Enabled and (FHubZoneId >= 0) then
    FPerfProfiler.BeginZone(FHubZoneId);

  { 1. Audio mixer fade ramps, focus mute/ducking & voice expiration }
  if FAudio <> nil then
  begin
    if (FPerfProfiler <> nil) and FPerfProfiler.Enabled then
      FPerfProfiler.BeginZone(PERF_ZONE_AUDIO);
    try
      FAudio.Update(ClampedDt);
    finally
      if (FPerfProfiler <> nil) and FPerfProfiler.Enabled then
        FPerfProfiler.EndZone(PERF_ZONE_AUDIO);
    end;
  end;

  { 2. Optional automatic Modern Camera smoothing update }
  if (FCamera <> nil) and FCamera.Config.Enabled and FConfig.AutoUpdateCameraInEndFrame then
    FCamera.Update(ClampedDt);

  { 3. Memory-pressure watchdog (auto-trims XAssetCache on soft/critical warning) }
  if FConfig.MemoryWatchdogEnabled then
  begin
    Interval := FConfig.MemoryWatchdogIntervalFrames;
    if Interval < 1 then
      Interval := 1;
    if (Interval = 1) or ((FFrameCount mod Interval) = 0) then
    begin
      CheckMemoryPressureNow;
      if (FPerfProfiler <> nil) and FPerfProfiler.Enabled then
      begin
        if FRamWorkingSetCounterId >= 0 then
        begin
          WorkingSetMB := (FLastMemoryTelemetry.WorkingSetBytes * 1.0) / (1024.0 * 1024.0);
          FPerfProfiler.RecordCounter(FRamWorkingSetCounterId, WorkingSetMB);
        end;
        if (FCacheUsedMBCounterId >= 0) and (FAssetCache <> nil) then
        begin
          CacheUsedMB := (FAssetCache.UsedBytes * 1.0) / (1024.0 * 1024.0);
          FPerfProfiler.RecordCounter(FCacheUsedMBCounterId, CacheUsedMB);
        end;
      end;
    end;
  end;

  { 4. External plugin hooks OnFrame }
  FHookLock.Enter;
  try
    for I := 0 to Length(FHooks) - 1 do
    begin
      if FHooks[I].Initialized then
        InvokeHookFrame(FHooks[I], ClampedDt);
    end;
  finally
    FHookLock.Leave;
  end;

  if (FPerfProfiler <> nil) and FPerfProfiler.Enabled and (FHubZoneId >= 0) then
    FPerfProfiler.EndZone(FHubZoneId);

  { 5. Hybrid Frame Pacer (XDisplayModern) }
  if (FFramePacer <> nil) and FConfig.FramePacerEnabled and
     (FFramePacer.TargetFps > 0.0) then
  begin
    if (FPerfProfiler <> nil) and FPerfProfiler.Enabled then
      FPerfProfiler.BeginZone(PERF_ZONE_PRESENT);
    try
      FFramePacer.WaitForNextFrame;
    finally
      if (FPerfProfiler <> nil) and FPerfProfiler.Enabled then
        FPerfProfiler.EndZone(PERF_ZONE_PRESENT);
    end;
  end;

  { 6. Close Profiler Frame }
  if (FPerfProfiler <> nil) and FPerfProfiler.Enabled then
    FPerfProfiler.EndFrame;

  FInFrame := False;
end;

function TEngineExtHub.CheckMemoryPressureNow: TMemoryWarningLevel;
var
  Telemetry: TMemoryTelemetry;
begin
  FWarningHandledInCallback := False;
  Result := CheckMemoryPressure(Telemetry);
  FLastMemoryTelemetry := Telemetry;

  { If another hub owns the global XCrashGuard callback (or CrashGuard was
    not installed by this hub), still handle memory-pressure trimming locally }
  if (Result <> mwlNormal) and (not FWarningHandledInCallback) then
    HandleMemoryWarning(Telemetry);
end;

procedure TEngineExtHub.HandleMemoryWarning(const Telemetry: TMemoryTelemetry);
begin
  FLastMemoryTelemetry := Telemetry;
  if Telemetry.WarningLevel = mwlNormal then
    Exit;

  Inc(FMemoryWarningCount);
  TrimAssetCacheForPressure(Telemetry.WarningLevel);
end;

function TEngineExtHub.TrimAssetCacheForPressure(Level: TMemoryWarningLevel): Int64;
var
  UsedBytes, PinnedBytes, UnpinnedBytes, TargetPct, TargetBytes: Int64;
begin
  Result := 0;
  if (FAssetCache = nil) or (Level = mwlNormal) then
    Exit;

  UsedBytes := FAssetCache.UsedBytes;
  PinnedBytes := FAssetCache.PinnedBytes;
  if UsedBytes <= PinnedBytes then
    Exit;

  UnpinnedBytes := UsedBytes - PinnedBytes;
  if Level = mwlCritical then
    TargetPct := FConfig.MemoryTrimCriticalTargetPct
  else
    TargetPct := FConfig.MemoryTrimSoftTargetPct;

  { Trim unpinned working memory down to TargetPct%, preserving all pinned assets }
  TargetBytes := PinnedBytes + ((UnpinnedBytes * Int64(TargetPct)) div 100);
  if TargetBytes >= UsedBytes then
    TargetBytes := PinnedBytes;

  Result := FAssetCache.TrimToBytes(TargetBytes);
  if Result > 0 then
  begin
    Inc(FMemoryTrimCount);
    Inc(FMemoryTrimBytesFreed, Result);
  end;
end;

{-------------------------------------------------------------------------------
  External Module Plugin-Hook Registry
-------------------------------------------------------------------------------}

function TEngineExtHub.FindHookIndexLocked(const Name: string): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to Length(FHooks) - 1 do
  begin
    if SameText(FHooks[I].Name, Name) then
    begin
      Result := I;
      Exit;
    end;
  end;
end;

procedure TEngineExtHub.SortHooksByPriorityLocked;
var
  I, J: Integer;
  Temp: TEngineExtHookEntry;
begin
  { Stable insertion sort ascending by Priority (preserves registration order on ties) }
  for I := 1 to Length(FHooks) - 1 do
  begin
    Temp := FHooks[I];
    J := I - 1;
    while (J >= 0) and (FHooks[J].Priority > Temp.Priority) do
    begin
      FHooks[J + 1] := FHooks[J];
      Dec(J);
    end;
    FHooks[J + 1] := Temp;
  end;
end;

procedure TEngineExtHub.InvokeHookInit(var Hook: TEngineExtHookEntry);
begin
  if Hook.Initialized then
    Exit;
  try
    if Hook.UseUserData then
    begin
      if Assigned(Hook.ExInit) then
        Hook.ExInit(FIniFileName, Hook.UserData);
    end
    else
    begin
      if Assigned(Hook.SimpleInit) then
        Hook.SimpleInit(FIniFileName);
    end;
    Hook.Initialized := True;
  except
    on E: Exception do
    begin
      Inc(Hook.ErrorCount);
      Hook.LastError := 'OnInit: ' + E.Message;
      Inc(FHookErrorCount);
      FLastHookError := Hook.Name + ' ' + Hook.LastError;
    end;
  end;
end;

procedure TEngineExtHub.InvokeHookFrame(var Hook: TEngineExtHookEntry; DeltaSec: Single);
begin
  try
    if Hook.UseUserData then
    begin
      if Assigned(Hook.ExFrame) then
        Hook.ExFrame(DeltaSec, Hook.UserData);
    end
    else
    begin
      if Assigned(Hook.SimpleFrame) then
        Hook.SimpleFrame(DeltaSec);
    end;
    Inc(Hook.FrameCalls);
  except
    on E: Exception do
    begin
      Inc(Hook.ErrorCount);
      Hook.LastError := 'OnFrame: ' + E.Message;
      Inc(FHookErrorCount);
      FLastHookError := Hook.Name + ' ' + Hook.LastError;
    end;
  end;
end;

procedure TEngineExtHub.InvokeHookShutdown(var Hook: TEngineExtHookEntry);
begin
  if not Hook.Initialized then
    Exit;
  try
    if Hook.UseUserData then
    begin
      if Assigned(Hook.ExShutdown) then
        Hook.ExShutdown(Hook.UserData);
    end
    else
    begin
      if Assigned(Hook.SimpleShutdown) then
        Hook.SimpleShutdown;
    end;
  except
    on E: Exception do
    begin
      Inc(Hook.ErrorCount);
      Hook.LastError := 'OnShutdown: ' + E.Message;
      Inc(FHookErrorCount);
      FLastHookError := Hook.Name + ' ' + Hook.LastError;
    end;
  end;
  Hook.Initialized := False;
end;

procedure TEngineExtHub.ShutdownAllHooks;
var
  I: Integer;
begin
  if FHookLock = nil then
    Exit;
  FHookLock.Enter;
  try
    { Reverse order teardown }
    for I := Length(FHooks) - 1 downto 0 do
      InvokeHookShutdown(FHooks[I]);
  finally
    FHookLock.Leave;
  end;
end;

function TEngineExtHub.RegisterExternalHook(const Name: string;
  OnInit: TEngineExtSimpleInitProc;
  OnFrame: TEngineExtSimpleFrameProc;
  OnShutdown: TEngineExtSimpleShutdownProc): Boolean;
var
  CleanName: string;
  Idx: Integer;
begin
  Result := False;
  CleanName := Trim(Name);
  if CleanName = '' then
    Exit;

  FHookLock.Enter;
  try
    if FindHookIndexLocked(CleanName) >= 0 then
      Exit;

    Idx := Length(FHooks);
    SetLength(FHooks, Idx + 1);
    FHooks[Idx].Name := CleanName;
    FHooks[Idx].Priority := 0;
    FHooks[Idx].UseUserData := False;
    FHooks[Idx].SimpleInit := OnInit;
    FHooks[Idx].SimpleFrame := OnFrame;
    FHooks[Idx].SimpleShutdown := OnShutdown;
    FHooks[Idx].ExInit := nil;
    FHooks[Idx].ExFrame := nil;
    FHooks[Idx].ExShutdown := nil;
    FHooks[Idx].UserData := nil;
    FHooks[Idx].Initialized := False;
    FHooks[Idx].FrameCalls := 0;
    FHooks[Idx].ErrorCount := 0;
    FHooks[Idx].LastError := '';

    if FInitialized then
      InvokeHookInit(FHooks[Idx]);

    Result := True;
  finally
    FHookLock.Leave;
  end;
end;

function TEngineExtHub.RegisterExternalHookEx(const Name: string;
  OnInit: TEngineExtInitProc;
  OnFrame: TEngineExtFrameProc;
  OnShutdown: TEngineExtShutdownProc;
  UserData: Pointer;
  Priority: Integer): Boolean;
var
  CleanName: string;
  Idx: Integer;
begin
  Result := False;
  CleanName := Trim(Name);
  if CleanName = '' then
    Exit;

  FHookLock.Enter;
  try
    if FindHookIndexLocked(CleanName) >= 0 then
      Exit;

    Idx := Length(FHooks);
    SetLength(FHooks, Idx + 1);
    FHooks[Idx].Name := CleanName;
    FHooks[Idx].Priority := Priority;
    FHooks[Idx].UseUserData := True;
    FHooks[Idx].SimpleInit := nil;
    FHooks[Idx].SimpleFrame := nil;
    FHooks[Idx].SimpleShutdown := nil;
    FHooks[Idx].ExInit := OnInit;
    FHooks[Idx].ExFrame := OnFrame;
    FHooks[Idx].ExShutdown := OnShutdown;
    FHooks[Idx].UserData := UserData;
    FHooks[Idx].Initialized := False;
    FHooks[Idx].FrameCalls := 0;
    FHooks[Idx].ErrorCount := 0;
    FHooks[Idx].LastError := '';

    if FInitialized then
      InvokeHookInit(FHooks[Idx]);

    Result := True;
  finally
    FHookLock.Leave;
  end;
end;

function TEngineExtHub.UnregisterExternalHook(const Name: string): Boolean;
var
  Idx, I: Integer;
begin
  Result := False;
  FHookLock.Enter;
  try
    Idx := FindHookIndexLocked(Trim(Name));
    if Idx < 0 then
      Exit;

    if FHooks[Idx].Initialized then
      InvokeHookShutdown(FHooks[Idx]);

    for I := Idx to Length(FHooks) - 2 do
      FHooks[I] := FHooks[I + 1];
    SetLength(FHooks, Length(FHooks) - 1);
    Result := True;
  finally
    FHookLock.Leave;
  end;
end;

procedure TEngineExtHub.ClearExternalHooks;
begin
  if FHookLock = nil then
    Exit;
  FHookLock.Enter;
  try
    ShutdownAllHooks;
    FHooks := nil;
  finally
    FHookLock.Leave;
  end;
end;

function TEngineExtHub.HasExternalHook(const Name: string): Boolean;
begin
  FHookLock.Enter;
  try
    Result := FindHookIndexLocked(Trim(Name)) >= 0;
  finally
    FHookLock.Leave;
  end;
end;

function TEngineExtHub.GetExternalHookCount: Integer;
begin
  if FHookLock = nil then
  begin
    Result := 0;
    Exit;
  end;
  FHookLock.Enter;
  try
    Result := Length(FHooks);
  finally
    FHookLock.Leave;
  end;
end;

function TEngineExtHub.GetExternalHookNames: TEngineExtStringArray;
var
  I: Integer;
begin
  Result := nil;
  FHookLock.Enter;
  try
    SetLength(Result, Length(FHooks));
    for I := 0 to Length(FHooks) - 1 do
      Result[I] := FHooks[I].Name;
  finally
    FHookLock.Leave;
  end;
end;

function TEngineExtHub.GetCrashGuardInstalled: Boolean;
begin
  Result := IsCrashGuardInstalled;
end;

{-------------------------------------------------------------------------------
  Convenience Bridge Helpers
-------------------------------------------------------------------------------}

procedure TEngineExtHub.SetWindowFocused(Focused: Boolean; Immediate: Boolean);
begin
  if FAudio <> nil then
    FAudio.SetWindowFocused(Focused, Immediate);
end;

procedure TEngineExtHub.SetViewportSize(Width, Height: Integer);
begin
  if (FCamera <> nil) and (Width > 0) and (Height > 0) then
    FCamera.SetViewportSize(Width, Height);
end;

function TEngineExtHub.VerifyScriptFFI: Boolean;
var
  ResVal: Integer;
begin
  try
    ResVal := InvokeWin64HostInt32(
      @HubFFISmokeCallback,
      [FFIArgInt32(42), FFIArgInt32(18)]
    );
    Result := (ResVal = 4218);
  except
    Result := False;
  end;
end;

{-------------------------------------------------------------------------------
  Diagnostics & Single-Glance Telemetry Summary
-------------------------------------------------------------------------------}

function TEngineExtHub.GetStats: TEngineExtHubStats;
begin
  FillChar(Result, SizeOf(Result), 0);
  Result.Initialized := FInitialized;
  Result.FrameCount := FFrameCount;
  Result.DpiAwareness := FDpiAwareness;
  Result.MonitorCount := Length(FMonitors);
  Result.CrashGuardInstalled := IsCrashGuardInstalled;
  Result.MemoryTelemetry := GetMemoryTelemetry;
  Result.MemoryWarningCount := FMemoryWarningCount;
  Result.MemoryTrimCount := FMemoryTrimCount;
  Result.MemoryTrimBytesFreed := FMemoryTrimBytesFreed;

  if FPerfProfiler <> nil then
    Result.PerfStats := FPerfProfiler.GetFrameStats;
  if FFramePacer <> nil then
    Result.FramePacerStats := FFramePacer.GetStats;
  if FAssetCache <> nil then
    Result.AssetCacheStats := FAssetCache.GetStats;
  if FPathfindPool <> nil then
  begin
    Result.PathfindWorkers := FPathfindPool.WorkerCount;
    Result.PathfindPending := FPathfindPool.PendingCount;
  end;
  if FAudio <> nil then
    Result.AudioStats := FAudio.GetStats;
  if FScriptHandles <> nil then
    Result.ScriptHandleStats := FScriptHandles.GetStats;
  Result.ScriptFFIVerified := FScriptFFIVerified;
  if FDesyncInspector <> nil then
  begin
    Result.DesyncRingCount := FDesyncInspector.RingBuffer.Count;
    Result.DesyncHasDesync := FDesyncInspector.HasDesync;
  end;
  if FModManager <> nil then
  begin
    Result.ModCount := FModManager.Count;
    Result.ModLoadOrderOk := FLastModLoadOrder.Success;
  end;
  if FModBridge <> nil then
  begin
    Result.ModBridgeRunning := FModBridge.IsRunning;
    FModBridge.GetStats(Result.ModBridgeStats);
  end;

  Result.ExternalHookCount := GetExternalHookCount;
  Result.HookErrorCount := FHookErrorCount;
end;

function TEngineExtHub.FormatStatusSummary: string;
var
  S: TEngineExtHubStats;
  SL: TStringList;
  HookNames: TEngineExtStringArray;
  HookListStr: string;
  I, PrimaryIdx, TotalGroupUnits: Integer;
  MonDesc, IniDesc: string;
begin
  S := GetStats;
  SL := TStringList.Create;
  try
    if FIniFileName <> '' then
      IniDesc := FIniFileName
    else
      IniDesc := '<defaults>';

    SL.Add('=== Cossacks 3 EngineExtHub v' + cEngineExtHubVersion +
      ' (' + cEngineExtHubArch + ') ===');
    SL.Add('State        : Initialized=' + BoolToYesNo(S.Initialized) +
      ' | Frames=' + IntToStr(S.FrameCount) +
      ' | BuiltInModules=' + IntToStr(cEngineExtBuiltInModuleCount) +
      ' | INI=' + IniDesc);

    { 1. Display & FramePacer }
    MonDesc := 'none';
    if Length(FMonitors) > 0 then
    begin
      PrimaryIdx := 0;
      for I := 0 to Length(FMonitors) - 1 do
        if FMonitors[I].IsPrimary then
        begin
          PrimaryIdx := I;
          Break;
        end;
      MonDesc := IntToStr(FMonitors[PrimaryIdx].Width) + 'x' +
        IntToStr(FMonitors[PrimaryIdx].Height) + '@' +
        IntToStr(FMonitors[PrimaryIdx].RefreshRateHz) + 'Hz (DPI ' +
        IntToStr(FMonitors[PrimaryIdx].DpiX) + ')';
    end;
    SL.Add('Display      : DPI=' + string(DpiAwarenessLevelToStr(S.DpiAwareness)) +
      ' | Monitors=' + IntToStr(S.MonitorCount) + ' (' + MonDesc + ')' +
      ' | FramePacer=' + BoolToOnOff(FConfig.FramePacerEnabled and (FConfig.TargetFps > 0.0)) +
      ' (Target=' + FormatFixed(S.FramePacerStats.TargetFps, 1) + ' FPS, Actual=' +
      FormatFixed(S.FramePacerStats.ActualFps, 1) + ' FPS)');

    { 2. Memory & CrashGuard }
    SL.Add('Memory/Guard : CrashGuard=' + BoolToOnOff(S.CrashGuardInstalled) +
      ' | Level=' + MemoryWarningLevelToStr(S.MemoryTelemetry.WarningLevel) +
      ' | WS=' + FormatByteSize(S.MemoryTelemetry.WorkingSetBytes) +
      ' | Private=' + FormatByteSize(S.MemoryTelemetry.PrivateUsageBytes) +
      ' | SysLoad=' + IntToStr(S.MemoryTelemetry.MemoryLoadPercent) + '%' +
      ' | Warnings=' + IntToStr(S.MemoryWarningCount) +
      ' | AutoTrims=' + IntToStr(S.MemoryTrimCount) +
      ' (' + FormatAssetCacheBytes(S.MemoryTrimBytesFreed) + ' freed)');

    { 3. Performance Profiler }
    if FPerfProfiler <> nil then
      SL.Add('PerfProfiler : ' + BoolToOnOff(FPerfProfiler.Enabled) +
        ' | Samples=' + IntToStr(S.PerfStats.SampleCount) +
        ' | AvgFPS=' + FormatFixed(S.PerfStats.AvgFPS, 1) +
        ' | 1%Low=' + FormatFixed(S.PerfStats.OnePercentLowFPS, 1) +
        ' | AvgMs=' + FormatFixed(S.PerfStats.AvgFrameMs, 2) +
        ' | P99Ms=' + FormatFixed(S.PerfStats.P99Ms, 2))
    else
      SL.Add('PerfProfiler : OFF');

    { 4. Asset Cache }
    if FAssetCache <> nil then
      SL.Add('AssetCache   : ' + BoolToOnOff(FAssetCache.Enabled) +
        ' | Used=' + string(FormatAssetCacheBytes(S.AssetCacheStats.UsedBytes)) + '/' +
        string(FormatAssetCacheBytes(S.AssetCacheStats.MaxBytes)) +
        ' (' + FormatFixed(S.AssetCacheStats.UtilizationPercent, 1) + '%)' +
        ' | Pinned=' + string(FormatAssetCacheBytes(S.AssetCacheStats.PinnedBytes)) +
        ' | Entries=' + IntToStr(S.AssetCacheStats.EntryCount) +
        ' | HitRate=' + FormatFixed(S.AssetCacheStats.HitRatePercent, 1) + '%' +
        ' (' + string(FormatAssetCacheUInt64(S.AssetCacheStats.Hits)) + 'H/' +
        string(FormatAssetCacheUInt64(S.AssetCacheStats.Misses)) + 'M)' +
        ' | Evictions=' + string(FormatAssetCacheUInt64(S.AssetCacheStats.Evictions)))
    else
      SL.Add('AssetCache   : OFF');

    { 5. PathfindMT }
    if FPathfindPool <> nil then
      SL.Add('PathfindMT   : ON | Workers=' + IntToStr(S.PathfindWorkers) +
        ' (CPUs=' + IntToStr(GetLogicalCPUCount) + ')' +
        ' | Alg=' + PathAlgorithmToStr(FPathConfig.DefaultAlgorithm) +
        ' | Pending=' + IntToStr(S.PathfindPending))
    else
      SL.Add('PathfindMT   : OFF');

    { 6. Modern Camera }
    if FCamera <> nil then
      SL.Add('CameraModern : ' + BoolToOnOff(FCamera.Config.Enabled) +
        ' | Height=' + FormatFixed(FCamera.CurrentHeight, 1) +
        ' | Pitch=' + FormatFixed(FCamera.CurrentPitchDeg, 1) + 'deg' +
        ' | Yaw=' + FormatFixed(FCamera.CurrentYawDeg, 1) + 'deg' +
        ' | FOV=' + FormatFixed(FCamera.EffectiveVFOVDeg, 1) + 'V/' +
        FormatFixed(FCamera.EffectiveHFOVDeg, 1) + 'H')
    else
      SL.Add('CameraModern : OFF');

    { 7. Modern Audio }
    if FAudio <> nil then
      SL.Add('AudioModern  : ' + BoolToOnOff(FAudio.Config.Enabled) +
        ' | Voices=' + IntToStr(S.AudioStats.ActiveVoices) + '/' +
        IntToStr(S.AudioStats.VoiceCapacity) +
        ' | MasterGain=' + FormatFixed(S.AudioStats.EffectiveMasterGain, 2) +
        ' | FocusGain=' + FormatFixed(S.AudioStats.FocusGain, 2) +
        ' | Focused=' + BoolToYesNo(S.AudioStats.WindowFocused))
    else
      SL.Add('AudioModern  : OFF');

    { 8. Modern Input }
    if (FHotkeyMap <> nil) and (FControlGroups <> nil) then
    begin
      TotalGroupUnits := 0;
      for I := CONTROL_GROUP_MIN to CONTROL_GROUP_MAX do
        Inc(TotalGroupUnits, FControlGroups.GetGroupCount(I));
      SL.Add('InputModern  : ON | Preset=' + string(HotkeyPresetToStr(FHotkeyMap.Preset)) +
        ' | DoubleTap=' + IntToStr(FHotkeyMap.DoubleTapWindowMs) + 'ms' +
        ' | GroupUnits=' + IntToStr(TotalGroupUnits));
    end
    else
      SL.Add('InputModern  : OFF');

    { 9. Desync Inspector }
    if FDesyncInspector <> nil then
      SL.Add('DesyncInspect: ON | Ring=' + IntToStr(S.DesyncRingCount) + '/' +
        IntToStr(FDesyncInspector.RingBuffer.Capacity) +
        ' | LatestTick=' + IntToStr(FDesyncInspector.RingBuffer.LatestTick) +
        ' | Desync=' + BoolToYesNo(S.DesyncHasDesync))
    else
      SL.Add('DesyncInspect: OFF');

    { 10. Mod Manager }
    if FModManager <> nil then
      SL.Add('ModManager   : ON | EngineVer=' + string(SemVerToStr(FModManager.EngineVersion)) +
        ' | Mods=' + IntToStr(S.ModCount) +
        ' | LoadOrderOK=' + BoolToYesNo(S.ModLoadOrderOk))
    else
      SL.Add('ModManager   : OFF');

    { 11 & 12. Script Handle Table & Win64 FFI }
    if FScriptHandles <> nil then
      SL.Add('ScriptRuntime: Handles=' + IntToStr(S.ScriptHandleStats.LiveCount) + '/' +
        IntToStr(S.ScriptHandleStats.SlotCapacity) +
        ' (Peak=' + IntToStr(S.ScriptHandleStats.PeakLiveCount) +
        ', SRWLock=' + BoolToYesNo(S.ScriptHandleStats.UsesSRWLock) + ')' +
        ' | Win64FFI=v' + cScriptFFIVersion + ' [' + cScriptFFIArch +
        ', Verified=' + BoolToYesNo(S.ScriptFFIVerified) + ']')
    else
      SL.Add('ScriptRuntime: Handles=OFF | Win64FFI=v' + cScriptFFIVersion +
        ' [' + cScriptFFIArch + ', Verified=' + BoolToYesNo(S.ScriptFFIVerified) + ']');

    { 13. Mod Bridge API }
    if FModBridge <> nil then
      SL.Add('ModBridgeAPI : ' + BoolToOnOff(S.ModBridgeRunning) +
        ' | Pipe=' + string(FModBridge.PipeName) +
        ' | Clients=' + IntToStr(S.ModBridgeStats.ConnectedClients) +
        ' | Snapshots=' + IntToStr(S.ModBridgeStats.SnapshotsPublished) +
        ' | Orders=' + IntToStr(S.ModBridgeStats.OrdersAccepted) + 'ok/' +
        IntToStr(S.ModBridgeStats.OrdersRejected) + 'rej')
    else
      SL.Add('ModBridgeAPI : OFF (opt-in via [ModBridge] Enabled=true)');

    { External Plugin Hooks }
    HookNames := GetExternalHookNames;
    HookListStr := '';
    for I := 0 to Length(HookNames) - 1 do
    begin
      if I > 0 then
        HookListStr := HookListStr + ', ';
      HookListStr := HookListStr + HookNames[I];
    end;
    if HookListStr = '' then
      HookListStr := 'none';
    SL.Add('ExternalHooks: Count=' + IntToStr(Length(HookNames)) +
      ' | Errors=' + IntToStr(S.HookErrorCount) +
      ' | Registered=[' + HookListStr + ']');

    Result := SL.Text;
  finally
    SL.Free;
  end;
end;

{===============================================================================
  Global EngineExt Singleton
===============================================================================}

function EngineExt: TEngineExtHub;
begin
  if GGlobalHub = nil then
  begin
    if GGlobalHubLock <> nil then
      GGlobalHubLock.Enter;
    try
      if GGlobalHub = nil then
        GGlobalHub := TEngineExtHub.Create;
    finally
      if GGlobalHubLock <> nil then
        GGlobalHubLock.Leave;
    end;
  end;
  Result := GGlobalHub;
end;

function HasEngineExtHub: Boolean;
begin
  Result := GGlobalHub <> nil;
end;

procedure ShutdownEngineExtHub;
begin
  if GGlobalHubLock <> nil then
    GGlobalHubLock.Enter;
  try
    if GGlobalHub <> nil then
    begin
      GGlobalHub.Shutdown;
      FreeAndNil(GGlobalHub);
    end;
  finally
    if GGlobalHubLock <> nil then
      GGlobalHubLock.Leave;
  end;
end;

{===============================================================================
  Built-In Self-Test Suite (RunEngineExtHubSelfTest)
===============================================================================}

type
  THubTestHookState = record
    InitOrder: string;
    ShutdownOrder: string;
    ScrubberInits: Integer;
    ScrubberFrames: Integer;
    ScrubberShutdowns: Integer;
    FastBootInits: Integer;
    FastBootFrames: Integer;
    FastBootShutdowns: Integer;
    ScalerInits: Integer;
    ScalerFrames: Integer;
    ScalerShutdowns: Integer;
    LastIniSeen: string;
  end;
  PHubTestHookState = ^THubTestHookState;

var
  GTestHookState: THubTestHookState;

procedure TestScrubberInit(const IniFileName: string);
begin
  Inc(GTestHookState.ScrubberInits);
  GTestHookState.LastIniSeen := IniFileName;
  if GTestHookState.InitOrder <> '' then
    GTestHookState.InitOrder := GTestHookState.InitOrder + ',';
  GTestHookState.InitOrder := GTestHookState.InitOrder + 'XReplayScrubber';
end;

procedure TestScrubberFrame(DeltaSec: Single);
begin
  if DeltaSec >= 0.0 then
    Inc(GTestHookState.ScrubberFrames);
end;

procedure TestScrubberShutdown;
begin
  Inc(GTestHookState.ScrubberShutdowns);
  if GTestHookState.ShutdownOrder <> '' then
    GTestHookState.ShutdownOrder := GTestHookState.ShutdownOrder + ',';
  GTestHookState.ShutdownOrder := GTestHookState.ShutdownOrder + 'XReplayScrubber';
end;

procedure TestFastBootInit(const IniFileName: string; UserData: Pointer);
var
  St: PHubTestHookState;
begin
  St := PHubTestHookState(UserData);
  if (St <> nil) and (IniFileName <> '') then
  begin
    Inc(St^.FastBootInits);
    if St^.InitOrder <> '' then
      St^.InitOrder := St^.InitOrder + ',';
    St^.InitOrder := St^.InitOrder + 'XFastBoot';
  end;
end;

procedure TestFastBootFrame(DeltaSec: Single; UserData: Pointer);
var
  St: PHubTestHookState;
begin
  St := PHubTestHookState(UserData);
  if (St <> nil) and (DeltaSec >= 0.0) then
    Inc(St^.FastBootFrames);
end;

procedure TestFastBootShutdown(UserData: Pointer);
var
  St: PHubTestHookState;
begin
  St := PHubTestHookState(UserData);
  if St <> nil then
  begin
    Inc(St^.FastBootShutdowns);
    if St^.ShutdownOrder <> '' then
      St^.ShutdownOrder := St^.ShutdownOrder + ',';
    St^.ShutdownOrder := St^.ShutdownOrder + 'XFastBoot';
  end;
end;

procedure TestScalerInit(const IniFileName: string);
begin
  if IniFileName <> '' then
    Inc(GTestHookState.ScalerInits);
  if GTestHookState.InitOrder <> '' then
    GTestHookState.InitOrder := GTestHookState.InitOrder + ',';
  GTestHookState.InitOrder := GTestHookState.InitOrder + 'XHardwareScaler';
end;

procedure TestScalerFrame(DeltaSec: Single);
begin
  if DeltaSec >= 0.0 then
    Inc(GTestHookState.ScalerFrames);
end;

procedure TestScalerShutdown;
begin
  Inc(GTestHookState.ScalerShutdowns);
  if GTestHookState.ShutdownOrder <> '' then
    GTestHookState.ShutdownOrder := GTestHookState.ShutdownOrder + ',';
  GTestHookState.ShutdownOrder := GTestHookState.ShutdownOrder + 'XHardwareScaler';
end;

function GetTempDirPath: string;
var
  Buf: array[0..MAX_PATH] of AnsiChar;
  Len: DWORD;
begin
  FillChar(Buf, SizeOf(Buf), 0);
  Len := GetTempPathA(MAX_PATH, Buf);
  if Len > 0 then
    SetString(Result, Buf, Len)
  else
    Result := '';
end;

function GetSelfTestTick: Int64;
begin
  {$IFDEF FPC}
  Result := Int64(SysUtils.GetTickCount64);
  {$ELSE}
  Result := Int64(Windows.GetTickCount);
  {$ENDIF}
end;

function RunEngineExtHubSelfTest(out Report: string): Boolean;
var
  SL: TStringList;
  Passed, Failed: Integer;
  TempDir, TempIni, PipeName: string;
  IniLines: TStringList;
  Hub: TEngineExtHub;
  I: Integer;
  PayloadPinned: array[0..16383] of Byte;
  PayloadAsset: array[0..32767] of Byte;
  View: TCustomMemoryStream;
  BeforeTrimBytes, AfterTrimBytes: Int64;
  Summary: string;
  DefaultCrashCfg: TCrashGuardConfig;
  ObjSample: TObject;
  Hdl: TScriptHandle;
  TickChk: TTickChecksum;

  procedure Check(Cond: Boolean; const TestName, Detail: string);
  begin
    if Cond then
    begin
      Inc(Passed);
      SL.Add('[PASS] ' + TestName + ' -- ' + Detail);
    end
    else
    begin
      Inc(Failed);
      SL.Add('[FAIL] ' + TestName + ' -- ' + Detail);
    end;
  end;

begin
  Passed := 0;
  Failed := 0;
  SL := TStringList.Create;
  TempIni := '';
  Hub := nil;

  try
    SL.Add('=== XEngineExtHub Self-Test Suite (v' + cEngineExtHubVersion +
      ', ' + cEngineExtHubArch + ') ===');

    GTestHookState.InitOrder := '';
    GTestHookState.ShutdownOrder := '';
    GTestHookState.ScrubberInits := 0;
    GTestHookState.ScrubberFrames := 0;
    GTestHookState.ScrubberShutdowns := 0;
    GTestHookState.FastBootInits := 0;
    GTestHookState.FastBootFrames := 0;
    GTestHookState.FastBootShutdowns := 0;
    GTestHookState.ScalerInits := 0;
    GTestHookState.ScalerFrames := 0;
    GTestHookState.ScalerShutdowns := 0;
    GTestHookState.LastIniSeen := '';

    { 1. Build isolated temporary INI covering all subsystem sections }
    TempDir := GetTempDirPath;
    PipeName := '\\.\pipe\cossacks3_hub_selftest_' +
      IntToStr(GetCurrentProcessId) + '_' + IntToStr(GetSelfTestTick);
    TempIni := TempDir + 'cossacks3_hub_selftest_' +
      IntToStr(GetCurrentProcessId) + '_' + IntToStr(GetSelfTestTick) + '.ini';

    IniLines := TStringList.Create;
    try
      IniLines.Add('[EngineExt]');
      IniLines.Add('MemoryWatchdogEnabled=1');
      IniLines.Add('MemoryWatchdogIntervalFrames=1');
      IniLines.Add('MemoryTrimSoftTargetPct=50');
      IniLines.Add('MemoryTrimCriticalTargetPct=10');
      IniLines.Add('EnablePerfProfiler=1');
      IniLines.Add('AutoUpdateCameraInEndFrame=1');
      IniLines.Add('');
      IniLines.Add('[Display]');
      IniLines.Add('EnableDpiAwareness=1');
      IniLines.Add('FramePacerEnabled=0');
      IniLines.Add('TargetFps=0');
      IniLines.Add('');
      IniLines.Add('[CrashGuard]');
      IniLines.Add('Enabled=1');
      IniLines.Add('LogDirectory=' + TempDir);
      IniLines.Add('WriteMiniDump=0');
      IniLines.Add('');
      IniLines.Add('[AssetCache]');
      IniLines.Add('Enabled=1');
      IniLines.Add('MaxCacheMB=16');
      IniLines.Add('MaxEntryMB=4');
      IniLines.Add('');
      IniLines.Add('[Performance]');
      IniLines.Add('PathfindThreads=2');
      IniLines.Add('');
      IniLines.Add('[ModernCamera]');
      IniLines.Add('Enabled=1');
      IniLines.Add('MinHeight=80');
      IniLines.Add('MaxHeight=1800');
      IniLines.Add('');
      IniLines.Add('[ModernAudio]');
      IniLines.Add('Enabled=1');
      IniLines.Add('MaxVoices=128');
      IniLines.Add('MasterVolume=0.80');
      IniLines.Add('MuteWhenUnfocused=1');
      IniLines.Add('FocusFadeOutSec=0.20');
      IniLines.Add('');
      IniLines.Add('[Hotkeys]');
      IniLines.Add('Preset=ModernGrid');
      IniLines.Add('DoubleTapWindowMs=300');
      IniLines.Add('');
      IniLines.Add('[ModBridge]');
      IniLines.Add('Enabled=1');
      IniLines.Add('PipeName=' + PipeName);
      IniLines.Add('ControlledPlayerMask=1');
      IniLines.SaveToFile(TempIni);
    finally
      IniLines.Free;
    end;

    Check(FileExists(TempIni), 'TempIniCreated', TempIni);

    { 2. Create Hub, register pre-init external hooks, and Initialize }
    Hub := TEngineExtHub.Create;
    Check(Hub.RegisterExternalHook('XReplayScrubber',
      TestScrubberInit, TestScrubberFrame, TestScrubberShutdown),
      'RegisterPreInitHookSimple', 'Registered XReplayScrubber');
    Check(Hub.RegisterExternalHookEx('XFastBoot',
      TestFastBootInit, TestFastBootFrame, TestFastBootShutdown,
      @GTestHookState, -10),
      'RegisterPreInitHookEx', 'Registered XFastBoot (priority -10 -> runs first)');
    Check(not Hub.RegisterExternalHook('xreplayscrubber', nil, nil, nil),
      'RejectDuplicateHookName', 'Case-insensitive duplicate hook rejected');

    Check(Hub.Initialize(TempIni), 'HubInitialize', 'Initialized from temp INI');
    Check(Hub.Initialized, 'HubInitializedFlag', 'Hub.Initialized = True');

    { Verify all 13 built-in subsystems are active }
    Check((Hub.FramePacer <> nil) and (Hub.CrashGuardInstalled) and
          (Hub.PerfProfiler <> nil) and (Hub.AssetCache <> nil) and
          (Hub.PathfindPool <> nil) and (Hub.Camera <> nil) and
          (Hub.Audio <> nil) and (Hub.HotkeyMap <> nil) and
          (Hub.ControlGroups <> nil) and (Hub.IdleWorkerCycler <> nil) and
          (Hub.CameraBookmarks <> nil) and (Hub.DesyncInspector <> nil) and
          (Hub.ModManager <> nil) and (Hub.ScriptHandles <> nil) and
          (Hub.ScriptFFIVerified) and (Hub.ModBridge <> nil) and
          (Hub.ModBridge.IsRunning),
      'All13SubsystemsActive',
      'Display, CrashGuard, PerfProfiler, AssetCache, PathfindMT, Camera, Audio, ' +
      'Input, DesyncInspector, ModManager, ScriptHandleTable, ScriptWin64FFI, ModBridgeAPI');

    Check((Hub.PathfindPool.WorkerCount = 2) and
          (Hub.Camera.Config.Enabled) and
          (Hub.Audio.Config.Enabled) and
          (Hub.Audio.VoiceCapacity = 128) and
          (Hub.HotkeyMap.Preset = hpModernGrid) and
          (Hub.HotkeyMap.DoubleTapWindowMs = 300) and
          (Hub.AssetCache.MaxBytes = Int64(16) * 1024 * 1024),
      'IniConfigApplied',
      'PathfindThreads=2, Camera/Audio enabled, Audio=128v, Hotkeys=ModernGrid/300ms, Cache=16MB');

    { Verify priority order on pre-init hooks + late post-init hook }
    Check((GTestHookState.FastBootInits = 1) and (GTestHookState.ScrubberInits = 1) and
          (GTestHookState.InitOrder = 'XFastBoot,XReplayScrubber'),
      'PreInitHookOrder', 'InitOrder=' + GTestHookState.InitOrder);

    Check(Hub.RegisterExternalHook('XHardwareScaler',
      TestScalerInit, TestScalerFrame, TestScalerShutdown),
      'RegisterLateHook', 'Registered XHardwareScaler post-init');
    Check(GTestHookState.ScalerInits = 1,
      'LateHookImmediateInit', 'XHardwareScaler OnInit fired immediately');

    { 3. Exercise ScriptHandleTable + DesyncInspector + AssetCache + Audio ramp }
    ObjSample := TObject.Create;
    try
      Hdl := Hub.ScriptHandles.RegisterObject(ObjSample, 7);
      Check((Hdl > 0) and (Hub.ScriptHandles.ResolveObject(Hdl) = ObjSample),
        'ScriptHandleRoundTrip', 'Handle=' + IntToStr(Hdl));
      Hub.ScriptHandles.UnregisterObject(ObjSample);
    finally
      ObjSample.Free;
    end;

    Hub.DesyncInspector.BeginTick(1, 16);
    Hub.DesyncInspector.HashRngSeed(12345);
    TickChk := Hub.DesyncInspector.EndTick;
    Check(TickChk.Valid and (Hub.DesyncInspector.RingBuffer.Count = 1),
      'DesyncTickRecorded', 'Tick 1 recorded cleanly');

    FillChar(PayloadPinned, SizeOf(PayloadPinned), $AA);
    FillChar(PayloadAsset, SizeOf(PayloadAsset), $55);
    Hub.AssetCache.Put('data\gui\cursor.cur', PayloadPinned, SizeOf(PayloadPinned),
      apCritical, True);
    for I := 1 to 8 do
      Hub.AssetCache.Put(AnsiString('data\textures\terrain_' + IntToStr(I) + '.dds'),
        PayloadAsset, SizeOf(PayloadAsset), apNormal, False);

    { Generate a cache hit for hit-rate telemetry }
    View := Hub.AssetCache.OpenReadView('data\textures\terrain_1.dds');
    Check((View <> nil) and (View.Size = SizeOf(PayloadAsset)),
      'AssetCacheReadView', 'Zero-copy read view returned 32 KiB');
    View.Free;

    { Start an audio focus fade-out ramp }
    Hub.SetWindowFocused(False, False);

    { 4. Tick 10 frames }
    for I := 1 to 10 do
    begin
      Hub.BeginFrame;
      Hub.EndFrame(0.016);
    end;

    Check((Hub.FrameCount = 10) and
          (Hub.PerfProfiler.GetFrameStats.TotalFrames = 10),
      'TenFramesTicked', 'Hub.FrameCount=10, PerfProfiler.TotalFrames=10');
    Check((GTestHookState.FastBootFrames = 10) and
          (GTestHookState.ScrubberFrames = 10) and
          (GTestHookState.ScalerFrames = 10),
      'ExternalHooksFrameTicks', 'All 3 external hooks received 10 OnFrame ticks');
    Check(Hub.Audio.GetFocusGain < 0.99,
      'AudioFocusRampAdvanced',
      'FocusGain ramped to ' + FormatFixed(Hub.Audio.GetFocusGain, 3));

    { 5. Verify Memory-Pressure Watchdog Auto-Trim Hook }
    BeforeTrimBytes := Hub.AssetCache.UsedBytes;
    SetMemoryWarningThresholds(1024, THubUInt64(64) * 1024 * 1024 * 1024);
    try
      Hub.BeginFrame;
      Hub.EndFrame(0.016);
    finally
      DefaultCrashCfg := DefaultCrashGuardConfig;
      SetMemoryWarningThresholds(
        DefaultCrashCfg.SoftMemoryWarningBytes,
        DefaultCrashCfg.CriticalMemoryWarningBytes
      );
    end;

    AfterTrimBytes := Hub.AssetCache.UsedBytes;
    Check((Hub.LastMemoryTelemetry.WarningLevel = mwlSoftWarning) and
          (Hub.MemoryTrimCount >= 1) and
          (Hub.MemoryTrimBytesFreed > 0) and
          (AfterTrimBytes < BeforeTrimBytes) and
          Hub.AssetCache.Contains('data\gui\cursor.cur'),
      'MemoryPressureAutoTrim',
      'Soft warning auto-trimmed cache from ' +
      string(FormatAssetCacheBytes(BeforeTrimBytes)) + ' to ' +
      string(FormatAssetCacheBytes(AfterTrimBytes)) +
      ' (freed ' + string(FormatAssetCacheBytes(Hub.MemoryTrimBytesFreed)) +
      ', pinned cursor preserved)');

    { 6. Verify FormatStatusSummary }
    Summary := Hub.FormatStatusSummary;
    Check((Pos('EngineExtHub', Summary) > 0) and
          (Pos('Memory/Guard', Summary) > 0) and
          (Pos('AssetCache', Summary) > 0) and
          (Pos('PathfindMT', Summary) > 0) and
          (Pos('PerfProfiler', Summary) > 0) and
          (Pos('ModBridgeAPI', Summary) > 0) and
          (Pos('XReplayScrubber', Summary) > 0) and
          (Pos('XFastBoot', Summary) > 0) and
          (Pos('XHardwareScaler', Summary) > 0),
      'FormatStatusSummary', 'Contains all subsystem & external hook telemetry');

    { 7. Clean reverse-order Shutdown }
    Hub.Shutdown;
    Check((not Hub.Initialized) and
          (Hub.FramePacer = nil) and
          (Hub.PerfProfiler = nil) and
          (Hub.AssetCache = nil) and
          (Hub.PathfindPool = nil) and
          (Hub.Camera = nil) and
          (Hub.Audio = nil) and
          (Hub.HotkeyMap = nil) and
          (Hub.DesyncInspector = nil) and
          (Hub.ModManager = nil) and
          (Hub.ScriptHandles = nil) and
          (Hub.ModBridge = nil),
      'CleanShutdownAllNil', 'All subsystem objects cleanly destroyed');

    Check((GTestHookState.ScalerShutdowns = 1) and
          (GTestHookState.ScrubberShutdowns = 1) and
          (GTestHookState.FastBootShutdowns = 1) and
          (GTestHookState.ShutdownOrder = 'XHardwareScaler,XReplayScrubber,XFastBoot'),
      'ReverseOrderHookShutdown', 'ShutdownOrder=' + GTestHookState.ShutdownOrder);

    FreeAndNil(Hub);

    { 8. Verify Global EngineExt Singleton lifecycle }
    Check(EngineExt.Initialize(''), 'GlobalSingletonInit', 'EngineExt initialized with defaults');
    Check(HasEngineExtHub and EngineExt.Initialized and
          (EngineExt.ModBridge = nil),
      'GlobalSingletonOptInBridge', 'ModBridge remains OFF by default when not enabled in INI');
    ShutdownEngineExtHub;
    Check(not HasEngineExtHub, 'GlobalSingletonShutdown', 'ShutdownEngineExtHub released singleton');

    SL.Add('');
    SL.Add('--- Sample FormatStatusSummary ---');
    SL.Add(TrimRight(Summary));
    SL.Add('----------------------------------');
    SL.Add('Result: ' + IntToStr(Passed) + ' passed, ' + IntToStr(Failed) + ' failed.');

    Report := SL.Text;
    Result := (Failed = 0);
  finally
    FreeAndNil(Hub);
    if HasEngineExtHub then
      ShutdownEngineExtHub;
    if (TempIni <> '') and FileExists(TempIni) then
      DeleteFile(TempIni);
    SL.Free;
  end;
end;

function RunEngineExtHubSelfTest: Boolean;
var
  IgnoredReport: string;
begin
  Result := RunEngineExtHubSelfTest(IgnoredReport);
end;

initialization
  GGlobalHubLock := TCriticalSection.Create;

finalization
  ShutdownEngineExtHub;
  FreeAndNil(GGlobalHubLock);

end.
