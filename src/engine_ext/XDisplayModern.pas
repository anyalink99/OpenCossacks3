unit XDisplayModern;

{$IFDEF FPC}
  {$MODE DELPHI}
{$ENDIF}

{
  XDisplayModern - Modern Display, Borderless Fullscreen, High-DPI & Frame-Pacing Module
  ======================================================================================
  Designed for Cossacks 3 (Act 2 engine modernization).
  Compiles cleanly under both FPC 3.2.2 (x86_64-win64) and Delphi 7 (Win32).
  Zero hard DLL imports for modern Win10/Win8.1/WinMM APIs.

  Subsystems:
    1. Per-Monitor v2 DPI Awareness (dynamic user32 -> shcore -> legacy fallback)
    2. Monitor Enumeration & Borderless Fullscreen Window Mode (instant Alt-Tab,
       preserves OpenGL HWND/HDC/HGLRC without mode-switch teardown)
    3. Ultrawide / High-DPI UI & Viewport Scaling Math (Hor+ FOV for 16:9 / 21:9 /
       32:9, safe HUD scale, centered HUD safe zone, screen-space cursor clip rect)
    4. High-Precision Hybrid Frame Pacer (TFramePacer: QPC + Sleep + short spin-wait
       tail with optional dynamic timeBeginPeriod(1) management)
}

interface

uses
  Windows, SysUtils, Math;

const
  DISPLAY_DEFAULT_DPI          = 96;
  DISPLAY_REF_HEIGHT           = 1080;
  DISPLAY_REF_ASPECT           = 16.0 / 9.0;
  DISPLAY_DEFAULT_VFOV_DEG     = 45.0;
  DISPLAY_DEFAULT_MAX_HFOV_DEG = 135.0;
  DISPLAY_DEFAULT_MIN_HUD_SCALE = 0.5;
  DISPLAY_DEFAULT_MAX_HUD_SCALE = 4.0;
  DISPLAY_DEFAULT_SPIN_TAIL_MS = 2.0;

type
{$IFNDEF FPC}
  PtrInt  = Integer;
  PtrUInt = Cardinal;
{$ENDIF}

  THMonitor = THandle;

  TDpiAwarenessLevel = (
    dalUnaware,
    dalSystemAware,
    dalPerMonitorV1,
    dalPerMonitorV2
  );

  TDisplayWindowMode = (
    dwmWindowed,
    dwmBorderlessFullscreen,
    dwmExclusiveFullscreen
  );

  TAspectCategory = (
    acPortraitOrNarrow,
    acStandard4x3,
    acWidescreen16x10,
    acWidescreen16x9,
    acUltrawide21x9,
    acSuperUltrawide32x9
  );

  TDisplayMonitorInfo = record
    Index: Integer;
    Handle: THMonitor;
    Bounds: TRect;
    WorkArea: TRect;
    Width: Integer;
    Height: Integer;
    DpiX: Cardinal;
    DpiY: Cardinal;
    ScaleFactor: Single;
    RefreshRateHz: Integer;
    IsPrimary: Boolean;
    DeviceName: AnsiString;
  end;

  TDisplayMonitorArray = array of TDisplayMonitorInfo;

  TWindowedState = record
    Valid: Boolean;
    Style: PtrInt;
    ExStyle: PtrInt;
    Bounds: TRect;
    Placement: TWindowPlacement;
    WasMaximized: Boolean;
    DpiAtCapture: Cardinal;
  end;

  TViewportConfig = record
    ViewportWidth: Integer;
    ViewportHeight: Integer;
    Dpi: Cardinal;
    BaseVerticalFovDeg: Single;
    MaxHorizontalFovDeg: Single;
    ReferenceHudHeight: Integer;
    MinHudScale: Single;
    MaxHudScale: Single;
    MaxHudAspect: Single;        // <= 0 disables ultrawide HUD pillarbox clamp
    ClientOriginScreen: TPoint;
    CursorClipInsetPx: Integer;
  end;

  TViewportMetrics = record
    ViewportWidth: Integer;
    ViewportHeight: Integer;
    Dpi: Cardinal;
    DpiScale: Single;
    AspectRatio: Single;
    AspectCategory: TAspectCategory;
    IsUltrawide: Boolean;
    VerticalFovDeg: Single;
    HorizontalFovDeg: Single;
    FovClamped: Boolean;
    HudScale: Single;
    VirtualHudWidth: Integer;
    VirtualHudHeight: Integer;
    ViewportRect: TRect;
    HudSafeRect: TRect;
    CursorClipRect: TRect;
  end;

  TFramePacerStats = record
    TargetFps: Double;
    ActualFps: Double;
    LastFrameMs: Double;
    AverageFrameMs: Double;
    LastSleepMs: Double;
    LastSpinMs: Double;
    FrameCount: Int64;
    OverrunCount: Int64;
  end;

  TFramePacer = class
  private
    FFrequency: Int64;
    FTargetFps: Double;
    FTargetFrameTicks: Double;
    FSpinTailMs: Double;
    FSpinTailTicks: Int64;
    FUseHighResTimer: Boolean;
    FHighResTimerActive: Boolean;
    FInitialized: Boolean;
    FLastFrameEnd: Int64;
    FNextDeadline: Int64;
    FFracAccumulator: Double;
    FLastFrameMs: Double;
    FAverageFrameMs: Double;
    FSmoothedFps: Double;
    FLastSleepMs: Double;
    FLastSpinMs: Double;
    FFrameCount: Int64;
    FOverrunCount: Int64;
    procedure AcquireHighResTimer;
    procedure ReleaseHighResTimer;
    procedure RecalcTiming;
  public
    constructor Create(ATargetFps: Double = 60.0;
      ASpinTailMs: Double = DISPLAY_DEFAULT_SPIN_TAIL_MS;
      AUseHighResTimer: Boolean = True);
    destructor Destroy; override;
    procedure SetTargetFps(AFps: Double);
    procedure SetSpinTailMs(ASpinTailMs: Double);
    procedure Reset;
    procedure BeginFrame;
    function WaitForNextFrame: Double;
    function GetStats: TFramePacerStats;
    property TargetFps: Double read FTargetFps write SetTargetFps;
    property SpinTailMs: Double read FSpinTailMs write SetSpinTailMs;
    property HighResTimerActive: Boolean read FHighResTimerActive;
    property Frequency: Int64 read FFrequency;
    property LastFrameMs: Double read FLastFrameMs;
    property AverageFrameMs: Double read FAverageFrameMs;
    property SmoothedFps: Double read FSmoothedFps;
    property LastSleepMs: Double read FLastSleepMs;
    property LastSpinMs: Double read FLastSpinMs;
    property FrameCount: Int64 read FFrameCount;
    property OverrunCount: Int64 read FOverrunCount;
  end;

// 1. Per-Monitor v2 DPI Awareness (zero hard imports)
function EnableModernDpiAwareness: TDpiAwarenessLevel;
function GetCurrentDpiAwareness: TDpiAwarenessLevel;
function DpiAwarenessLevelToStr(Level: TDpiAwarenessLevel): AnsiString;
function GetMonitorDpi(Monitor: THMonitor; out DpiX, DpiY: Cardinal): Boolean;
function GetWindowDpi(Wnd: HWND): Cardinal;
function DpiToScaleFactor(Dpi: Cardinal): Single;

// 2. Monitor Enumeration & Borderless Fullscreen
function EnumDisplayMonitorsInfo: TDisplayMonitorArray;
function GetMonitorInfoForWindow(Wnd: HWND; out Info: TDisplayMonitorInfo): Boolean;
function GetMonitorInfoByIndex(MonitorIndex: Integer; out Info: TDisplayMonitorInfo): Boolean;
function CaptureWindowedState(Wnd: HWND; out SavedState: TWindowedState): Boolean;
function ApplyBorderlessFullscreen(Wnd: HWND; MonitorIndex: Integer = -1): Boolean; overload;
function ApplyBorderlessFullscreen(Wnd: HWND; MonitorIndex: Integer; out SavedState: TWindowedState): Boolean; overload;
function RestoreWindowedMode(Wnd: HWND; const SavedState: TWindowedState): Boolean;
function IsBorderlessFullscreen(Wnd: HWND): Boolean;

// 3. Ultrawide / High-DPI UI & Viewport Scaling Math
function DefaultViewportConfig(ViewportWidth, ViewportHeight: Integer;
  Dpi: Cardinal = DISPLAY_DEFAULT_DPI): TViewportConfig;
function ClassifyAspectRatio(AspectRatio: Single): TAspectCategory;
function AspectCategoryToStr(Category: TAspectCategory): AnsiString;
function ComputeHorPlusFovDeg(BaseVerticalFovDeg, AspectRatio: Single): Single;
function ComputeVerticalFovFromHorDeg(HorizontalFovDeg, AspectRatio: Single): Single;
function ComputeViewportMetrics(const Config: TViewportConfig): TViewportMetrics; overload;
function ComputeViewportMetrics(ViewportWidth, ViewportHeight: Integer;
  Dpi: Cardinal = DISPLAY_DEFAULT_DPI;
  BaseVerticalFovDeg: Single = DISPLAY_DEFAULT_VFOV_DEG): TViewportMetrics; overload;
function GetWindowCursorClipRect(Wnd: HWND; InsetPx: Integer; out ClipRect: TRect): Boolean;
function ApplyCursorClip(const ClipRect: TRect): Boolean;
function ReleaseCursorClip: Boolean;

// 4. High-Precision Timing Utilities
function QueryPerfFrequency: Int64;
function QueryPerfCounter: Int64;
function TicksToMs(Ticks, Frequency: Int64): Double;

implementation

const
  CCHDEVICENAME_EX            = 32;
  MONITOR_DEFAULTTONULL       = $00000000;
  MONITOR_DEFAULTTOPRIMARY    = $00000001;
  MONITOR_DEFAULTTONEAREST    = $00000002;
  MONITORINFOF_PRIMARY        = $00000001;
  ENUM_CURRENT_SETTINGS_VAL   = DWORD(-1);
  MDT_EFFECTIVE_DPI           = 0;
  PROCESS_DPI_UNAWARE         = 0;
  PROCESS_SYSTEM_DPI_AWARE    = 1;
  PROCESS_PER_MONITOR_DPI_AWARE = 2;
  E_ACCESSDENIED_HR           = Longint($80070005);
  TIMERR_NOERROR              = 0;

  // DPI_AWARENESS_CONTEXT pseudo-handles (sign-extended across Win32/Win64)
  DPI_CTX_UNAWARE             = PtrInt(-1);
  DPI_CTX_SYSTEM_AWARE        = PtrInt(-2);
  DPI_CTX_PER_MONITOR_V1      = PtrInt(-3);
  DPI_CTX_PER_MONITOR_V2      = PtrInt(-4);

type
  TDpiAwarenessContext = Pointer;

  TWinMonitorInfoA = packed record
    cbSize: DWORD;
    rcMonitor: TRect;
    rcWork: TRect;
    dwFlags: DWORD;
  end;
  PWinMonitorInfoA = ^TWinMonitorInfoA;

  TWinMonitorInfoExA = packed record
    cbSize: DWORD;
    rcMonitor: TRect;
    rcWork: TRect;
    dwFlags: DWORD;
    szDevice: array[0..CCHDEVICENAME_EX - 1] of AnsiChar;
  end;
  PWinMonitorInfoExA = ^TWinMonitorInfoExA;

  TMonitorEnumProc = function(hMon: THMonitor; hdcMon: HDC;
    lprcMon: PRect; dwData: PtrInt): BOOL; stdcall;

  // Dynamic WinAPI function pointer types (zero hard DLL imports)
  TSetProcessDpiAwarenessContextFn = function(Value: TDpiAwarenessContext): BOOL; stdcall;
  TGetThreadDpiAwarenessContextFn  = function: TDpiAwarenessContext; stdcall;
  TAreDpiAwarenessContextsEqualFn  = function(CtxA, CtxB: TDpiAwarenessContext): BOOL; stdcall;
  TSetProcessDPIAwareFn            = function: BOOL; stdcall;
  TIsProcessDPIAwareFn             = function: BOOL; stdcall;
  TGetDpiForWindowFn               = function(Wnd: HWND): UINT; stdcall;

  TSetProcessDpiAwarenessFn        = function(Value: Integer): Longint; stdcall;
  TGetProcessDpiAwarenessFn        = function(hProcess: THandle; out Value: Integer): Longint; stdcall;
  TGetDpiForMonitorFn              = function(hMon: THMonitor; DpiType: Integer;
    out DpiX, DpiY: UINT): Longint; stdcall;

  TMonitorFromWindowFn             = function(Wnd: HWND; dwFlags: DWORD): THMonitor; stdcall;
  TGetMonitorInfoAFn               = function(hMon: THMonitor; lpmi: PWinMonitorInfoA): BOOL; stdcall;
  TEnumDisplayMonitorsFn           = function(DC: HDC; lprcClip: PRect;
    lpfnEnum: TMonitorEnumProc; dwData: PtrInt): BOOL; stdcall;

  TTimeBeginEndPeriodFn            = function(uPeriod: UINT): UINT; stdcall;

  TMonitorEnumContext = record
    Items: TDisplayMonitorArray;
    Count: Integer;
  end;
  PMonitorEnumContext = ^TMonitorEnumContext;

var
  GUser32Handle: HMODULE = 0;
  GShcoreHandle: HMODULE = 0;
  GShcoreAttempted: Boolean = False;
  GWinmmHandle: HMODULE = 0;
  GWinmmAttempted: Boolean = False;

  GSetProcessDpiAwarenessContext: TSetProcessDpiAwarenessContextFn = nil;
  GGetThreadDpiAwarenessContext: TGetThreadDpiAwarenessContextFn = nil;
  GAreDpiAwarenessContextsEqual: TAreDpiAwarenessContextsEqualFn = nil;
  GSetProcessDPIAware: TSetProcessDPIAwareFn = nil;
  GIsProcessDPIAware: TIsProcessDPIAwareFn = nil;
  GGetDpiForWindow: TGetDpiForWindowFn = nil;

  GSetProcessDpiAwareness: TSetProcessDpiAwarenessFn = nil;
  GGetProcessDpiAwareness: TGetProcessDpiAwarenessFn = nil;
  GGetDpiForMonitor: TGetDpiForMonitorFn = nil;

  GMonitorFromWindow: TMonitorFromWindowFn = nil;
  GGetMonitorInfoA: TGetMonitorInfoAFn = nil;
  GEnumDisplayMonitors: TEnumDisplayMonitorsFn = nil;

  GTimeBeginPeriod: TTimeBeginEndPeriodFn = nil;
  GTimeEndPeriod: TTimeBeginEndPeriodFn = nil;

  GUser32Resolved: Boolean = False;

// 32-bit vs 64-bit safe WindowLongPtr bridge
{$IFDEF WIN64}
function WinGetWindowLongPtr(Wnd: HWND; nIndex: Integer): PtrInt; stdcall;
  external 'user32.dll' name 'GetWindowLongPtrA';
function WinSetWindowLongPtr(Wnd: HWND; nIndex: Integer; dwNewLong: PtrInt): PtrInt; stdcall;
  external 'user32.dll' name 'SetWindowLongPtrA';
{$ELSE}
function WinGetWindowLongPtr(Wnd: HWND; nIndex: Integer): PtrInt; stdcall;
  external 'user32.dll' name 'GetWindowLongA';
function WinSetWindowLongPtr(Wnd: HWND; nIndex: Integer; dwNewLong: PtrInt): PtrInt; stdcall;
  external 'user32.dll' name 'SetWindowLongA';
{$ENDIF}

function MakeRect(ALeft, ATop, ARight, ABottom: Integer): TRect;
begin
  Result.Left := ALeft;
  Result.Top := ATop;
  Result.Right := ARight;
  Result.Bottom := ABottom;
end;

function ClampSingle(Value, MinVal, MaxVal: Single): Single;
begin
  if Value < MinVal then
    Result := MinVal
  else if Value > MaxVal then
    Result := MaxVal
  else
    Result := Value;
end;

procedure EnsureUser32Procs;
begin
  if GUser32Resolved then
    Exit;
  GUser32Resolved := True;
  GUser32Handle := GetModuleHandleA('user32.dll');
  if GUser32Handle = 0 then
    GUser32Handle := LoadLibraryA('user32.dll');
  if GUser32Handle <> 0 then
  begin
    @GSetProcessDpiAwarenessContext := GetProcAddress(GUser32Handle, 'SetProcessDpiAwarenessContext');
    @GGetThreadDpiAwarenessContext  := GetProcAddress(GUser32Handle, 'GetThreadDpiAwarenessContext');
    @GAreDpiAwarenessContextsEqual  := GetProcAddress(GUser32Handle, 'AreDpiAwarenessContextsEqual');
    @GSetProcessDPIAware            := GetProcAddress(GUser32Handle, 'SetProcessDPIAware');
    @GIsProcessDPIAware             := GetProcAddress(GUser32Handle, 'IsProcessDPIAware');
    @GGetDpiForWindow               := GetProcAddress(GUser32Handle, 'GetDpiForWindow');
    @GMonitorFromWindow             := GetProcAddress(GUser32Handle, 'MonitorFromWindow');
    @GGetMonitorInfoA               := GetProcAddress(GUser32Handle, 'GetMonitorInfoA');
    @GEnumDisplayMonitors           := GetProcAddress(GUser32Handle, 'EnumDisplayMonitors');
  end;
end;

procedure EnsureShcoreProcs;
begin
  if GShcoreAttempted then
    Exit;
  GShcoreAttempted := True;
  GShcoreHandle := LoadLibraryA('shcore.dll');
  if GShcoreHandle <> 0 then
  begin
    @GSetProcessDpiAwareness := GetProcAddress(GShcoreHandle, 'SetProcessDpiAwareness');
    @GGetProcessDpiAwareness := GetProcAddress(GShcoreHandle, 'GetProcessDpiAwareness');
    @GGetDpiForMonitor       := GetProcAddress(GShcoreHandle, 'GetDpiForMonitor');
  end;
end;

procedure EnsureWinmmProcs;
begin
  if GWinmmAttempted then
    Exit;
  GWinmmAttempted := True;
  GWinmmHandle := LoadLibraryA('winmm.dll');
  if GWinmmHandle <> 0 then
  begin
    @GTimeBeginPeriod := GetProcAddress(GWinmmHandle, 'timeBeginPeriod');
    @GTimeEndPeriod   := GetProcAddress(GWinmmHandle, 'timeEndPeriod');
  end;
end;

// ============================================================================
// 1. Per-Monitor v2 DPI Awareness
// ============================================================================

function GetCurrentDpiAwareness: TDpiAwarenessLevel;
var
  Ctx: TDpiAwarenessContext;
  AwarenessVal: Integer;
begin
  Result := dalUnaware;
  EnsureUser32Procs;

  // Tier 1: Windows 10 1607+ DpiAwarenessContext query
  if Assigned(GGetThreadDpiAwarenessContext) and Assigned(GAreDpiAwarenessContextsEqual) then
  begin
    Ctx := GGetThreadDpiAwarenessContext();
    if GAreDpiAwarenessContextsEqual(Ctx, Pointer(DPI_CTX_PER_MONITOR_V2)) then
    begin
      Result := dalPerMonitorV2;
      Exit;
    end;
    if GAreDpiAwarenessContextsEqual(Ctx, Pointer(DPI_CTX_PER_MONITOR_V1)) then
    begin
      Result := dalPerMonitorV1;
      Exit;
    end;
    if GAreDpiAwarenessContextsEqual(Ctx, Pointer(DPI_CTX_SYSTEM_AWARE)) then
    begin
      Result := dalSystemAware;
      Exit;
    end;
    Result := dalUnaware;
    Exit;
  end;

  // Tier 2: Windows 8.1+ shcore.dll query
  EnsureShcoreProcs;
  if Assigned(GGetProcessDpiAwareness) then
  begin
    AwarenessVal := PROCESS_DPI_UNAWARE;
    if GGetProcessDpiAwareness(0, AwarenessVal) = 0 then
    begin
      case AwarenessVal of
        PROCESS_PER_MONITOR_DPI_AWARE: Result := dalPerMonitorV1;
        PROCESS_SYSTEM_DPI_AWARE:      Result := dalSystemAware;
      else
        Result := dalUnaware;
      end;
      Exit;
    end;
  end;

  // Tier 3: Windows Vista/7/8 user32.dll query
  if Assigned(GIsProcessDPIAware) and GIsProcessDPIAware() then
    Result := dalSystemAware;
end;

function EnableModernDpiAwareness: TDpiAwarenessLevel;
var
  LastErr: DWORD;
  Hr: Longint;
begin
  EnsureUser32Procs;

  // Tier 1: Per-Monitor v2 via user32!SetProcessDpiAwarenessContext (Win10 1703+)
  if Assigned(GSetProcessDpiAwarenessContext) then
  begin
    if GSetProcessDpiAwarenessContext(Pointer(DPI_CTX_PER_MONITOR_V2)) then
    begin
      Result := dalPerMonitorV2;
      Exit;
    end;
    LastErr := GetLastError;
    if LastErr = ERROR_ACCESS_DENIED then
    begin
      // Already set by manifest or prior call; report actual active level
      Result := GetCurrentDpiAwareness;
      Exit;
    end;
    // Older Win10 (1607) may not know PMv2: try PMv1 via context API
    if GSetProcessDpiAwarenessContext(Pointer(DPI_CTX_PER_MONITOR_V1)) then
    begin
      Result := dalPerMonitorV1;
      Exit;
    end;
    LastErr := GetLastError;
    if LastErr = ERROR_ACCESS_DENIED then
    begin
      Result := GetCurrentDpiAwareness;
      Exit;
    end;
  end;

  // Tier 2: Per-Monitor v1 via shcore!SetProcessDpiAwareness (Win8.1+)
  EnsureShcoreProcs;
  if Assigned(GSetProcessDpiAwareness) then
  begin
    Hr := GSetProcessDpiAwareness(PROCESS_PER_MONITOR_DPI_AWARE);
    if Hr = 0 then
    begin
      Result := dalPerMonitorV1;
      Exit;
    end;
    if Hr = E_ACCESSDENIED_HR then
    begin
      Result := GetCurrentDpiAwareness;
      Exit;
    end;
  end;

  // Tier 3: System DPI aware via user32!SetProcessDPIAware (Win Vista/7/8)
  if Assigned(GSetProcessDPIAware) then
  begin
    if GSetProcessDPIAware() then
    begin
      Result := dalSystemAware;
      Exit;
    end;
  end;

  Result := GetCurrentDpiAwareness;
end;

function DpiAwarenessLevelToStr(Level: TDpiAwarenessLevel): AnsiString;
begin
  case Level of
    dalUnaware:      Result := 'Unaware';
    dalSystemAware:  Result := 'SystemAware';
    dalPerMonitorV1: Result := 'PerMonitorV1';
    dalPerMonitorV2: Result := 'PerMonitorV2';
  else
    Result := 'Unknown';
  end;
end;

function GetDesktopFallbackDpi(out DpiX, DpiY: Cardinal): Boolean;
var
  DC: HDC;
  X, Y: Integer;
begin
  DpiX := DISPLAY_DEFAULT_DPI;
  DpiY := DISPLAY_DEFAULT_DPI;
  DC := GetDC(0);
  if DC <> 0 then
  begin
    X := GetDeviceCaps(DC, LOGPIXELSX);
    Y := GetDeviceCaps(DC, LOGPIXELSY);
    ReleaseDC(0, DC);
    if X > 0 then DpiX := Cardinal(X);
    if Y > 0 then DpiY := Cardinal(Y);
    Result := True;
  end
  else
    Result := False;
end;

function GetMonitorDpi(Monitor: THMonitor; out DpiX, DpiY: Cardinal): Boolean;
var
  UX, UY: UINT;
begin
  DpiX := DISPLAY_DEFAULT_DPI;
  DpiY := DISPLAY_DEFAULT_DPI;
  EnsureShcoreProcs;
  if (Monitor <> 0) and Assigned(GGetDpiForMonitor) then
  begin
    UX := DISPLAY_DEFAULT_DPI;
    UY := DISPLAY_DEFAULT_DPI;
    if GGetDpiForMonitor(Monitor, MDT_EFFECTIVE_DPI, UX, UY) = 0 then
    begin
      if UX > 0 then DpiX := UX;
      if UY > 0 then DpiY := UY;
      Result := True;
      Exit;
    end;
  end;
  Result := GetDesktopFallbackDpi(DpiX, DpiY);
end;

function GetWindowDpi(Wnd: HWND): Cardinal;
var
  DpiVal: UINT;
  Mon: THMonitor;
  DpiX, DpiY: Cardinal;
begin
  Result := DISPLAY_DEFAULT_DPI;
  EnsureUser32Procs;

  // Win10 1607+ direct window DPI query
  if (Wnd <> 0) and Assigned(GGetDpiForWindow) then
  begin
    DpiVal := GGetDpiForWindow(Wnd);
    if DpiVal > 0 then
    begin
      Result := DpiVal;
      Exit;
    end;
  end;

  // Win8.1+ monitor DPI query via MonitorFromWindow
  if (Wnd <> 0) and Assigned(GMonitorFromWindow) then
  begin
    Mon := GMonitorFromWindow(Wnd, MONITOR_DEFAULTTONEAREST);
    if (Mon <> 0) and GetMonitorDpi(Mon, DpiX, DpiY) then
    begin
      Result := DpiX;
      Exit;
    end;
  end;

  if GetDesktopFallbackDpi(DpiX, DpiY) then
    Result := DpiX;
end;

function DpiToScaleFactor(Dpi: Cardinal): Single;
begin
  if Dpi = 0 then
    Result := 1.0
  else
    Result := Dpi / DISPLAY_DEFAULT_DPI;
end;

// ============================================================================
// 2. Monitor Enumeration & Borderless Fullscreen
// ============================================================================

function QueryDeviceRefreshRateHz(const DeviceName: AnsiString): Integer;
var
  DevMode: TDevMode;
begin
  Result := 0;
  FillChar(DevMode, SizeOf(DevMode), 0);
  DevMode.dmSize := SizeOf(DevMode);
  if DeviceName <> '' then
  begin
    if EnumDisplaySettingsA(PAnsiChar(DeviceName), ENUM_CURRENT_SETTINGS_VAL, DevMode) then
      Result := Integer(DevMode.dmDisplayFrequency);
  end
  else
  begin
    if EnumDisplaySettingsA(nil, ENUM_CURRENT_SETTINGS_VAL, DevMode) then
      Result := Integer(DevMode.dmDisplayFrequency);
  end;
end;

procedure ClearMonitorInfo(out Info: TDisplayMonitorInfo);
begin
  Info.Index := 0;
  Info.Handle := 0;
  Info.Bounds := MakeRect(0, 0, 0, 0);
  Info.WorkArea := MakeRect(0, 0, 0, 0);
  Info.Width := 0;
  Info.Height := 0;
  Info.DpiX := DISPLAY_DEFAULT_DPI;
  Info.DpiY := DISPLAY_DEFAULT_DPI;
  Info.ScaleFactor := 1.0;
  Info.RefreshRateHz := 0;
  Info.IsPrimary := False;
  Info.DeviceName := '';
end;

function PopulateMonitorInfo(hMon: THMonitor; Index: Integer;
  out Info: TDisplayMonitorInfo): Boolean;
var
  MiEx: TWinMonitorInfoExA;
  DpiX, DpiY: Cardinal;
begin
  ClearMonitorInfo(Info);
  EnsureUser32Procs;
  Result := False;
  if (hMon = 0) or (not Assigned(GGetMonitorInfoA)) then
    Exit;

  FillChar(MiEx, SizeOf(MiEx), 0);
  MiEx.cbSize := SizeOf(MiEx);
  if not GGetMonitorInfoA(hMon, PWinMonitorInfoA(@MiEx)) then
    Exit;

  Info.Index := Index;
  Info.Handle := hMon;
  Info.Bounds := MiEx.rcMonitor;
  Info.WorkArea := MiEx.rcWork;
  Info.Width := MiEx.rcMonitor.Right - MiEx.rcMonitor.Left;
  Info.Height := MiEx.rcMonitor.Bottom - MiEx.rcMonitor.Top;
  Info.IsPrimary := (MiEx.dwFlags and MONITORINFOF_PRIMARY) <> 0;
  Info.DeviceName := AnsiString(PAnsiChar(@MiEx.szDevice[0]));
  GetMonitorDpi(hMon, DpiX, DpiY);
  Info.DpiX := DpiX;
  Info.DpiY := DpiY;
  Info.ScaleFactor := DpiToScaleFactor(DpiX);
  Info.RefreshRateHz := QueryDeviceRefreshRateHz(Info.DeviceName);
  Result := True;
end;

function InternalMonitorEnumProc(hMon: THMonitor; hdcMon: HDC;
  lprcMon: PRect; dwData: PtrInt): BOOL; stdcall;
var
  Ctx: PMonitorEnumContext;
  Info: TDisplayMonitorInfo;
begin
  Result := True;
  if dwData = 0 then
    Exit;
  // Silence unused parameter hints
  if (hdcMon = 0) and (lprcMon = nil) then ;

  Ctx := PMonitorEnumContext(dwData);
  if PopulateMonitorInfo(hMon, Ctx^.Count, Info) then
  begin
    SetLength(Ctx^.Items, Ctx^.Count + 1);
    Ctx^.Items[Ctx^.Count] := Info;
    Inc(Ctx^.Count);
  end;
end;

function EnumDisplayMonitorsInfo: TDisplayMonitorArray;
var
  Ctx: TMonitorEnumContext;
  FallbackInfo: TDisplayMonitorInfo;
  DpiX, DpiY: Cardinal;
begin
  Result := nil;
  EnsureUser32Procs;

  Ctx.Items := nil;
  Ctx.Count := 0;
  if Assigned(GEnumDisplayMonitors) then
  begin
    GEnumDisplayMonitors(0, nil, @InternalMonitorEnumProc, PtrInt(@Ctx));
    if Ctx.Count > 0 then
    begin
      Result := Ctx.Items;
      Exit;
    end;
  end;

  // Fallback for environments where EnumDisplayMonitors is unavailable
  ClearMonitorInfo(FallbackInfo);
  FallbackInfo.Index := 0;
  FallbackInfo.Handle := 0;
  FallbackInfo.Width := GetSystemMetrics(SM_CXSCREEN);
  FallbackInfo.Height := GetSystemMetrics(SM_CYSCREEN);
  FallbackInfo.Bounds := MakeRect(0, 0, FallbackInfo.Width, FallbackInfo.Height);
  FallbackInfo.WorkArea := FallbackInfo.Bounds;
  GetDesktopFallbackDpi(DpiX, DpiY);
  FallbackInfo.DpiX := DpiX;
  FallbackInfo.DpiY := DpiY;
  FallbackInfo.ScaleFactor := DpiToScaleFactor(DpiX);
  FallbackInfo.RefreshRateHz := QueryDeviceRefreshRateHz('');
  FallbackInfo.IsPrimary := True;
  FallbackInfo.DeviceName := 'DISPLAY1';
  SetLength(Result, 1);
  Result[0] := FallbackInfo;
end;

function GetMonitorInfoForWindow(Wnd: HWND; out Info: TDisplayMonitorInfo): Boolean;
var
  hMon: THMonitor;
  Monitors: TDisplayMonitorArray;
  I: Integer;
begin
  ClearMonitorInfo(Info);
  EnsureUser32Procs;
  Result := False;

  if Assigned(GMonitorFromWindow) then
  begin
    hMon := GMonitorFromWindow(Wnd, MONITOR_DEFAULTTONEAREST);
    if hMon <> 0 then
    begin
      Result := PopulateMonitorInfo(hMon, -1, Info);
      if Result then
      begin
        // Resolve matching monitor index if enumerated
        Monitors := EnumDisplayMonitorsInfo;
        for I := 0 to Length(Monitors) - 1 do
        begin
          if Monitors[I].Handle = hMon then
          begin
            Info.Index := I;
            Break;
          end;
        end;
        Exit;
      end;
    end;
  end;

  Monitors := EnumDisplayMonitorsInfo;
  if Length(Monitors) > 0 then
  begin
    Info := Monitors[0];
    Result := True;
  end;
end;

function GetMonitorInfoByIndex(MonitorIndex: Integer; out Info: TDisplayMonitorInfo): Boolean;
var
  Monitors: TDisplayMonitorArray;
begin
  ClearMonitorInfo(Info);
  Result := False;
  if MonitorIndex < 0 then
    Exit;
  Monitors := EnumDisplayMonitorsInfo;
  if MonitorIndex < Length(Monitors) then
  begin
    Info := Monitors[MonitorIndex];
    Result := True;
  end;
end;

function CaptureWindowedState(Wnd: HWND; out SavedState: TWindowedState): Boolean;
begin
  FillChar(SavedState, SizeOf(SavedState), 0);
  Result := False;
  if (Wnd = 0) or (not IsWindow(Wnd)) then
    Exit;

  SavedState.Style := WinGetWindowLongPtr(Wnd, GWL_STYLE);
  SavedState.ExStyle := WinGetWindowLongPtr(Wnd, GWL_EXSTYLE);
  if not GetWindowRect(Wnd, SavedState.Bounds) then
    Exit;
  SavedState.Placement.length := SizeOf(TWindowPlacement);
  GetWindowPlacement(Wnd, @SavedState.Placement);
  SavedState.WasMaximized := IsZoomed(Wnd);
  SavedState.DpiAtCapture := GetWindowDpi(Wnd);
  SavedState.Valid := True;
  Result := True;
end;

function ApplyBorderlessFullscreen(Wnd: HWND; MonitorIndex: Integer;
  out SavedState: TWindowedState): Boolean;
begin
  FillChar(SavedState, SizeOf(SavedState), 0);
  Result := False;
  if (Wnd = 0) or (not IsWindow(Wnd)) then
    Exit;

  if not CaptureWindowedState(Wnd, SavedState) then
    Exit;

  Result := ApplyBorderlessFullscreen(Wnd, MonitorIndex);
end;

function ApplyBorderlessFullscreen(Wnd: HWND; MonitorIndex: Integer): Boolean;
const
  CHROME_STYLE_MASK: PtrInt =
    WS_CAPTION or WS_THICKFRAME or WS_MINIMIZEBOX or
    WS_MAXIMIZEBOX or WS_SYSMENU or WS_BORDER or WS_DLGFRAME;
  CHROME_EXSTYLE_MASK: PtrInt =
    WS_EX_DLGMODALFRAME or WS_EX_CLIENTEDGE or
    WS_EX_STATICEDGE or WS_EX_WINDOWEDGE;
var
  MonInfo: TDisplayMonitorInfo;
  Style, ExStyle: PtrInt;
  NewStyle, NewExStyle: PtrInt;
  TargetW, TargetH: Integer;
  SwpFlags: UINT;
begin
  Result := False;
  if (Wnd = 0) or (not IsWindow(Wnd)) then
    Exit;

  // Resolve target monitor: explicit index if valid, else monitor containing Wnd
  if (MonitorIndex < 0) or (not GetMonitorInfoByIndex(MonitorIndex, MonInfo)) then
  begin
    if not GetMonitorInfoForWindow(Wnd, MonInfo) then
      Exit;
  end;

  TargetW := MonInfo.Bounds.Right - MonInfo.Bounds.Left;
  TargetH := MonInfo.Bounds.Bottom - MonInfo.Bounds.Top;
  if (TargetW <= 0) or (TargetH <= 0) then
    Exit;

  Style := WinGetWindowLongPtr(Wnd, GWL_STYLE);
  ExStyle := WinGetWindowLongPtr(Wnd, GWL_EXSTYLE);

  // Strip title bar/borders and apply WS_POPUP while keeping existing HWND & OpenGL context intact
  NewStyle := (Style and (not CHROME_STYLE_MASK)) or PtrInt(WS_POPUP);
  NewExStyle := ExStyle and (not CHROME_EXSTYLE_MASK);

  WinSetWindowLongPtr(Wnd, GWL_STYLE, NewStyle);
  WinSetWindowLongPtr(Wnd, GWL_EXSTYLE, NewExStyle);

  // Use HWND_TOP (not HWND_TOPMOST) so Alt-Tab switches instantly without fighting other windows
  SwpFlags := SWP_NOOWNERZORDER or SWP_FRAMECHANGED;
  if not IsWindowVisible(Wnd) then
    SwpFlags := SwpFlags or SWP_NOACTIVATE;

  Result := SetWindowPos(
    Wnd,
    HWND_TOP,
    MonInfo.Bounds.Left,
    MonInfo.Bounds.Top,
    TargetW,
    TargetH,
    SwpFlags
  );
end;

function RestoreWindowedMode(Wnd: HWND; const SavedState: TWindowedState): Boolean;
var
  Width, Height: Integer;
  PlacementCopy: TWindowPlacement;
  SwpFlags: UINT;
begin
  Result := False;
  if (Wnd = 0) or (not IsWindow(Wnd)) or (not SavedState.Valid) then
    Exit;

  WinSetWindowLongPtr(Wnd, GWL_STYLE, SavedState.Style);
  WinSetWindowLongPtr(Wnd, GWL_EXSTYLE, SavedState.ExStyle);

  Width := SavedState.Bounds.Right - SavedState.Bounds.Left;
  Height := SavedState.Bounds.Bottom - SavedState.Bounds.Top;
  if Width < 64 then Width := 640;
  if Height < 64 then Height := 480;

  SwpFlags := SWP_NOOWNERZORDER or SWP_FRAMECHANGED;
  if not IsWindowVisible(Wnd) then
    SwpFlags := SwpFlags or SWP_NOACTIVATE;

  if SavedState.WasMaximized and (SavedState.Placement.length = SizeOf(TWindowPlacement)) then
  begin
    PlacementCopy := SavedState.Placement;
    SetWindowPlacement(Wnd, @PlacementCopy);
    Result := SetWindowPos(Wnd, HWND_NOTOPMOST, 0, 0, 0, 0,
      SwpFlags or SWP_NOMOVE or SWP_NOSIZE);
  end
  else
  begin
    Result := SetWindowPos(
      Wnd,
      HWND_NOTOPMOST,
      SavedState.Bounds.Left,
      SavedState.Bounds.Top,
      Width,
      Height,
      SwpFlags
    );
  end;
end;

function IsBorderlessFullscreen(Wnd: HWND): Boolean;
var
  Style: PtrInt;
  WinRect: TRect;
  MonInfo: TDisplayMonitorInfo;
begin
  Result := False;
  if (Wnd = 0) or (not IsWindow(Wnd)) then
    Exit;

  Style := WinGetWindowLongPtr(Wnd, GWL_STYLE);
  if ((Style and WS_CAPTION) <> 0) or ((Style and WS_THICKFRAME) <> 0) then
    Exit;

  if not GetWindowRect(Wnd, WinRect) then
    Exit;
  if not GetMonitorInfoForWindow(Wnd, MonInfo) then
    Exit;

  Result :=
    (WinRect.Left = MonInfo.Bounds.Left) and
    (WinRect.Top = MonInfo.Bounds.Top) and
    (WinRect.Right = MonInfo.Bounds.Right) and
    (WinRect.Bottom = MonInfo.Bounds.Bottom);
end;

// ============================================================================
// 3. Ultrawide / High-DPI UI & Viewport Scaling Math
// ============================================================================

function DefaultViewportConfig(ViewportWidth, ViewportHeight: Integer;
  Dpi: Cardinal): TViewportConfig;
begin
  FillChar(Result, SizeOf(Result), 0);
  Result.ViewportWidth := ViewportWidth;
  Result.ViewportHeight := ViewportHeight;
  if Dpi = 0 then
    Result.Dpi := DISPLAY_DEFAULT_DPI
  else
    Result.Dpi := Dpi;
  Result.BaseVerticalFovDeg := DISPLAY_DEFAULT_VFOV_DEG;
  Result.MaxHorizontalFovDeg := DISPLAY_DEFAULT_MAX_HFOV_DEG;
  Result.ReferenceHudHeight := DISPLAY_REF_HEIGHT;
  Result.MinHudScale := DISPLAY_DEFAULT_MIN_HUD_SCALE;
  Result.MaxHudScale := DISPLAY_DEFAULT_MAX_HUD_SCALE;
  Result.MaxHudAspect := DISPLAY_REF_ASPECT;
  Result.ClientOriginScreen.X := 0;
  Result.ClientOriginScreen.Y := 0;
  Result.CursorClipInsetPx := 0;
end;

function ClassifyAspectRatio(AspectRatio: Single): TAspectCategory;
begin
  if AspectRatio < 1.20 then
    Result := acPortraitOrNarrow
  else if AspectRatio < 1.48 then
    Result := acStandard4x3
  else if AspectRatio < 1.69 then
    Result := acWidescreen16x10
  else if AspectRatio < 2.10 then
    Result := acWidescreen16x9
  else if AspectRatio < 3.00 then
    Result := acUltrawide21x9
  else
    Result := acSuperUltrawide32x9;
end;

function AspectCategoryToStr(Category: TAspectCategory): AnsiString;
begin
  case Category of
    acPortraitOrNarrow:   Result := 'Portrait/Narrow';
    acStandard4x3:        Result := '4:3';
    acWidescreen16x10:    Result := '16:10';
    acWidescreen16x9:     Result := '16:9';
    acUltrawide21x9:      Result := '21:9 Ultrawide';
    acSuperUltrawide32x9: Result := '32:9 Super-Ultrawide';
  else
    Result := 'Custom';
  end;
end;

function ComputeHorPlusFovDeg(BaseVerticalFovDeg, AspectRatio: Single): Single;
var
  SafeVFov, SafeAspect: Double;
  VFovRad, HFovRad: Double;
begin
  SafeVFov := ClampSingle(BaseVerticalFovDeg, 10.0, 150.0);
  if AspectRatio < 0.25 then
    SafeAspect := 0.25
  else
    SafeAspect := AspectRatio;

  VFovRad := SafeVFov * (Pi / 180.0);
  HFovRad := 2.0 * ArcTan(Tan(VFovRad * 0.5) * SafeAspect);
  Result := HFovRad * (180.0 / Pi);
end;

function ComputeVerticalFovFromHorDeg(HorizontalFovDeg, AspectRatio: Single): Single;
var
  SafeHFov, SafeAspect: Double;
  HFovRad, VFovRad: Double;
begin
  SafeHFov := ClampSingle(HorizontalFovDeg, 10.0, 175.0);
  if AspectRatio < 0.25 then
    SafeAspect := 0.25
  else
    SafeAspect := AspectRatio;

  HFovRad := SafeHFov * (Pi / 180.0);
  VFovRad := 2.0 * ArcTan(Tan(HFovRad * 0.5) / SafeAspect);
  Result := VFovRad * (180.0 / Pi);
end;

function ComputeViewportMetrics(const Config: TViewportConfig): TViewportMetrics;
var
  W, H: Integer;
  DpiVal: Cardinal;
  RefH: Integer;
  RefW: Single;
  BaseVFov, MaxHFov: Single;
  MinScale, MaxScale: Single;
  BaseScale, CandidateScale, MaxPlayableScale: Single;
  SafeW, MarginX: Integer;
  Inset, ClipL, ClipT, ClipR, ClipB: Integer;
begin
  FillChar(Result, SizeOf(Result), 0);

  W := Config.ViewportWidth;
  H := Config.ViewportHeight;
  if W < 1 then W := 1;
  if H < 1 then H := 1;

  DpiVal := Config.Dpi;
  if DpiVal = 0 then
    DpiVal := DISPLAY_DEFAULT_DPI;

  RefH := Config.ReferenceHudHeight;
  if RefH < 100 then
    RefH := DISPLAY_REF_HEIGHT;

  MinScale := Config.MinHudScale;
  if MinScale <= 0.0 then
    MinScale := DISPLAY_DEFAULT_MIN_HUD_SCALE;
  MaxScale := Config.MaxHudScale;
  if MaxScale < MinScale then
    MaxScale := Max(MinScale, DISPLAY_DEFAULT_MAX_HUD_SCALE);

  BaseVFov := Config.BaseVerticalFovDeg;
  if BaseVFov <= 0.0 then
    BaseVFov := DISPLAY_DEFAULT_VFOV_DEG;
  BaseVFov := ClampSingle(BaseVFov, 10.0, 150.0);

  MaxHFov := Config.MaxHorizontalFovDeg;
  if MaxHFov <= 0.0 then
    MaxHFov := DISPLAY_DEFAULT_MAX_HFOV_DEG;
  MaxHFov := ClampSingle(MaxHFov, 30.0, 175.0);

  Result.ViewportWidth := W;
  Result.ViewportHeight := H;
  Result.Dpi := DpiVal;
  Result.DpiScale := DpiToScaleFactor(DpiVal);
  Result.AspectRatio := W / H;
  Result.AspectCategory := ClassifyAspectRatio(Result.AspectRatio);
  Result.IsUltrawide := Result.AspectRatio >= 2.10;

  // Hor+ FOV calculation with optional ceiling clamp (keeps projection consistent)
  Result.VerticalFovDeg := BaseVFov;
  Result.HorizontalFovDeg := ComputeHorPlusFovDeg(BaseVFov, Result.AspectRatio);
  if Result.HorizontalFovDeg > MaxHFov then
  begin
    Result.HorizontalFovDeg := MaxHFov;
    Result.VerticalFovDeg := ComputeVerticalFovFromHorDeg(MaxHFov, Result.AspectRatio);
    Result.FovClamped := True;
  end
  else
    Result.FovClamped := False;

  // Safe HUD scale combining resolution height/width reference and High-DPI scale
  RefW := RefH * DISPLAY_REF_ASPECT;
  BaseScale := Min(W / RefW, H / RefH);
  if Result.DpiScale > 1.0 then
    CandidateScale := Max(BaseScale, Result.DpiScale)
  else
    CandidateScale := BaseScale;

  // Guard against overflowing minimum playable logical HUD canvas (1024x600)
  MaxPlayableScale := Min(W / 1024.0, H / 600.0);
  if (MaxPlayableScale > 0.0) and (CandidateScale > MaxPlayableScale) then
    CandidateScale := Max(BaseScale, MaxPlayableScale);

  Result.HudScale := ClampSingle(CandidateScale, MinScale, MaxScale);
  Result.VirtualHudWidth := Max(1, Round(W / Result.HudScale));
  Result.VirtualHudHeight := Max(1, Round(H / Result.HudScale));

  // Full 3D viewport rect (client coordinates)
  Result.ViewportRect := MakeRect(0, 0, W, H);

  // Ultrawide HUD safe zone (centered if aspect exceeds MaxHudAspect)
  if (Config.MaxHudAspect > 0.0) and (Result.AspectRatio > Config.MaxHudAspect) then
  begin
    SafeW := Round(H * Config.MaxHudAspect);
    if SafeW > W then SafeW := W;
    if SafeW < 1 then SafeW := 1;
    MarginX := (W - SafeW) div 2;
    Result.HudSafeRect := MakeRect(MarginX, 0, MarginX + SafeW, H);
  end
  else
    Result.HudSafeRect := Result.ViewportRect;

  // Screen-space cursor clip rect for multi-monitor RTS edge-scrolling
  Inset := Config.CursorClipInsetPx;
  if Inset < 0 then
    Inset := 0;
  if Inset * 2 >= W then
    Inset := (W - 1) div 2;
  if Inset * 2 >= H then
    Inset := (H - 1) div 2;

  ClipL := Config.ClientOriginScreen.X + Inset;
  ClipT := Config.ClientOriginScreen.Y + Inset;
  ClipR := Config.ClientOriginScreen.X + W - Inset;
  ClipB := Config.ClientOriginScreen.Y + H - Inset;
  if ClipR <= ClipL then ClipR := ClipL + 1;
  if ClipB <= ClipT then ClipB := ClipT + 1;
  Result.CursorClipRect := MakeRect(ClipL, ClipT, ClipR, ClipB);
end;

function ComputeViewportMetrics(ViewportWidth, ViewportHeight: Integer;
  Dpi: Cardinal; BaseVerticalFovDeg: Single): TViewportMetrics;
var
  Cfg: TViewportConfig;
begin
  Cfg := DefaultViewportConfig(ViewportWidth, ViewportHeight, Dpi);
  Cfg.BaseVerticalFovDeg := BaseVerticalFovDeg;
  Result := ComputeViewportMetrics(Cfg);
end;

function GetWindowCursorClipRect(Wnd: HWND; InsetPx: Integer;
  out ClipRect: TRect): Boolean;
var
  ClientR: TRect;
  TopLeft, BottomRight: TPoint;
  W, H, SafeInset: Integer;
begin
  FillChar(ClipRect, SizeOf(ClipRect), 0);
  Result := False;
  if (Wnd = 0) or (not IsWindow(Wnd)) then
    Exit;
  if not GetClientRect(Wnd, ClientR) then
    Exit;

  TopLeft.X := ClientR.Left;
  TopLeft.Y := ClientR.Top;
  BottomRight.X := ClientR.Right;
  BottomRight.Y := ClientR.Bottom;
  if (not ClientToScreen(Wnd, TopLeft)) or (not ClientToScreen(Wnd, BottomRight)) then
    Exit;

  W := BottomRight.X - TopLeft.X;
  H := BottomRight.Y - TopLeft.Y;
  if (W <= 0) or (H <= 0) then
    Exit;

  SafeInset := InsetPx;
  if SafeInset < 0 then SafeInset := 0;
  if SafeInset * 2 >= W then SafeInset := (W - 1) div 2;
  if SafeInset * 2 >= H then SafeInset := (H - 1) div 2;

  ClipRect := MakeRect(
    TopLeft.X + SafeInset,
    TopLeft.Y + SafeInset,
    BottomRight.X - SafeInset,
    BottomRight.Y - SafeInset
  );
  Result := True;
end;

function ApplyCursorClip(const ClipRect: TRect): Boolean;
begin
  Result := Windows.ClipCursor(@ClipRect);
end;

function ReleaseCursorClip: Boolean;
begin
  Result := Windows.ClipCursor(nil);
end;

// ============================================================================
// 4. High-Precision Hybrid Frame Pacer (TFramePacer)
// ============================================================================

function QueryPerfFrequency: Int64;
begin
  Result := 0;
  if (not QueryPerformanceFrequency(Result)) or (Result <= 0) then
    Result := 1000;
end;

function QueryPerfCounter: Int64;
begin
  Result := 0;
  if not QueryPerformanceCounter(Result) then
  begin
{$IFDEF FPC}
    Result := Int64(GetTickCount64);
{$ELSE}
    Result := Int64(GetTickCount);
{$ENDIF}
  end;
end;

function TicksToMs(Ticks, Frequency: Int64): Double;
begin
  if Frequency <= 0 then
    Result := 0.0
  else
    Result := (Ticks * 1000.0) / Frequency;
end;

{ TFramePacer }

constructor TFramePacer.Create(ATargetFps: Double; ASpinTailMs: Double;
  AUseHighResTimer: Boolean);
begin
  inherited Create;
  FFrequency := QueryPerfFrequency;
  FUseHighResTimer := AUseHighResTimer;
  FHighResTimerActive := False;
  FTargetFps := ATargetFps;
  if FTargetFps < 0.0 then
    FTargetFps := 0.0;
  FSpinTailMs := ASpinTailMs;
  if FSpinTailMs < 0.0 then
    FSpinTailMs := 0.0
  else if FSpinTailMs > 10.0 then
    FSpinTailMs := 10.0;

  if FUseHighResTimer then
    AcquireHighResTimer;

  RecalcTiming;
  Reset;
end;

destructor TFramePacer.Destroy;
begin
  ReleaseHighResTimer;
  inherited Destroy;
end;

procedure TFramePacer.AcquireHighResTimer;
begin
  if FHighResTimerActive then
    Exit;
  EnsureWinmmProcs;
  if Assigned(GTimeBeginPeriod) then
  begin
    if GTimeBeginPeriod(1) = TIMERR_NOERROR then
      FHighResTimerActive := True;
  end;
end;

procedure TFramePacer.ReleaseHighResTimer;
begin
  if not FHighResTimerActive then
    Exit;
  if Assigned(GTimeEndPeriod) then
    GTimeEndPeriod(1);
  FHighResTimerActive := False;
end;

procedure TFramePacer.RecalcTiming;
begin
  if FTargetFps > 0.0 then
    FTargetFrameTicks := FFrequency / FTargetFps
  else
    FTargetFrameTicks := 0.0;

  FSpinTailTicks := Round((FSpinTailMs * FFrequency) / 1000.0);
  if FSpinTailTicks < 0 then
    FSpinTailTicks := 0;
end;

procedure TFramePacer.SetTargetFps(AFps: Double);
begin
  if AFps < 0.0 then
    AFps := 0.0;
  FTargetFps := AFps;
  RecalcTiming;
  Reset;
end;

procedure TFramePacer.SetSpinTailMs(ASpinTailMs: Double);
begin
  if ASpinTailMs < 0.0 then
    ASpinTailMs := 0.0
  else if ASpinTailMs > 10.0 then
    ASpinTailMs := 10.0;
  FSpinTailMs := ASpinTailMs;
  RecalcTiming;
end;

procedure TFramePacer.Reset;
var
  NowTicks: Int64;
begin
  NowTicks := QueryPerfCounter;
  FLastFrameEnd := NowTicks;
  FNextDeadline := NowTicks + Trunc(FTargetFrameTicks);
  FFracAccumulator := FTargetFrameTicks - Trunc(FTargetFrameTicks);
  FInitialized := True;
  FLastFrameMs := 0.0;
  FAverageFrameMs := 0.0;
  FSmoothedFps := 0.0;
  FLastSleepMs := 0.0;
  FLastSpinMs := 0.0;
  FFrameCount := 0;
  FOverrunCount := 0;
end;

procedure TFramePacer.BeginFrame;
var
  NowTicks: Int64;
begin
  if not FInitialized then
    Reset
  else if FFrameCount = 0 then
  begin
    NowTicks := QueryPerfCounter;
    FLastFrameEnd := NowTicks;
    FNextDeadline := NowTicks + Trunc(FTargetFrameTicks);
    FFracAccumulator := FTargetFrameTicks - Trunc(FTargetFrameTicks);
  end;
end;

function TFramePacer.WaitForNextFrame: Double;
var
  NowTicks, SleepStart, SpinStart: Int64;
  RemainingTicks, WholeStep: Int64;
  RemainingMs: Double;
  SleepMs: DWORD;
  FrameTicks: Int64;
  InstantFps: Double;
  StepDouble: Double;
begin
  if not FInitialized then
    Reset;

  NowTicks := QueryPerfCounter;
  FLastSleepMs := 0.0;
  FLastSpinMs := 0.0;

  if FTargetFps > 0.0 then
  begin
    RemainingTicks := FNextDeadline - NowTicks;
    if RemainingTicks > 0 then
    begin
      // Phase 1: Coarse Sleep to keep CPU idle during the bulk of frame wait
      if RemainingTicks > FSpinTailTicks then
      begin
        SleepStart := NowTicks;
        while RemainingTicks > FSpinTailTicks do
        begin
          RemainingMs := TicksToMs(RemainingTicks - FSpinTailTicks, FFrequency);
          if RemainingMs >= 2.0 then
            SleepMs := DWORD(Trunc(RemainingMs))
          else
            SleepMs := 1;
          Sleep(SleepMs);
          NowTicks := QueryPerfCounter;
          RemainingTicks := FNextDeadline - NowTicks;
        end;
        FLastSleepMs := TicksToMs(NowTicks - SleepStart, FFrequency);
      end;

      // Phase 2: Short high-precision spin-wait tail for sub-millisecond accuracy
      if NowTicks < FNextDeadline then
      begin
        SpinStart := NowTicks;
        while NowTicks < FNextDeadline do
          NowTicks := QueryPerfCounter;
        FLastSpinMs := TicksToMs(NowTicks - SpinStart, FFrequency);
      end;
    end
    else if (-RemainingTicks) > Round(FTargetFrameTicks * 0.25) then
      Inc(FOverrunCount);

    // Advance next deadline with fractional accumulator (zero drift on 144/240 FPS)
    StepDouble := FTargetFrameTicks + FFracAccumulator;
    WholeStep := Trunc(StepDouble);
    FFracAccumulator := StepDouble - WholeStep;

    // Resync after large stalls/hitches (> 1 frame behind) to avoid burst catch-up
    if (NowTicks - FNextDeadline) > WholeStep then
    begin
      FNextDeadline := NowTicks + WholeStep;
      FFracAccumulator := 0.0;
    end
    else
      FNextDeadline := FNextDeadline + WholeStep;
  end;

  FrameTicks := NowTicks - FLastFrameEnd;
  FLastFrameEnd := NowTicks;
  Result := TicksToMs(FrameTicks, FFrequency);
  FLastFrameMs := Result;
  Inc(FFrameCount);

  if Result > 0.0001 then
  begin
    InstantFps := 1000.0 / Result;
    if FFrameCount = 1 then
    begin
      FAverageFrameMs := Result;
      FSmoothedFps := InstantFps;
    end
    else
    begin
      // Exponential moving average (alpha = 0.1)
      FAverageFrameMs := FAverageFrameMs * 0.9 + Result * 0.1;
      FSmoothedFps := FSmoothedFps * 0.9 + InstantFps * 0.1;
    end;
  end;
end;

function TFramePacer.GetStats: TFramePacerStats;
begin
  Result.TargetFps := FTargetFps;
  Result.ActualFps := FSmoothedFps;
  Result.LastFrameMs := FLastFrameMs;
  Result.AverageFrameMs := FAverageFrameMs;
  Result.LastSleepMs := FLastSleepMs;
  Result.LastSpinMs := FLastSpinMs;
  Result.FrameCount := FFrameCount;
  Result.OverrunCount := FOverrunCount;
end;

initialization
  // Lazy dynamic loading on first API call (zero startup overhead / zero hard imports)

finalization
  if GWinmmHandle <> 0 then
  begin
    FreeLibrary(GWinmmHandle);
    GWinmmHandle := 0;
  end;
  if GShcoreHandle <> 0 then
  begin
    FreeLibrary(GShcoreHandle);
    GShcoreHandle := 0;
  end;

end.
