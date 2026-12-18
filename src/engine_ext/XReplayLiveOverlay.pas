unit XReplayLiveOverlay;

{******************************************************************************
  XReplayLiveOverlay - Authentic Cossacks 3 OpenGL 2D UI Engine,
  Zero-Jitter FPS/Perf HUD & Interactive Replay Control Bar
  =============================================================================
  Designed for Cossacks 3 (Act 2 Win64 engine modernization).
  Compiles cleanly with 0 errors and 0 warnings under BOTH:
    - Free Pascal 3.2.2 (x86_64-win64, -Mdelphi) -> Full OpenGL 2D renderer
      with cached GDI TrueType anti-aliased serif font atlas (ASCII + Latin-1
      + Latin Extended-A + Russian/Ukrainian Cyrillic + fixed-width tabular
      digits), 11-language Cossacks 3 localization (English default),
      procedural aged parchment & smoked-oak textures, forged-steel/bronze
      beveled frames, leather buttons, zero-jitter 250ms-throttled FPS HUD,
      and collapsible Replay Control Bar.
    - Borland Delphi 7.1 (DCC32.EXE, i386-win32) -> Clean lightweight no-op
      stub so Win32 builds pass cleanly.

  Dependencies:
    - Interface: SysUtils only (ZERO dependency on XPortSettings, OSWGui,
      XRecordManager, OSWOpenGL, LCL, or VCL).
    - Win64 Implementation: Windows (dynamic opengl32.dll + wglGetProcAddress
      + optional psapi.dll / kernel32.dll working-set RAM query, full GL state
      save/restore, and context-switch/no-context safety guards).
******************************************************************************}

{$IFDEF FPC}
  {$MODE DELPHI}
  {$H+}
  {$IFNDEF LINUX}
    {$DEFINE OVERLAY_WIN64_GL}
  {$ENDIF}
{$ELSE}
  {$H+}
{$ENDIF}
{$R-}
{$Q-}

interface

uses
  SysUtils{$IFDEF OVERLAY_WIN64_GL}, Classes{$ENDIF};

const
  OVERLAY_VERSION                = '2.0.0';

  { Shared Cossacks 3 UI TrueType font slots }
  C3UI_FONT_BODY                 = 0;  { 15px Georgia serif }
  C3UI_FONT_TITLE                = 1;  { 19px Bold Georgia serif }
  C3UI_FONT_SMALL                = 2;  { 13px Georgia serif }
  C3UI_FONT_COUNT                = 3;

  { Vector arrow directions for C3UIDrawArrowTriangle }
  C3UI_ARROW_LEFT                = 0;
  C3UI_ARROW_RIGHT               = 1;
  C3UI_ARROW_UP                  = 2;
  C3UI_ARROW_DOWN                = 3;

  { Mouse button constants }
  OVERLAY_MOUSE_LEFT             = 0;
  OVERLAY_MOUSE_RIGHT            = 1;
  OVERLAY_MOUSE_MIDDLE           = 2;

  { Cross-compiler Win32 Virtual-Key constants }
  OVERLAY_VK_RETURN              = $0D;
  OVERLAY_VK_ESCAPE              = $1B;
  OVERLAY_VK_SPACE               = $20;
  OVERLAY_VK_HOME                = $24;
  OVERLAY_VK_LEFT                = $25;
  OVERLAY_VK_UP                  = $26;
  OVERLAY_VK_RIGHT               = $27;
  OVERLAY_VK_DOWN                = $28;
  OVERLAY_VK_ADD                 = $6B;
  OVERLAY_VK_SUBTRACT            = $6D;
  OVERLAY_VK_F9                  = $78;
  OVERLAY_VK_F10                 = $79;
  OVERLAY_VK_F11                 = $7A;
  OVERLAY_VK_OEM_PLUS            = $BB;
  OVERLAY_VK_OEM_MINUS           = $BD;

  { FPS Overlay Modes }
  OVERLAY_FPS_OFF                = 0;
  OVERLAY_FPS_SIMPLE             = 1;  { FPS 144 }
  OVERLAY_FPS_FULL               = 2;  { FPS 144 * 6.9 ms * 612 MB }

  { FPS Overlay Corner Positions }
  OVERLAY_CORNER_TOP_LEFT        = 0;
  OVERLAY_CORNER_TOP_RIGHT       = 1;
  OVERLAY_CORNER_BOTTOM_LEFT     = 2;
  OVERLAY_CORNER_BOTTOM_RIGHT    = 3;

  { Speed presets shown on the Replay Control Bar }
  OVERLAY_SPEED_COUNT            = 6;
  OVERLAY_SPEED_PRESETS: array[0..OVERLAY_SPEED_COUNT - 1] of Double = (
    0.5, 1.0, 2.0, 4.0, 8.0, 16.0
  );

  { Legacy Port Settings row indices (retained for backward compatibility) }
  SETTING_ROW_JIT64              = 0;
  SETTING_ROW_FPS_HUD            = 1;
  SETTING_ROW_FPS_LIMIT          = 2;
  SETTING_ROW_VSYNC              = 3;
  SETTING_ROW_FASTBOOT           = 4;
  SETTING_ROW_CAMERA_ZOOM        = 5;
  SETTING_ROW_CLEAN_STEREO       = 6;
  SETTING_ROW_REPLAY_SCRUBBER    = 7;
  SETTING_ROW_SNAPSHOT_INTERVAL  = 8;
  SETTING_ROW_REPLAY_BAR         = 9;
  SETTING_ROW_COUNT              = 10;

  { VSync mode values }
  OVERLAY_VSYNC_OFF              = 0;
  OVERLAY_VSYNC_ON               = 1;
  OVERLAY_VSYNC_ADAPTIVE         = 2;

type
  { 11 official Cossacks 3 locales (data/locale/*), defaulting to English (ulEn) }
  TPortUILang = (
    ulEn,  { en - English (default) }
    ulRu,  { ru - Russian }
    ulUk,  { uk - Ukrainian }
    ulDe,  { de - German }
    ulFr,  { fr - French }
    ulPl,  { pl - Polish }
    ulEs,  { es - Spanish }
    ulIt,  { it - Italian }
    ulCs,  { cs - Czech }
    ulPo,  { po - Portuguese }
    ulTu   { tu - Turkish }
  );

  TDoubleDynArray = array of Double;

  TOverlayRect = record
    X: Single;
    Y: Single;
    W: Single;
    H: Single;
  end;

  { Read-only/live snapshot of replay + performance HUD state fed by host }
  TReplayOverlayState = record
    ReplayActive: Boolean;
    ShowReplayBar: Boolean;
    ReplayCollapsed: Boolean;
    ShowFpsOverlay: Boolean;
    FpsOverlayMode: Integer;         { 0=Off, 1=FPS, 2=FPS + ms + RAM }
    FpsOverlayCorner: Integer;       { 0=TL, 1=TR, 2=BL, 3=BR }
    ShowSettingsPanel: Boolean;
    NativeSettingsOpen: Boolean;
    NativeSettingsAnchorX: Integer;
    NativeSettingsAnchorY: Integer;
    NativeSettingsAnchorH: Integer;
    IsPaused: Boolean;
    IsSeeking: Boolean;
    CurrentTick: Integer;
    TotalTicks: Integer;
    TicksPerSecond: Double;
    CurrentTimeSec: Double;
    TotalTimeSec: Double;
    SpeedMultiplier: Double;
    SnapshotCount: Integer;
    SnapshotPositions: TDoubleDynArray;
    { Performance badge fields }
    Fps: Double;
    FrameTimeMs: Double;
    MemoryMB: Integer;
    Jit64Active: Boolean;
    ExtraBadgeText: AnsiString;
  end;

  { Decoupled view of Win64 Port Settings (retained for backward compatibility) }
  TPortSettingsView = record
    NativeJit64: Boolean;
    ShowFpsHud: Boolean;
    FpsLimit: Integer;
    VSyncMode: Integer;
    FastBoot: Boolean;
    ExtendedCameraZoom: Boolean;
    CleanStereoAudio: Boolean;
    ReplayScrubberEnabled: Boolean;
    ReplaySnapshotIntervalSec: Integer;
    ShowReplayControlBar: Boolean;
  end;

  { Introspection descriptor for a single row in the fallback Settings panel }
  TPortSettingsOverlayItem = record
    Id: Integer;
    LabelText: AnsiString;
    ValueText: AnsiString;
    IsHighlighted: Boolean;
  end;

  { Plain procedural callbacks so XProject can bind cleanly without coupling }
  TReplayOverlaySeekProc       = procedure(TargetNorm: Double; TargetTick: Integer);
  TReplayOverlayStepProc       = procedure(DeltaSeconds: Double);
  TReplayOverlayActionProc     = procedure;
  TReplayOverlaySpeedProc      = procedure(SpeedMultiplier: Double);
  TReplayOverlaySettingsProc   = procedure(const Settings: TPortSettingsView);
  TReplayOverlayBoolToggleProc = procedure(NewValue: Boolean);

  TReplayOverlayCallbacks = record
    OnSeek: TReplayOverlaySeekProc;
    OnStepSeconds: TReplayOverlayStepProc;
    OnTogglePause: TReplayOverlayActionProc;
    OnJumpStart: TReplayOverlayActionProc;
    OnSetSpeed: TReplayOverlaySpeedProc;
    OnSettingsChanged: TReplayOverlaySettingsProc;
    OnSaveSettings: TReplayOverlaySettingsProc;
    OnToggleReplayBar: TReplayOverlayBoolToggleProc;
    OnToggleFpsHud: TReplayOverlayBoolToggleProc;
    OnRequestSnapshot: TReplayOverlayActionProc;
    OnToggleCollapsed: TReplayOverlayBoolToggleProc;
  end;

  { Interactive hit-target IDs for layout inspection & self-testing }
  TOverlayControlId = (
    ocNone,
    ocScrubber,
    ocBtnStart,
    ocBtnBack60,
    ocBtnBack30,
    ocBtnBack10,
    ocBtnPlayPause,
    ocBtnFwd10,
    ocBtnFwd30,
    ocBtnFwd60,
    ocBtnSpeed0,
    ocBtnSpeed1,
    ocBtnSpeed2,
    ocBtnSpeed3,
    ocBtnSpeed4,
    ocBtnSpeed5,
    ocBtnSnapshot,
    ocBtnCollapse,
    ocBtnCfg,
    ocBtnHideBar,
    ocSettingsClose,
    ocSettingsSave,
    ocSettingsRow0,
    ocSettingsRow1,
    ocSettingsRow2,
    ocSettingsRow3,
    ocSettingsRow4,
    ocSettingsRow5,
    ocSettingsRow6,
    ocSettingsRow7,
    ocSettingsRow8,
    ocSettingsRow9,
    ocInstallWarnOpenDir,
    ocInstallWarnContinue,
    ocInstallWarnExit,
    ocUpdateBannerApply,
    ocUpdateBannerDismiss,
    ocErrCard,
    ocErrCardClose,
    ocErrPanel,
    ocErrPrev,
    ocErrNext,
    ocErrCopy,
    ocErrOpenDir,
    ocErrShot,
    ocErrClose
  );

  TReplayLiveOverlay = class
  private
    FState: TReplayOverlayState;
    FSettings: TPortSettingsView;
    FCallbacks: TReplayOverlayCallbacks;
    FViewportW: Integer;
    FViewportH: Integer;
    FMouseX: Integer;
    FMouseY: Integer;
    FHoveredControl: TOverlayControlId;
    FIsDraggingScrubber: Boolean;
    FDragNorm: Double;
    FScrubberHoverActive: Boolean;
    FScrubberHoverNorm: Double;
    FSettingsFocusRow: Integer;
    FToastText: AnsiString;
    FToastStartMs: Int64;
    FToastDurationMs: Int64;
    FUseExternalSettingsPanel: Boolean;
    FInstallWarnDismissed: Boolean;
    { Smooth 250ms-throttled FPS/Perf display state }
    FSmoothFps: Double;
    FSmoothFrameMs: Double;
    FDisplayFps: Integer;
    FDisplayFrameMs: Double;
    FDisplayMemMB: Integer;
    FLastHudUpdateMs: Int64;
    FHasPerfSample: Boolean;
    {$IFDEF OVERLAY_WIN64_GL}
    { Cached layout rects recomputed on viewport/collapse changes }
    FBarRect: TOverlayRect;
    FCollapsedRect: TOverlayRect;
    FTrackRect: TOverlayRect;
    FTrackHitRect: TOverlayRect;
    FBtnRects: array[ocBtnStart..ocBtnHideBar] of TOverlayRect;
    FSettingsPanelRect: TOverlayRect;
    FSettingsCloseRect: TOverlayRect;
    FSettingsSaveRect: TOverlayRect;
    FSettingsRowRects: array[0..SETTING_ROW_COUNT - 1] of TOverlayRect;
    FInstallWarnRect: TOverlayRect;
    FInstallWarnOpenDirRect: TOverlayRect;
    FInstallWarnContinueRect: TOverlayRect;
    FInstallWarnExitRect: TOverlayRect;
    FUpdateBannerRect: TOverlayRect;
    FUpdateBannerApplyRect: TOverlayRect;
    FUpdateBannerDismissRect: TOverlayRect;
    { In-game error report (XErrorReport) }
    FErrCardRect: TOverlayRect;
    FFpsPillRect: TOverlayRect;    { last drawn FPS pill, the error card sits beside it }
    FFpsPillShown: Boolean;
    FErrCardCloseRect: TOverlayRect;
    FErrPanelRect: TOverlayRect;
    FErrPrevRect: TOverlayRect;
    FErrNextRect: TOverlayRect;
    FErrCopyRect: TOverlayRect;
    FErrOpenDirRect: TOverlayRect;
    FErrShotRect: TOverlayRect;
    FErrShotPending: Boolean;
    FErrShotMs: QWord;
    FErrCloseRect: TOverlayRect;
    FErrExpanded: Boolean;
    FErrAutoShown: Boolean;
    FErrIndex: Integer;
    FErrHiddenCount: Integer;
    FErrCopiedMs: QWord;
    FLayoutW: Integer;
    FLayoutH: Integer;
    FLayoutCollapsed: Boolean;
    FLayoutDocked: Boolean;
    FLayoutAnchorX: Integer;
    FLayoutAnchorY: Integer;
    FLayoutAnchorH: Integer;
    FUIScale: Single;
    FBarScale: Single;
    FDisplayCullMs: Single;
    FDisplayShadowMs: Single;
    FDisplayMainMs: Single;
    FDisplayTerrainMs: Single;
    FDisplayPostMs: Single;
    FDisplayFowMs: Single;
    FDisplayUiMs: Single;
    FDisplayHudMs: Single;
    FDisplaySimMs: Single;
    FDisplayPresMs: Single;
    FDisplayGuiMs: Single;
    FDisplayDrawCalls: Integer;
    FDisplayTriangles: Integer;
    FDisplayTexBinds: Integer;
    function IsReplayBarActiveAndEnabled: Boolean;
    function IsFpsHudAllowed: Boolean;
    function IsFrameTimeBreakdownActive: Boolean;
    function EffectiveFpsMode: Integer;
    function ReplayBarFontId: Integer;
    function IsSettingsVisible: Boolean;
    function IsSettingsDocked: Boolean;
    function IsInstallWarnVisible: Boolean;
    procedure EnsureLayout(ViewportW, ViewportH: Integer);
    procedure RefreshHudMetricsIfDue;
    function HitTestReplayBar(X, Y: Integer): TOverlayControlId;
    function HitTestSettingsPanel(X, Y: Integer): TOverlayControlId;
    function HitTestInstallWarn(X, Y: Integer): TOverlayControlId;
    function HitTestUpdateBanner(X, Y: Integer): TOverlayControlId;
    function ComputeScrubberNorm(X: Integer): Double;
    function EffectiveTotalTimeSec: Double;
    function EffectiveCurrentTimeSec: Double;
    function EffectiveProgressNorm: Double;
    procedure TriggerSeekNorm(Norm: Double; ShowSeekToast: Boolean);
    procedure TriggerStepSeconds(DeltaSec: Double);
    procedure TriggerTogglePause;
    procedure TriggerSetSpeed(Speed: Double);
    procedure TriggerJumpStart;
    procedure TriggerToggleCollapse;
    procedure ToggleSettingRow(RowIndex: Integer; Direction: Integer);
    procedure TriggerSaveAndCloseSettings;
    procedure RenderReplayBar;
    procedure RenderFpsBadge;
    procedure RenderSettingsPanel;
    procedure RenderToast;
    procedure RenderUpdateBanner;
    procedure RenderInstallWarningOverlay;
    procedure UpdateErrState;
    function IsErrCardVisible: Boolean;
    function IsErrPanelVisible: Boolean;
    procedure LayoutErrCard;
    function ErrCardText: AnsiString;
    procedure LayoutErrPanel(const Title, Explain, Detail: AnsiString; HasDump: Boolean;
      TitleLines, ExplainLines, DetailLines: TStringList);
    function HitTestErr(X, Y: Integer): TOverlayControlId;
    procedure ErrClick(Hit: TOverlayControlId);
    procedure RenderErrorReport;
    {$ENDIF}
  public
    constructor Create;
    destructor Destroy; override;

    { State & callback management }
    procedure ResetDefaults;
    procedure SetState(const AState: TReplayOverlayState);
    function GetState: TReplayOverlayState;
    procedure SetSettings(const ASettings: TPortSettingsView);
    function GetSettings: TPortSettingsView;
    procedure SetCallbacks(const ACallbacks: TReplayOverlayCallbacks);
    procedure SetViewportSize(ViewportW, ViewportH: Integer);

    { Convenience state setters }
    procedure SetReplayActive(Active: Boolean);
    procedure SetShowReplayBar(Show: Boolean);
    procedure SetReplayCollapsed(Collapsed: Boolean);
    procedure SetShowFpsOverlay(Show: Boolean);
    procedure SetFpsOverlayMode(Mode: Integer);
    procedure SetFpsOverlayCorner(Corner: Integer);
    procedure SetShowSettingsPanel(Show: Boolean);
    procedure SetNativeSettingsOpen(Visible: Boolean; PanelRightX: Integer = 0;
      PanelTopY: Integer = 0; PanelHeight: Integer = 0);
    procedure SetUseExternalSettingsPanel(UseExternal: Boolean);
    procedure SetPerfMetrics(Fps, FrameTimeMs: Double; MemoryMB: Integer; Jit64Active: Boolean);
    procedure SetSnapshotPositions(const Positions: array of Double);
    procedure TriggerManualSnapshot;

    { Settings introspection }
    function GetSettingsItem(RowIndex: Integer): TPortSettingsOverlayItem;

    { Input handling (returns True if event was consumed by overlay) }
    function HandleMouseMove(X, Y: Integer): Boolean;
    function HandleMouseDown(X, Y: Integer; Button: Integer): Boolean;
    function HandleMouseUp(X, Y: Integer; Button: Integer): Boolean;
    function HandleKeyDown(Key: Word; ShiftCtrl, ShiftShift: Boolean): Boolean;

    { Rendering & notifications }
    procedure Render(ViewportW, ViewportH: Integer);
    procedure ShowToast(const Msg: AnsiString; DurationSec: Double = 2.0);
    function HasActiveToast: Boolean;
    function ActiveToastText: AnsiString;

    { Layout & state inspection (useful for host & self-tests) }
    function GetControlRect(ControlId: TOverlayControlId): TOverlayRect;
    property State: TReplayOverlayState read FState write FState;
    property Settings: TPortSettingsView read FSettings write FSettings;
    property HoveredControl: TOverlayControlId read FHoveredControl;
    property IsDraggingScrubber: Boolean read FIsDraggingScrubber;
    property UseExternalSettingsPanel: Boolean read FUseExternalSettingsPanel write FUseExternalSettingsPanel;
  end;

{ Default record constructors }
function DefaultReplayOverlayState: TReplayOverlayState;
function DefaultPortSettingsView: TPortSettingsView;
function EmptyReplayOverlayCallbacks: TReplayOverlayCallbacks;

{ Geometry & formatting helpers }
function MakeOverlayRect(X, Y, W, H: Single): TOverlayRect;
function PtInOverlayRect(const R: TOverlayRect; PX, PY: Single): Boolean;
function FormatOverlayTimeMMSS(Seconds: Double): AnsiString;
function FormatOverlayFloat1(Value: Double): AnsiString;
function DecodeUtf8Next(const S: AnsiString; var Idx: Integer): Word;
function MeasureOverlayTextWidth(const Text: AnsiString; Scale: Single): Single;

{ Shared Authentic Cossacks 3 OpenGL 2D UI Toolkit (reused by XNativeSettingsInjector) }
function C3UIBegin2D(ViewportW, ViewportH: Integer): Boolean;
procedure C3UIEnd2D;
procedure C3UIDrawFilledRect(X, Y, W, H, R, G, B, A: Single);
procedure C3UIDrawGradientRectV(X, Y, W, H, TopR, TopG, TopB, TopA, BotR, BotG, BotB, BotA: Single);
procedure C3UIDrawRectBorder(X, Y, W, H, R, G, B, A: Single);
procedure C3UIDrawHLine(X1, X2, Y, R, G, B, A: Single);
procedure C3UIDrawVLine(X, Y1, Y2, R, G, B, A: Single);
procedure C3UIDrawBevelFrame(const Rect: TOverlayRect; OuterBevel, GoldHairline,
  CornerAccents: Boolean; Alpha: Single = 1.0);
procedure C3UIDrawParchmentPanel(const Rect: TOverlayRect; Alpha: Single = 1.0);
procedure C3UIDrawDarkOakPanel(const Rect: TOverlayRect; Alpha: Single = 1.0);
procedure C3UIDrawButton(const Rect: TOverlayRect; const Caption: AnsiString;
  FontId: Integer; IsHover, IsActive: Boolean; IsPrimary: Boolean = False;
  Alpha: Single = 1.0);
procedure C3UIDrawToggleSwitch(const Rect: TOverlayRect; Checked, IsHover: Boolean;
  Alpha: Single = 1.0);
procedure C3UIDrawSelectorBox(const Rect: TOverlayRect; const ValueText: AnsiString;
  IsHoverLeft, IsHoverRight, IsHoverBody: Boolean; Alpha: Single = 1.0);
procedure C3UIDrawArrowTriangle(CX, CY, Size: Single; Dir: Integer; R, G, B, A: Single);
procedure C3UIDrawDiamond(CX, CY, Radius: Single;
  FillR, FillG, FillB, FillA, OutR, OutG, OutB, OutA: Single);
procedure C3UIDrawOrnamentalDivider(X1, X2, Y: Single; Alpha: Single = 1.0);
function C3UIMeasureText(FontId: Integer; const Text: AnsiString): Single;
function C3UILineHeight(FontId: Integer): Single;
function C3UIGetDigitWidth(FontId: Integer): Single;
procedure C3UIDrawText(FontId: Integer; X, Y: Single; const Text: AnsiString;
  R, G, B, A: Single; Shadow: Boolean = True);
procedure C3UIDrawTextRight(FontId: Integer; RightX, Y: Single; const Text: AnsiString;
  R, G, B, A: Single; Shadow: Boolean = True);
procedure C3UIDrawTextCentered(FontId: Integer; const Rect: TOverlayRect;
  const Text: AnsiString; R, G, B, A: Single; Shadow: Boolean = True);
procedure C3UIDrawTextOnParchment(FontId: Integer; X, Y: Single;
  const Text: AnsiString; R, G, B, A: Single);

{ Global singleton accessor }
function GetReplayLiveOverlay: TReplayLiveOverlay;
procedure FreeReplayLiveOverlay;

{ 11-Language Win64 Port UI Localization API (English default, zero disk spam) }
function GetPortUILang: TPortUILang;
procedure SetPortUILang(Lang: TPortUILang);
procedure SyncPortUILangFromLocalePath(const LocalePath: AnsiString);
procedure ResetPortUILangCache;
function TryParsePortUILangCode(const Code: AnsiString; out Lang: TPortUILang): Boolean;
function ParsePortUILangCode(const Code: AnsiString): TPortUILang;
function TryParsePortUILangFromPath(const Path: AnsiString; out Lang: TPortUILang): Boolean;
function PortUILangToCode(Lang: TPortUILang): AnsiString;

{ Shared localized UI primitives (reused by XNativeSettingsInjector & XProject) }
function C3UILocalizeOnOff(Enabled: Boolean): AnsiString;
function C3UILocalizeSecUnit: AnsiString;
function C3UILocalizeMsUnit: AnsiString;
function C3UILocalizeMBUnit: AnsiString;
function C3UILocalizeFpsFullMode: AnsiString;
function C3UILocalizeUnlimited: AnsiString;
function C3UILocalizePanelTitle: AnsiString;
function C3UILocalizeSave: AnsiString;
function C3UILocalizeSeekingToText(TargetSec: Double): AnsiString;
function C3UILocalizeSeekToast(TimeSec: Double): AnsiString;

{ Built-in deterministic console self-test (no OpenGL context or GUI required) }
function RunReplayLiveOverlaySelfTest: Boolean;

implementation

{$IFDEF OVERLAY_WIN64_GL}
uses
  Windows, ShellAPI, XPortSettings, XBuiltinMods, XScriptPerfTelemetry,
  XDiagnostics, XAutoUpdater, XErrorReport, XOverlayText, zcompres, crc;
{$ENDIF}

var
  GReplayLiveOverlay: TReplayLiveOverlay = nil;

{ ============================================================================
  Shared Utility & Default Constructors (Both Win64 & Win32)
  ============================================================================ }

function MakeOverlayRect(X, Y, W, H: Single): TOverlayRect;
begin
  Result.X := X;
  Result.Y := Y;
  Result.W := W;
  Result.H := H;
end;

function PtInOverlayRect(const R: TOverlayRect; PX, PY: Single): Boolean;
begin
  Result := (PX >= R.X) and (PX <= R.X + R.W) and
            (PY >= R.Y) and (PY <= R.Y + R.H);
end;

function DefaultReplayOverlayState: TReplayOverlayState;
begin
  Result.ReplayActive := False;
  Result.ShowReplayBar := True;
  Result.ReplayCollapsed := False;
  Result.ShowFpsOverlay := False;
  Result.FpsOverlayMode := OVERLAY_FPS_OFF;
  Result.FpsOverlayCorner := OVERLAY_CORNER_TOP_RIGHT;
  Result.ShowSettingsPanel := False;
  Result.NativeSettingsOpen := False;
  Result.NativeSettingsAnchorX := 0;
  Result.NativeSettingsAnchorY := 0;
  Result.NativeSettingsAnchorH := 0;
  Result.IsPaused := False;
  Result.IsSeeking := False;
  Result.CurrentTick := 0;
  Result.TotalTicks := 0;
  Result.TicksPerSecond := 20.0;
  Result.CurrentTimeSec := -1.0;
  Result.TotalTimeSec := -1.0;
  Result.SpeedMultiplier := 1.0;
  Result.SnapshotCount := 0;
  Result.SnapshotPositions := nil;
  Result.Fps := 60.0;
  Result.FrameTimeMs := 16.6;
  Result.MemoryMB := 0;
  Result.Jit64Active := True;
  Result.ExtraBadgeText := '';
end;

function DefaultPortSettingsView: TPortSettingsView;
begin
  Result.NativeJit64 := True;
  Result.ShowFpsHud := False;
  Result.FpsLimit := 0;
  Result.VSyncMode := OVERLAY_VSYNC_OFF;
  Result.FastBoot := True;
  Result.ExtendedCameraZoom := True;
  Result.CleanStereoAudio := True;
  Result.ReplayScrubberEnabled := True;
  Result.ReplaySnapshotIntervalSec := 25;
  Result.ShowReplayControlBar := True;
end;

function EmptyReplayOverlayCallbacks: TReplayOverlayCallbacks;
begin
  Result.OnSeek := nil;
  Result.OnStepSeconds := nil;
  Result.OnTogglePause := nil;
  Result.OnJumpStart := nil;
  Result.OnSetSpeed := nil;
  Result.OnSettingsChanged := nil;
  Result.OnSaveSettings := nil;
  Result.OnToggleReplayBar := nil;
  Result.OnToggleFpsHud := nil;
  Result.OnRequestSnapshot := nil;
  Result.OnToggleCollapsed := nil;
end;

function FormatOverlayTimeMMSS(Seconds: Double): AnsiString;
var
  TotalSec, Mins, Secs, Hours: Integer;
begin
  if Seconds < 0.0 then
    Seconds := 0.0;
  TotalSec := Trunc(Seconds + 0.0001);
  Hours := TotalSec div 3600;
  Mins := (TotalSec mod 3600) div 60;
  Secs := TotalSec mod 60;
  if Hours > 0 then
    Result := AnsiString(Format('%d:%.2d:%.2d', [Hours, Mins, Secs]))
  else
    Result := AnsiString(Format('%.2d:%.2d', [Mins, Secs]));
end;

function FormatOverlayFloat1(Value: Double): AnsiString;
var
  Tenths, Whole, Frac: Integer;
begin
  if Value < 0.0 then
    Value := 0.0;
  Tenths := Round(Value * 10.0);
  Whole := Tenths div 10;
  Frac := Tenths mod 10;
  Result := AnsiString(IntToStr(Whole) + '.' + IntToStr(Frac));
end;

{ Decodes next Unicode BMP codepoint from UTF-8 AnsiString, with safe CP1251 fallback }
function DecodeUtf8Next(const S: AnsiString; var Idx: Integer): Word;
var
  Len: Integer;
  B0, B1, B2: Byte;
begin
  Result := 0;
  Len := Length(S);
  if (Idx < 1) or (Idx > Len) then
    Exit;

  B0 := Ord(S[Idx]);
  if B0 < $80 then
  begin
    Result := B0;
    Inc(Idx);
    Exit;
  end;

  { 2-byte UTF-8 sequence (U+0080..U+07FF: Cyrillic, «, », ×, etc.) }
  if ((B0 and $E0) = $C0) and (Idx + 1 <= Len) then
  begin
    B1 := Ord(S[Idx + 1]);
    if (B1 and $C0) = $80 then
    begin
      Result := ((Word(B0 and $1F) shl 6) or Word(B1 and $3F));
      Inc(Idx, 2);
      Exit;
    end;
  end;

  { 3-byte UTF-8 sequence (U+0800..U+FFFF: —, •, ◄, ►, ▲, ▼, ✓, …) }
  if ((B0 and $F0) = $E0) and (Idx + 2 <= Len) then
  begin
    B1 := Ord(S[Idx + 1]);
    B2 := Ord(S[Idx + 2]);
    if ((B1 and $C0) = $80) and ((B2 and $C0) = $80) then
    begin
      Result := (Word(B0 and $0F) shl 12) or
                (Word(B1 and $3F) shl 6) or
                Word(B2 and $3F);
      Inc(Idx, 3);
      Exit;
    end;
  end;

  { 4-byte UTF-8 sequence -> skip gracefully }
  if ((B0 and $F8) = $F0) and (Idx + 3 <= Len) then
  begin
    Inc(Idx, 4);
    Result := Ord('?');
    Exit;
  end;

  { Fallback: Windows-1251 single-byte Cyrillic (Russian + Ukrainian) }
  Inc(Idx);
  if B0 >= $C0 then
    Result := $0410 + (B0 - $C0)
  else if B0 = $A8 then
    Result := $0401 { Cyrillic capital Yo }
  else if B0 = $B8 then
    Result := $0451 { Cyrillic small yo }
  else if B0 = $AA then
    Result := $0404 { Ukrainian capital Ye }
  else if B0 = $BA then
    Result := $0454 { Ukrainian small ye }
  else if B0 = $B2 then
    Result := $0406 { Ukrainian capital I }
  else if B0 = $B3 then
    Result := $0456 { Ukrainian small i }
  else if B0 = $AF then
    Result := $0407 { Ukrainian capital Yi }
  else if B0 = $BF then
    Result := $0457 { Ukrainian small yi }
  else if B0 = $A5 then
    Result := $0490 { Ukrainian capital Ghe with upturn }
  else if B0 = $B4 then
    Result := $0491 { Ukrainian small ghe with upturn }
  else if B0 = $97 then
    Result := $2014 { Em dash }
  else if B0 = $95 then
    Result := $2022 { Bullet }
  else if B0 = $AB then
    Result := $00AB { Left guillemet }
  else if B0 = $BB then
    Result := $00BB { Right guillemet }
  else
    Result := Ord('?');
end;

{ ============================================================================
  11-Language Localization Engine (English Default, Zero Disk Spam)
  Official Cossacks 3 locales: en, ru, uk, de, fr, pl, es, it, cs, po, tu
  ============================================================================ }

const
  cPortUILangCodes: array[TPortUILang] of AnsiString = (
    'en', 'ru', 'uk', 'de', 'fr', 'pl', 'es', 'it', 'cs', 'po', 'tu'
  );

  cLocOn: array[TPortUILang] of AnsiString = (
    'On',       { en }
    'Вкл',      { ru }
    'Увімк',    { uk }
    'Ein',      { de }
    'Oui',      { fr }
    'Wł.',      { pl }
    'Sí',       { es }
    'Sì',       { it }
    'Zap',      { cs }
    'Sim',      { po }
    'Açık'      { tu }
  );

  cLocOff: array[TPortUILang] of AnsiString = (
    'Off',      { en }
    'Выкл',     { ru }
    'Вимк',     { uk }
    'Aus',      { de }
    'Non',      { fr }
    'Wył.',     { pl }
    'No',       { es }
    'No',       { it }
    'Vyp',      { cs }
    'Não',      { po }
    'Kapalı'    { tu }
  );

  cLocSecUnit: array[TPortUILang] of AnsiString = (
    's', 'с', 'с', 's', 's', 's', 's', 's', 's', 's', 'sn'
  );

  cLocMsUnit: array[TPortUILang] of AnsiString = (
    'ms', 'мс', 'мс', 'ms', 'ms', 'ms', 'ms', 'ms', 'ms', 'ms', 'ms'
  );

  cLocMBUnit: array[TPortUILang] of AnsiString = (
    'MB', 'МБ', 'МБ', 'MB', 'Mo', 'MB', 'MB', 'MB', 'MB', 'MB', 'MB'
  );

  cLocFpsFullMode: array[TPortUILang] of AnsiString = (
    'FPS + ms + RAM',  { en }
    'FPS + мс + ОЗУ',  { ru }
    'FPS + мс + ОЗП',  { uk }
    'FPS + ms + RAM',  { de }
    'FPS + ms + RAM',  { fr }
    'FPS + ms + RAM',  { pl }
    'FPS + ms + RAM',  { es }
    'FPS + ms + RAM',  { it }
    'FPS + ms + RAM',  { cs }
    'FPS + ms + RAM',  { po }
    'FPS + ms + RAM'   { tu }
  );

  cLocFrameTimeHud: array[TPortUILang] of AnsiString = (
    'Frame-Time HUD',       { en }
    'Время кадра HUD',      { ru }
    'Час кадру HUD',        { uk }
    'Frame-Time-HUD',       { de }
    'HUD temps de trame',   { fr }
    'HUD czasu klatki',     { pl }
    'HUD tiempo de cuadro', { es }
    'HUD tempo frame',      { it }
    'HUD času snímku',      { cs }
    'HUD tempo de quadro',  { po }
    'Kare Süresi HUD'       { tu }
  );

  cLocUnlimited: array[TPortUILang] of AnsiString = (
    'Unlimited',  { en }
    'Без лим.',   { ru }
    'Без лім.',   { uk }
    'Unbegrenzt', { de }
    'Illimité',   { fr }
    'Bez lim.',   { pl }
    'Sin límite', { es }
    'Illimitato', { it }
    'Bez limitu', { cs }
    'Ilimitado',  { po }
    'Sınırsız'    { tu }
  );

  cLocAdaptive: array[TPortUILang] of AnsiString = (
    'Adapt.', { en }
    'Адапт.', { ru }
    'Адапт.', { uk }
    'Adapt.', { de }
    'Adapt.', { fr }
    'Adapt.', { pl }
    'Adapt.', { es }
    'Adatt.', { it }
    'Adapt.', { cs }
    'Adapt.', { po }
    'Uyarl.'  { tu }
  );

  cLocPanelTitle: array[TPortUILang] of AnsiString = (
    'Win64 Port Settings',      { en }
    'Настройки порта Win64',    { ru }
    'Налаштування порту Win64', { uk }
    'Win64-Port-Einstellungen', { de }
    'Paramètres du port Win64', { fr }
    'Ustawienia portu Win64',   { pl }
    'Ajustes del port Win64',   { es }
    'Impostazioni port Win64',  { it }
    'Nastavení portu Win64',    { cs }
    'Definições do port Win64', { po }
    'Win64 Port Ayarları'       { tu }
  );

  cLocSave: array[TPortUILang] of AnsiString = (
    'Save',        { en }
    'Сохранить',   { ru }
    'Зберегти',    { uk }
    'Speichern',   { de }
    'Enregistrer', { fr }
    'Zapisz',      { pl }
    'Guardar',     { es }
    'Salva',       { it }
    'Uložit',      { cs }
    'Guardar',     { po }
    'Kaydet'       { tu }
  );

  cLocSaveAndClose: array[TPortUILang] of AnsiString = (
    'Save & Close',           { en }
    'Сохранить и закрыть',    { ru }
    'Зберегти і закрити',     { uk }
    'Speichern & Schließen',  { de }
    'Enregistrer et fermer',  { fr }
    'Zapisz i zamknij',       { pl }
    'Guardar y cerrar',       { es }
    'Salva e chiudi',         { it }
    'Uložit a zavřít',        { cs }
    'Guardar e fechar',       { po }
    'Kaydet ve Kapat'         { tu }
  );

  cLocPlay: array[TPortUILang] of AnsiString = (
    'Play',   { en }
    'Пуск',   { ru }
    'Відтв.', { uk }
    'Start',  { de }
    'Lire',   { fr }
    'Graj',   { pl }
    'Repr.',  { es }
    'Avvia',  { it }
    'Přehr.', { cs }
    'Repr.',  { po }
    'Oynat'   { tu }
  );

  cLocPause: array[TPortUILang] of AnsiString = (
    'Pause',  { en }
    'Пауза',  { ru }
    'Пауза',  { uk }
    'Pause',  { de }
    'Pause',  { fr }
    'Pauza',  { pl }
    'Pausa',  { es }
    'Pausa',  { it }
    'Pauza',  { cs }
    'Pausa',  { po }
    'Durak.'  { tu }
  );

  cLocReplayWord: array[TPortUILang] of AnsiString = (
    'Replay',   { en }
    'Реплей',   { ru }
    'Реплей',   { uk }
    'Replay',   { de }
    'Replay',   { fr }
    'Powtórka', { pl }
    'Replay',   { es }
    'Replay',   { it }
    'Záznam',   { cs }
    'Replay',   { po }
    'Tekrar'    { tu }
  );

  cLocSnapshotBtn: array[TPortUILang] of AnsiString = (
    'Snapshot', { en }
    'Снимок',   { ru }
    'Знімок',   { uk }
    'Snapshot', { de }
    'Capture',  { fr }
    'Migawka',  { pl }
    'Captura',  { es }
    'Cattura',  { it }
    'Snímek',   { cs }
    'Captura',  { po }
    'Anlık'     { tu }
  );

  cLocSnapShort: array[TPortUILang] of AnsiString = (
    'sn.',  { en }
    'сн.',  { ru }
    'зн.',  { uk }
    'Sn.',  { de }
    'cap.', { fr }
    'mig.', { pl }
    'cap.', { es }
    'ist.', { it }
    'sn.',  { cs }
    'cap.', { po }
    'anl.'  { tu }
  );

  cLocToastSnapCreated: array[TPortUILang] of AnsiString = (
    'Replay snapshot created',            { en }
    'Снимок реплея создан',               { ru }
    'Знімок реплею створено',             { uk }
    'Replay-Snapshot erstellt',           { de }
    'Instantané de replay créé',          { fr }
    'Utworzono migawkę powtórki',         { pl }
    'Captura de replay creada',           { es }
    'Istantanea replay creata',           { it }
    'Snímek záznamu vytvořen',            { cs }
    'Captura de replay criada',           { po }
    'Tekrar anlık görüntüsü oluşturuldu'  { tu }
  );

  cLocToastSeekingTo: array[TPortUILang] of AnsiString = (
    'Seeking to ',    { en }
    'Перемотка к ',   { ru }
    'Перемотка до ',  { uk }
    'Springe zu ',    { de }
    'Saut vers ',     { fr }
    'Przewijanie do ',{ pl }
    'Saltando a ',    { es }
    'Salto a ',       { it }
    'Přetáčení na ',  { cs }
    'Avançar para ',  { po }
    'Atlanıyor: '     { tu }
  );

  cLocToastSeekPrefix: array[TPortUILang] of AnsiString = (
    'Seek',        { en }
    'Перемотка',   { ru }
    'Перемотка',   { uk }
    'Sprung',      { de }
    'Saut',        { fr }
    'Przewijanie', { pl }
    'Salto',       { es }
    'Salto',       { it }
    'Posun',       { cs }
    'Salto',       { po }
    'Atlama'       { tu }
  );

  cLocToastJumpStart: array[TPortUILang] of AnsiString = (
    'Seeking to start (00:00)...',          { en }
    'Перемотка в начало (00:00)...',        { ru }
    'Перемотка на початок (00:00)...',      { uk }
    'Sprung zum Anfang (00:00)...',         { de }
    'Retour au début (00:00)...',           { fr }
    'Przewijanie na początek (00:00)...',   { pl }
    'Saltando al inicio (00:00)...',        { es }
    'Salto all''inizio (00:00)...',         { it }
    'Přetáčení na začátek (00:00)...',      { cs }
    'Voltar ao início (00:00)...',          { po }
    'Başa sarılıyor (00:00)...'             { tu }
  );

  cLocToastPaused: array[TPortUILang] of AnsiString = (
    'Replay paused',       { en }
    'Реплей на паузе',     { ru }
    'Реплей на паузі',     { uk }
    'Replay pausiert',     { de }
    'Replay en pause',     { fr }
    'Powtórka wstrzymana', { pl }
    'Repetición en pausa', { es }
    'Replay in pausa',     { it }
    'Záznam pozastaven',   { cs }
    'Repetição em pausa',  { po }
    'Tekrar duraklatıldı'  { tu }
  );

  cLocToastPlaying: array[TPortUILang] of AnsiString = (
    'Playing',          { en }
    'Воспроизведение',  { ru }
    'Відтворення',      { uk }
    'Wiedergabe',       { de }
    'Lecture',          { fr }
    'Odtwarzanie',      { pl }
    'Reproduciendo',    { es }
    'Riproduzione',     { it }
    'Přehrávání',       { cs }
    'A reproduzir',     { po }
    'Oynatılıyor'       { tu }
  );

  cLocToastSpeed: array[TPortUILang] of AnsiString = (
    'Speed',       { en }
    'Скорость',    { ru }
    'Швидкість',   { uk }
    'Tempo',       { de }
    'Vitesse',     { fr }
    'Prędkość',    { pl }
    'Velocidad',   { es }
    'Velocità',    { it }
    'Rychlost',    { cs }
    'Velocidade',  { po }
    'Hız'          { tu }
  );

  cLocToastSettingsSaved: array[TPortUILang] of AnsiString = (
    'Port settings saved',            { en }
    'Настройки порта сохранены',      { ru }
    'Налаштування порту збережено',   { uk }
    'Port-Einstellungen gespeichert', { de }
    'Paramètres du port enregistrés', { fr }
    'Zapisano ustawienia portu',      { pl }
    'Ajustes del port guardados',     { es }
    'Impostazioni port salvate',      { it }
    'Nastavení portu uloženo',        { cs }
    'Definições do port guardadas',   { po }
    'Port ayarları kaydedildi'        { tu }
  );

  cLocToastBarShown: array[TPortUILang] of AnsiString = (
    'Replay bar shown [F9]',           { en }
    'Панель реплея показана [F9]',     { ru }
    'Панель реплею показано [F9]',     { uk }
    'Replay-Leiste eingeblendet [F9]', { de }
    'Barre de replay affichée [F9]',   { fr }
    'Pasek powtórki pokazany [F9]',    { pl }
    'Barra de replay visible [F9]',    { es }
    'Barra replay mostrata [F9]',      { it }
    'Panel záznamu zobrazen [F9]',     { cs }
    'Barra de replay visível [F9]',    { po }
    'Tekrar çubuğu gösterildi [F9]'    { tu }
  );

  cLocToastBarHidden: array[TPortUILang] of AnsiString = (
    'Replay bar hidden [F9]',          { en }
    'Панель реплея скрыта [F9]',       { ru }
    'Панель реплею приховано [F9]',    { uk }
    'Replay-Leiste ausgeblendet [F9]', { de }
    'Barre de replay masquée [F9]',    { fr }
    'Pasek powtórki ukryty [F9]',      { pl }
    'Barra de replay oculta [F9]',     { es }
    'Barra replay nascosta [F9]',      { it }
    'Panel záznamu skryt [F9]',        { cs }
    'Barra de replay oculta [F9]',     { po }
    'Tekrar çubuğu gizlendi [F9]'      { tu }
  );

  cLocFpsCounterName: array[TPortUILang] of AnsiString = (
    'FPS Counter',     { en }
    'Счётчик FPS',     { ru }
    'Лічильник FPS',   { uk }
    'FPS-Zähler',      { de }
    'Compteur FPS',    { fr }
    'Licznik FPS',     { pl }
    'Contador de FPS', { es }
    'Contatore FPS',   { it }
    'Počitadlo FPS',   { cs }
    'Contador de FPS', { po }
    'FPS Sayacı'       { tu }
  );

  cLocFbRowJit64: array[TPortUILang] of AnsiString = (
    'Script Accelerator (JIT64)',    { en }
    'Ускоритель скриптов (JIT64)',   { ru }
    'Прискорювач скриптів (JIT64)',  { uk }
    'Skript-Beschleuniger (JIT64)',  { de }
    'Accélérateur scripts (JIT64)',  { fr }
    'Akcelerator skryptów (JIT64)',  { pl }
    'Acelerador de scripts (JIT64)', { es }
    'Acceleratore script (JIT64)',   { it }
    'Akcelerátor skriptů (JIT64)',   { cs }
    'Acelerador de scripts (JIT64)', { po }
    'Betik Hızlandırıcı (JIT64)'     { tu }
  );

  cLocFbRowFpsLimit: array[TPortUILang] of AnsiString = (
    'FPS Limit',     { en }
    'Лимит FPS',     { ru }
    'Ліміт FPS',     { uk }
    'FPS-Limit',     { de }
    'Limite FPS',    { fr }
    'Limit FPS',     { pl }
    'Límite de FPS', { es }
    'Limite FPS',    { it }
    'Limit FPS',     { cs }
    'Limite de FPS', { po }
    'FPS Sınırı'     { tu }
  );

  cLocFbRowVSync: array[TPortUILang] of AnsiString = (
    'VSync (Vertical Sync)', { en }
    'VSync (верт. синхр.)',  { ru }
    'VSync (верт. синхр.)',  { uk }
    'VSync (Vert. Synchr.)', { de }
    'VSync (Synchro vert.)', { fr }
    'VSync (Synchr. pion.)', { pl }
    'VSync (Sincr. vert.)',  { es }
    'VSync (Sincr. vert.)',  { it }
    'VSync (Vert. synchr.)', { cs }
    'VSync (Sincr. vert.)',  { po }
    'VSync (Dikey Eşit.)'    { tu }
  );

  cLocFbRowFastBoot: array[TPortUILang] of AnsiString = (
    'Fast Boot',         { en }
    'Быстрый запуск',    { ru }
    'Швидкий запуск',    { uk }
    'Schnellstart',      { de }
    'Démarrage rapide',  { fr }
    'Szybki start',      { pl }
    'Inicio rápido',     { es }
    'Avvio rapido',      { it }
    'Rychlé spuštění',   { cs }
    'Arranque rápido',   { po }
    'Hızlı Başlatma'     { tu }
  );

  cLocFbRowCamZoom: array[TPortUILang] of AnsiString = (
    'Extended Camera Zoom',    { en }
    'Расширенный зум камеры',  { ru }
    'Розширений зум камери',   { uk }
    'Erweiterter Kamerazoom',  { de }
    'Zoom caméra étendu',      { fr }
    'Rozszerzony zoom kamery', { pl }
    'Zoom de cámara ampliado', { es }
    'Zoom camera esteso',      { it }
    'Rozšířený zoom kamery',   { cs }
    'Zoom de câmara alargado', { po }
    'Genişletilmiş Kamera'     { tu }
  );

  cLocFbRowCleanStereo: array[TPortUILang] of AnsiString = (
    'Clean Stereo (no HRTF)',   { en }
    'Чистое стерео (без HRTF)', { ru }
    'Чисте стерео (без HRTF)',  { uk }
    'Klares Stereo (ohne HRTF)',{ de }
    'Stéréo pur (sans HRTF)',   { fr }
    'Czyste stereo (bez HRTF)', { pl }
    'Estéreo puro (sin HRTF)',  { es }
    'Stereo pulito (no HRTF)',  { it }
    'Čisté stereo (bez HRTF)',  { cs }
    'Estéreo puro (sem HRTF)',  { po }
    'Temiz Stereo (HRTF yok)'   { tu }
  );

  cLocFbRowScrubber: array[TPortUILang] of AnsiString = (
    'Replay Scrubber',       { en }
    'Перемотка реплеев',     { ru }
    'Перемотка реплеїв',     { uk }
    'Replay-Zeitleiste',     { de }
    'Défilement de replay',  { fr }
    'Przewijanie powtórek',  { pl }
    'Búsqueda en replays',   { es }
    'Scorrimento replay',    { it }
    'Přetáčení záznamů',     { cs }
    'Avanço em replays',     { po }
    'Tekrar Sarma'           { tu }
  );

  cLocFbRowSnapInterval: array[TPortUILang] of AnsiString = (
    'Snapshot Interval',      { en }
    'Интервал снапшотов',     { ru }
    'Інтервал знімків',       { uk }
    'Snapshot-Intervall',     { de }
    'Intervalle instantanés', { fr }
    'Interwał migawek',       { pl }
    'Intervalo de capturas',  { es }
    'Intervallo istantanee',  { it }
    'Interval snímků',        { cs }
    'Intervalo de capturas',  { po }
    'Anlık Görüntü Aralığı'   { tu }
  );

  cLocFbRowReplayBar: array[TPortUILang] of AnsiString = (
    'Replay Bar [F9]',       { en }
    'Панель реплея [F9]',    { ru }
    'Панель реплею [F9]',    { uk }
    'Replay-Leiste [F9]',    { de }
    'Barre de replay [F9]',  { fr }
    'Pasek powtórki [F9]',   { pl }
    'Barra de replay [F9]',  { es }
    'Barra replay [F9]',     { it }
    'Panel záznamu [F9]',    { cs }
    'Barra de replay [F9]',  { po }
    'Tekrar Çubuğu [F9]'     { tu }
  );

var
  GPortUILang: TPortUILang = ulEn;
  GPortUILangInitialized: Boolean = False;
  GPortUILangExplicitIni: Boolean = False;
  GLastSyncedLocalePath: AnsiString = '';

function TryParsePortUILangCode(const Code: AnsiString; out Lang: TPortUILang): Boolean;
var
  S: AnsiString;
begin
  Result := True;
  S := LowerCase(Trim(Code));
  if (S = 'en') or (S = 'eng') or (S = 'english') or (S = 'en-us') or (S = 'en-gb') then
    Lang := ulEn
  else if (S = 'ru') or (S = 'rus') or (S = 'russian') or (S = 'ru-ru') then
    Lang := ulRu
  else if (S = 'uk') or (S = 'ua') or (S = 'ukr') or (S = 'ukrainian') or (S = 'uk-ua') then
    Lang := ulUk
  else if (S = 'de') or (S = 'ger') or (S = 'deu') or (S = 'german') or (S = 'de-de') then
    Lang := ulDe
  else if (S = 'fr') or (S = 'fre') or (S = 'fra') or (S = 'french') or (S = 'fr-fr') then
    Lang := ulFr
  else if (S = 'pl') or (S = 'pol') or (S = 'polish') or (S = 'pl-pl') then
    Lang := ulPl
  else if (S = 'es') or (S = 'spa') or (S = 'spanish') or (S = 'es-es') then
    Lang := ulEs
  else if (S = 'it') or (S = 'ita') or (S = 'italian') or (S = 'it-it') then
    Lang := ulIt
  else if (S = 'cs') or (S = 'cz') or (S = 'ces') or (S = 'cze') or (S = 'czech') or (S = 'cs-cz') then
    Lang := ulCs
  else if (S = 'po') or (S = 'pt') or (S = 'por') or (S = 'portuguese') or (S = 'brazilian') or (S = 'pt-pt') or (S = 'pt-br') then
    Lang := ulPo
  else if (S = 'tu') or (S = 'tr') or (S = 'tur') or (S = 'turkish') or (S = 'tr-tr') then
    Lang := ulTu
  else
  begin
    Lang := ulEn;
    Result := False;
  end;
end;

function ParsePortUILangCode(const Code: AnsiString): TPortUILang;
begin
  if not TryParsePortUILangCode(Code, Result) then
    Result := ulEn;
end;

function TryParsePortUILangFromPath(const Path: AnsiString; out Lang: TPortUILang): Boolean;
var
  Norm, Seg: AnsiString;
  I, P, StartPos, EndPos: Integer;
begin
  Result := False;
  Lang := ulEn;
  Norm := LowerCase(Trim(Path));
  if Norm = '' then
    Exit;

  { Direct language code or name (e.g. 'de', 'english', 'ru') }
  if TryParsePortUILangCode(Norm, Lang) then
  begin
    Result := True;
    Exit;
  end;

  { Normalize slashes to '/' and locate '/locale/<code>/' segment }
  for I := 1 to Length(Norm) do
    if Norm[I] = '\' then
      Norm[I] := '/';

  P := Pos('/locale/', Norm);
  if P > 0 then
    StartPos := P + 8
  else if Copy(Norm, 1, 7) = 'locale/' then
    StartPos := 8
  else
    StartPos := 0;

  if (StartPos > 0) and (StartPos <= Length(Norm)) then
  begin
    EndPos := StartPos;
    while (EndPos <= Length(Norm)) and (Norm[EndPos] <> '/') do
      Inc(EndPos);
    Seg := Copy(Norm, StartPos, EndPos - StartPos);
    if TryParsePortUILangCode(Seg, Lang) then
    begin
      Result := True;
      Exit;
    end;
  end;
end;

function PortUILangToCode(Lang: TPortUILang): AnsiString;
begin
  Result := cPortUILangCodes[Lang];
end;

function TryReadKeyFromTextConfigFile(const FileName: AnsiString;
  const Key1, Key2: AnsiString; out Value: AnsiString): Boolean;
var
  TF: TextFile;
  Line, Trimmed, K: AnsiString;
  EqPos, LineCount: Integer;
begin
  Result := False;
  Value := '';
  if not FileExists(FileName) then
    Exit;

  AssignFile(TF, FileName);
  {$I-}
  Reset(TF);
  {$I+}
  if IOResult <> 0 then
    Exit;
  try
    LineCount := 0;
    while (not Eof(TF)) and (LineCount < 512) do
    begin
      ReadLn(TF, Line);
      Inc(LineCount);
      Trimmed := Trim(Line);
      if (Trimmed = '') or (Trimmed[1] = ';') or (Trimmed[1] = '#') or (Trimmed[1] = '[') then
        Continue;
      EqPos := Pos('=', Trimmed);
      if EqPos <= 1 then
        Continue;
      K := LowerCase(Trim(Copy(Trimmed, 1, EqPos - 1)));
      if (K = Key1) or ((Key2 <> '') and (K = Key2)) then
      begin
        Value := Trim(Copy(Trimmed, EqPos + 1, Length(Trimmed) - EqPos));
        if Value <> '' then
        begin
          Result := True;
          Break;
        end;
      end;
    end;
  finally
    {$I-}
    CloseFile(TF);
    {$I+}
    if IOResult <> 0 then ;
  end;
end;

procedure DetectPortUILangOnce;
var
  RawVal: AnsiString;
  Parsed: TPortUILang;
begin
  if GPortUILangInitialized then
    Exit;
  GPortUILangInitialized := True;
  GPortUILang := ulEn;
  GPortUILangExplicitIni := False;
  RawVal := '';

  { 1. Optional explicit UI language override in cossacks64.ini or cossacks.ini }
  if TryReadKeyFromTextConfigFile('cossacks64.ini', 'uilanguage', 'language', RawVal) and
     TryParsePortUILangCode(RawVal, Parsed) then
  begin
    GPortUILang := Parsed;
    GPortUILangExplicitIni := True;
    Exit;
  end;
  if TryReadKeyFromTextConfigFile('cossacks.ini', 'uilanguage', 'language', RawVal) and
     TryParsePortUILangCode(RawVal, Parsed) then
  begin
    GPortUILang := Parsed;
    GPortUILangExplicitIni := True;
    Exit;
  end;

  { 2. Active Cossacks 3 resource.lib (LocaleTableFileName / LocaleTableListFileName) }
  if TryReadKeyFromTextConfigFile('resource.lib', 'localetablefilename', 'localetablelistfilename', RawVal) and
     TryParsePortUILangFromPath(RawVal, Parsed) then
  begin
    GPortUILang := Parsed;
    Exit;
  end;

  { 3. Default fallback: English (ulEn) }
  GPortUILang := ulEn;
end;

function GetPortUILang: TPortUILang;
begin
  if not GPortUILangInitialized then
    DetectPortUILangOnce;
  Result := GPortUILang;
end;

procedure SetPortUILang(Lang: TPortUILang);
begin
  GPortUILang := Lang;
  GPortUILangInitialized := True;
end;

procedure SyncPortUILangFromLocalePath(const LocalePath: AnsiString);
var
  Parsed: TPortUILang;
begin
  if not GPortUILangInitialized then
    DetectPortUILangOnce;
  { Respect an explicit user UILanguage override in cossacks64.ini / cossacks.ini }
  if GPortUILangExplicitIni then
    Exit;
  if LocalePath = '' then
    Exit;
  if LocalePath = GLastSyncedLocalePath then
    Exit;
  GLastSyncedLocalePath := LocalePath;
  if TryParsePortUILangFromPath(LocalePath, Parsed) then
    GPortUILang := Parsed;
end;

procedure ResetPortUILangCache;
begin
  GPortUILang := ulEn;
  GPortUILangInitialized := False;
  GPortUILangExplicitIni := False;
  GLastSyncedLocalePath := '';
end;

function C3UILocalizeOnOff(Enabled: Boolean): AnsiString;
var
  L: TPortUILang;
begin
  L := GetPortUILang;
  if Enabled then
    Result := cLocOn[L]
  else
    Result := cLocOff[L];
end;

function C3UILocalizeSecUnit: AnsiString;
begin
  Result := cLocSecUnit[GetPortUILang];
end;

function C3UILocalizeMsUnit: AnsiString;
begin
  Result := cLocMsUnit[GetPortUILang];
end;

function C3UILocalizeMBUnit: AnsiString;
begin
  Result := cLocMBUnit[GetPortUILang];
end;

function C3UILocalizeFpsFullMode: AnsiString;
begin
  Result := cLocFpsFullMode[GetPortUILang];
end;

function C3UILocalizeUnlimited: AnsiString;
begin
  Result := cLocUnlimited[GetPortUILang];
end;

function C3UILocalizePanelTitle: AnsiString;
begin
  Result := cLocPanelTitle[GetPortUILang];
end;

function C3UILocalizeSave: AnsiString;
begin
  Result := cLocSave[GetPortUILang];
end;

function C3UILocalizeSeekingToText(TargetSec: Double): AnsiString;
begin
  Result := cLocToastSeekingTo[GetPortUILang] + FormatOverlayTimeMMSS(TargetSec) + '...';
end;

function C3UILocalizeSeekToast(TimeSec: Double): AnsiString;
begin
  Result := cLocToastSeekPrefix[GetPortUILang] + ' ' + FormatOverlayTimeMMSS(TimeSec);
end;

function GetReplayLiveOverlay: TReplayLiveOverlay;
begin
  if GReplayLiveOverlay = nil then
    GReplayLiveOverlay := TReplayLiveOverlay.Create;
  Result := GReplayLiveOverlay;
end;

procedure FreeReplayLiveOverlay;
begin
  if GReplayLiveOverlay <> nil then
  begin
    GReplayLiveOverlay.Free;
    GReplayLiveOverlay := nil;
  end;
end;

{$IFDEF OVERLAY_WIN64_GL}
{ ============================================================================
  WIN64 FULL IMPLEMENTATION:
  Dynamic OpenGL 1.1/2.1 + Cached GDI TrueType Serif Font Atlas (Cyrillic +
  Tabular Digits) + Procedural Parchment & Dark-Oak Textures + Authentic UI
  ============================================================================ }

const
  { OpenGL 1.1 / 2.1 constants }
  GL_ALL_ATTRIB_BITS             = $000FFFFF;
  GL_OVERLAY_FAST_ATTRIB_BITS    = $00046005; { CURRENT | LINE | ENABLE | COLOR_BUFFER | TEXTURE }
  GL_CLIENT_ALL_ATTRIB_BITS      = $FFFFFFFF;
  GL_CLIENT_PIXEL_STORE_BIT      = $00000001;
  GL_MODELVIEW                   = $1700;
  GL_PROJECTION                  = $1701;
  GL_TEXTURE                     = $1702;
  GL_QUADS                       = $0007;
  GL_LINES                       = $0001;
  GL_LINE_LOOP                   = $0002;
  GL_TRIANGLES                   = $0004;
  GL_BLEND                       = $0BE2;
  GL_SRC_ALPHA                   = $0302;
  GL_ONE_MINUS_SRC_ALPHA         = $0303;
  GL_TEXTURE_2D                  = $0DE1;
  GL_LIGHTING                    = $0B50;
  GL_DEPTH_TEST                  = $0B71;
  GL_CULL_FACE                   = $0B44;
  GL_ALPHA_TEST                  = $0BC0;
  GL_SCISSOR_TEST                = $0C11;
  GL_FOG                         = $0B60;
  GL_STENCIL_TEST                = $0B90;
  GL_COLOR_MATERIAL              = $0B57;
  GL_TEXTURE0                    = $84C0;
  GL_ACTIVE_TEXTURE              = $84E0;
  GL_CURRENT_PROGRAM             = $8B8D;
  GL_PROGRAM_OBJECT_ARB          = $8B40;
  GL_ARRAY_BUFFER                = $8892;
  GL_ELEMENT_ARRAY_BUFFER        = $8893;
  GL_ARRAY_BUFFER_BINDING        = $8894;
  GL_ELEMENT_ARRAY_BUFFER_BINDING = $8895;
  GL_PIXEL_UNPACK_BUFFER         = $88EC;
  GL_PIXEL_UNPACK_BUFFER_BINDING = $88EF;
  GL_VERTEX_ARRAY_BINDING        = $85B5;
  GL_RGBA                        = $1908;
  GL_UNSIGNED_BYTE               = $1401;
  GL_TEXTURE_MIN_FILTER          = $2801;
  GL_TEXTURE_MAG_FILTER          = $2800;
  GL_TEXTURE_WRAP_S              = $2802;
  GL_TEXTURE_WRAP_T              = $2803;
  GL_LINEAR                      = $2601;
  GL_REPEAT                      = $2901;
  GL_CLAMP_TO_EDGE               = $812F;
  GL_TEXTURE_ENV                 = $2300;
  GL_TEXTURE_ENV_MODE            = $2200;
  GL_MODULATE                    = $2100;
  GL_UNPACK_ALIGNMENT            = $0CF5;
  GL_UNPACK_ROW_LENGTH           = $0CF2;
  GL_UNPACK_SKIP_ROWS            = $0CF3;
  GL_UNPACK_SKIP_PIXELS          = $0CF4;

  { Authentic Cossacks 3 Color Palette }
  { Text colors }
  C3_TEXT_R      = 0.941; C3_TEXT_G      = 0.863; C3_TEXT_B      = 0.659; { #F0DCA8 warm parchment }
  C3_GOLD_R      = 1.000; C3_GOLD_G      = 0.898; C3_GOLD_B      = 0.588; { #FFE596 bright antique gold }
  C3_MUTED_R     = 0.557; C3_MUTED_G     = 0.498; C3_MUTED_B     = 0.392; { #8E7F64 muted antique }
  C3_SUBGOLD_R   = 0.784; C3_SUBGOLD_G   = 0.643; C3_SUBGOLD_B   = 0.369; { #C8A45E gold hairline }
  C3_SHADOW_R    = 0.078; C3_SHADOW_G    = 0.051; C3_SHADOW_B    = 0.024; { #140D06 1px text shadow }
  C3_INK_R       = 0.145; C3_INK_G       = 0.086; C3_INK_B       = 0.039; { #25160A dark sepia ink }

  { Dark smoked-oak & leather surfaces }
  C3_OAK_TOP_R   = 0.145; C3_OAK_TOP_G   = 0.106; C3_OAK_TOP_B   = 0.071; { #251B12 }
  C3_OAK_BOT_R   = 0.086; C3_OAK_BOT_G   = 0.059; C3_OAK_BOT_B   = 0.039; { #160F0A }
  C3_BTN_TOP_R   = 0.349; C3_BTN_TOP_G   = 0.243; C3_BTN_TOP_B   = 0.137; { #593E23 }
  C3_BTN_BOT_R   = 0.204; C3_BTN_BOT_G   = 0.133; C3_BTN_BOT_B   = 0.067; { #342211 }
  C3_HOV_TOP_R   = 0.471; C3_HOV_TOP_G   = 0.337; C3_HOV_TOP_B   = 0.184; { #78562F }
  C3_HOV_BOT_R   = 0.290; C3_HOV_BOT_G   = 0.196; C3_HOV_BOT_B   = 0.098; { #4A3219 }
  C3_ACT_TOP_R   = 0.573; C3_ACT_TOP_G   = 0.416; C3_ACT_TOP_B   = 0.204; { #926A34 }
  C3_ACT_BOT_R   = 0.369; C3_ACT_BOT_G   = 0.251; C3_ACT_BOT_B   = 0.110; { #5E401C }

  { Forged-steel & bronze frame accents }
  C3_STEEL_HI_R  = 0.420; C3_STEEL_HI_G  = 0.467; C3_STEEL_HI_B  = 0.510; { #6B7782 }
  C3_STEEL_MD_R  = 0.239; C3_STEEL_MD_G  = 0.275; C3_STEEL_MD_B  = 0.302; { #3D464D }
  C3_STEEL_LO_R  = 0.106; C3_STEEL_LO_G  = 0.125; C3_STEEL_LO_B  = 0.149; { #1B2026 }
  C3_BRONZE_R    = 0.494; C3_BRONZE_G    = 0.400; C3_BRONZE_B    = 0.259; { #7E6642 }
  C3_BRONZE_DK_R = 0.267; C3_BRONZE_DK_G = 0.204; C3_BRONZE_DK_B = 0.122; { #44341F }

  { Track, snapshot diamond & status colors }
  C3_TRACK_R     = 0.075; C3_TRACK_G     = 0.051; C3_TRACK_B     = 0.031; { #130D08 }
  C3_FILL_TOP_R  = 0.922; C3_FILL_TOP_G  = 0.761; C3_FILL_TOP_B  = 0.380; { #EBC261 }
  C3_FILL_BOT_R  = 0.659; C3_FILL_BOT_G  = 0.478; C3_FILL_BOT_B  = 0.176; { #A87A2D }
  C3_SNAP_R      = 0.376; C3_SNAP_G      = 0.910; C3_SNAP_B      = 0.745; { #60E8BE }
  C3_ON_TOP_R    = 0.224; C3_ON_TOP_G    = 0.376; C3_ON_TOP_B    = 0.173; { #39602C }
  C3_ON_BOT_R    = 0.133; C3_ON_BOT_G    = 0.235; C3_ON_BOT_B    = 0.102; { #223C1A }
  C3_OFF_R       = 0.720; C3_OFF_G       = 0.412; C3_OFF_B       = 0.341;

  { Font atlas dimensions (1024x512 comfortably fits all 11 Cossacks 3 locales) }
  ATLAS_W          = 1024;
  ATLAS_H          = 512;
  ATLAS_MAX_GLYPHS = 512;

type
  GLenum      = Cardinal;
  GLbitfield  = Cardinal;
  GLint       = Integer;
  GLuint      = Cardinal;
  GLsizei     = Integer;
  GLfloat     = Single;
  GLdouble    = Double;
  GLhandleARB = Cardinal;
  PGLint      = ^GLint;
  PGLuint     = ^GLuint;

  TglPushAttribProc        = procedure(mask: GLbitfield); stdcall;
  TglPopAttribProc         = procedure; stdcall;
  TglPushClientAttribProc  = procedure(mask: GLbitfield); stdcall;
  TglPopClientAttribProc   = procedure; stdcall;
  TglMatrixModeProc        = procedure(mode: GLenum); stdcall;
  TglPushMatrixProc        = procedure; stdcall;
  TglPopMatrixProc         = procedure; stdcall;
  TglLoadIdentityProc      = procedure; stdcall;
  TglOrthoProc             = procedure(left, right, bottom, top, zNear, zFar: GLdouble); stdcall;
  TglViewportProc          = procedure(x, y: GLint; width, height: GLsizei); stdcall;
  TglGetIntegervProc       = procedure(pname: GLenum; params: PGLint); stdcall;
  TglReadPixelsProc        = procedure(x, y: GLint; width, height: GLsizei; format, atype: GLenum;
    pixels: Pointer); stdcall;
  TglEnableProc            = procedure(cap: GLenum); stdcall;
  TglDisableProc           = procedure(cap: GLenum); stdcall;
  TglBlendFuncProc         = procedure(sfactor, dfactor: GLenum); stdcall;
  TglBeginProc             = procedure(mode: GLenum); stdcall;
  TglEndProc               = procedure; stdcall;
  TglVertex2fProc          = procedure(x, y: GLfloat); stdcall;
  TglTexCoord2fProc        = procedure(s, t: GLfloat); stdcall;
  TglColor4fProc           = procedure(red, green, blue, alpha: GLfloat); stdcall;
  TglLineWidthProc         = procedure(width: GLfloat); stdcall;
  TglBindTextureProc       = procedure(target: GLenum; texture: GLuint); stdcall;
  TglGenTexturesProc       = procedure(n: GLsizei; textures: PGLuint); stdcall;
  TglDeleteTexturesProc    = procedure(n: GLsizei; const textures: PGLuint); stdcall;
  TglTexImage2DProc        = procedure(target: GLenum; level, internalformat: GLint;
                               width, height: GLsizei; border: GLint; format, atype: GLenum;
                               pixels: Pointer); stdcall;
  TglTexParameteriProc     = procedure(target, pname: GLenum; param: GLint); stdcall;
  TglTexEnviProc           = procedure(target, pname: GLenum; param: GLint); stdcall;
  TglPixelStoreiProc       = procedure(pname: GLenum; param: GLint); stdcall;
  TwglGetCurrentContextFn  = function: HGLRC; stdcall;
  TwglGetProcAddressFn     = function(lpszProc: PAnsiChar): Pointer; stdcall;

  TglUseProgramObjectARB   = procedure(programObj: GLhandleARB); stdcall;
  TglGetHandleARB          = function(pname: GLenum): GLhandleARB; stdcall;
  TglUseProgram            = procedure(programObj: GLuint); stdcall;
  TglActiveTexture         = procedure(texture: GLenum); stdcall;
  TglBindBuffer            = procedure(target: GLenum; buffer: GLuint); stdcall;
  TglBindVertexArray       = procedure(arr: GLuint); stdcall;

  TProcessMemoryCounters = record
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
  end;
  PProcessMemoryCounters = ^TProcessMemoryCounters;
  TGetProcessMemoryInfoFn = function(Process: THandle;
    ppsmemCounters: PProcessMemoryCounters; cb: DWORD): BOOL; stdcall;

  TGLBindings = record
    Initialized: Boolean;
    CoreReady: Boolean;
    ExtReady: Boolean;
    LastContext: HGLRC;
    LibHandle: HMODULE;
    glPushAttrib: TglPushAttribProc;
    glPopAttrib: TglPopAttribProc;
    glPushClientAttrib: TglPushClientAttribProc;
    glPopClientAttrib: TglPopClientAttribProc;
    glMatrixMode: TglMatrixModeProc;
    glPushMatrix: TglPushMatrixProc;
    glPopMatrix: TglPopMatrixProc;
    glLoadIdentity: TglLoadIdentityProc;
    glOrtho: TglOrthoProc;
    glViewport: TglViewportProc;
    glGetIntegerv: TglGetIntegervProc;
    glReadPixels: TglReadPixelsProc;
    glEnable: TglEnableProc;
    glDisable: TglDisableProc;
    glBlendFunc: TglBlendFuncProc;
    glBegin: TglBeginProc;
    glEnd: TglEndProc;
    glVertex2f: TglVertex2fProc;
    glTexCoord2f: TglTexCoord2fProc;
    glColor4f: TglColor4fProc;
    glLineWidth: TglLineWidthProc;
    glBindTexture: TglBindTextureProc;
    glGenTextures: TglGenTexturesProc;
    glDeleteTextures: TglDeleteTexturesProc;
    glTexImage2D: TglTexImage2DProc;
    glTexParameteri: TglTexParameteriProc;
    glTexEnvi: TglTexEnviProc;
    glPixelStorei: TglPixelStoreiProc;
    wglGetCurrentContext: TwglGetCurrentContextFn;
    wglGetProcAddress: TwglGetProcAddressFn;
    glUseProgramObjectARB: TglUseProgramObjectARB;
    glGetHandleARB: TglGetHandleARB;
    glUseProgram: TglUseProgram;
    glActiveTexture: TglActiveTexture;
    glBindBuffer: TglBindBuffer;
    glBindVertexArray: TglBindVertexArray;
  end;

  TGL2DSaveState = record
    Active: Boolean;
    SavedProg: GLint;
    SavedArbProg: GLhandleARB;
    SavedActiveTex: GLint;
    SavedArrayBuf: GLint;
    SavedElemBuf: GLint;
    SavedVao: GLint;
  end;

  PC3GlyphInfo = ^TC3GlyphInfo;
  TC3GlyphInfo = record
    CodePoint: Word;
    U0, V0, U1, V1: Single;
    OffX, OffY: Single;
    QuadW, QuadH: Single;
    Advance: Single;
    HasBitmap: Boolean;
  end;

  PC3FontAtlas = ^TC3FontAtlas;
  TC3FontAtlas = record
    MetricsReady: Boolean;
    GpuReady: Boolean;
    PixelSize: Integer;
    Bold: Boolean;
    LineHeight: Single;
    Ascent: Single;
    DigitAdvance: Single;
    SpaceAdvance: Single;
    TexId: GLuint;
    GlyphCount: Integer;
    Glyphs: array[0..ATLAS_MAX_GLYPHS - 1] of TC3GlyphInfo;
    { Direct lookup tables for O(1) lookup }
    AsciiMap: array[0..255] of SmallInt;     { U+0000..U+00FF (ASCII + Latin-1) }
    LatinExtAMap: array[0..127] of SmallInt; { U+0100..U+017F (Polish, Czech, Turkish, French) }
    CyrillicMap: array[0..95] of SmallInt;   { U+0400..U+045F (Russian + Ukrainian) }
    RgbaPixels: array of Byte;               { Retained for instant re-upload on GL context change }
  end;

var
  GGL: TGLBindings;
  G2DSave: TGL2DSaveState;
  GFonts: array[0..C3UI_FONT_COUNT - 1] of TC3FontAtlas;
  GParchmentTexId: GLuint = 0;
  GDarkOakTexId: GLuint = 0;
  GTexturesReady: Boolean = False;
  GPsapiChecked: Boolean = False;
  GGetProcessMemoryInfo: TGetProcessMemoryInfoFn = nil;

function GetMonotonicMs: Int64;
begin
  Result := Int64(GetTickCount64);
end;

function ClampDouble(V, Lo, Hi: Double): Double;
begin
  if V < Lo then
    Result := Lo
  else if V > Hi then
    Result := Hi
  else
    Result := V;
end;

function ClampByte(V: Integer): Byte;
begin
  if V < 0 then
    Result := 0
  else if V > 255 then
    Result := 255
  else
    Result := Byte(V);
end;

function QueryWorkingSetMB: Integer;
var
  HMod: HMODULE;
  PMC: TProcessMemoryCounters;
begin
  Result := 0;
  if not GPsapiChecked then
  begin
    GPsapiChecked := True;
    HMod := GetModuleHandleA('kernel32.dll');
    if HMod <> 0 then
      @GGetProcessMemoryInfo := GetProcAddress(HMod, 'K32GetProcessMemoryInfo');
    if not Assigned(GGetProcessMemoryInfo) then
    begin
      HMod := LoadLibraryA('psapi.dll');
      if HMod <> 0 then
        @GGetProcessMemoryInfo := GetProcAddress(HMod, 'GetProcessMemoryInfo');
    end;
  end;

  if Assigned(GGetProcessMemoryInfo) then
  begin
    FillChar(PMC, SizeOf(PMC), 0);
    PMC.cb := SizeOf(PMC);
    if GGetProcessMemoryInfo(GetCurrentProcess(), @PMC, SizeOf(PMC)) then
      Result := Integer(PMC.WorkingSetSize div (1024 * 1024));
  end;
end;

function ResolveWGLProc(const Name: PAnsiChar): Pointer;
begin
  Result := nil;
  if Assigned(GGL.wglGetProcAddress) then
  begin
    Result := GGL.wglGetProcAddress(Name);
    if (PtrUInt(Result) <= 3) or (PtrUInt(Result) = High(PtrUInt)) then
      Result := nil;
  end;
  if (Result = nil) and (GGL.LibHandle <> 0) then
    Result := GetProcAddress(GGL.LibHandle, Name);
end;

procedure InvalidateGpuResources;
var
  I: Integer;
begin
  { Context changed or reset: drop stale GPU texture IDs without deleting in dead context }
  for I := 0 to C3UI_FONT_COUNT - 1 do
  begin
    GFonts[I].TexId := 0;
    GFonts[I].GpuReady := False;
  end;
  GParchmentTexId := 0;
  GDarkOakTexId := 0;
  GTexturesReady := False;
end;

function EnsureGLReady: Boolean;
var
  Ctx: HGLRC;
begin
  if not GGL.Initialized then
  begin
    FillChar(GGL, SizeOf(GGL), 0);
    GGL.Initialized := True;
    GGL.LibHandle := GetModuleHandleA('opengl32.dll');
    if GGL.LibHandle = 0 then
      GGL.LibHandle := LoadLibraryA('opengl32.dll');
    if GGL.LibHandle <> 0 then
    begin
      @GGL.glPushAttrib         := GetProcAddress(GGL.LibHandle, 'glPushAttrib');
      @GGL.glPopAttrib          := GetProcAddress(GGL.LibHandle, 'glPopAttrib');
      @GGL.glPushClientAttrib   := GetProcAddress(GGL.LibHandle, 'glPushClientAttrib');
      @GGL.glPopClientAttrib    := GetProcAddress(GGL.LibHandle, 'glPopClientAttrib');
      @GGL.glMatrixMode         := GetProcAddress(GGL.LibHandle, 'glMatrixMode');
      @GGL.glPushMatrix         := GetProcAddress(GGL.LibHandle, 'glPushMatrix');
      @GGL.glPopMatrix          := GetProcAddress(GGL.LibHandle, 'glPopMatrix');
      @GGL.glLoadIdentity       := GetProcAddress(GGL.LibHandle, 'glLoadIdentity');
      @GGL.glOrtho              := GetProcAddress(GGL.LibHandle, 'glOrtho');
      @GGL.glViewport           := GetProcAddress(GGL.LibHandle, 'glViewport');
      @GGL.glGetIntegerv        := GetProcAddress(GGL.LibHandle, 'glGetIntegerv');
      @GGL.glReadPixels         := GetProcAddress(GGL.LibHandle, 'glReadPixels');
      @GGL.glEnable             := GetProcAddress(GGL.LibHandle, 'glEnable');
      @GGL.glDisable            := GetProcAddress(GGL.LibHandle, 'glDisable');
      @GGL.glBlendFunc          := GetProcAddress(GGL.LibHandle, 'glBlendFunc');
      @GGL.glBegin              := GetProcAddress(GGL.LibHandle, 'glBegin');
      @GGL.glEnd                := GetProcAddress(GGL.LibHandle, 'glEnd');
      @GGL.glVertex2f           := GetProcAddress(GGL.LibHandle, 'glVertex2f');
      @GGL.glTexCoord2f         := GetProcAddress(GGL.LibHandle, 'glTexCoord2f');
      @GGL.glColor4f            := GetProcAddress(GGL.LibHandle, 'glColor4f');
      @GGL.glLineWidth          := GetProcAddress(GGL.LibHandle, 'glLineWidth');
      @GGL.glBindTexture        := GetProcAddress(GGL.LibHandle, 'glBindTexture');
      @GGL.glGenTextures        := GetProcAddress(GGL.LibHandle, 'glGenTextures');
      @GGL.glDeleteTextures     := GetProcAddress(GGL.LibHandle, 'glDeleteTextures');
      @GGL.glTexImage2D         := GetProcAddress(GGL.LibHandle, 'glTexImage2D');
      @GGL.glTexParameteri      := GetProcAddress(GGL.LibHandle, 'glTexParameteri');
      @GGL.glTexEnvi            := GetProcAddress(GGL.LibHandle, 'glTexEnvi');
      @GGL.glPixelStorei        := GetProcAddress(GGL.LibHandle, 'glPixelStorei');
      @GGL.wglGetCurrentContext := GetProcAddress(GGL.LibHandle, 'wglGetCurrentContext');
      @GGL.wglGetProcAddress    := GetProcAddress(GGL.LibHandle, 'wglGetProcAddress');

      GGL.CoreReady :=
        Assigned(GGL.glPushAttrib) and Assigned(GGL.glPopAttrib) and
        Assigned(GGL.glMatrixMode) and Assigned(GGL.glPushMatrix) and
        Assigned(GGL.glPopMatrix) and Assigned(GGL.glLoadIdentity) and
        Assigned(GGL.glOrtho) and Assigned(GGL.glEnable) and
        Assigned(GGL.glDisable) and Assigned(GGL.glBlendFunc) and
        Assigned(GGL.glBegin) and Assigned(GGL.glEnd) and
        Assigned(GGL.glVertex2f) and Assigned(GGL.glTexCoord2f) and
        Assigned(GGL.glColor4f) and Assigned(GGL.glBindTexture) and
        Assigned(GGL.glGenTextures) and Assigned(GGL.glTexImage2D) and
        Assigned(GGL.glTexParameteri) and Assigned(GGL.wglGetCurrentContext);
    end;
  end;

  if not GGL.CoreReady then
  begin
    Result := False;
    Exit;
  end;

  Ctx := GGL.wglGetCurrentContext();
  if Ctx = 0 then
  begin
    Result := False;
    Exit;
  end;

  if (not GGL.ExtReady) or (GGL.LastContext <> Ctx) then
  begin
    if (GGL.LastContext <> 0) and (GGL.LastContext <> Ctx) then
      InvalidateGpuResources;
    GGL.LastContext := Ctx;
    GGL.ExtReady := True;
    @GGL.glUseProgramObjectARB := ResolveWGLProc('glUseProgramObjectARB');
    @GGL.glGetHandleARB        := ResolveWGLProc('glGetHandleARB');
    @GGL.glUseProgram          := ResolveWGLProc('glUseProgram');
    @GGL.glActiveTexture       := ResolveWGLProc('glActiveTexture');
    if not Assigned(GGL.glActiveTexture) then
      @GGL.glActiveTexture     := ResolveWGLProc('glActiveTextureARB');
    @GGL.glBindBuffer          := ResolveWGLProc('glBindBuffer');
    if not Assigned(GGL.glBindBuffer) then
      @GGL.glBindBuffer        := ResolveWGLProc('glBindBufferARB');
    @GGL.glBindVertexArray     := ResolveWGLProc('glBindVertexArray');
  end;

  Result := True;
end;

{ Safe OpenGL RGBA texture upload with full pixel-store / PBO isolation }
function UploadGLTextureRGBA(W, H: Integer; Pixels: Pointer; RepeatWrap: Boolean): GLuint;
var
  Tex: GLuint;
  SavedUnpackBuf: GLint;
  WrapMode: GLint;
begin
  Result := 0;
  if (Pixels = nil) or (W <= 0) or (H <= 0) then
    Exit;
  if not (Assigned(GGL.glGenTextures) and Assigned(GGL.glBindTexture) and
          Assigned(GGL.glTexImage2D) and Assigned(GGL.glTexParameteri)) then
    Exit;

  SavedUnpackBuf := 0;
  if Assigned(GGL.glPushClientAttrib) then
    GGL.glPushClientAttrib(GL_CLIENT_PIXEL_STORE_BIT);
  if Assigned(GGL.glBindBuffer) and Assigned(GGL.glGetIntegerv) then
  begin
    GGL.glGetIntegerv(GL_PIXEL_UNPACK_BUFFER_BINDING, @SavedUnpackBuf);
    if SavedUnpackBuf <> 0 then
      GGL.glBindBuffer(GL_PIXEL_UNPACK_BUFFER, 0);
  end;
  try
    if Assigned(GGL.glPixelStorei) then
    begin
      GGL.glPixelStorei(GL_UNPACK_ALIGNMENT, 1);
      GGL.glPixelStorei(GL_UNPACK_ROW_LENGTH, 0);
      GGL.glPixelStorei(GL_UNPACK_SKIP_ROWS, 0);
      GGL.glPixelStorei(GL_UNPACK_SKIP_PIXELS, 0);
    end;

    Tex := 0;
    GGL.glGenTextures(1, @Tex);
    if Tex = 0 then
      Exit;

    GGL.glBindTexture(GL_TEXTURE_2D, Tex);
    GGL.glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MIN_FILTER, GL_LINEAR);
    GGL.glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MAG_FILTER, GL_LINEAR);
    if RepeatWrap then
      WrapMode := GL_REPEAT
    else
      WrapMode := GL_CLAMP_TO_EDGE;
    GGL.glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_WRAP_S, WrapMode);
    GGL.glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_WRAP_T, WrapMode);
    GGL.glTexImage2D(GL_TEXTURE_2D, 0, GL_RGBA, W, H, 0, GL_RGBA, GL_UNSIGNED_BYTE, Pixels);
    GGL.glBindTexture(GL_TEXTURE_2D, 0);
    Result := Tex;
  finally
    if Assigned(GGL.glBindBuffer) and (SavedUnpackBuf <> 0) then
      GGL.glBindBuffer(GL_PIXEL_UNPACK_BUFFER, GLuint(SavedUnpackBuf));
    if Assigned(GGL.glPopClientAttrib) then
      GGL.glPopClientAttrib();
  end;
end;

{ ============================================================================
  Procedural Cossacks 3 Aged Parchment & Dark Smoked-Oak Grain Textures
  ============================================================================ }

function HashNoise2D(X, Y, Seed: Integer): Single;
var
  N: Cardinal;
begin
  N := Cardinal(X * 374761393 + Y * 668265263 + Seed * 1442695041);
  N := (N xor (N shr 13)) * 1274126177;
  N := N xor (N shr 16);
  Result := (N and $FFFF) / 65535.0;
end;

function SmoothNoise2D(FX, FY: Single; Seed: Integer): Single;
var
  IX, IY: Integer;
  TX, TY, SX, SY, N00, N10, N01, N11, NX0, NX1: Single;
begin
  IX := Trunc(FX);
  IY := Trunc(FY);
  if FX < IX then Dec(IX);
  if FY < IY then Dec(IY);
  TX := FX - IX;
  TY := FY - IY;
  SX := TX * TX * (3.0 - 2.0 * TX);
  SY := TY * TY * (3.0 - 2.0 * TY);
  N00 := HashNoise2D(IX, IY, Seed);
  N10 := HashNoise2D(IX + 1, IY, Seed);
  N01 := HashNoise2D(IX, IY + 1, Seed);
  N11 := HashNoise2D(IX + 1, IY + 1, Seed);
  NX0 := N00 + (N10 - N00) * SX;
  NX1 := N01 + (N11 - N01) * SX;
  Result := NX0 + (NX1 - NX0) * SY;
end;

procedure EnsureProceduralTextures;
const
  PARCH_W = 256;
  PARCH_H = 256;
  OAK_W   = 256;
  OAK_H   = 128;
var
  Buf: array of Byte;
  X, Y, P: Integer;
  U, V, DX, DY, Dist, EdgeDark, Grain, Mottle, Fiber, Shade: Single;
  R, G, B: Single;
begin
  if GTexturesReady and (GParchmentTexId <> 0) and (GDarkOakTexId <> 0) then
    Exit;

  { 1. Aged Cossacks 3 Parchment (#CBB184 center -> #9E8156 weathered edges) }
  SetLength(Buf, PARCH_W * PARCH_H * 4);
  for Y := 0 to PARCH_H - 1 do
  begin
    V := Y / (PARCH_H - 1);
    for X := 0 to PARCH_W - 1 do
    begin
      U := X / (PARCH_W - 1);
      DX := (U - 0.5) * 2.0;
      DY := (V - 0.5) * 2.0;
      { Soft rectangular + radial aging vignette }
      Dist := Sqrt(DX * DX * 0.72 + DY * DY * 0.72);
      if Dist > 1.0 then Dist := 1.0;
      EdgeDark := Dist * Dist;
      { Extra weathering near outer 10% rim }
      if (U < 0.08) then EdgeDark := EdgeDark + (0.08 - U) * 2.4;
      if (U > 0.92) then EdgeDark := EdgeDark + (U - 0.92) * 2.4;
      if (V < 0.08) then EdgeDark := EdgeDark + (0.08 - V) * 2.4;
      if (V > 0.92) then EdgeDark := EdgeDark + (V - 0.92) * 2.4;
      if EdgeDark > 1.0 then EdgeDark := 1.0;

      Mottle := SmoothNoise2D(U * 7.5, V * 7.5, 17) * 0.65 +
                SmoothNoise2D(U * 19.0, V * 19.0, 53) * 0.35;
      Fiber := SmoothNoise2D(U * 64.0, V * 14.0, 97) * 0.5 +
               HashNoise2D(X, Y, 131) * 0.5;

      { Interpolate center (#D0B68A) to weathered edge (#9B7C50) }
      R := 208.0 - 54.0 * EdgeDark + (Mottle - 0.5) * 22.0 + (Fiber - 0.5) * 10.0;
      G := 182.0 - 56.0 * EdgeDark + (Mottle - 0.5) * 20.0 + (Fiber - 0.5) * 9.0;
      B := 138.0 - 54.0 * EdgeDark + (Mottle - 0.5) * 16.0 + (Fiber - 0.5) * 7.0;

      { Subtle horizontal laid-paper watermark lines }
      if (Y and 3) = 0 then
      begin
        R := R - 3.5;
        G := G - 3.0;
        B := B - 2.0;
      end;

      P := (Y * PARCH_W + X) * 4;
      Buf[P + 0] := ClampByte(Round(R));
      Buf[P + 1] := ClampByte(Round(G));
      Buf[P + 2] := ClampByte(Round(B));
      Buf[P + 3] := 255;
    end;
  end;
  GParchmentTexId := UploadGLTextureRGBA(PARCH_W, PARCH_H, @Buf[0], False);

  { 2. Dark Smoked-Oak HUD Wood Grain (#271D13 -> #160F0A) }
  SetLength(Buf, OAK_W * OAK_H * 4);
  for Y := 0 to OAK_H - 1 do
  begin
    V := Y / (OAK_H - 1);
    for X := 0 to OAK_W - 1 do
    begin
      U := X / (OAK_W - 1);
      { Elongated horizontal wood fibers + subtle knots }
      Grain := SmoothNoise2D(U * 6.0, V * 38.0, 211) * 0.60 +
               SmoothNoise2D(U * 22.0, V * 72.0, 257) * 0.25 +
               HashNoise2D(X, Y, 307) * 0.15;
      Shade := 1.0 - V * 0.42; { warm subtle lacquer light on top }
      R := (40.0 * Shade) + (Grain - 0.5) * 14.0;
      G := (29.0 * Shade) + (Grain - 0.5) * 10.0;
      B := (19.0 * Shade) + (Grain - 0.5) * 7.0;

      P := (Y * OAK_W + X) * 4;
      Buf[P + 0] := ClampByte(Round(R));
      Buf[P + 1] := ClampByte(Round(G));
      Buf[P + 2] := ClampByte(Round(B));
      Buf[P + 3] := 255;
    end;
  end;
  GDarkOakTexId := UploadGLTextureRGBA(OAK_W, OAK_H, @Buf[0], False);

  GTexturesReady := (GParchmentTexId <> 0) and (GDarkOakTexId <> 0);
end;

{ ============================================================================
  Anti-Aliased GDI TrueType Serif Font Atlas (11 Locales + Tabular Digits)
  ============================================================================ }

procedure CollectAtlasCodePoints(out Codes: array of Word; out Count: Integer);
var
  C: Word;
  procedure AddCP(CP: Word);
  begin
    if Count <= High(Codes) then
    begin
      Codes[Count] := CP;
      Inc(Count);
    end;
  end;
begin
  Count := 0;
  { Printable ASCII 32..126 }
  for C := 32 to 126 do
    AddCP(C);
  { Latin-1 Supplement punctuation & diacritics (de, fr, es, it, po, pl, cs, tu) }
  AddCP($00A1); { Inverted exclamation mark }
  AddCP($00AB); { Left guillemet }
  AddCP($00BB); { Right guillemet }
  AddCP($00BF); { Inverted question mark }
  for C := $00C0 to $00FF do
    AddCP(C);   { Includes accented Latin-1 letters and multiplication sign U+00D7 }
  { Latin Extended-A U+0100..U+017F (Polish, Czech, Turkish, French ligatures) }
  for C := $0100 to $017F do
    AddCP(C);
  { Cyrillic (Russian + Ukrainian: U+0410..U+044F + Yo, Ye, I, Yi, Ghe-upturn) }
  AddCP($0401); { Cyrillic capital Yo }
  AddCP($0404); { Ukrainian capital Ye }
  AddCP($0406); { Ukrainian capital I }
  AddCP($0407); { Ukrainian capital Yi }
  for C := $0410 to $044F do
    AddCP(C);
  AddCP($0451); { Cyrillic small yo }
  AddCP($0454); { Ukrainian small ye }
  AddCP($0456); { Ukrainian small i }
  AddCP($0457); { Ukrainian small yi }
  AddCP($0490); { Ukrainian capital Ghe with upturn }
  AddCP($0491); { Ukrainian small ghe with upturn }
  { Typographic & UI glyphs }
  AddCP($2013); { En dash }
  AddCP($2014); { Em dash }
  AddCP($2022); { Bullet }
  AddCP($2026); { Ellipsis }
  AddCP($25B2); { Up triangle }
  AddCP($25BA); { Right triangle }
  AddCP($25BC); { Down triangle }
  AddCP($25C4); { Left triangle }
  AddCP($2713); { Check mark }
end;

function IsSymbolFallbackCodePoint(CP: Word): Boolean;
begin
  Result := (CP = $25B2) or (CP = $25BA) or (CP = $25BC) or
            (CP = $25C4) or (CP = $2713) or (CP = $2022);
end;

procedure BuildFontAtlasCPU(FontId: Integer);
const
  PAD = 2;
var
  F: PC3FontAtlas;
  DC: HDC;
  BMI: BITMAPINFO;
  Bits: Pointer;
  Bmp, OldBmp: HBITMAP;
  MainFont, SymFont, OldFont: HFONT;
  FaceW, SymFaceW: WideString;
  Weight: Integer;
  TM: TEXTMETRICW;
  Codes: array[0..ATLAS_MAX_GLYPHS - 1] of Word;
  CodeCount, I, CurX, CurY, RowH, CellW, CellH, DrawX, DrawY: Integer;
  WCh: WideChar;
  ABC: TABC;
  Sz: TSize;
  HasABC: Boolean;
  Adv, MaxDigitAdv, OrigAdv, ShiftX: Single;
  SrcP: PByte;
  Cov, R, G, B: Byte;
  PxIdx, TotalPx: Integer;
  GI: PC3GlyphInfo;
  ActiveFont: HFONT;
begin
  if (FontId < 0) or (FontId >= C3UI_FONT_COUNT) then
    Exit;
  F := @GFonts[FontId];
  if F^.MetricsReady then
    Exit;

  F^.MetricsReady := False;
  F^.GpuReady := False;
  F^.TexId := 0;
  F^.GlyphCount := 0;
  F^.LineHeight := 0.0;
  F^.Ascent := 0.0;
  F^.DigitAdvance := 0.0;
  F^.SpaceAdvance := 0.0;
  F^.RgbaPixels := nil;
  FillChar(F^.Glyphs, SizeOf(F^.Glyphs), 0);
  for I := 0 to High(F^.AsciiMap) do F^.AsciiMap[I] := -1;
  for I := 0 to High(F^.LatinExtAMap) do F^.LatinExtAMap[I] := -1;
  for I := 0 to High(F^.CyrillicMap) do F^.CyrillicMap[I] := -1;

  case FontId of
    C3UI_FONT_TITLE:
      begin
        F^.PixelSize := 19;
        F^.Bold := True;
        Weight := FW_BOLD;
      end;
    C3UI_FONT_SMALL:
      begin
        F^.PixelSize := 13;
        F^.Bold := False;
        Weight := FW_NORMAL;
      end;
  else
    begin
      F^.PixelSize := 15;
      F^.Bold := False;
      Weight := FW_NORMAL;
    end;
  end;

  DC := CreateCompatibleDC(0);
  if DC = 0 then
    Exit;

  FillChar(BMI, SizeOf(BMI), 0);
  BMI.bmiHeader.biSize := SizeOf(BITMAPINFOHEADER);
  BMI.bmiHeader.biWidth := ATLAS_W;
  BMI.bmiHeader.biHeight := -ATLAS_H; { Top-down DIB: row 0 = top }
  BMI.bmiHeader.biPlanes := 1;
  BMI.bmiHeader.biBitCount := 32;
  BMI.bmiHeader.biCompression := BI_RGB;

  Bits := nil;
  Bmp := CreateDIBSection(DC, BMI, DIB_RGB_COLORS, Bits, 0, 0);
  if (Bmp = 0) or (Bits = nil) then
  begin
    DeleteDC(DC);
    Exit;
  end;

  OldBmp := SelectObject(DC, Bmp);
  FillChar(Bits^, ATLAS_W * ATLAS_H * 4, 0);

  FaceW := 'Georgia';
  MainFont := CreateFontW(-F^.PixelSize, 0, 0, 0, Weight, 0, 0, 0,
    DEFAULT_CHARSET, OUT_TT_PRECIS, CLIP_DEFAULT_PRECIS,
    ANTIALIASED_QUALITY, VARIABLE_PITCH or FF_ROMAN, PWideChar(FaceW));
  if MainFont = 0 then
  begin
    FaceW := 'Times New Roman';
    MainFont := CreateFontW(-F^.PixelSize, 0, 0, 0, Weight, 0, 0, 0,
      DEFAULT_CHARSET, OUT_TT_PRECIS, CLIP_DEFAULT_PRECIS,
      ANTIALIASED_QUALITY, VARIABLE_PITCH or FF_ROMAN, PWideChar(FaceW));
  end;

  SymFaceW := 'Segoe UI Symbol';
  SymFont := CreateFontW(-F^.PixelSize, 0, 0, 0, FW_NORMAL, 0, 0, 0,
    DEFAULT_CHARSET, OUT_TT_PRECIS, CLIP_DEFAULT_PRECIS,
    ANTIALIASED_QUALITY, DEFAULT_PITCH or FF_DONTCARE, PWideChar(SymFaceW));
  if SymFont = 0 then
    SymFont := MainFont;

  OldFont := SelectObject(DC, MainFont);
  SetBkMode(DC, TRANSPARENT);
  SetTextColor(DC, RGB(255, 255, 255));

  FillChar(TM, SizeOf(TM), 0);
  if GetTextMetricsW(DC, @TM) then
  begin
    F^.LineHeight := TM.tmHeight;
    F^.Ascent := TM.tmAscent;
  end
  else
  begin
    F^.LineHeight := F^.PixelSize + 3;
    F^.Ascent := F^.PixelSize;
  end;
  CellH := Round(F^.LineHeight) + PAD * 2;
  RowH := CellH + 2;

  CollectAtlasCodePoints(Codes, CodeCount);
  CurX := 2;
  CurY := 2;
  F^.GlyphCount := 0;

  for I := 0 to CodeCount - 1 do
  begin
    WCh := WideChar(Codes[I]);
    if IsSymbolFallbackCodePoint(Codes[I]) and (SymFont <> MainFont) then
      ActiveFont := SymFont
    else
      ActiveFont := MainFont;
    SelectObject(DC, ActiveFont);

    FillChar(ABC, SizeOf(ABC), 0);
    HasABC := GetCharABCWidthsW(DC, UINT(Codes[I]), UINT(Codes[I]), LPABC(@ABC));
    if not HasABC then
    begin
      Sz.cx := F^.PixelSize div 2;
      Sz.cy := Round(F^.LineHeight);
      GetTextExtentPoint32W(DC, LPCWSTR(@WCh), 1, LPSIZE(@Sz));
      ABC.abcA := 0;
      ABC.abcB := DWORD(Sz.cx);
      ABC.abcC := 0;
    end;

    Adv := ABC.abcA + Integer(ABC.abcB) + ABC.abcC;
    if Adv < 1.0 then
      Adv := F^.PixelSize * 0.35;

    GI := @F^.Glyphs[F^.GlyphCount];
    FillChar(GI^, SizeOf(GI^), 0);
    GI^.CodePoint := Codes[I];
    GI^.Advance := Adv;

    if (Codes[I] = 32) or (ABC.abcB = 0) then
    begin
      GI^.HasBitmap := False;
      if Codes[I] = 32 then
        F^.SpaceAdvance := Adv;
    end
    else
    begin
      CellW := Integer(ABC.abcB) + PAD * 2 + 4;
      if CurX + CellW + 2 >= ATLAS_W then
      begin
        CurX := 2;
        CurY := CurY + RowH;
      end;
      if CurY + CellH + 2 < ATLAS_H then
      begin
        DrawX := CurX + PAD + 2 - ABC.abcA;
        DrawY := CurY + PAD;
        TextOutW(DC, DrawX, DrawY, LPCWSTR(@WCh), 1);

        GI^.U0 := CurX / ATLAS_W;
        GI^.V0 := CurY / ATLAS_H;
        GI^.U1 := (CurX + CellW) / ATLAS_W;
        GI^.V1 := (CurY + CellH) / ATLAS_H;
        GI^.OffX := ABC.abcA - PAD - 2;
        GI^.OffY := -PAD;
        GI^.QuadW := CellW;
        GI^.QuadH := CellH;
        GI^.HasBitmap := True;

        CurX := CurX + CellW + 2;
      end;
    end;

    if Codes[I] <= 255 then
      F^.AsciiMap[Codes[I]] := F^.GlyphCount
    else if (Codes[I] >= $0100) and (Codes[I] <= $017F) then
      F^.LatinExtAMap[Codes[I] - $0100] := F^.GlyphCount
    else if (Codes[I] >= $0400) and (Codes[I] <= $045F) then
      F^.CyrillicMap[Codes[I] - $0400] := F^.GlyphCount;

    Inc(F^.GlyphCount);
  end;

  { CRITICAL FOR ZERO FPS JITTER: Give all digits '0'..'9' IDENTICAL tabular advance }
  MaxDigitAdv := 0.0;
  for I := Ord('0') to Ord('9') do
  begin
    if F^.AsciiMap[I] >= 0 then
    begin
      OrigAdv := F^.Glyphs[F^.AsciiMap[I]].Advance;
      if OrigAdv > MaxDigitAdv then
        MaxDigitAdv := OrigAdv;
    end;
  end;
  if MaxDigitAdv < 4.0 then
    MaxDigitAdv := F^.PixelSize * 0.55;
  MaxDigitAdv := Int(MaxDigitAdv + 0.99); { Snap to clean integer pixel }
  F^.DigitAdvance := MaxDigitAdv;

  for I := Ord('0') to Ord('9') do
  begin
    if F^.AsciiMap[I] >= 0 then
    begin
      GI := @F^.Glyphs[F^.AsciiMap[I]];
      ShiftX := (MaxDigitAdv - GI^.Advance) * 0.5;
      GI^.OffX := GI^.OffX + ShiftX;
      GI^.Advance := MaxDigitAdv;
    end;
  end;

  if F^.SpaceAdvance < 2.0 then
    F^.SpaceAdvance := F^.PixelSize * 0.30;

  { Convert GDI BGRA white-on-black bitmap to pure RGBA (255,255,255,Alpha) }
  TotalPx := ATLAS_W * ATLAS_H;
  SetLength(F^.RgbaPixels, TotalPx * 4);
  SrcP := PByte(Bits);
  for PxIdx := 0 to TotalPx - 1 do
  begin
    B := SrcP^; Inc(SrcP);
    G := SrcP^; Inc(SrcP);
    R := SrcP^; Inc(SrcP);
    Inc(SrcP); { skip unused alpha byte }
    Cov := R;
    if G > Cov then Cov := G;
    if B > Cov then Cov := B;
    F^.RgbaPixels[PxIdx * 4 + 0] := 255;
    F^.RgbaPixels[PxIdx * 4 + 1] := 255;
    F^.RgbaPixels[PxIdx * 4 + 2] := 255;
    F^.RgbaPixels[PxIdx * 4 + 3] := Cov;
  end;

  SelectObject(DC, OldFont);
  if (SymFont <> 0) and (SymFont <> MainFont) then
    DeleteObject(SymFont);
  if MainFont <> 0 then
    DeleteObject(MainFont);
  SelectObject(DC, OldBmp);
  DeleteObject(Bmp);
  DeleteDC(DC);

  F^.MetricsReady := True;
end;

procedure EnsureFontReadyGPU(FontId: Integer);
var
  F: PC3FontAtlas;
begin
  if (FontId < 0) or (FontId >= C3UI_FONT_COUNT) then
    Exit;
  F := @GFonts[FontId];
  if not F^.MetricsReady then
    BuildFontAtlasCPU(FontId);
  if F^.MetricsReady and (not F^.GpuReady) and (Length(F^.RgbaPixels) > 0) then
  begin
    F^.TexId := UploadGLTextureRGBA(ATLAS_W, ATLAS_H, @F^.RgbaPixels[0], False);
    F^.GpuReady := (F^.TexId <> 0);
  end;
end;

function LookupGlyphIndex(const F: TC3FontAtlas; CP: Word): Integer;
var
  I: Integer;
begin
  if CP <= 255 then
  begin
    Result := F.AsciiMap[CP];
    if Result >= 0 then
      Exit;
  end
  else if (CP >= $0100) and (CP <= $017F) then
  begin
    Result := F.LatinExtAMap[CP - $0100];
    if Result >= 0 then
      Exit;
  end
  else if (CP >= $0400) and (CP <= $045F) then
  begin
    Result := F.CyrillicMap[CP - $0400];
    if Result >= 0 then
      Exit;
  end;
  for I := 0 to F.GlyphCount - 1 do
    if F.Glyphs[I].CodePoint = CP then
    begin
      Result := I;
      Exit;
    end;
  Result := F.AsciiMap[Ord('?')];
end;

{ ============================================================================
  Shared Cossacks 3 OpenGL 2D UI Drawing Toolkit
  ============================================================================ }

function C3UIBegin2D(ViewportW, ViewportH: Integer): Boolean;
begin
  Result := False;
  if (ViewportW <= 0) or (ViewportH <= 0) then
    Exit;
  if not EnsureGLReady then
    Exit;

  FillChar(G2DSave, SizeOf(G2DSave), 0);

  { Minimal targeted GL state save: avoids GL_ALL_ATTRIB_BITS, GL_CLIENT_ALL_ATTRIB_BITS,
    and 6 synchronous glGetIntegerv driver stalls every frame (runs right after fixed-function GUI). }
  GGL.glPushAttrib(GL_OVERLAY_FAST_ATTRIB_BITS);

  if Assigned(GGL.glUseProgramObjectARB) then
    GGL.glUseProgramObjectARB(0);
  if Assigned(GGL.glUseProgram) then
    GGL.glUseProgram(0);
  if Assigned(GGL.glBindVertexArray) then
    GGL.glBindVertexArray(0);
  if Assigned(GGL.glBindBuffer) then
  begin
    GGL.glBindBuffer(GL_ARRAY_BUFFER, 0);
    GGL.glBindBuffer(GL_ELEMENT_ARRAY_BUFFER, 0);
  end;
  if Assigned(GGL.glActiveTexture) then
    GGL.glActiveTexture(GL_TEXTURE0);
  GGL.glBindTexture(GL_TEXTURE_2D, 0);

  GGL.glMatrixMode(GL_TEXTURE);
  GGL.glPushMatrix();
  GGL.glLoadIdentity();

  GGL.glMatrixMode(GL_PROJECTION);
  GGL.glPushMatrix();
  GGL.glLoadIdentity();
  GGL.glOrtho(0.0, ViewportW, ViewportH, 0.0, -1.0, 1.0);

  GGL.glMatrixMode(GL_MODELVIEW);
  GGL.glPushMatrix();
  GGL.glLoadIdentity();

  if Assigned(GGL.glViewport) then
    GGL.glViewport(0, 0, ViewportW, ViewportH);

  GGL.glDisable(GL_TEXTURE_2D);
  GGL.glDisable(GL_LIGHTING);
  GGL.glDisable(GL_DEPTH_TEST);
  GGL.glDisable(GL_CULL_FACE);
  GGL.glDisable(GL_ALPHA_TEST);
  GGL.glDisable(GL_SCISSOR_TEST);
  GGL.glDisable(GL_FOG);
  GGL.glDisable(GL_STENCIL_TEST);
  GGL.glDisable(GL_COLOR_MATERIAL);
  GGL.glEnable(GL_BLEND);
  GGL.glBlendFunc(GL_SRC_ALPHA, GL_ONE_MINUS_SRC_ALPHA);
  if Assigned(GGL.glTexEnvi) then
    GGL.glTexEnvi(GL_TEXTURE_ENV, GL_TEXTURE_ENV_MODE, GL_MODULATE);
  if Assigned(GGL.glLineWidth) then
    GGL.glLineWidth(1.0);

  EnsureProceduralTextures;
  G2DSave.Active := True;
  Result := True;
end;

procedure C3UIEnd2D;
begin
  if not G2DSave.Active then
    Exit;
  G2DSave.Active := False;

  GGL.glDisable(GL_TEXTURE_2D);
  GGL.glBindTexture(GL_TEXTURE_2D, 0);

  GGL.glMatrixMode(GL_MODELVIEW);
  GGL.glPopMatrix();

  GGL.glMatrixMode(GL_PROJECTION);
  GGL.glPopMatrix();

  GGL.glMatrixMode(GL_TEXTURE);
  GGL.glPopMatrix();

  GGL.glPopAttrib();
end;

procedure C3UIDrawFilledRect(X, Y, W, H, R, G, B, A: Single);
begin
  GGL.glColor4f(R, G, B, A);
  GGL.glBegin(GL_QUADS);
    GGL.glVertex2f(X, Y);
    GGL.glVertex2f(X + W, Y);
    GGL.glVertex2f(X + W, Y + H);
    GGL.glVertex2f(X, Y + H);
  GGL.glEnd();
end;

procedure C3UIDrawGradientRectV(X, Y, W, H, TopR, TopG, TopB, TopA,
  BotR, BotG, BotB, BotA: Single);
begin
  GGL.glBegin(GL_QUADS);
    GGL.glColor4f(TopR, TopG, TopB, TopA);
    GGL.glVertex2f(X, Y);
    GGL.glVertex2f(X + W, Y);
    GGL.glColor4f(BotR, BotG, BotB, BotA);
    GGL.glVertex2f(X + W, Y + H);
    GGL.glVertex2f(X, Y + H);
  GGL.glEnd();
end;

procedure C3UIDrawTexturedRect(TexId: GLuint; X, Y, W, H, R, G, B, A: Single);
begin
  if TexId = 0 then
  begin
    C3UIDrawFilledRect(X, Y, W, H, R, G, B, A);
    Exit;
  end;
  GGL.glEnable(GL_TEXTURE_2D);
  GGL.glBindTexture(GL_TEXTURE_2D, TexId);
  GGL.glColor4f(R, G, B, A);
  GGL.glBegin(GL_QUADS);
    GGL.glTexCoord2f(0.0, 0.0); GGL.glVertex2f(X, Y);
    GGL.glTexCoord2f(1.0, 0.0); GGL.glVertex2f(X + W, Y);
    GGL.glTexCoord2f(1.0, 1.0); GGL.glVertex2f(X + W, Y + H);
    GGL.glTexCoord2f(0.0, 1.0); GGL.glVertex2f(X, Y + H);
  GGL.glEnd();
  GGL.glBindTexture(GL_TEXTURE_2D, 0);
  GGL.glDisable(GL_TEXTURE_2D);
end;

procedure C3UIDrawRectBorder(X, Y, W, H, R, G, B, A: Single);
begin
  GGL.glColor4f(R, G, B, A);
  GGL.glBegin(GL_LINE_LOOP);
    GGL.glVertex2f(X + 0.5, Y + 0.5);
    GGL.glVertex2f(X + W - 0.5, Y + 0.5);
    GGL.glVertex2f(X + W - 0.5, Y + H - 0.5);
    GGL.glVertex2f(X + 0.5, Y + H - 0.5);
  GGL.glEnd();
end;

procedure C3UIDrawHLine(X1, X2, Y, R, G, B, A: Single);
begin
  GGL.glColor4f(R, G, B, A);
  GGL.glBegin(GL_LINES);
    GGL.glVertex2f(X1, Y + 0.5);
    GGL.glVertex2f(X2, Y + 0.5);
  GGL.glEnd();
end;

procedure C3UIDrawVLine(X, Y1, Y2, R, G, B, A: Single);
begin
  GGL.glColor4f(R, G, B, A);
  GGL.glBegin(GL_LINES);
    GGL.glVertex2f(X + 0.5, Y1);
    GGL.glVertex2f(X + 0.5, Y2);
  GGL.glEnd();
end;

procedure C3UIDrawBevelFrame(const Rect: TOverlayRect; OuterBevel, GoldHairline,
  CornerAccents: Boolean; Alpha: Single);
var
  X, Y, W, H, CL: Single;
  procedure DrawRivet(RX, RY: Single);
  begin
    C3UIDrawFilledRect(RX - 1.5, RY - 1.5, 3.0, 3.0, C3_STEEL_LO_R, C3_STEEL_LO_G, C3_STEEL_LO_B, 0.95 * Alpha);
    C3UIDrawFilledRect(RX - 1.0, RY - 1.0, 2.0, 2.0, C3_SUBGOLD_R, C3_SUBGOLD_G, C3_SUBGOLD_B, 0.90 * Alpha);
  end;
begin
  X := Rect.X; Y := Rect.Y; W := Rect.W; H := Rect.H;

  { Soft outer drop shadow }
  C3UIDrawFilledRect(X - 2.0, Y + 2.0, W + 4.0, H + 3.0, 0.03, 0.02, 0.01, 0.36 * Alpha);
  C3UIDrawFilledRect(X - 1.0, Y + 1.0, W + 2.0, H + 1.0, 0.03, 0.02, 0.01, 0.45 * Alpha);

  if OuterBevel then
  begin
    { Outer dark forged-steel contour }
    C3UIDrawRectBorder(X, Y, W, H, C3_STEEL_LO_R, C3_STEEL_LO_G, C3_STEEL_LO_B, 0.98 * Alpha);
    { Mid steel rim }
    C3UIDrawRectBorder(X + 1.0, Y + 1.0, W - 2.0, H - 2.0, C3_STEEL_MD_R, C3_STEEL_MD_G, C3_STEEL_MD_B, 0.96 * Alpha);
    { Forged-steel top-left highlight & bottom-right shadow }
    C3UIDrawHLine(X + 1.0, X + W - 2.0, Y + 1.0, C3_STEEL_HI_R, C3_STEEL_HI_G, C3_STEEL_HI_B, 0.85 * Alpha);
    C3UIDrawVLine(X + 1.0, Y + 1.0, Y + H - 2.0, C3_STEEL_HI_R, C3_STEEL_HI_G, C3_STEEL_HI_B, 0.72 * Alpha);
    C3UIDrawHLine(X + 1.0, X + W - 1.0, Y + H - 2.0, C3_STEEL_LO_R, C3_STEEL_LO_G, C3_STEEL_LO_B, 0.92 * Alpha);
    C3UIDrawVLine(X + W - 2.0, Y + 1.0, Y + H - 1.0, C3_STEEL_LO_R, C3_STEEL_LO_G, C3_STEEL_LO_B, 0.92 * Alpha);
    { Inner bronze bezel }
    C3UIDrawRectBorder(X + 2.0, Y + 2.0, W - 4.0, H - 4.0, C3_BRONZE_R, C3_BRONZE_G, C3_BRONZE_B, 0.92 * Alpha);
  end
  else
  begin
    C3UIDrawRectBorder(X, Y, W, H, C3_BRONZE_R, C3_BRONZE_G, C3_BRONZE_B, 0.92 * Alpha);
  end;

  if GoldHairline then
    C3UIDrawRectBorder(X + 3.0, Y + 3.0, W - 6.0, H - 6.0, C3_SUBGOLD_R, C3_SUBGOLD_G, C3_SUBGOLD_B, 0.55 * Alpha);

  if CornerAccents and (W >= 40.0) and (H >= 24.0) then
  begin
    CL := 9.0;
    if CL > H * 0.28 then CL := H * 0.28;
    { Forged corner brackets (antique gold/bronze) }
    { Top-Left }
    C3UIDrawHLine(X + 2.0, X + 2.0 + CL, Y + 2.0, C3_SUBGOLD_R, C3_SUBGOLD_G, C3_SUBGOLD_B, 0.95 * Alpha);
    C3UIDrawVLine(X + 2.0, Y + 2.0, Y + 2.0 + CL, C3_SUBGOLD_R, C3_SUBGOLD_G, C3_SUBGOLD_B, 0.95 * Alpha);
    { Top-Right }
    C3UIDrawHLine(X + W - 2.0 - CL, X + W - 2.0, Y + 2.0, C3_SUBGOLD_R, C3_SUBGOLD_G, C3_SUBGOLD_B, 0.95 * Alpha);
    C3UIDrawVLine(X + W - 3.0, Y + 2.0, Y + 2.0 + CL, C3_SUBGOLD_R, C3_SUBGOLD_G, C3_SUBGOLD_B, 0.95 * Alpha);
    { Bottom-Left }
    C3UIDrawHLine(X + 2.0, X + 2.0 + CL, Y + H - 3.0, C3_SUBGOLD_R, C3_SUBGOLD_G, C3_SUBGOLD_B, 0.95 * Alpha);
    C3UIDrawVLine(X + 2.0, Y + H - 2.0 - CL, Y + H - 2.0, C3_SUBGOLD_R, C3_SUBGOLD_G, C3_SUBGOLD_B, 0.95 * Alpha);
    { Bottom-Right }
    C3UIDrawHLine(X + W - 2.0 - CL, X + W - 2.0, Y + H - 3.0, C3_SUBGOLD_R, C3_SUBGOLD_G, C3_SUBGOLD_B, 0.95 * Alpha);
    C3UIDrawVLine(X + W - 3.0, Y + H - 2.0 - CL, Y + H - 2.0, C3_SUBGOLD_R, C3_SUBGOLD_G, C3_SUBGOLD_B, 0.95 * Alpha);

    { Embossed corner rivets }
    DrawRivet(X + 5.0, Y + 5.0);
    DrawRivet(X + W - 5.0, Y + 5.0);
    DrawRivet(X + 5.0, Y + H - 5.0);
    DrawRivet(X + W - 5.0, Y + H - 5.0);
  end;
end;

procedure C3UIDrawParchmentPanel(const Rect: TOverlayRect; Alpha: Single);
begin
  C3UIDrawBevelFrame(Rect, True, True, True, Alpha);
  C3UIDrawTexturedRect(GParchmentTexId, Rect.X + 3.0, Rect.Y + 3.0,
    Rect.W - 6.0, Rect.H - 6.0, 1.0, 1.0, 1.0, 0.98 * Alpha);
  { Subtle recessed inner bronze border on top of parchment }
  C3UIDrawRectBorder(Rect.X + 4.0, Rect.Y + 4.0, Rect.W - 8.0, Rect.H - 8.0,
    C3_BRONZE_DK_R, C3_BRONZE_DK_G, C3_BRONZE_DK_B, 0.55 * Alpha);
end;

procedure C3UIDrawDarkOakPanel(const Rect: TOverlayRect; Alpha: Single);
begin
  C3UIDrawBevelFrame(Rect, True, True, True, Alpha);
  C3UIDrawTexturedRect(GDarkOakTexId, Rect.X + 3.0, Rect.Y + 3.0,
    Rect.W - 6.0, Rect.H - 6.0, 1.0, 1.0, 1.0, 0.95 * Alpha);
  { Warm top-edge wood lacquer glint }
  C3UIDrawHLine(Rect.X + 4.0, Rect.X + Rect.W - 4.0, Rect.Y + 4.0,
    C3_SUBGOLD_R, C3_SUBGOLD_G, C3_SUBGOLD_B, 0.28 * Alpha);
end;

procedure C3UIDrawButton(const Rect: TOverlayRect; const Caption: AnsiString;
  FontId: Integer; IsHover, IsActive: Boolean; IsPrimary: Boolean; Alpha: Single);
var
  TR, TG, TB, BR, BG, BB, TxtR, TxtG, TxtB, GoldA: Single;
begin
  if IsActive then
  begin
    TR := C3_ACT_TOP_R; TG := C3_ACT_TOP_G; TB := C3_ACT_TOP_B;
    BR := C3_ACT_BOT_R; BG := C3_ACT_BOT_G; BB := C3_ACT_BOT_B;
    TxtR := C3_GOLD_R;  TxtG := C3_GOLD_G;  TxtB := C3_GOLD_B;
    GoldA := 0.92;
  end
  else if IsHover then
  begin
    TR := C3_HOV_TOP_R; TG := C3_HOV_TOP_G; TB := C3_HOV_TOP_B;
    BR := C3_HOV_BOT_R; BG := C3_HOV_BOT_G; BB := C3_HOV_BOT_B;
    TxtR := C3_GOLD_R;  TxtG := C3_GOLD_G;  TxtB := C3_GOLD_B;
    GoldA := 0.85;
  end
  else if IsPrimary then
  begin
    TR := 0.435; TG := 0.306; TB := 0.153; { Richer antique leather-gold }
    BR := 0.259; BG := 0.173; BB := 0.082;
    TxtR := C3_GOLD_R;  TxtG := C3_GOLD_G;  TxtB := C3_GOLD_B;
    GoldA := 0.72;
  end
  else
  begin
    TR := C3_BTN_TOP_R; TG := C3_BTN_TOP_G; TB := C3_BTN_TOP_B;
    BR := C3_BTN_BOT_R; BG := C3_BTN_BOT_G; BB := C3_BTN_BOT_B;
    TxtR := C3_TEXT_R;  TxtG := C3_TEXT_G;  TxtB := C3_TEXT_B;
    GoldA := 0.48;
  end;

  { Warm leather gradient body }
  C3UIDrawGradientRectV(Rect.X + 1.0, Rect.Y + 1.0, Rect.W - 2.0, Rect.H - 2.0,
    TR, TG, TB, 0.97 * Alpha, BR, BG, BB, 0.97 * Alpha);

  { Forged-steel outer bevel (#6B7782 top-left highlight, #1B2026 bottom-right shadow) }
  C3UIDrawHLine(Rect.X, Rect.X + Rect.W - 1.0, Rect.Y, C3_STEEL_HI_R, C3_STEEL_HI_G, C3_STEEL_HI_B, 0.90 * Alpha);
  C3UIDrawVLine(Rect.X, Rect.Y, Rect.Y + Rect.H - 1.0, C3_STEEL_HI_R, C3_STEEL_HI_G, C3_STEEL_HI_B, 0.82 * Alpha);
  C3UIDrawHLine(Rect.X, Rect.X + Rect.W, Rect.Y + Rect.H - 1.0, C3_STEEL_LO_R, C3_STEEL_LO_G, C3_STEEL_LO_B, 0.96 * Alpha);
  C3UIDrawVLine(Rect.X + Rect.W - 1.0, Rect.Y, Rect.Y + Rect.H, C3_STEEL_LO_R, C3_STEEL_LO_G, C3_STEEL_LO_B, 0.96 * Alpha);

  { Warm inner gold hairline (#C8A45E) }
  C3UIDrawRectBorder(Rect.X + 1.0, Rect.Y + 1.0, Rect.W - 2.0, Rect.H - 2.0,
    C3_SUBGOLD_R, C3_SUBGOLD_G, C3_SUBGOLD_B, GoldA * Alpha);

  if Caption <> '' then
    C3UIDrawTextCentered(FontId, Rect, Caption, TxtR, TxtG, TxtB, Alpha, True);
end;

procedure C3UIDrawArrowTriangle(CX, CY, Size: Single; Dir: Integer; R, G, B, A: Single);
var
  H, W: Single;
begin
  H := Size * 0.55;
  W := Size * 0.45;
  GGL.glColor4f(R, G, B, A);
  GGL.glBegin(GL_TRIANGLES);
  case Dir of
    C3UI_ARROW_LEFT:
      begin
        GGL.glVertex2f(CX - W, CY);
        GGL.glVertex2f(CX + W, CY - H);
        GGL.glVertex2f(CX + W, CY + H);
      end;
    C3UI_ARROW_RIGHT:
      begin
        GGL.glVertex2f(CX + W, CY);
        GGL.glVertex2f(CX - W, CY - H);
        GGL.glVertex2f(CX - W, CY + H);
      end;
    C3UI_ARROW_UP:
      begin
        GGL.glVertex2f(CX, CY - W);
        GGL.glVertex2f(CX - H, CY + W);
        GGL.glVertex2f(CX + H, CY + W);
      end;
  else { C3UI_ARROW_DOWN }
    begin
      GGL.glVertex2f(CX, CY + W);
      GGL.glVertex2f(CX - H, CY - W);
      GGL.glVertex2f(CX + H, CY - W);
    end;
  end;
  GGL.glEnd();
end;

procedure C3UIDrawDiamond(CX, CY, Radius: Single;
  FillR, FillG, FillB, FillA, OutR, OutG, OutB, OutA: Single);
begin
  GGL.glColor4f(FillR, FillG, FillB, FillA);
  GGL.glBegin(GL_QUADS);
    GGL.glVertex2f(CX, CY - Radius);
    GGL.glVertex2f(CX + Radius, CY);
    GGL.glVertex2f(CX, CY + Radius);
    GGL.glVertex2f(CX - Radius, CY);
  GGL.glEnd();

  GGL.glColor4f(OutR, OutG, OutB, OutA);
  GGL.glBegin(GL_LINE_LOOP);
    GGL.glVertex2f(CX, CY - Radius);
    GGL.glVertex2f(CX + Radius, CY);
    GGL.glVertex2f(CX, CY + Radius);
    GGL.glVertex2f(CX - Radius, CY);
  GGL.glEnd();
end;

procedure C3UIDrawOrnamentalDivider(X1, X2, Y: Single; Alpha: Single);
var
  MidX: Single;
begin
  MidX := (X1 + X2) * 0.5;
  C3UIDrawHLine(X1, MidX - 8.0, Y, C3_BRONZE_DK_R, C3_BRONZE_DK_G, C3_BRONZE_DK_B, 0.75 * Alpha);
  C3UIDrawHLine(X1, MidX - 8.0, Y + 1.0, C3_SUBGOLD_R, C3_SUBGOLD_G, C3_SUBGOLD_B, 0.45 * Alpha);
  C3UIDrawHLine(MidX + 8.0, X2, Y, C3_BRONZE_DK_R, C3_BRONZE_DK_G, C3_BRONZE_DK_B, 0.75 * Alpha);
  C3UIDrawHLine(MidX + 8.0, X2, Y + 1.0, C3_SUBGOLD_R, C3_SUBGOLD_G, C3_SUBGOLD_B, 0.45 * Alpha);
  C3UIDrawDiamond(MidX, Y + 0.5, 4.0, C3_SUBGOLD_R, C3_SUBGOLD_G, C3_SUBGOLD_B, 0.90 * Alpha,
    C3_BRONZE_DK_R, C3_BRONZE_DK_G, C3_BRONZE_DK_B, 0.95 * Alpha);
end;

procedure C3UIDrawToggleSwitch(const Rect: TOverlayRect; Checked, IsHover: Boolean;
  Alpha: Single);
var
  LabelStr: AnsiString;
  PipX, PipY: Single;
  TR, TG, TB, BR, BG, BB, TxtR, TxtG, TxtB, BdA: Single;
begin
  if Checked then
  begin
    if IsHover then
    begin
      TR := 0.285; TG := 0.460; TB := 0.220;
      BR := 0.175; BG := 0.300; BB := 0.135;
    end
    else
    begin
      TR := C3_ON_TOP_R; TG := C3_ON_TOP_G; TB := C3_ON_TOP_B;
      BR := C3_ON_BOT_R; BG := C3_ON_BOT_G; BB := C3_ON_BOT_B;
    end;
    TxtR := C3_GOLD_R; TxtG := C3_GOLD_G; TxtB := C3_GOLD_B;
    BdA := 0.88;
    LabelStr := C3UILocalizeOnOff(True);
  end
  else
  begin
    if IsHover then
    begin
      TR := 0.340; TG := 0.240; TB := 0.145;
      BR := 0.210; BG := 0.145; BB := 0.085;
      TxtR := C3_TEXT_R; TxtG := C3_TEXT_G; TxtB := C3_TEXT_B;
      BdA := 0.72;
    end
    else
    begin
      TR := 0.235; TG := 0.165; TB := 0.105;
      BR := 0.145; BG := 0.098; BB := 0.062;
      TxtR := C3_MUTED_R + 0.14; TxtG := C3_MUTED_G + 0.12; TxtB := C3_MUTED_B + 0.10;
      BdA := 0.48;
    end;
    LabelStr := C3UILocalizeOnOff(False);
  end;

  C3UIDrawGradientRectV(Rect.X + 1.0, Rect.Y + 1.0, Rect.W - 2.0, Rect.H - 2.0,
    TR, TG, TB, 0.96 * Alpha, BR, BG, BB, 0.96 * Alpha);
  C3UIDrawHLine(Rect.X, Rect.X + Rect.W - 1.0, Rect.Y, C3_STEEL_HI_R, C3_STEEL_HI_G, C3_STEEL_HI_B, 0.85 * Alpha);
  C3UIDrawVLine(Rect.X, Rect.Y, Rect.Y + Rect.H - 1.0, C3_STEEL_HI_R, C3_STEEL_HI_G, C3_STEEL_HI_B, 0.78 * Alpha);
  C3UIDrawHLine(Rect.X, Rect.X + Rect.W, Rect.Y + Rect.H - 1.0, C3_STEEL_LO_R, C3_STEEL_LO_G, C3_STEEL_LO_B, 0.95 * Alpha);
  C3UIDrawVLine(Rect.X + Rect.W - 1.0, Rect.Y, Rect.Y + Rect.H, C3_STEEL_LO_R, C3_STEEL_LO_G, C3_STEEL_LO_B, 0.95 * Alpha);
  C3UIDrawRectBorder(Rect.X + 1.0, Rect.Y + 1.0, Rect.W - 2.0, Rect.H - 2.0,
    C3_SUBGOLD_R, C3_SUBGOLD_G, C3_SUBGOLD_B, BdA * Alpha);

  { Small forged diamond indicator pip on left/right }
  PipY := Rect.Y + Rect.H * 0.5;
  if Checked then
  begin
    PipX := Rect.X + Rect.W - 12.0;
    C3UIDrawDiamond(PipX, PipY, 4.0, C3_GOLD_R, C3_GOLD_G, C3_GOLD_B, Alpha,
      C3_SHADOW_R, C3_SHADOW_G, C3_SHADOW_B, 0.90 * Alpha);
  end
  else
  begin
    PipX := Rect.X + 12.0;
    C3UIDrawDiamond(PipX, PipY, 3.5, C3_STEEL_HI_R, C3_STEEL_HI_G, C3_STEEL_HI_B, 0.70 * Alpha,
      C3_SHADOW_R, C3_SHADOW_G, C3_SHADOW_B, 0.90 * Alpha);
  end;

  C3UIDrawTextCentered(C3UI_FONT_SMALL, Rect, LabelStr, TxtR, TxtG, TxtB, Alpha, True);
end;

procedure C3UIDrawSelectorBox(const Rect: TOverlayRect; const ValueText: AnsiString;
  IsHoverLeft, IsHoverRight, IsHoverBody: Boolean; Alpha: Single);
const
  ARROW_W = 20.0;
var
  LeftR, RightR, BodyR: TOverlayRect;
  AR, AG, AB: Single;
begin
  LeftR  := MakeOverlayRect(Rect.X, Rect.Y, ARROW_W, Rect.H);
  RightR := MakeOverlayRect(Rect.X + Rect.W - ARROW_W, Rect.Y, ARROW_W, Rect.H);
  BodyR  := MakeOverlayRect(Rect.X + ARROW_W, Rect.Y, Rect.W - ARROW_W * 2.0, Rect.H);

  { Recessed smoked-oak value trough }
  if IsHoverBody then
    C3UIDrawGradientRectV(BodyR.X, BodyR.Y + 1.0, BodyR.W, BodyR.H - 2.0,
      0.200, 0.145, 0.090, 0.96 * Alpha, 0.125, 0.086, 0.051, 0.96 * Alpha)
  else
    C3UIDrawGradientRectV(BodyR.X, BodyR.Y + 1.0, BodyR.W, BodyR.H - 2.0,
      0.155, 0.110, 0.068, 0.96 * Alpha, 0.098, 0.067, 0.039, 0.96 * Alpha);
  C3UIDrawHLine(BodyR.X, BodyR.X + BodyR.W, BodyR.Y, C3_STEEL_LO_R, C3_STEEL_LO_G, C3_STEEL_LO_B, 0.95 * Alpha);
  C3UIDrawHLine(BodyR.X, BodyR.X + BodyR.W, BodyR.Y + BodyR.H - 1.0, C3_BRONZE_R, C3_BRONZE_G, C3_BRONZE_B, 0.80 * Alpha);

  { Left ◄ and Right ► leather arrow buttons }
  C3UIDrawButton(LeftR, '', C3UI_FONT_SMALL, IsHoverLeft, False, False, Alpha);
  if IsHoverLeft then begin AR := C3_GOLD_R; AG := C3_GOLD_G; AB := C3_GOLD_B; end
  else begin AR := C3_TEXT_R; AG := C3_TEXT_G; AB := C3_TEXT_B; end;
  C3UIDrawArrowTriangle(LeftR.X + LeftR.W * 0.5, LeftR.Y + LeftR.H * 0.5, 7.5,
    C3UI_ARROW_LEFT, AR, AG, AB, Alpha);

  C3UIDrawButton(RightR, '', C3UI_FONT_SMALL, IsHoverRight, False, False, Alpha);
  if IsHoverRight then begin AR := C3_GOLD_R; AG := C3_GOLD_G; AB := C3_GOLD_B; end
  else begin AR := C3_TEXT_R; AG := C3_TEXT_G; AB := C3_TEXT_B; end;
  C3UIDrawArrowTriangle(RightR.X + RightR.W * 0.5, RightR.Y + RightR.H * 0.5, 7.5,
    C3UI_ARROW_RIGHT, AR, AG, AB, Alpha);

  { Centered value text in warm antique gold }
  if IsHoverBody or IsHoverLeft or IsHoverRight then
    C3UIDrawTextCentered(C3UI_FONT_SMALL, BodyR, ValueText, C3_GOLD_R, C3_GOLD_G, C3_GOLD_B, Alpha, True)
  else
    C3UIDrawTextCentered(C3UI_FONT_SMALL, BodyR, ValueText, C3_TEXT_R, C3_TEXT_G, C3_TEXT_B, Alpha, True);
end;

{ ============================================================================
  Anti-Aliased TrueType Typography API
  ============================================================================ }

function C3UIMeasureText(FontId: Integer; const Text: AnsiString): Single;
var
  Idx, GI: Integer;
  CP: Word;
begin
  Result := 0.0;
  if Text = '' then
    Exit;
  if (FontId < 0) or (FontId >= C3UI_FONT_COUNT) then
    FontId := C3UI_FONT_BODY;
  if not GFonts[FontId].MetricsReady then
    BuildFontAtlasCPU(FontId);
  if not GFonts[FontId].MetricsReady then
  begin
    Result := Length(Text) * 7.5;
    Exit;
  end;

  Idx := 1;
  while Idx <= Length(Text) do
  begin
    CP := DecodeUtf8Next(Text, Idx);
    if CP = 0 then
      Break;
    GI := LookupGlyphIndex(GFonts[FontId], CP);
    if GI >= 0 then
      Result := Result + GFonts[FontId].Glyphs[GI].Advance
    else
      Result := Result + GFonts[FontId].SpaceAdvance;
  end;
end;

function C3UILineHeight(FontId: Integer): Single;
begin
  if (FontId < 0) or (FontId >= C3UI_FONT_COUNT) then
    FontId := C3UI_FONT_BODY;
  if not GFonts[FontId].MetricsReady then
    BuildFontAtlasCPU(FontId);
  if GFonts[FontId].MetricsReady then
    Result := GFonts[FontId].LineHeight
  else
    Result := 16.0;
end;

function C3UIGetDigitWidth(FontId: Integer): Single;
begin
  if (FontId < 0) or (FontId >= C3UI_FONT_COUNT) then
    FontId := C3UI_FONT_BODY;
  if not GFonts[FontId].MetricsReady then
    BuildFontAtlasCPU(FontId);
  if GFonts[FontId].MetricsReady then
    Result := GFonts[FontId].DigitAdvance
  else
    Result := 8.0;
end;

procedure DrawFontPass(FontId: Integer; X, Y: Single; const Text: AnsiString;
  R, G, B, A: Single);
var
  Idx, GI: Integer;
  CP: Word;
  PenX, PenY, QX, QY: Single;
  Glyph: PC3GlyphInfo;
begin
  if (Text = '') or (A <= 0.001) then
    Exit;
  if (FontId < 0) or (FontId >= C3UI_FONT_COUNT) then
    FontId := C3UI_FONT_BODY;
  EnsureFontReadyGPU(FontId);
  if not GFonts[FontId].GpuReady then
    Exit;

  PenX := Int(X + 0.5);
  PenY := Int(Y + 0.5);

  GGL.glEnable(GL_TEXTURE_2D);
  GGL.glBindTexture(GL_TEXTURE_2D, GFonts[FontId].TexId);
  GGL.glColor4f(R, G, B, A);
  GGL.glBegin(GL_QUADS);

  Idx := 1;
  while Idx <= Length(Text) do
  begin
    CP := DecodeUtf8Next(Text, Idx);
    if CP = 0 then
      Break;
    GI := LookupGlyphIndex(GFonts[FontId], CP);
    if GI >= 0 then
    begin
      Glyph := @GFonts[FontId].Glyphs[GI];
      if Glyph^.HasBitmap then
      begin
        QX := PenX + Glyph^.OffX;
        QY := PenY + Glyph^.OffY;
        GGL.glTexCoord2f(Glyph^.U0, Glyph^.V0); GGL.glVertex2f(QX, QY);
        GGL.glTexCoord2f(Glyph^.U1, Glyph^.V0); GGL.glVertex2f(QX + Glyph^.QuadW, QY);
        GGL.glTexCoord2f(Glyph^.U1, Glyph^.V1); GGL.glVertex2f(QX + Glyph^.QuadW, QY + Glyph^.QuadH);
        GGL.glTexCoord2f(Glyph^.U0, Glyph^.V1); GGL.glVertex2f(QX, QY + Glyph^.QuadH);
      end;
      PenX := PenX + Glyph^.Advance;
    end
    else
      PenX := PenX + GFonts[FontId].SpaceAdvance;
  end;

  GGL.glEnd();
  GGL.glBindTexture(GL_TEXTURE_2D, 0);
  GGL.glDisable(GL_TEXTURE_2D);
end;

procedure C3UIDrawText(FontId: Integer; X, Y: Single; const Text: AnsiString;
  R, G, B, A: Single; Shadow: Boolean);
begin
  if Text = '' then
    Exit;
  if Shadow then
    DrawFontPass(FontId, X + 1.0, Y + 1.0, Text, C3_SHADOW_R, C3_SHADOW_G, C3_SHADOW_B, A * 0.85);
  DrawFontPass(FontId, X, Y, Text, R, G, B, A);
end;

procedure C3UIDrawTextRight(FontId: Integer; RightX, Y: Single; const Text: AnsiString;
  R, G, B, A: Single; Shadow: Boolean);
var
  TW: Single;
begin
  if Text = '' then
    Exit;
  TW := C3UIMeasureText(FontId, Text);
  C3UIDrawText(FontId, RightX - TW, Y, Text, R, G, B, A, Shadow);
end;

procedure C3UIDrawTextCentered(FontId: Integer; const Rect: TOverlayRect;
  const Text: AnsiString; R, G, B, A: Single; Shadow: Boolean);
var
  TW, TH, TX, TY: Single;
begin
  if Text = '' then
    Exit;
  TW := C3UIMeasureText(FontId, Text);
  TH := C3UILineHeight(FontId);
  TX := Rect.X + (Rect.W - TW) * 0.5;
  TY := Rect.Y + (Rect.H - TH) * 0.5 - 0.5;
  C3UIDrawText(FontId, TX, TY, Text, R, G, B, A, Shadow);
end;

procedure C3UIDrawTextOnParchment(FontId: Integer; X, Y: Single;
  const Text: AnsiString; R, G, B, A: Single);
begin
  if Text = '' then
    Exit;
  { Subtle warm parchment letterpress highlight underneath dark sepia ink }
  DrawFontPass(FontId, X, Y + 1.0, Text, 0.92, 0.85, 0.70, A * 0.42);
  DrawFontPass(FontId, X, Y, Text, R, G, B, A);
end;

function MeasureOverlayTextWidth(const Text: AnsiString; Scale: Single): Single;
begin
  if (Text = '') or (Scale <= 0.0) then
  begin
    Result := 0.0;
    Exit;
  end;
  Result := C3UIMeasureText(C3UI_FONT_BODY, Text) * Scale;
end;

{ ============================================================================
  TReplayLiveOverlay (Win64 Full Implementation)
  ============================================================================ }

constructor TReplayLiveOverlay.Create;
begin
  inherited Create;
  FViewportW := 1280;
  FViewportH := 720;
  FUseExternalSettingsPanel := False;
  ResetDefaults;
end;

destructor TReplayLiveOverlay.Destroy;
begin
  inherited Destroy;
end;

procedure TReplayLiveOverlay.ResetDefaults;
begin
  FState := DefaultReplayOverlayState;
  FSettings := DefaultPortSettingsView;
  FCallbacks := EmptyReplayOverlayCallbacks;
  FMouseX := -1;
  FMouseY := -1;
  FHoveredControl := ocNone;
  FIsDraggingScrubber := False;
  FDragNorm := 0.0;
  FScrubberHoverActive := False;
  FScrubberHoverNorm := 0.0;
  FSettingsFocusRow := 0;
  FToastText := '';
  FToastStartMs := 0;
  FToastDurationMs := 0;
  FInstallWarnDismissed := False;
  FSmoothFps := 60.0;
  FSmoothFrameMs := 16.6;
  FDisplayFps := 60;
  FDisplayFrameMs := 16.6;
  FDisplayMemMB := 0;
  FDisplayCullMs := 0.0;
  FDisplayShadowMs := 0.0;
  FDisplayMainMs := 0.0;
  FDisplayTerrainMs := 0.0;
  FDisplayPostMs := 0.0;
  FDisplayGuiMs := 0.0;
  FLastHudUpdateMs := 0;
  FHasPerfSample := False;
  FLayoutW := 0;
  FLayoutH := 0;
  FLayoutCollapsed := False;
  FLayoutDocked := False;
  FLayoutAnchorX := 0;
  FLayoutAnchorY := 0;
  FLayoutAnchorH := 0;
  FUIScale := 1.0;
  FBarScale := 1.0;
end;

procedure TReplayLiveOverlay.SetState(const AState: TReplayOverlayState);
begin
  if FState.ReplayCollapsed <> AState.ReplayCollapsed then
    FLayoutW := 0;
  FState := AState;
end;

function TReplayLiveOverlay.GetState: TReplayOverlayState;
begin
  Result := FState;
end;

procedure TReplayLiveOverlay.SetSettings(const ASettings: TPortSettingsView);
begin
  FSettings := ASettings;
  FState.ShowFpsOverlay := ASettings.ShowFpsHud;
  if ASettings.ShowFpsHud and (FState.FpsOverlayMode = OVERLAY_FPS_OFF) then
    FState.FpsOverlayMode := OVERLAY_FPS_FULL
  else if (not ASettings.ShowFpsHud) and (FState.FpsOverlayMode <> OVERLAY_FPS_OFF) then
    FState.FpsOverlayMode := OVERLAY_FPS_OFF;
  FState.ShowReplayBar := ASettings.ShowReplayControlBar;
end;

function TReplayLiveOverlay.GetSettings: TPortSettingsView;
begin
  Result := FSettings;
end;

procedure TReplayLiveOverlay.SetCallbacks(const ACallbacks: TReplayOverlayCallbacks);
begin
  FCallbacks := ACallbacks;
end;

procedure TReplayLiveOverlay.SetViewportSize(ViewportW, ViewportH: Integer);
begin
  if (ViewportW > 0) and (ViewportH > 0) then
  begin
    FViewportW := ViewportW;
    FViewportH := ViewportH;
    EnsureLayout(ViewportW, ViewportH);
  end;
end;

procedure TReplayLiveOverlay.SetReplayActive(Active: Boolean);
begin
  FState.ReplayActive := Active;
  if not Active then
  begin
    FIsDraggingScrubber := False;
    FScrubberHoverActive := False;
  end;
end;

procedure TReplayLiveOverlay.SetShowReplayBar(Show: Boolean);
begin
  FState.ShowReplayBar := Show;
  FSettings.ShowReplayControlBar := Show;
end;

procedure TReplayLiveOverlay.SetReplayCollapsed(Collapsed: Boolean);
begin
  if FState.ReplayCollapsed <> Collapsed then
  begin
    FState.ReplayCollapsed := Collapsed;
    FLayoutW := 0;
    if Collapsed then
    begin
      FIsDraggingScrubber := False;
      FScrubberHoverActive := False;
    end;
  end;
end;

procedure TReplayLiveOverlay.SetShowFpsOverlay(Show: Boolean);
begin
  FState.ShowFpsOverlay := Show;
  FSettings.ShowFpsHud := Show;
  if Show then
  begin
    if FState.FpsOverlayMode = OVERLAY_FPS_OFF then
      FState.FpsOverlayMode := OVERLAY_FPS_FULL;
  end
  else
    FState.FpsOverlayMode := OVERLAY_FPS_OFF;
end;

procedure TReplayLiveOverlay.SetFpsOverlayMode(Mode: Integer);
begin
  if Mode < OVERLAY_FPS_OFF then Mode := OVERLAY_FPS_OFF
  else if Mode > OVERLAY_FPS_FULL then Mode := OVERLAY_FPS_FULL;
  FState.FpsOverlayMode := Mode;
  FState.ShowFpsOverlay := (Mode > OVERLAY_FPS_OFF);
  FSettings.ShowFpsHud := FState.ShowFpsOverlay;
end;

procedure TReplayLiveOverlay.SetFpsOverlayCorner(Corner: Integer);
begin
  if Corner < OVERLAY_CORNER_TOP_LEFT then Corner := OVERLAY_CORNER_TOP_LEFT
  else if Corner > OVERLAY_CORNER_BOTTOM_RIGHT then Corner := OVERLAY_CORNER_BOTTOM_RIGHT;
  FState.FpsOverlayCorner := Corner;
end;

procedure TReplayLiveOverlay.SetShowSettingsPanel(Show: Boolean);
begin
  FState.ShowSettingsPanel := Show;
  FLayoutW := 0;
  if Show then
    FIsDraggingScrubber := False;
end;

procedure TReplayLiveOverlay.SetNativeSettingsOpen(Visible: Boolean;
  PanelRightX: Integer; PanelTopY: Integer; PanelHeight: Integer);
begin
  if (FState.NativeSettingsOpen <> Visible) or
     (FState.NativeSettingsAnchorX <> PanelRightX) or
     (FState.NativeSettingsAnchorY <> PanelTopY) or
     (FState.NativeSettingsAnchorH <> PanelHeight) then
    FLayoutW := 0;
  FState.NativeSettingsOpen := Visible;
  FState.NativeSettingsAnchorX := PanelRightX;
  FState.NativeSettingsAnchorY := PanelTopY;
  FState.NativeSettingsAnchorH := PanelHeight;
  if Visible then
    FIsDraggingScrubber := False;
end;

procedure TReplayLiveOverlay.SetUseExternalSettingsPanel(UseExternal: Boolean);
begin
  FUseExternalSettingsPanel := UseExternal;
end;

function TReplayLiveOverlay.IsReplayBarActiveAndEnabled: Boolean;
begin
  Result := FState.ReplayActive and FState.ShowReplayBar and
            BuiltinModIsEnabled(bmReplayScrubber);
end;

function TReplayLiveOverlay.IsFpsHudAllowed: Boolean;
begin
  Result := BuiltinModIsEnabled(bmFpsHud);
end;

function TReplayLiveOverlay.IsFrameTimeBreakdownActive: Boolean;
var
  S: PPortSettings;
begin
  Result := False;
  if not IsFpsHudAllowed then
    Exit;
  S := GetPortSettings;
  Result := (S <> nil) and S^.ShowFrameTimeBreakdown;
end;

function TReplayLiveOverlay.EffectiveFpsMode: Integer;
begin
  if not IsFpsHudAllowed then
  begin
    Result := OVERLAY_FPS_OFF;
    Exit;
  end;
  if FState.FpsOverlayMode > OVERLAY_FPS_OFF then
    Result := FState.FpsOverlayMode
  else if FState.ShowFpsOverlay then
    Result := OVERLAY_FPS_FULL
  else
    Result := OVERLAY_FPS_OFF;
end;

function TReplayLiveOverlay.ReplayBarFontId: Integer;
begin
  if FBarScale >= 1.18 then
    Result := C3UI_FONT_BODY
  else
    Result := C3UI_FONT_SMALL;
end;

function TReplayLiveOverlay.IsSettingsVisible: Boolean;
begin
  if FUseExternalSettingsPanel then
    Result := False
  else
    Result := FState.ShowSettingsPanel or FState.NativeSettingsOpen;
end;

function TReplayLiveOverlay.IsSettingsDocked: Boolean;
begin
  Result := (not FUseExternalSettingsPanel) and FState.NativeSettingsOpen and
            (not FState.ShowSettingsPanel);
end;

function TReplayLiveOverlay.IsInstallWarnVisible: Boolean;
begin
  Result := (not FInstallWarnDismissed) and DiagHasCriticalInstallIssues;
end;

procedure TReplayLiveOverlay.SetPerfMetrics(Fps, FrameTimeMs: Double;
  MemoryMB: Integer; Jit64Active: Boolean);
begin
  FState.Fps := Fps;
  FState.FrameTimeMs := FrameTimeMs;
  FState.MemoryMB := MemoryMB;
  FState.Jit64Active := Jit64Active;

  { Exponential moving average for ultra-smooth zero-jitter readouts }
  if not FHasPerfSample then
  begin
    FHasPerfSample := True;
    FSmoothFps := Fps;
    FSmoothFrameMs := FrameTimeMs;
    FDisplayFps := Round(Fps);
    FDisplayFrameMs := FrameTimeMs;
    FDisplayMemMB := MemoryMB;
  end
  else
  begin
    if (Fps > 0.1) and (Fps < 10000.0) then
      FSmoothFps := FSmoothFps * 0.85 + Fps * 0.15;
    if (FrameTimeMs > 0.01) and (FrameTimeMs < 5000.0) then
      FSmoothFrameMs := FSmoothFrameMs * 0.85 + FrameTimeMs * 0.15;
  end;
end;

procedure TReplayLiveOverlay.RefreshHudMetricsIfDue;
var
  NowMs: Int64;
  WsMB: Integer;
begin
  NowMs := GetMonotonicMs;
  if (FLastHudUpdateMs <> 0) and (NowMs - FLastHudUpdateMs < 250) then
    Exit;
  FLastHudUpdateMs := NowMs;

  if FHasPerfSample then
  begin
    FDisplayFps := Round(FSmoothFps);
    if FDisplayFps < 0 then FDisplayFps := 0;
    if FDisplayFps > 9999 then FDisplayFps := 9999;
    FDisplayFrameMs := FSmoothFrameMs;
    if FDisplayFrameMs < 0.0 then FDisplayFrameMs := 0.0;
    if FDisplayFrameMs > 999.9 then FDisplayFrameMs := 999.9;
  end
  else
  begin
    FDisplayFps := Round(FState.Fps);
    FDisplayFrameMs := FState.FrameTimeMs;
  end;

  WsMB := QueryWorkingSetMB;
  if WsMB > 0 then
    FDisplayMemMB := WsMB
  else
    FDisplayMemMB := FState.MemoryMB;
  if FDisplayMemMB < 0 then FDisplayMemMB := 0;

  FDisplayCullMs    := gFrameStageTimings.CullMs;
  FDisplayShadowMs  := gFrameStageTimings.ShadowMs;
  FDisplayMainMs    := gFrameStageTimings.MainMs;
  FDisplayTerrainMs := gFrameStageTimings.TerrainMs;
  FDisplayPostMs    := gFrameStageTimings.PostMs;
  FDisplayFowMs     := gFrameStageTimings.FowMs;
  FDisplayUiMs      := gFrameStageTimings.UiMs;
  FDisplayHudMs     := gFrameStageTimings.HudMs;
  if gFrameStageTimings.SceneSimMs > gFrameStageTimings.SimMs then
    FDisplaySimMs   := gFrameStageTimings.SceneSimMs
  else
    FDisplaySimMs   := gFrameStageTimings.SimMs;
  FDisplayGuiMs     := gFrameStageTimings.GuiMs;
  FDisplayDrawCalls := gFrameStageTimings.DrawCalls;
  FDisplayTriangles := gFrameStageTimings.Triangles;
  FDisplayTexBinds  := gFrameStageTimings.TexBinds;
  if FDisplayCullMs < 0.0 then FDisplayCullMs := 0.0;
  if FDisplayShadowMs < 0.0 then FDisplayShadowMs := 0.0;
  if FDisplayMainMs < 0.0 then FDisplayMainMs := 0.0;
  if FDisplayTerrainMs < 0.0 then FDisplayTerrainMs := 0.0;
  if FDisplayPostMs < 0.0 then FDisplayPostMs := 0.0;
  if FDisplayFowMs < 0.0 then FDisplayFowMs := 0.0;
  if FDisplayUiMs < 0.0 then FDisplayUiMs := 0.0;
  if FDisplayHudMs < 0.0 then FDisplayHudMs := 0.0;
  if FDisplaySimMs < 0.0 then FDisplaySimMs := 0.0;
  if FDisplayGuiMs < 0.0 then FDisplayGuiMs := 0.0;
  if gFrameStageTimings.SwapMs > 0.0 then
    FDisplayPresMs := gFrameStageTimings.SwapMs
  else
    FDisplayPresMs := FDisplayFrameMs - gFrameStageTimings.TotalMs - FDisplaySimMs;
  if FDisplayPresMs < 0.0 then FDisplayPresMs := 0.0;
end;

procedure TReplayLiveOverlay.SetSnapshotPositions(const Positions: array of Double);
var
  I, N: Integer;
begin
  N := Length(Positions);
  SetLength(FState.SnapshotPositions, N);
  for I := 0 to N - 1 do
    FState.SnapshotPositions[I] := ClampDouble(Positions[I], 0.0, 1.0);
  FState.SnapshotCount := N;
end;

procedure TReplayLiveOverlay.TriggerManualSnapshot;
begin
  if Assigned(FCallbacks.OnRequestSnapshot) then
    FCallbacks.OnRequestSnapshot();
  ShowToast(cLocToastSnapCreated[GetPortUILang], 2.0);
end;

function TReplayLiveOverlay.GetSettingsItem(RowIndex: Integer): TPortSettingsOverlayItem;
var
  L: TPortUILang;
begin
  L := GetPortUILang;
  Result.Id := RowIndex;
  Result.LabelText := '';
  Result.ValueText := '';
  Result.IsHighlighted := False;

  case RowIndex of
    SETTING_ROW_JIT64:
      begin
        Result.LabelText := cLocFbRowJit64[L];
        Result.ValueText := C3UILocalizeOnOff(FSettings.NativeJit64);
        Result.IsHighlighted := FSettings.NativeJit64;
      end;
    SETTING_ROW_FPS_HUD:
      begin
        Result.LabelText := cLocFpsCounterName[L] + ' [F11]';
        Result.ValueText := C3UILocalizeOnOff(FSettings.ShowFpsHud);
        Result.IsHighlighted := FSettings.ShowFpsHud;
      end;
    SETTING_ROW_FPS_LIMIT:
      begin
        Result.LabelText := cLocFbRowFpsLimit[L];
        if FSettings.FpsLimit <= 0 then
          Result.ValueText := cLocUnlimited[L]
        else
          Result.ValueText := AnsiString(IntToStr(FSettings.FpsLimit));
        Result.IsHighlighted := FSettings.FpsLimit > 0;
      end;
    SETTING_ROW_VSYNC:
      begin
        Result.LabelText := cLocFbRowVSync[L];
        case FSettings.VSyncMode of
          OVERLAY_VSYNC_ON:       Result.ValueText := cLocOn[L];
          OVERLAY_VSYNC_ADAPTIVE: Result.ValueText := cLocAdaptive[L];
        else
          Result.ValueText := cLocOff[L];
        end;
        Result.IsHighlighted := FSettings.VSyncMode <> OVERLAY_VSYNC_OFF;
      end;
    SETTING_ROW_FASTBOOT:
      begin
        Result.LabelText := cLocFbRowFastBoot[L];
        Result.ValueText := C3UILocalizeOnOff(FSettings.FastBoot);
        Result.IsHighlighted := FSettings.FastBoot;
      end;
    SETTING_ROW_CAMERA_ZOOM:
      begin
        Result.LabelText := cLocFbRowCamZoom[L];
        Result.ValueText := C3UILocalizeOnOff(FSettings.ExtendedCameraZoom);
        Result.IsHighlighted := FSettings.ExtendedCameraZoom;
      end;
    SETTING_ROW_CLEAN_STEREO:
      begin
        Result.LabelText := cLocFbRowCleanStereo[L];
        Result.ValueText := C3UILocalizeOnOff(FSettings.CleanStereoAudio);
        Result.IsHighlighted := FSettings.CleanStereoAudio;
      end;
    SETTING_ROW_REPLAY_SCRUBBER:
      begin
        Result.LabelText := cLocFbRowScrubber[L];
        Result.ValueText := C3UILocalizeOnOff(FSettings.ReplayScrubberEnabled);
        Result.IsHighlighted := FSettings.ReplayScrubberEnabled;
      end;
    SETTING_ROW_SNAPSHOT_INTERVAL:
      begin
        Result.LabelText := cLocFbRowSnapInterval[L];
        Result.ValueText := AnsiString(IntToStr(FSettings.ReplaySnapshotIntervalSec)) + cLocSecUnit[L];
        Result.IsHighlighted := True;
      end;
    SETTING_ROW_REPLAY_BAR:
      begin
        Result.LabelText := cLocFbRowReplayBar[L];
        Result.ValueText := C3UILocalizeOnOff(FSettings.ShowReplayControlBar);
        Result.IsHighlighted := FSettings.ShowReplayControlBar;
      end;
  end;
end;

procedure TReplayLiveOverlay.EnsureLayout(ViewportW, ViewportH: Integer);
var
  S, BS, MaxBarW: Single;
  BarW, BarH, BarX, BarY: Single;
  PadX, CurX, Row2Y, BtnH, Gap, SpeedGap, DivZone: Single;
  ColW, ColH, CollapseW, CollapseH, TrackH: Single;
  PanelW, PanelH, PanelX, PanelY: Single;
  WarnW, WarnH, WarnX, WarnY, WarnBtnY, WarnBtnH, WarnGap: Single;
  WarnOpenW, WarnContW, WarnExitW, WarnRowW, WarnRowX: Single;
  UpdW, UpdH, UpdX, UpdY, UpdBtnH, UpdApplyW, UpdDismissW, UpdBtnY: Single;
  Docked: Boolean;
  I: Integer;
  Ctrl: TOverlayControlId;
const
  cBaseBarW = 840.0;
  SpeedWidths: array[0..OVERLAY_SPEED_COUNT - 1] of Single = (44, 34, 34, 34, 34, 40);
begin
  if (ViewportW <= 0) or (ViewportH <= 0) then
    Exit;
  Docked := IsSettingsDocked;
  if (FLayoutW = ViewportW) and (FLayoutH = ViewportH) and
     (FLayoutCollapsed = FState.ReplayCollapsed) and
     (FLayoutDocked = Docked) and
     (FLayoutAnchorX = FState.NativeSettingsAnchorX) and
     (FLayoutAnchorY = FState.NativeSettingsAnchorY) and
     (FLayoutAnchorH = FState.NativeSettingsAnchorH) then
    Exit;

  FLayoutW := ViewportW;
  FLayoutH := ViewportH;
  FLayoutCollapsed := FState.ReplayCollapsed;
  FLayoutDocked := Docked;
  FLayoutAnchorX := FState.NativeSettingsAnchorX;
  FLayoutAnchorY := FState.NativeSettingsAnchorY;
  FLayoutAnchorH := FState.NativeSettingsAnchorH;

  { Resolution-aware UI scale: 1.0x at <=1080p, 1.33x at 1440p, 1.5x at 4K }
  S := ClampDouble(ViewportH / 1080.0, 1.0, 1.5);
  FUIScale := S;
  MaxBarW := ViewportW - 24.0;
  if cBaseBarW * S > MaxBarW then
    BS := MaxBarW / cBaseBarW
  else
    BS := S;
  if BS < 0.72 then
    BS := 0.72;
  FBarScale := BS;

  for Ctrl := ocBtnStart to ocBtnHideBar do
    FBtnRects[Ctrl] := MakeOverlayRect(0, 0, 0, 0);

  { Collapsed Replay Pill (bottom-center, compact dark-oak pill) }
  ColW := Round(168.0 * S);
  ColH := Round(28.0 * S);
  FCollapsedRect := MakeOverlayRect(
    Int((ViewportW - ColW) * 0.5),
    ViewportH - ColH - Round(10.0 * S),
    ColW, ColH);
  if FCollapsedRect.Y < 8.0 then
    FCollapsedRect.Y := 8.0;

  { Expanded Replay Control Bar (bottom-center, spacious & scaled for 1080p/1440p/4K) }
  BarW := Round(cBaseBarW * BS);
  if ViewportW - 24.0 < BarW then
    BarW := ViewportW - 24.0;
  if BarW < 460.0 then
    BarW := 460.0;
  BarH := Round(78.0 * BS);
  BarX := Int((ViewportW - BarW) * 0.5);
  BarY := ViewportH - BarH - Round(10.0 * BS);
  if BarY < 8.0 then
    BarY := 8.0;
  FBarRect := MakeOverlayRect(BarX, BarY, BarW, BarH);

  { Row 1: Beveled bronze timeline track + top-right collapse button }
  PadX := Round(14.0 * BS);
  CollapseW := Round(26.0 * BS);
  CollapseH := Round(20.0 * BS);
  FBtnRects[ocBtnCollapse] := MakeOverlayRect(
    BarX + BarW - PadX - CollapseW,
    BarY + Round(8.0 * BS),
    CollapseW, CollapseH);

  TrackH := Round(11.0 * BS);
  FTrackRect := MakeOverlayRect(
    BarX + PadX,
    BarY + Round(13.0 * BS),
    (FBtnRects[ocBtnCollapse].X - Round(10.0 * BS)) - (BarX + PadX),
    TrackH);
  if FTrackRect.W < 100.0 then
    FTrackRect.W := 100.0;
  FTrackHitRect := MakeOverlayRect(
    FTrackRect.X - Round(5.0 * BS),
    FTrackRect.Y - Round(8.0 * BS),
    FTrackRect.W + Round(10.0 * BS),
    FTrackRect.H + Round(16.0 * BS));

  { Row 2: Play/Pause, -30s, -10s, +10s, +30s | 0.5x..16x | Snapshot | Time + Snap badge }
  Row2Y := BarY + Round(38.0 * BS);
  BtnH := Round(30.0 * BS);
  Gap := Round(6.0 * BS);
  SpeedGap := Round(5.0 * BS);
  DivZone := Round(16.0 * BS);
  CurX := BarX + PadX;

  FBtnRects[ocBtnPlayPause] := MakeOverlayRect(CurX, Row2Y, Round(68.0 * BS), BtnH);
  CurX := CurX + FBtnRects[ocBtnPlayPause].W + Gap;
  FBtnRects[ocBtnBack30] := MakeOverlayRect(CurX, Row2Y, Round(48.0 * BS), BtnH);
  CurX := CurX + FBtnRects[ocBtnBack30].W + Gap;
  FBtnRects[ocBtnBack10] := MakeOverlayRect(CurX, Row2Y, Round(48.0 * BS), BtnH);
  CurX := CurX + FBtnRects[ocBtnBack10].W + Gap;
  FBtnRects[ocBtnFwd10] := MakeOverlayRect(CurX, Row2Y, Round(48.0 * BS), BtnH);
  CurX := CurX + FBtnRects[ocBtnFwd10].W + Gap;
  FBtnRects[ocBtnFwd30] := MakeOverlayRect(CurX, Row2Y, Round(48.0 * BS), BtnH);
  CurX := CurX + FBtnRects[ocBtnFwd30].W + DivZone;

  { Speed pill selector (0.5x..16x) }
  for I := 0 to OVERLAY_SPEED_COUNT - 1 do
  begin
    FBtnRects[TOverlayControlId(Ord(ocBtnSpeed0) + I)] :=
      MakeOverlayRect(CurX, Row2Y, Round(SpeedWidths[I] * BS), BtnH);
    CurX := CurX + FBtnRects[TOverlayControlId(Ord(ocBtnSpeed0) + I)].W;
    if I < OVERLAY_SPEED_COUNT - 1 then
      CurX := CurX + SpeedGap;
  end;

  { Divider + manual snapshot button }
  CurX := CurX + DivZone;
  FBtnRects[ocBtnSnapshot] := MakeOverlayRect(CurX, Row2Y, Round(78.0 * BS), BtnH);

  { Fallback F10 Settings Panel (only used if XNativeSettingsInjector is not wired) }
  PanelH := 436.0;
  PanelW := 360.0;
  if Docked then
  begin
    if FState.NativeSettingsAnchorX > 0 then
      PanelX := FState.NativeSettingsAnchorX + 12.0
    else
      PanelX := ViewportW - PanelW - 14.0;
    if PanelX + PanelW > ViewportW - 12.0 then
      PanelX := ViewportW - PanelW - 12.0;
    if PanelX < 10.0 then
      PanelX := 10.0;

    if FState.NativeSettingsAnchorY > 0 then
    begin
      if FState.NativeSettingsAnchorH > PanelH then
        PanelY := FState.NativeSettingsAnchorY + Int((FState.NativeSettingsAnchorH - PanelH) * 0.5)
      else
        PanelY := FState.NativeSettingsAnchorY;
    end
    else
      PanelY := Int((ViewportH - PanelH) * 0.5);
    if PanelY + PanelH > ViewportH - 12.0 then
      PanelY := ViewportH - PanelH - 12.0;
    if PanelY < 10.0 then
      PanelY := 10.0;
  end
  else
  begin
    PanelX := Int((ViewportW - PanelW) * 0.5);
    PanelY := Int((ViewportH - PanelH) * 0.5);
    if PanelX < 10.0 then PanelX := 10.0;
    if PanelY < 10.0 then PanelY := 10.0;
  end;
  FSettingsPanelRect := MakeOverlayRect(PanelX, PanelY, PanelW, PanelH);
  FSettingsCloseRect := MakeOverlayRect(PanelX + PanelW - 32.0, PanelY + 8.0, 24.0, 24.0);
  FSettingsSaveRect  := MakeOverlayRect(PanelX + (PanelW - 170.0) * 0.5, PanelY + PanelH - 42.0, 170.0, 30.0);

  for I := 0 to SETTING_ROW_COUNT - 1 do
    FSettingsRowRects[I] := MakeOverlayRect(PanelX + 12.0, PanelY + 48.0 + I * 33.0,
      PanelW - 24.0, 30.0);

  { Full-screen Installation Integrity Warning modal layout (~760x480 scaled) }
  WarnW := Round(760.0 * S);
  if WarnW > ViewportW - 32.0 then
    WarnW := ViewportW - 32.0;
  if WarnW < 460.0 then
    WarnW := 460.0;
  WarnH := Round(480.0 * S);
  if WarnH > ViewportH - 32.0 then
    WarnH := ViewportH - 32.0;
  if WarnH < 320.0 then
    WarnH := 320.0;
  WarnX := Int((ViewportW - WarnW) * 0.5);
  WarnY := Int((ViewportH - WarnH) * 0.5);
  if WarnX < 8.0 then WarnX := 8.0;
  if WarnY < 8.0 then WarnY := 8.0;
  FInstallWarnRect := MakeOverlayRect(WarnX, WarnY, WarnW, WarnH);

  WarnBtnH := Round(34.0 * S);
  WarnGap := Round(14.0 * S);
  WarnBtnY := WarnY + WarnH - WarnBtnH - Round(18.0 * S);
  WarnOpenW := Round(236.0 * S);
  WarnContW := Round(206.0 * S);
  WarnExitW := Round(132.0 * S);
  WarnRowW := WarnOpenW + WarnContW + WarnExitW + WarnGap * 2.0;
  if WarnRowW > WarnW - Round(32.0 * S) then
  begin
    WarnRowW := WarnW - Round(32.0 * S);
    WarnOpenW := Int((WarnRowW - WarnGap * 2.0) * 0.42);
    WarnContW := Int((WarnRowW - WarnGap * 2.0) * 0.35);
    WarnExitW := WarnRowW - WarnGap * 2.0 - WarnOpenW - WarnContW;
  end;
  WarnRowX := WarnX + Int((WarnW - WarnRowW) * 0.5);
  FInstallWarnOpenDirRect  := MakeOverlayRect(WarnRowX, WarnBtnY, WarnOpenW, WarnBtnH);
  FInstallWarnContinueRect := MakeOverlayRect(WarnRowX + WarnOpenW + WarnGap, WarnBtnY, WarnContW, WarnBtnH);
  FInstallWarnExitRect     := MakeOverlayRect(WarnRowX + WarnOpenW + WarnContW + WarnGap * 2.0, WarnBtnY, WarnExitW, WarnBtnH);

  { Top-center GitHub Auto-Update Banner (~560x54 scaled) }
  UpdW := Round(560.0 * S);
  if UpdW > ViewportW - 24.0 then
    UpdW := ViewportW - 24.0;
  if UpdW < 340.0 then
    UpdW := 340.0;
  UpdH := Round(54.0 * S);
  UpdX := Int((ViewportW - UpdW) * 0.5);
  UpdY := Round(10.0 * S);
  FUpdateBannerRect := MakeOverlayRect(UpdX, UpdY, UpdW, UpdH);

  UpdBtnH := Round(28.0 * S);
  UpdBtnY := UpdY + Int((UpdH - UpdBtnH) * 0.5);
  UpdDismissW := Round(86.0 * S);
  UpdApplyW := Round(106.0 * S);
  FUpdateBannerDismissRect := MakeOverlayRect(UpdX + UpdW - Round(12.0 * S) - UpdDismissW,
    UpdBtnY, UpdDismissW, UpdBtnH);
  FUpdateBannerApplyRect := MakeOverlayRect(FUpdateBannerDismissRect.X - Round(8.0 * S) - UpdApplyW,
    UpdBtnY, UpdApplyW, UpdBtnH);
end;

function TReplayLiveOverlay.HitTestReplayBar(X, Y: Integer): TOverlayControlId;
var
  Ctrl: TOverlayControlId;
begin
  Result := ocNone;
  if not IsReplayBarActiveAndEnabled then
    Exit;

  if FState.ReplayCollapsed then
  begin
    if PtInOverlayRect(FCollapsedRect, X, Y) then
      Result := ocBtnCollapse;
    Exit;
  end;

  if not PtInOverlayRect(FBarRect, X, Y) then
    Exit;

  if PtInOverlayRect(FBtnRects[ocBtnCollapse], X, Y) then
  begin
    Result := ocBtnCollapse;
    Exit;
  end;

  if PtInOverlayRect(FTrackHitRect, X, Y) then
  begin
    Result := ocScrubber;
    Exit;
  end;

  for Ctrl := ocBtnStart to ocBtnHideBar do
  begin
    if (FBtnRects[Ctrl].W > 0.0) and PtInOverlayRect(FBtnRects[Ctrl], X, Y) then
    begin
      Result := Ctrl;
      Exit;
    end;
  end;
end;

function TReplayLiveOverlay.HitTestSettingsPanel(X, Y: Integer): TOverlayControlId;
var
  I: Integer;
begin
  Result := ocNone;
  if not IsSettingsVisible then
    Exit;
  if not PtInOverlayRect(FSettingsPanelRect, X, Y) then
    Exit;

  if (not IsSettingsDocked) and PtInOverlayRect(FSettingsCloseRect, X, Y) then
  begin
    Result := ocSettingsClose;
    Exit;
  end;
  if PtInOverlayRect(FSettingsSaveRect, X, Y) then
  begin
    Result := ocSettingsSave;
    Exit;
  end;

  for I := 0 to SETTING_ROW_COUNT - 1 do
  begin
    if PtInOverlayRect(FSettingsRowRects[I], X, Y) then
    begin
      Result := TOverlayControlId(Ord(ocSettingsRow0) + I);
      Exit;
    end;
  end;
end;

function IsUpdateBannerShown(InstallWarnVisible: Boolean; out Snap: TUpdaterSnapshot): Boolean;
begin
  Snap := UpdaterGetSnapshot;
  Result := (not InstallWarnVisible) and (not Snap.Dismissed) and
            (Snap.State in [usUpdateAvailable, usDownloading, usReadyToApply, usError]);
end;

function TruncateOverlayTextUtf8(FontId: Integer; const Text: AnsiString; MaxW: Single): AnsiString;
var
  Idx, NextIdx, LastGood: Integer;
  Cand: AnsiString;
begin
  if (Text = '') or (MaxW <= 12.0) then
  begin
    Result := '';
    Exit;
  end;
  if C3UIMeasureText(FontId, Text) <= MaxW then
  begin
    Result := Text;
    Exit;
  end;
  LastGood := 0;
  Idx := 1;
  while Idx <= Length(Text) do
  begin
    NextIdx := Idx;
    DecodeUtf8Next(Text, NextIdx);
    if NextIdx <= Idx then
      Break;
    Cand := Copy(Text, 1, NextIdx - 1) + '...';
    if C3UIMeasureText(FontId, Cand) > MaxW then
      Break;
    LastGood := NextIdx - 1;
    Idx := NextIdx;
  end;
  if LastGood > 0 then
    Result := Copy(Text, 1, LastGood) + '...'
  else
    Result := '...';
end;

function TReplayLiveOverlay.HitTestInstallWarn(X, Y: Integer): TOverlayControlId;
begin
  Result := ocNone;
  if not IsInstallWarnVisible then
    Exit;
  if PtInOverlayRect(FInstallWarnOpenDirRect, X, Y) then
    Result := ocInstallWarnOpenDir
  else if PtInOverlayRect(FInstallWarnContinueRect, X, Y) then
    Result := ocInstallWarnContinue
  else if PtInOverlayRect(FInstallWarnExitRect, X, Y) then
    Result := ocInstallWarnExit;
end;

function TReplayLiveOverlay.HitTestUpdateBanner(X, Y: Integer): TOverlayControlId;
var
  Snap: TUpdaterSnapshot;
begin
  Result := ocNone;
  if not IsUpdateBannerShown(IsInstallWarnVisible, Snap) then
    Exit;
  if not PtInOverlayRect(FUpdateBannerRect, X, Y) then
    Exit;
  if (Snap.State = usUpdateAvailable) and PtInOverlayRect(FUpdateBannerApplyRect, X, Y) then
    Result := ocUpdateBannerApply
  else if (Snap.State in [usUpdateAvailable, usError]) and
          PtInOverlayRect(FUpdateBannerDismissRect, X, Y) then
    Result := ocUpdateBannerDismiss;
end;

function TReplayLiveOverlay.ComputeScrubberNorm(X: Integer): Double;
begin
  if FTrackRect.W <= 1.0 then
    Result := 0.0
  else
    Result := ClampDouble((X - FTrackRect.X) / FTrackRect.W, 0.0, 1.0);
end;

function TReplayLiveOverlay.EffectiveTotalTimeSec: Double;
var
  Tps: Double;
begin
  if FState.TotalTimeSec > 0.0 then
  begin
    Result := FState.TotalTimeSec;
    Exit;
  end;
  Tps := FState.TicksPerSecond;
  if Tps <= 0.0 then
    Tps := 20.0;
  if FState.TotalTicks > 0 then
    Result := FState.TotalTicks / Tps
  else
    Result := 0.0;
end;

function TReplayLiveOverlay.EffectiveCurrentTimeSec: Double;
var
  Tps: Double;
begin
  if FState.CurrentTimeSec >= 0.0 then
  begin
    Result := FState.CurrentTimeSec;
    Exit;
  end;
  Tps := FState.TicksPerSecond;
  if Tps <= 0.0 then
    Tps := 20.0;
  if FState.CurrentTick > 0 then
    Result := FState.CurrentTick / Tps
  else
    Result := 0.0;
end;

function TReplayLiveOverlay.EffectiveProgressNorm: Double;
var
  Tot: Double;
begin
  if FIsDraggingScrubber then
  begin
    Result := FDragNorm;
    Exit;
  end;
  if FState.TotalTicks > 0 then
    Result := ClampDouble(FState.CurrentTick / FState.TotalTicks, 0.0, 1.0)
  else
  begin
    Tot := EffectiveTotalTimeSec;
    if Tot > 0.0 then
      Result := ClampDouble(EffectiveCurrentTimeSec / Tot, 0.0, 1.0)
    else
      Result := 0.0;
  end;
end;

procedure TReplayLiveOverlay.TriggerSeekNorm(Norm: Double; ShowSeekToast: Boolean);
var
  TargetTick: Integer;
  TotSec, TargetSec: Double;
begin
  Norm := ClampDouble(Norm, 0.0, 1.0);
  if FState.TotalTicks > 0 then
    TargetTick := Round(Norm * FState.TotalTicks)
  else
    TargetTick := 0;

  TotSec := EffectiveTotalTimeSec;
  TargetSec := Norm * TotSec;

  FState.CurrentTick := TargetTick;
  if FState.CurrentTimeSec >= 0.0 then
    FState.CurrentTimeSec := TargetSec;

  if Assigned(FCallbacks.OnSeek) then
    FCallbacks.OnSeek(Norm, TargetTick);

  if ShowSeekToast then
    ShowToast(C3UILocalizeSeekingToText(TargetSec), 2.2);
end;

procedure TReplayLiveOverlay.TriggerStepSeconds(DeltaSec: Double);
var
  Tps, CurSec, TotSec, NewSec: Double;
  DeltaTicks: Integer;
begin
  Tps := FState.TicksPerSecond;
  if Tps <= 0.0 then
    Tps := 20.0;

  TotSec := EffectiveTotalTimeSec;
  CurSec := EffectiveCurrentTimeSec;
  NewSec := CurSec + DeltaSec;
  if NewSec < 0.0 then
    NewSec := 0.0;
  if (TotSec > 0.0) and (NewSec > TotSec) then
    NewSec := TotSec;

  if FState.TotalTicks > 0 then
  begin
    DeltaTicks := Round(DeltaSec * Tps);
    FState.CurrentTick := FState.CurrentTick + DeltaTicks;
    if FState.CurrentTick < 0 then
      FState.CurrentTick := 0
    else if FState.CurrentTick > FState.TotalTicks then
      FState.CurrentTick := FState.TotalTicks;
  end;
  if FState.CurrentTimeSec >= 0.0 then
    FState.CurrentTimeSec := NewSec;

  if Assigned(FCallbacks.OnStepSeconds) then
    FCallbacks.OnStepSeconds(DeltaSec)
  else if Assigned(FCallbacks.OnSeek) and (TotSec > 0.0) then
    FCallbacks.OnSeek(ClampDouble(NewSec / TotSec, 0.0, 1.0), FState.CurrentTick);

  if DeltaSec >= 0.0 then
    ShowToast(cLocToastSeekPrefix[GetPortUILang] + ' +' + AnsiString(IntToStr(Round(DeltaSec))) +
      cLocSecUnit[GetPortUILang] + ' (' + FormatOverlayTimeMMSS(NewSec) + ')', 2.0)
  else
    ShowToast(cLocToastSeekPrefix[GetPortUILang] + ' ' + AnsiString(IntToStr(Round(DeltaSec))) +
      cLocSecUnit[GetPortUILang] + ' (' + FormatOverlayTimeMMSS(NewSec) + ')', 2.0);
end;

procedure TReplayLiveOverlay.TriggerTogglePause;
begin
  FState.IsPaused := not FState.IsPaused;
  if Assigned(FCallbacks.OnTogglePause) then
    FCallbacks.OnTogglePause();
  if FState.IsPaused then
    ShowToast(cLocToastPaused[GetPortUILang], 2.0)
  else
    ShowToast(cLocToastPlaying[GetPortUILang], 1.6);
end;

procedure TReplayLiveOverlay.TriggerSetSpeed(Speed: Double);
var
  SpdStr: AnsiString;
begin
  FState.SpeedMultiplier := Speed;
  if Assigned(FCallbacks.OnSetSpeed) then
    FCallbacks.OnSetSpeed(Speed);
  if Abs(Speed - Round(Speed)) < 0.05 then
    SpdStr := AnsiString(IntToStr(Round(Speed)) + 'x')
  else
    SpdStr := FormatOverlayFloat1(Speed) + 'x';
  ShowToast(cLocToastSpeed[GetPortUILang] + ' ' + SpdStr, 1.8);
end;

procedure TReplayLiveOverlay.TriggerJumpStart;
begin
  FState.CurrentTick := 0;
  if FState.CurrentTimeSec >= 0.0 then
    FState.CurrentTimeSec := 0.0;
  if Assigned(FCallbacks.OnJumpStart) then
    FCallbacks.OnJumpStart()
  else if Assigned(FCallbacks.OnSeek) then
    FCallbacks.OnSeek(0.0, 0);
  ShowToast(cLocToastJumpStart[GetPortUILang], 2.0);
end;

procedure TReplayLiveOverlay.TriggerToggleCollapse;
begin
  FState.ReplayCollapsed := not FState.ReplayCollapsed;
  FLayoutW := 0;
  FIsDraggingScrubber := False;
  FScrubberHoverActive := False;
  if Assigned(FCallbacks.OnToggleCollapsed) then
    FCallbacks.OnToggleCollapsed(FState.ReplayCollapsed);
end;

procedure TReplayLiveOverlay.ToggleSettingRow(RowIndex: Integer; Direction: Integer);
const
  FpsLimits: array[0..5] of Integer = (0, 60, 120, 144, 165, 240);
  SnapIntervals: array[0..4] of Integer = (15, 25, 45, 60, 120);
var
  I, Idx: Integer;
  Item: TPortSettingsOverlayItem;
begin
  if Direction = 0 then
    Direction := 1;

  case RowIndex of
    SETTING_ROW_JIT64:
      FSettings.NativeJit64 := not FSettings.NativeJit64;

    SETTING_ROW_FPS_HUD:
      begin
        FSettings.ShowFpsHud := not FSettings.ShowFpsHud;
        SetShowFpsOverlay(FSettings.ShowFpsHud);
        if Assigned(FCallbacks.OnToggleFpsHud) then
          FCallbacks.OnToggleFpsHud(FSettings.ShowFpsHud);
      end;

    SETTING_ROW_FPS_LIMIT:
      begin
        Idx := 0;
        for I := 0 to High(FpsLimits) do
          if FSettings.FpsLimit = FpsLimits[I] then
          begin
            Idx := I;
            Break;
          end;
        Idx := (Idx + Direction + Length(FpsLimits)) mod Length(FpsLimits);
        FSettings.FpsLimit := FpsLimits[Idx];
      end;

    SETTING_ROW_VSYNC:
      FSettings.VSyncMode := (FSettings.VSyncMode + Direction + 3) mod 3;

    SETTING_ROW_FASTBOOT:
      FSettings.FastBoot := not FSettings.FastBoot;

    SETTING_ROW_CAMERA_ZOOM:
      FSettings.ExtendedCameraZoom := not FSettings.ExtendedCameraZoom;

    SETTING_ROW_CLEAN_STEREO:
      FSettings.CleanStereoAudio := not FSettings.CleanStereoAudio;

    SETTING_ROW_REPLAY_SCRUBBER:
      FSettings.ReplayScrubberEnabled := not FSettings.ReplayScrubberEnabled;

    SETTING_ROW_SNAPSHOT_INTERVAL:
      begin
        Idx := 1;
        for I := 0 to High(SnapIntervals) do
          if FSettings.ReplaySnapshotIntervalSec = SnapIntervals[I] then
          begin
            Idx := I;
            Break;
          end;
        Idx := (Idx + Direction + Length(SnapIntervals)) mod Length(SnapIntervals);
        FSettings.ReplaySnapshotIntervalSec := SnapIntervals[Idx];
      end;

    SETTING_ROW_REPLAY_BAR:
      begin
        FSettings.ShowReplayControlBar := not FSettings.ShowReplayControlBar;
        FState.ShowReplayBar := FSettings.ShowReplayControlBar;
        if Assigned(FCallbacks.OnToggleReplayBar) then
          FCallbacks.OnToggleReplayBar(FSettings.ShowReplayControlBar);
      end;
  else
    Exit;
  end;

  if Assigned(FCallbacks.OnSettingsChanged) then
    FCallbacks.OnSettingsChanged(FSettings);

  Item := GetSettingsItem(RowIndex);
  ShowToast(Item.LabelText + ': ' + Item.ValueText, 1.8);
end;

procedure TReplayLiveOverlay.TriggerSaveAndCloseSettings;
begin
  if not IsSettingsDocked then
    FState.ShowSettingsPanel := False;
  if Assigned(FCallbacks.OnSaveSettings) then
    FCallbacks.OnSaveSettings(FSettings)
  else if Assigned(FCallbacks.OnSettingsChanged) then
    FCallbacks.OnSettingsChanged(FSettings);
  ShowToast(cLocToastSettingsSaved[GetPortUILang], 2.2);
end;

function TReplayLiveOverlay.HandleMouseMove(X, Y: Integer): Boolean;
var
  UpdSnap: TUpdaterSnapshot;
  ErrHit: TOverlayControlId;
begin
  EnsureLayout(FViewportW, FViewportH);
  FMouseX := X;
  FMouseY := Y;
  Result := False;

  { Modal Installation Integrity Warning consumes all mouse input while open }
  if IsInstallWarnVisible then
  begin
    FIsDraggingScrubber := False;
    FScrubberHoverActive := False;
    FHoveredControl := HitTestInstallWarn(X, Y);
    Result := True;
    Exit;
  end;

  { In-game error card / panel }
  ErrHit := HitTestErr(X, Y);
  if ErrHit <> ocNone then
  begin
    FScrubberHoverActive := False;
    FHoveredControl := ErrHit;
    Result := True;
    Exit;
  end;
  if FHoveredControl in [ocErrCard..ocErrClose] then
    FHoveredControl := ocNone;

  { Active scrubber drag consumes all mouse moves }
  if FIsDraggingScrubber then
  begin
    if not IsReplayBarActiveAndEnabled then
    begin
      FIsDraggingScrubber := False;
      FScrubberHoverActive := False;
      FHoveredControl := ocNone;
      Exit;
    end;
    FDragNorm := ComputeScrubberNorm(X);
    FScrubberHoverActive := True;
    FScrubberHoverNorm := FDragNorm;
    FHoveredControl := ocScrubber;
    Result := True;
    Exit;
  end;

  { Top-center GitHub Auto-Update Banner hover }
  if IsUpdateBannerShown(False, UpdSnap) and PtInOverlayRect(FUpdateBannerRect, X, Y) then
  begin
    FScrubberHoverActive := False;
    FHoveredControl := HitTestUpdateBanner(X, Y);
    Result := True;
    Exit;
  end;

  { Fallback settings panel priority when open }
  if IsSettingsVisible then
  begin
    FScrubberHoverActive := False;
    if PtInOverlayRect(FSettingsPanelRect, X, Y) then
    begin
      FHoveredControl := HitTestSettingsPanel(X, Y);
      if (Ord(FHoveredControl) >= Ord(ocSettingsRow0)) and
         (Ord(FHoveredControl) <= Ord(ocSettingsRow9)) then
        FSettingsFocusRow := Ord(FHoveredControl) - Ord(ocSettingsRow0);
      Result := True;
      Exit;
    end;
    if not IsSettingsDocked then
    begin
      FHoveredControl := ocNone;
      Exit;
    end;
  end;

  { Replay Control Bar / Collapsed Pill hover }
  if IsReplayBarActiveAndEnabled then
  begin
    FHoveredControl := HitTestReplayBar(X, Y);
    if (not FState.ReplayCollapsed) and (FHoveredControl = ocScrubber) then
    begin
      FScrubberHoverActive := True;
      FScrubberHoverNorm := ComputeScrubberNorm(X);
    end
    else
      FScrubberHoverActive := False;

    if FState.ReplayCollapsed then
      Result := PtInOverlayRect(FCollapsedRect, X, Y)
    else
      Result := PtInOverlayRect(FBarRect, X, Y);
    Exit;
  end;

  FHoveredControl := ocNone;
  FScrubberHoverActive := False;
end;

function TReplayLiveOverlay.HandleMouseDown(X, Y: Integer; Button: Integer): Boolean;
var
  Hit: TOverlayControlId;
  SpeedIdx: Integer;
  OverBar: Boolean;
  UpdSnap: TUpdaterSnapshot;
  OpenVerbW, ExeDirW: UnicodeString;
begin
  EnsureLayout(FViewportW, FViewportH);
  FMouseX := X;
  FMouseY := Y;
  Result := False;

  { Modal Installation Integrity Warning consumes all clicks while open }
  if IsInstallWarnVisible then
  begin
    Result := True;
    if Button = OVERLAY_MOUSE_LEFT then
    begin
      Hit := HitTestInstallWarn(X, Y);
      FHoveredControl := Hit;
      case Hit of
        ocInstallWarnOpenDir:
          begin
            OpenVerbW := 'open';
            ExeDirW := DiagGetExeDirWide;
            if ExeDirW <> '' then
              ShellExecuteW(0, PWideChar(OpenVerbW), PWideChar(ExeDirW), nil, nil, SW_SHOWNORMAL);
          end;
        ocInstallWarnContinue:
          begin
            FInstallWarnDismissed := True;
            FHoveredControl := ocNone;
          end;
        ocInstallWarnExit:
          begin
            DiagFlushLog;
            Windows.ExitProcess(0);
          end;
      end;
    end;
    Exit;
  end;

  { In-game error card / panel clicks }
  Hit := HitTestErr(X, Y);
  if Hit <> ocNone then
  begin
    Result := True;
    if Button = OVERLAY_MOUSE_LEFT then
      ErrClick(Hit);
    Exit;
  end;

  { Top-center GitHub Auto-Update Banner clicks }
  if IsUpdateBannerShown(False, UpdSnap) and PtInOverlayRect(FUpdateBannerRect, X, Y) then
  begin
    Result := True;
    if Button = OVERLAY_MOUSE_LEFT then
    begin
      Hit := HitTestUpdateBanner(X, Y);
      FHoveredControl := Hit;
      if Hit = ocUpdateBannerApply then
        UpdaterStartDownloadAndApply
      else if Hit = ocUpdateBannerDismiss then
        UpdaterDismiss;
    end;
    Exit;
  end;

  { Fallback settings panel mouse handling }
  if IsSettingsVisible then
  begin
    if PtInOverlayRect(FSettingsPanelRect, X, Y) then
    begin
      if Button = OVERLAY_MOUSE_LEFT then
      begin
        Hit := HitTestSettingsPanel(X, Y);
        if Hit = ocSettingsClose then
          FState.ShowSettingsPanel := False
        else if Hit = ocSettingsSave then
          TriggerSaveAndCloseSettings
        else if (Ord(Hit) >= Ord(ocSettingsRow0)) and (Ord(Hit) <= Ord(ocSettingsRow9)) then
        begin
          FSettingsFocusRow := Ord(Hit) - Ord(ocSettingsRow0);
          ToggleSettingRow(FSettingsFocusRow, 1);
        end;
      end;
      Result := True;
      Exit;
    end
    else if not IsSettingsDocked then
    begin
      if Button = OVERLAY_MOUSE_LEFT then
        FState.ShowSettingsPanel := False;
      Result := True;
      Exit;
    end;
  end;

  { Replay Control Bar / Collapsed Pill clicks }
  if IsReplayBarActiveAndEnabled then
  begin
    if FState.ReplayCollapsed then
      OverBar := PtInOverlayRect(FCollapsedRect, X, Y)
    else
      OverBar := PtInOverlayRect(FBarRect, X, Y);

    if OverBar then
    begin
      Result := True; { Consume ALL clicks on the bar so units/camera never receive them }
      if Button <> OVERLAY_MOUSE_LEFT then
        Exit;

      Hit := HitTestReplayBar(X, Y);
      FHoveredControl := Hit;
      case Hit of
        ocBtnCollapse:
          TriggerToggleCollapse;
        ocScrubber:
          begin
            FIsDraggingScrubber := True;
            FDragNorm := ComputeScrubberNorm(X);
            FScrubberHoverActive := True;
            FScrubberHoverNorm := FDragNorm;
          end;
        ocBtnStart:     TriggerJumpStart;
        ocBtnBack60:    TriggerStepSeconds(-60.0);
        ocBtnBack30:    TriggerStepSeconds(-30.0);
        ocBtnBack10:    TriggerStepSeconds(-10.0);
        ocBtnPlayPause: TriggerTogglePause;
        ocBtnFwd10:     TriggerStepSeconds(10.0);
        ocBtnFwd30:     TriggerStepSeconds(30.0);
        ocBtnFwd60:     TriggerStepSeconds(60.0);
        ocBtnSpeed0..ocBtnSpeed5:
          begin
            SpeedIdx := Ord(Hit) - Ord(ocBtnSpeed0);
            TriggerSetSpeed(OVERLAY_SPEED_PRESETS[SpeedIdx]);
          end;
        ocBtnSnapshot:
          TriggerManualSnapshot;
        ocBtnCfg:
          FState.ShowSettingsPanel := not FState.ShowSettingsPanel;
        ocBtnHideBar:
          begin
            FState.ShowReplayBar := False;
            FSettings.ShowReplayControlBar := False;
            if Assigned(FCallbacks.OnToggleReplayBar) then
              FCallbacks.OnToggleReplayBar(False);
            ShowToast(cLocToastBarHidden[GetPortUILang], 2.0);
          end;
      end;
    end;
  end;
end;

function TReplayLiveOverlay.HandleMouseUp(X, Y: Integer; Button: Integer): Boolean;
var
  FinalNorm: Double;
  UpdSnap: TUpdaterSnapshot;
begin
  EnsureLayout(FViewportW, FViewportH);
  FMouseX := X;
  FMouseY := Y;
  Result := False;

  if IsInstallWarnVisible then
  begin
    Result := True;
    Exit;
  end;

  if HitTestErr(X, Y) <> ocNone then
  begin
    Result := True;
    Exit;
  end;

  if FIsDraggingScrubber and (Button = OVERLAY_MOUSE_LEFT) then
  begin
    if not IsReplayBarActiveAndEnabled then
    begin
      FIsDraggingScrubber := False;
      FScrubberHoverActive := False;
      Exit;
    end;
    FinalNorm := ComputeScrubberNorm(X);
    FIsDraggingScrubber := False;
    FDragNorm := FinalNorm;
    TriggerSeekNorm(FinalNorm, True);
    Result := True;
    Exit;
  end;

  if IsUpdateBannerShown(False, UpdSnap) and PtInOverlayRect(FUpdateBannerRect, X, Y) then
  begin
    Result := True;
    Exit;
  end;

  if IsSettingsVisible then
  begin
    if PtInOverlayRect(FSettingsPanelRect, X, Y) then
    begin
      Result := True;
      Exit;
    end;
    if not IsSettingsDocked then
      Exit;
  end;

  if IsReplayBarActiveAndEnabled then
  begin
    if FState.ReplayCollapsed then
      Result := PtInOverlayRect(FCollapsedRect, X, Y)
    else
      Result := PtInOverlayRect(FBarRect, X, Y);
  end;
end;

function TReplayLiveOverlay.HandleKeyDown(Key: Word;
  ShiftCtrl, ShiftShift: Boolean): Boolean;
var
  I, BestIdx, NewMode: Integer;
  BestDiff, Diff: Double;
  PS: PPortSettings;
  WasBreakdown: Boolean;
begin
  Result := False;

  { Modal Installation Integrity Warning captures Escape and blocks game keys }
  if IsInstallWarnVisible then
  begin
    if Key = OVERLAY_VK_ESCAPE then
    begin
      FInstallWarnDismissed := True;
      FHoveredControl := ocNone;
    end;
    Result := True;
    Exit;
  end;

  { Esc closes the in-game error panel before the game sees it }
  if (Key = OVERLAY_VK_ESCAPE) and IsErrPanelVisible then
  begin
    FErrExpanded := False;
    FHoveredControl := ocNone;
    Result := True;
    Exit;
  end;

  { Global overlay hotkeys }
  if (Key = OVERLAY_VK_F10) and (not FUseExternalSettingsPanel) then
  begin
    FState.ShowSettingsPanel := not FState.ShowSettingsPanel;
    if FState.ShowSettingsPanel then
      FIsDraggingScrubber := False;
    Result := True;
    Exit;
  end;

  if Key = OVERLAY_VK_F11 then
  begin
    if ShiftCtrl then
    begin
      if ScriptPerfIsCapturing then
        ShowToast('Perf capture already in progress...', 1.2)
      else
      begin
        ScriptPerfStartCapture(1.5);
        ShowToast('Recording 1.5s perf & script profile...', 1.8);
      end;
      Result := True;
      Exit;
    end;

    if not IsFpsHudAllowed then
      Exit;

    PS := GetPortSettings;
    if ShiftShift and (PS <> nil) then
    begin
      { Shift+F11 directly toggles the Frame-Time Breakdown bar }
      PS^.ShowFrameTimeBreakdown := not PS^.ShowFrameTimeBreakdown;
      if Assigned(FCallbacks.OnSettingsChanged) then
        FCallbacks.OnSettingsChanged(FSettings);
      ShowToast(cLocFrameTimeHud[GetPortUILang] + ': ' +
        C3UILocalizeOnOff(PS^.ShowFrameTimeBreakdown), 1.8);
      Result := True;
      Exit;
    end;

    { Cycle FPS HUD: Off -> FPS -> FPS + ms + RAM -> Frame-Time Breakdown -> Off }
    WasBreakdown := (PS <> nil) and PS^.ShowFrameTimeBreakdown;
    if WasBreakdown then
    begin
      PS^.ShowFrameTimeBreakdown := False;
      NewMode := OVERLAY_FPS_OFF;
    end
    else if EffectiveFpsMode = OVERLAY_FPS_FULL then
    begin
      if PS <> nil then
        PS^.ShowFrameTimeBreakdown := True;
      NewMode := OVERLAY_FPS_FULL;
    end
    else
    begin
      if PS <> nil then
        PS^.ShowFrameTimeBreakdown := False;
      NewMode := (EffectiveFpsMode + 1) mod 3;
    end;

    SetFpsOverlayMode(NewMode);
    if PS <> nil then
    begin
      PS^.FpsOverlayMode := NewMode;
      PS^.ShowFpsOverlay := (NewMode > OVERLAY_FPS_OFF);
    end;
    if Assigned(FCallbacks.OnToggleFpsHud) then
      FCallbacks.OnToggleFpsHud(FState.ShowFpsOverlay);
    if Assigned(FCallbacks.OnSettingsChanged) then
      FCallbacks.OnSettingsChanged(FSettings);

    if (PS <> nil) and PS^.ShowFrameTimeBreakdown then
      ShowToast(cLocFpsCounterName[GetPortUILang] + ': ' + cLocFrameTimeHud[GetPortUILang], 1.8)
    else
      case NewMode of
        OVERLAY_FPS_SIMPLE: ShowToast(cLocFpsCounterName[GetPortUILang] + ': FPS', 1.8);
        OVERLAY_FPS_FULL:   ShowToast(cLocFpsCounterName[GetPortUILang] + ': ' + cLocFpsFullMode[GetPortUILang], 1.8);
      else
        ShowToast(cLocFpsCounterName[GetPortUILang] + ': ' + cLocOff[GetPortUILang], 1.8);
      end;
    Result := True;
    Exit;
  end;

  if Key = OVERLAY_VK_F9 then
  begin
    if not BuiltinModIsEnabled(bmReplayScrubber) then
      Exit;
    FState.ShowReplayBar := not FState.ShowReplayBar;
    FSettings.ShowReplayControlBar := FState.ShowReplayBar;
    if Assigned(FCallbacks.OnToggleReplayBar) then
      FCallbacks.OnToggleReplayBar(FState.ShowReplayBar);
    if Assigned(FCallbacks.OnSettingsChanged) then
      FCallbacks.OnSettingsChanged(FSettings);
    if FState.ShowReplayBar then
      ShowToast(cLocToastBarShown[GetPortUILang], 1.8)
    else
      ShowToast(cLocToastBarHidden[GetPortUILang], 1.8);
    Result := True;
    Exit;
  end;

  { Fallback modal Settings Panel keyboard navigation }
  if (not FUseExternalSettingsPanel) and FState.ShowSettingsPanel then
  begin
    case Key of
      OVERLAY_VK_ESCAPE:
        FState.ShowSettingsPanel := False;
      OVERLAY_VK_UP:
        FSettingsFocusRow := (FSettingsFocusRow - 1 + SETTING_ROW_COUNT) mod SETTING_ROW_COUNT;
      OVERLAY_VK_DOWN:
        FSettingsFocusRow := (FSettingsFocusRow + 1) mod SETTING_ROW_COUNT;
      OVERLAY_VK_LEFT:
        ToggleSettingRow(FSettingsFocusRow, -1);
      OVERLAY_VK_RIGHT, OVERLAY_VK_SPACE:
        ToggleSettingRow(FSettingsFocusRow, 1);
      OVERLAY_VK_RETURN:
        TriggerSaveAndCloseSettings;
    end;
    Result := True;
    Exit;
  end;

  { Replay Control Bar hotkeys (only when replay is active and Replay Scrubber mod is enabled) }
  if IsReplayBarActiveAndEnabled then
  begin
    case Key of
      OVERLAY_VK_SPACE:
        begin
          TriggerTogglePause;
          Result := True;
        end;
      OVERLAY_VK_HOME:
        begin
          TriggerJumpStart;
          Result := True;
        end;
      OVERLAY_VK_LEFT:
        begin
          if ShiftCtrl then
            TriggerStepSeconds(-60.0)
          else if ShiftShift then
            TriggerStepSeconds(-30.0)
          else
            TriggerStepSeconds(-10.0);
          Result := True;
        end;
      OVERLAY_VK_RIGHT:
        begin
          if ShiftCtrl then
            TriggerStepSeconds(60.0)
          else if ShiftShift then
            TriggerStepSeconds(30.0)
          else
            TriggerStepSeconds(10.0);
          Result := True;
        end;
      OVERLAY_VK_ADD, OVERLAY_VK_OEM_PLUS,
      OVERLAY_VK_SUBTRACT, OVERLAY_VK_OEM_MINUS:
        begin
          BestIdx := 1;
          BestDiff := 1e9;
          for I := 0 to OVERLAY_SPEED_COUNT - 1 do
          begin
            Diff := Abs(FState.SpeedMultiplier - OVERLAY_SPEED_PRESETS[I]);
            if Diff < BestDiff then
            begin
              BestDiff := Diff;
              BestIdx := I;
            end;
          end;
          if (Key = OVERLAY_VK_ADD) or (Key = OVERLAY_VK_OEM_PLUS) then
          begin
            if BestIdx < OVERLAY_SPEED_COUNT - 1 then
              Inc(BestIdx);
          end
          else
          begin
            if BestIdx > 0 then
              Dec(BestIdx);
          end;
          TriggerSetSpeed(OVERLAY_SPEED_PRESETS[BestIdx]);
          Result := True;
        end;
    end;
  end;
end;

procedure TReplayLiveOverlay.ShowToast(const Msg: AnsiString; DurationSec: Double);
begin
  FToastText := Msg;
  FToastStartMs := GetMonotonicMs;
  if DurationSec <= 0.1 then
    DurationSec := 2.0;
  FToastDurationMs := Round(DurationSec * 1000.0);
end;

function TReplayLiveOverlay.HasActiveToast: Boolean;
var
  Elapsed: Int64;
begin
  if (FToastText = '') or (FToastDurationMs <= 0) then
  begin
    Result := False;
    Exit;
  end;
  Elapsed := GetMonotonicMs - FToastStartMs;
  Result := (Elapsed >= 0) and (Elapsed < FToastDurationMs);
  if not Result then
    FToastText := '';
end;

function TReplayLiveOverlay.ActiveToastText: AnsiString;
begin
  if HasActiveToast then
    Result := FToastText
  else
    Result := '';
end;

function TReplayLiveOverlay.GetControlRect(ControlId: TOverlayControlId): TOverlayRect;
begin
  EnsureLayout(FViewportW, FViewportH);
  if (ControlId = ocBtnCollapse) and FState.ReplayCollapsed then
  begin
    Result := FCollapsedRect;
    Exit;
  end;
  case ControlId of
    ocScrubber:                  Result := FTrackRect;
    ocBtnStart..ocBtnHideBar:    Result := FBtnRects[ControlId];
    ocSettingsClose:             Result := FSettingsCloseRect;
    ocSettingsSave:              Result := FSettingsSaveRect;
    ocSettingsRow0..ocSettingsRow9:
      Result := FSettingsRowRects[Ord(ControlId) - Ord(ocSettingsRow0)];
    ocInstallWarnOpenDir:        Result := FInstallWarnOpenDirRect;
    ocInstallWarnContinue:       Result := FInstallWarnContinueRect;
    ocInstallWarnExit:           Result := FInstallWarnExitRect;
    ocUpdateBannerApply:         Result := FUpdateBannerApplyRect;
    ocUpdateBannerDismiss:       Result := FUpdateBannerDismissRect;
  else
    Result := MakeOverlayRect(0, 0, 0, 0);
  end;
end;

{ ============================================================================
  OpenGL 2D Render Passes (Authentic Cossacks 3 Visual Craft)
  ============================================================================ }

procedure TReplayLiveOverlay.RenderFpsBadge;
var
  Mode, MainFont, UnitFont: Integer;
  S, PillW, PillH, PillX, PillY, TextY, UnitY, MarginX, TopY, GapY: Single;
  PillRect, BdRect, RecRect, ExtraRect: TOverlayRect;
  FpsStr, MsStr, MemStr, BreakdownStr, RecStatus: AnsiString;
  BdW, BdH, BdX, BdY, RecW, RecH, RecX, RecY, ExtraW, ExtraH, ExtraX, ExtraY, AnchorEdgeX, NextY: Single;
  ShowBreakdown, IsBottom, IsLeft: Boolean;
begin
  FFpsPillShown := False;
  Mode := EffectiveFpsMode;
  ShowBreakdown := IsFrameTimeBreakdownActive;
  RecStatus := ScriptPerfStatusText;
  if (Mode = OVERLAY_FPS_OFF) and (not ShowBreakdown) and (RecStatus = '') then
    Exit;

  RefreshHudMetricsIfDue;

  S := FUIScale;
  if S < 1.0 then S := 1.0;
  if S >= 1.2 then
  begin
    MainFont := C3UI_FONT_TITLE;
    UnitFont := C3UI_FONT_BODY;
  end
  else
  begin
    MainFont := C3UI_FONT_BODY;
    UnitFont := C3UI_FONT_SMALL;
  end;

  MarginX := Round(14.0 * S);
  TopY := Round(44.0 * S);
  GapY := Round(4.0 * S);
  IsBottom := (FState.FpsOverlayCorner = OVERLAY_CORNER_BOTTOM_LEFT) or
              (FState.FpsOverlayCorner = OVERLAY_CORNER_BOTTOM_RIGHT);
  IsLeft   := (FState.FpsOverlayCorner = OVERLAY_CORNER_TOP_LEFT) or
              (FState.FpsOverlayCorner = OVERLAY_CORNER_BOTTOM_LEFT);

  if Mode <> OVERLAY_FPS_OFF then
  begin
    { FIXED resolution-scaled pill width so the HUD NEVER resizes or jitters when numbers change! }
    PillH := Round(28.0 * S);
    if Mode = OVERLAY_FPS_SIMPLE then
      PillW := Round(112.0 * S)
    else
      PillW := Round(306.0 * S);

    if IsLeft then
      PillX := MarginX
    else
      PillX := FViewportW - PillW - MarginX;

    if IsBottom then
      PillY := FViewportH - PillH - MarginX
    else
      PillY := TopY; { Cleanly below Game Menu / top resource bar }

    if PillX < 8.0 then PillX := 8.0;
    if PillY < 8.0 then PillY := 8.0;
    PillRect := MakeOverlayRect(PillX, PillY, PillW, PillH);
    FFpsPillRect := PillRect;
    FFpsPillShown := not IsBottom;

    { Smoked-oak & bronze pill matching Cossacks 3's top resource bar }
    C3UIDrawDarkOakPanel(PillRect, 0.96);

    TextY := PillRect.Y + (PillRect.H - C3UILineHeight(MainFont)) * 0.5 - 0.5;
    UnitY := PillRect.Y + (PillRect.H - C3UILineHeight(UnitFont)) * 0.5 + 0.5;
    FpsStr := AnsiString(IntToStr(FDisplayFps));

    if Mode = OVERLAY_FPS_SIMPLE then
    begin
      { Mode 1: FPS 144 (right-aligned fixed 4-digit tabular slot) }
      C3UIDrawText(MainFont, PillRect.X + Round(14.0 * S), TextY, 'FPS',
        C3_SUBGOLD_R, C3_SUBGOLD_G, C3_SUBGOLD_B, 1.0, True);
      C3UIDrawTextRight(MainFont, PillRect.X + PillRect.W - Round(14.0 * S), TextY, FpsStr,
        C3_GOLD_R, C3_GOLD_G, C3_GOLD_B, 1.0, True);
    end
    else
    begin
      { Mode 2: FPS 144 * 6.9 ms * 612 MB (each numeric field in its own fixed tabular slot) }
      MsStr := FormatOverlayFloat1(FDisplayFrameMs);
      MemStr := AnsiString(IntToStr(FDisplayMemMB));

      C3UIDrawText(MainFont, PillRect.X + Round(14.0 * S), TextY, 'FPS',
        C3_SUBGOLD_R, C3_SUBGOLD_G, C3_SUBGOLD_B, 1.0, True);
      C3UIDrawTextRight(MainFont, PillRect.X + Round(94.0 * S), TextY, FpsStr,
        C3_GOLD_R, C3_GOLD_G, C3_GOLD_B, 1.0, True);

      C3UIDrawText(UnitFont, PillRect.X + Round(104.0 * S), UnitY, '•',
        C3_MUTED_R, C3_MUTED_G, C3_MUTED_B, 0.95, True);

      C3UIDrawTextRight(MainFont, PillRect.X + Round(162.0 * S), TextY, MsStr,
        C3_TEXT_R, C3_TEXT_G, C3_TEXT_B, 1.0, True);
      C3UIDrawText(UnitFont, PillRect.X + Round(167.0 * S), UnitY, C3UILocalizeMsUnit,
        C3_MUTED_R + 0.14, C3_MUTED_G + 0.12, C3_MUTED_B + 0.10, 1.0, True);

      C3UIDrawText(UnitFont, PillRect.X + Round(198.0 * S), UnitY, '•',
        C3_MUTED_R, C3_MUTED_G, C3_MUTED_B, 0.95, True);

      C3UIDrawTextRight(MainFont, PillRect.X + Round(266.0 * S), TextY, MemStr,
        C3_TEXT_R, C3_TEXT_G, C3_TEXT_B, 1.0, True);
      C3UIDrawText(UnitFont, PillRect.X + Round(271.0 * S), UnitY, C3UILocalizeMBUnit,
        C3_MUTED_R + 0.14, C3_MUTED_G + 0.12, C3_MUTED_B + 0.10, 1.0, True);
    end;

    if IsLeft then AnchorEdgeX := PillRect.X else AnchorEdgeX := PillRect.X + PillRect.W;
    if IsBottom then NextY := PillRect.Y - GapY else NextY := PillRect.Y + PillRect.H + GapY;
  end
  else
  begin
    if IsLeft then AnchorEdgeX := MarginX else AnchorEdgeX := FViewportW - MarginX;
    if IsBottom then NextY := FViewportH - MarginX else NextY := TopY;
  end;

  { Two-line detailed per-stage Frame-Time Breakdown pill right beneath/above the FPS pill }
  if ShowBreakdown then
  begin
    BreakdownStr :=
      'Cull '  + FormatOverlayFloat1(FDisplayCullMs) +
      ' | Shdw ' + FormatOverlayFloat1(FDisplayShadowMs) +
      ' | Main ' + FormatOverlayFloat1(FDisplayMainMs) +
      ' | Terr ' + FormatOverlayFloat1(FDisplayTerrainMs) +
      ' | Post ' + FormatOverlayFloat1(FDisplayPostMs) + ' ' + C3UILocalizeMsUnit;
    BdH := Round(42.0 * S);
    BdW := C3UIMeasureText(UnitFont, BreakdownStr) + Round(22.0 * S);
    FpsStr :=
      'FOW ' + FormatOverlayFloat1(FDisplayFowMs) +
      ' | UI ' + FormatOverlayFloat1(FDisplayUiMs) +
      ' | Hud ' + FormatOverlayFloat1(FDisplayHudMs) +
      ' | Sim ' + FormatOverlayFloat1(FDisplaySimMs) +
      ' | Pres ' + FormatOverlayFloat1(FDisplayPresMs) +
      ' | ' + AnsiString(IntToStr(FDisplayDrawCalls)) + 'dc ' +
      AnsiString(IntToStr(FDisplayTriangles div 1000)) + 'k';
    ExtraW := C3UIMeasureText(UnitFont, FpsStr) + Round(22.0 * S);
    if ExtraW > BdW then BdW := ExtraW;
    if BdW < Round(306.0 * S) then BdW := Round(306.0 * S);
    if BdW > FViewportW - 16.0 then BdW := FViewportW - 16.0;
    if IsLeft then BdX := AnchorEdgeX else BdX := AnchorEdgeX - BdW;
    if BdX < 8.0 then BdX := 8.0;
    if BdX + BdW > FViewportW - 8.0 then BdX := FViewportW - 8.0 - BdW;
    if IsBottom then BdY := NextY - BdH else BdY := NextY;
    if BdY < 8.0 then BdY := 8.0;
    BdRect := MakeOverlayRect(BdX, BdY, BdW, BdH);
    C3UIDrawDarkOakPanel(BdRect, 0.94);
    C3UIDrawTextCentered(UnitFont, MakeOverlayRect(BdRect.X, BdRect.Y + Round(2.0 * S), BdRect.W, Round(18.0 * S)),
      BreakdownStr, C3_TEXT_R, C3_TEXT_G, C3_TEXT_B, 1.0, True);
    C3UIDrawTextCentered(UnitFont, MakeOverlayRect(BdRect.X, BdRect.Y + Round(21.0 * S), BdRect.W, Round(18.0 * S)),
      FpsStr, C3_GOLD_R, C3_GOLD_G, C3_GOLD_B, 0.95, True);
    if IsBottom then NextY := BdRect.Y - GapY else NextY := BdRect.Y + BdRect.H + GapY;
  end;

  { Compact recording status badge while Ctrl+F11 perf capture is active }
  if RecStatus <> '' then
  begin
    RecH := Round(24.0 * S);
    RecW := C3UIMeasureText(UnitFont, RecStatus) + Round(22.0 * S);
    if RecW < Round(104.0 * S) then RecW := Round(104.0 * S);
    if IsLeft then RecX := AnchorEdgeX else RecX := AnchorEdgeX - RecW;
    if RecX < 8.0 then RecX := 8.0;
    if RecX + RecW > FViewportW - 8.0 then RecX := FViewportW - 8.0 - RecW;
    if IsBottom then RecY := NextY - RecH else RecY := NextY;
    if RecY < 8.0 then RecY := 8.0;
    RecRect := MakeOverlayRect(RecX, RecY, RecW, RecH);
    C3UIDrawDarkOakPanel(RecRect, 0.96);
    C3UIDrawTextCentered(UnitFont, RecRect, RecStatus,
      1.0, 0.35, 0.25, 1.0, True);
    if IsBottom then NextY := RecRect.Y - GapY else NextY := RecRect.Y + RecRect.H + GapY;
  end;

  { Optional compact seeking status pill neatly tucked below/above FPS/breakdown pill }
  if FState.ExtraBadgeText <> '' then
  begin
    ExtraH := Round(24.0 * S);
    ExtraW := C3UIMeasureText(UnitFont, FState.ExtraBadgeText) + Round(22.0 * S);
    if ExtraW < Round(120.0 * S) then ExtraW := Round(120.0 * S);
    if IsLeft then ExtraX := AnchorEdgeX else ExtraX := AnchorEdgeX - ExtraW;
    if ExtraX < 8.0 then ExtraX := 8.0;
    if ExtraX + ExtraW > FViewportW - 8.0 then ExtraX := FViewportW - 8.0 - ExtraW;
    if IsBottom then ExtraY := NextY - ExtraH else ExtraY := NextY;
    if ExtraY < 8.0 then ExtraY := 8.0;
    ExtraRect := MakeOverlayRect(ExtraX, ExtraY, ExtraW, ExtraH);
    C3UIDrawDarkOakPanel(ExtraRect, 0.94);
    C3UIDrawTextCentered(UnitFont, ExtraRect, FState.ExtraBadgeText,
      C3_GOLD_R, C3_GOLD_G, C3_GOLD_B, 1.0, True);
  end;
end;

procedure TReplayLiveOverlay.RenderReplayBar;
const
  SpeedLabels: array[0..OVERLAY_SPEED_COUNT - 1] of AnsiString = (
    '0.5x', '1x', '2x', '4x', '8x', '16x'
  );
var
  BS, ProgressNorm, FillW, KnobX, Div1X, Div2X, SnapX: Single;
  CurTimeStr, TotTimeStr, SnapStr, TipText, PlayLabel, PillCaption, SpdStr: AnsiString;
  I, BtnFont, PillFont: Integer;
  Ctrl: TOverlayControlId;
  R, TipRect, SnapBadgeRect, TimeAreaRect: TOverlayRect;
  IsHover, IsActive: Boolean;
  TipW, TipH, TipX, TipY, TextY, SnapBadgeW, PadX, ArrowR, ArrowG, ArrowB: Single;
begin
  if not IsReplayBarActiveAndEnabled then
    Exit;

  BS := FBarScale;
  if BS < 0.72 then BS := 1.0;
  BtnFont := ReplayBarFontId;
  if FUIScale >= 1.18 then PillFont := C3UI_FONT_BODY else PillFont := C3UI_FONT_SMALL;

  { Collapsed state: compact dark-oak & bronze toggle pill "Replay 1x" }
  if FState.ReplayCollapsed then
  begin
    IsHover := (FHoveredControl = ocBtnCollapse);
    if Abs(FState.SpeedMultiplier - Round(FState.SpeedMultiplier)) < 0.05 then
      SpdStr := AnsiString(IntToStr(Round(FState.SpeedMultiplier)) + 'x')
    else
      SpdStr := FormatOverlayFloat1(FState.SpeedMultiplier) + 'x';
    if FState.IsPaused then
      PillCaption := cLocPause[GetPortUILang] + ' ' + SpdStr
    else
      PillCaption := cLocReplayWord[GetPortUILang] + ' ' + SpdStr;

    C3UIDrawDarkOakPanel(FCollapsedRect, 0.96);
    if IsHover then
      C3UIDrawRectBorder(FCollapsedRect.X + 2.0, FCollapsedRect.Y + 2.0,
        FCollapsedRect.W - 4.0, FCollapsedRect.H - 4.0,
        C3_GOLD_R, C3_GOLD_G, C3_GOLD_B, 0.78);

    if IsHover or FState.IsPaused then
    begin
      ArrowR := C3_GOLD_R; ArrowG := C3_GOLD_G; ArrowB := C3_GOLD_B;
    end
    else
    begin
      ArrowR := C3_TEXT_R; ArrowG := C3_TEXT_G; ArrowB := C3_TEXT_B;
    end;
    C3UIDrawArrowTriangle(FCollapsedRect.X + Round(16.0 * FUIScale), FCollapsedRect.Y + FCollapsedRect.H * 0.5,
      8.5 * FUIScale, C3UI_ARROW_UP, ArrowR, ArrowG, ArrowB, 1.0);
    C3UIDrawText(PillFont, FCollapsedRect.X + Round(30.0 * FUIScale),
      FCollapsedRect.Y + (FCollapsedRect.H - C3UILineHeight(PillFont)) * 0.5 - 0.5,
      PillCaption, ArrowR, ArrowG, ArrowB, 1.0, True);
    Exit;
  end;

  { Expanded state: Forged-steel & dark smoked-oak Cossacks 3 Replay Control Bar }
  C3UIDrawDarkOakPanel(FBarRect, 0.96);

  { Top-right collapse button (▼) }
  R := FBtnRects[ocBtnCollapse];
  IsHover := (FHoveredControl = ocBtnCollapse);
  C3UIDrawButton(R, '', BtnFont, IsHover, False, False, 1.0);
  if IsHover then begin ArrowR := C3_GOLD_R; ArrowG := C3_GOLD_G; ArrowB := C3_GOLD_B; end
  else begin ArrowR := C3_TEXT_R; ArrowG := C3_TEXT_G; ArrowB := C3_TEXT_B; end;
  C3UIDrawArrowTriangle(R.X + R.W * 0.5, R.Y + R.H * 0.5 + 0.5, 7.5 * BS,
    C3UI_ARROW_DOWN, ArrowR, ArrowG, ArrowB, 1.0);

  { Row 1: Sleek beveled bronze timeline track }
  C3UIDrawGradientRectV(FTrackRect.X, FTrackRect.Y, FTrackRect.W, FTrackRect.H,
    C3_TRACK_R, C3_TRACK_G, C3_TRACK_B, 0.98,
    0.115, 0.082, 0.050, 0.98);
  C3UIDrawHLine(FTrackRect.X, FTrackRect.X + FTrackRect.W, FTrackRect.Y,
    C3_STEEL_LO_R, C3_STEEL_LO_G, C3_STEEL_LO_B, 0.95);
  C3UIDrawHLine(FTrackRect.X, FTrackRect.X + FTrackRect.W, FTrackRect.Y + FTrackRect.H - 1.0,
    C3_BRONZE_R, C3_BRONZE_G, C3_BRONZE_B, 0.85);
  C3UIDrawVLine(FTrackRect.X, FTrackRect.Y, FTrackRect.Y + FTrackRect.H,
    C3_STEEL_LO_R, C3_STEEL_LO_G, C3_STEEL_LO_B, 0.90);
  C3UIDrawVLine(FTrackRect.X + FTrackRect.W - 1.0, FTrackRect.Y, FTrackRect.Y + FTrackRect.H,
    C3_BRONZE_R, C3_BRONZE_G, C3_BRONZE_B, 0.80);

  { Antique gold progress fill }
  ProgressNorm := EffectiveProgressNorm;
  FillW := (FTrackRect.W - 2.0) * ProgressNorm;
  if FillW > 0.5 then
  begin
    C3UIDrawGradientRectV(FTrackRect.X + 1.0, FTrackRect.Y + 1.0, FillW, FTrackRect.H - 2.0,
      C3_FILL_TOP_R, C3_FILL_TOP_G, C3_FILL_TOP_B, 0.98,
      C3_FILL_BOT_R, C3_FILL_BOT_G, C3_FILL_BOT_B, 0.98);
    C3UIDrawHLine(FTrackRect.X + 1.0, FTrackRect.X + 1.0 + FillW, FTrackRect.Y + 1.0,
      1.0, 0.95, 0.72, 0.55);
  end;

  { Glowing diamond keyframe snapshot markers }
  for I := 0 to High(FState.SnapshotPositions) do
  begin
    SnapX := FTrackRect.X + 1.0 + (FTrackRect.W - 2.0) * FState.SnapshotPositions[I];
    { Soft outer glow }
    C3UIDrawDiamond(SnapX, FTrackRect.Y + FTrackRect.H * 0.5, 6.2 * BS,
      C3_SNAP_R, C3_SNAP_G, C3_SNAP_B, 0.24,
      C3_SNAP_R, C3_SNAP_G, C3_SNAP_B, 0.0);
    { Crisp inner diamond }
    C3UIDrawDiamond(SnapX, FTrackRect.Y + FTrackRect.H * 0.5, 4.2 * BS,
      C3_SNAP_R, C3_SNAP_G, C3_SNAP_B, 0.96,
      C3_SHADOW_R, C3_SHADOW_G, C3_SHADOW_B, 0.95);
  end;

  { Forged-gold playhead diamond knob }
  KnobX := FTrackRect.X + FTrackRect.W * ProgressNorm;
  if FIsDraggingScrubber or (FHoveredControl = ocScrubber) then
  begin
    C3UIDrawDiamond(KnobX, FTrackRect.Y + FTrackRect.H * 0.5, 8.8 * BS,
      C3_GOLD_R, C3_GOLD_G, C3_GOLD_B, 0.30,
      C3_GOLD_R, C3_GOLD_G, C3_GOLD_B, 0.0);
    C3UIDrawDiamond(KnobX, FTrackRect.Y + FTrackRect.H * 0.5, 6.8 * BS,
      1.0, 0.95, 0.78, 1.0,
      C3_SHADOW_R, C3_SHADOW_G, C3_SHADOW_B, 0.98);
  end
  else
  begin
    C3UIDrawDiamond(KnobX, FTrackRect.Y + FTrackRect.H * 0.5, 5.8 * BS,
      C3_GOLD_R, C3_GOLD_G, C3_GOLD_B, 0.98,
      C3_SHADOW_R, C3_SHADOW_G, C3_SHADOW_B, 0.95);
  end;

  { Hover / Drag MM:SS tooltip floating above cursor }
  if FScrubberHoverActive or FIsDraggingScrubber then
  begin
    TipText := FormatOverlayTimeMMSS(FScrubberHoverNorm * EffectiveTotalTimeSec);
    TipH := Round(24.0 * BS);
    TipW := C3UIMeasureText(BtnFont, TipText) + Round(20.0 * BS);
    if TipW < Round(60.0 * BS) then TipW := Round(60.0 * BS);
    TipX := FTrackRect.X + FTrackRect.W * FScrubberHoverNorm - TipW * 0.5;
    if TipX < FBarRect.X + 4.0 then
      TipX := FBarRect.X + 4.0;
    if TipX + TipW > FBarRect.X + FBarRect.W - 4.0 then
      TipX := FBarRect.X + FBarRect.W - 4.0 - TipW;
    TipY := FBarRect.Y - TipH - Round(4.0 * BS);
    TipRect := MakeOverlayRect(TipX, TipY, TipW, TipH);
    C3UIDrawDarkOakPanel(TipRect, 0.97);
    C3UIDrawTextCentered(BtnFont, TipRect, TipText,
      C3_GOLD_R, C3_GOLD_G, C3_GOLD_B, 1.0, True);
  end;

  { Row 2: Transport buttons (Play/Pause, -30s, -10s, +10s, +30s) }
  if FState.IsPaused then
    PlayLabel := cLocPlay[GetPortUILang]
  else
    PlayLabel := cLocPause[GetPortUILang];
  C3UIDrawButton(FBtnRects[ocBtnPlayPause], PlayLabel, BtnFont,
    FHoveredControl = ocBtnPlayPause, FState.IsPaused, True, 1.0);
  C3UIDrawButton(FBtnRects[ocBtnBack30], '-30' + C3UILocalizeSecUnit, BtnFont,
    FHoveredControl = ocBtnBack30, False, False, 1.0);
  C3UIDrawButton(FBtnRects[ocBtnBack10], '-10' + C3UILocalizeSecUnit, BtnFont,
    FHoveredControl = ocBtnBack10, False, False, 1.0);
  C3UIDrawButton(FBtnRects[ocBtnFwd10], '+10' + C3UILocalizeSecUnit, BtnFont,
    FHoveredControl = ocBtnFwd10, False, False, 1.0);
  C3UIDrawButton(FBtnRects[ocBtnFwd30], '+30' + C3UILocalizeSecUnit, BtnFont,
    FHoveredControl = ocBtnFwd30, False, False, 1.0);

  { Bronze divider 1 }
  Div1X := (FBtnRects[ocBtnFwd30].X + FBtnRects[ocBtnFwd30].W + FBtnRects[ocBtnSpeed0].X) * 0.5;
  C3UIDrawVLine(Div1X, FBtnRects[ocBtnPlayPause].Y + 3.0,
    FBtnRects[ocBtnPlayPause].Y + FBtnRects[ocBtnPlayPause].H - 3.0,
    C3_BRONZE_R, C3_BRONZE_G, C3_BRONZE_B, 0.65);

  { Speed pill selector (0.5x..16x) }
  for I := 0 to OVERLAY_SPEED_COUNT - 1 do
  begin
    Ctrl := TOverlayControlId(Ord(ocBtnSpeed0) + I);
    IsHover := (FHoveredControl = Ctrl);
    IsActive := Abs(FState.SpeedMultiplier - OVERLAY_SPEED_PRESETS[I]) < 0.05;
    C3UIDrawButton(FBtnRects[Ctrl], SpeedLabels[I], BtnFont,
      IsHover, IsActive, False, 1.0);
  end;

  { Bronze divider 2 }
  Div2X := (FBtnRects[ocBtnSpeed5].X + FBtnRects[ocBtnSpeed5].W + FBtnRects[ocBtnSnapshot].X) * 0.5;
  C3UIDrawVLine(Div2X, FBtnRects[ocBtnPlayPause].Y + 3.0,
    FBtnRects[ocBtnPlayPause].Y + FBtnRects[ocBtnPlayPause].H - 3.0,
    C3_BRONZE_R, C3_BRONZE_G, C3_BRONZE_B, 0.65);

  { Manual snapshot button }
  C3UIDrawButton(FBtnRects[ocBtnSnapshot], cLocSnapshotBtn[GetPortUILang], BtnFont,
    FHoveredControl = ocBtnSnapshot, False, True, 1.0);

  { Snapshot counter badge on far right: e.g. "3 sn." }
  PadX := Round(14.0 * BS);
  SnapBadgeW := Round(56.0 * BS);
  SnapStr := AnsiString(IntToStr(FState.SnapshotCount)) + ' ' + cLocSnapShort[GetPortUILang];
  SnapBadgeRect := MakeOverlayRect(
    FBarRect.X + FBarRect.W - PadX - SnapBadgeW,
    FBtnRects[ocBtnSnapshot].Y + Round(2.0 * BS),
    SnapBadgeW,
    FBtnRects[ocBtnSnapshot].H - Round(4.0 * BS));
  C3UIDrawGradientRectV(SnapBadgeRect.X, SnapBadgeRect.Y, SnapBadgeRect.W, SnapBadgeRect.H,
    0.115, 0.086, 0.055, 0.94, 0.075, 0.055, 0.035, 0.94);
  if FState.SnapshotCount > 0 then
  begin
    C3UIDrawRectBorder(SnapBadgeRect.X, SnapBadgeRect.Y, SnapBadgeRect.W, SnapBadgeRect.H,
      C3_SNAP_R, C3_SNAP_G, C3_SNAP_B, 0.65);
    C3UIDrawTextCentered(BtnFont, SnapBadgeRect, SnapStr,
      C3_SNAP_R, C3_SNAP_G, C3_SNAP_B, 1.0, True);
  end
  else
  begin
    C3UIDrawRectBorder(SnapBadgeRect.X, SnapBadgeRect.Y, SnapBadgeRect.W, SnapBadgeRect.H,
      C3_BRONZE_DK_R, C3_BRONZE_DK_G, C3_BRONZE_DK_B, 0.70);
    C3UIDrawTextCentered(BtnFont, SnapBadgeRect, SnapStr,
      C3_MUTED_R, C3_MUTED_G, C3_MUTED_B, 1.0, True);
  end;

  { Fixed-width tabular time readout: "04:12 / 18:45" }
  CurTimeStr := FormatOverlayTimeMMSS(EffectiveCurrentTimeSec);
  TotTimeStr := FormatOverlayTimeMMSS(EffectiveTotalTimeSec);
  TimeAreaRect := MakeOverlayRect(
    FBtnRects[ocBtnSnapshot].X + FBtnRects[ocBtnSnapshot].W + Round(8.0 * BS),
    FBtnRects[ocBtnSnapshot].Y,
    SnapBadgeRect.X - (FBtnRects[ocBtnSnapshot].X + FBtnRects[ocBtnSnapshot].W + Round(18.0 * BS)),
    FBtnRects[ocBtnSnapshot].H);
  TextY := TimeAreaRect.Y + (TimeAreaRect.H - C3UILineHeight(BtnFont)) * 0.5 - 0.5;
  C3UIDrawTextRight(BtnFont, TimeAreaRect.X + TimeAreaRect.W, TextY,
    CurTimeStr + ' / ' + TotTimeStr, C3_TEXT_R, C3_TEXT_G, C3_TEXT_B, 1.0, True);
end;

procedure TReplayLiveOverlay.RenderSettingsPanel;
var
  I: Integer;
  Item: TPortSettingsOverlayItem;
  RowRect, ValRect, HeaderRect: TOverlayRect;
  IsRowHover, IsRowFocus, Docked: Boolean;
  TitleText, SaveLabel: AnsiString;
  LabelY: Single;
begin
  if not IsSettingsVisible then
    Exit;

  Docked := IsSettingsDocked;

  if not Docked then
    C3UIDrawFilledRect(0.0, 0.0, FViewportW, FViewportH, 0.04, 0.03, 0.02, 0.42);

  { Aged Cossacks 3 Parchment Panel }
  C3UIDrawParchmentPanel(FSettingsPanelRect, 1.0);

  { Dark smoked-oak inlaid header bar }
  HeaderRect := MakeOverlayRect(FSettingsPanelRect.X + 4.0, FSettingsPanelRect.Y + 4.0,
    FSettingsPanelRect.W - 8.0, 36.0);
  C3UIDrawGradientRectV(HeaderRect.X, HeaderRect.Y, HeaderRect.W, HeaderRect.H,
    0.165, 0.118, 0.075, 0.98, 0.095, 0.065, 0.038, 0.98);
  C3UIDrawHLine(HeaderRect.X, HeaderRect.X + HeaderRect.W, HeaderRect.Y + HeaderRect.H,
    C3_BRONZE_R, C3_BRONZE_G, C3_BRONZE_B, 0.95);
  C3UIDrawHLine(HeaderRect.X, HeaderRect.X + HeaderRect.W, HeaderRect.Y + HeaderRect.H + 1.0,
    C3_SUBGOLD_R, C3_SUBGOLD_G, C3_SUBGOLD_B, 0.55);

  TitleText := C3UILocalizePanelTitle;
  C3UIDrawTextCentered(C3UI_FONT_TITLE, HeaderRect, TitleText,
    C3_GOLD_R, C3_GOLD_G, C3_GOLD_B, 1.0, True);

  if not Docked then
    C3UIDrawButton(FSettingsCloseRect, '×', C3UI_FONT_BODY,
      FHoveredControl = ocSettingsClose, False, False, 1.0);

  for I := 0 to SETTING_ROW_COUNT - 1 do
  begin
    Item := GetSettingsItem(I);
    RowRect := FSettingsRowRects[I];
    IsRowHover := (FHoveredControl = TOverlayControlId(Ord(ocSettingsRow0) + I));
    IsRowFocus := (FSettingsFocusRow = I);

    if IsRowHover then
    begin
      C3UIDrawFilledRect(RowRect.X, RowRect.Y, RowRect.W, RowRect.H, 0.25, 0.16, 0.07, 0.16);
      C3UIDrawHLine(RowRect.X + 4.0, RowRect.X + RowRect.W - 4.0, RowRect.Y + RowRect.H - 1.0,
        C3_SUBGOLD_R, C3_SUBGOLD_G, C3_SUBGOLD_B, 0.65);
    end
    else if IsRowFocus then
      C3UIDrawFilledRect(RowRect.X, RowRect.Y, RowRect.W, RowRect.H, 0.25, 0.16, 0.07, 0.09)
    else if (I and 1) = 1 then
      C3UIDrawFilledRect(RowRect.X, RowRect.Y, RowRect.W, RowRect.H, 0.20, 0.13, 0.06, 0.05);

    LabelY := RowRect.Y + (RowRect.H - C3UILineHeight(C3UI_FONT_BODY)) * 0.5 - 0.5;
    C3UIDrawTextOnParchment(C3UI_FONT_BODY, RowRect.X + 8.0, LabelY,
      Item.LabelText, C3_INK_R, C3_INK_G, C3_INK_B, 1.0);

    ValRect := MakeOverlayRect(RowRect.X + RowRect.W - 106.0, RowRect.Y + 3.0, 100.0, 24.0);
    if (I <> SETTING_ROW_FPS_LIMIT) and (I <> SETTING_ROW_VSYNC) and
       (I <> SETTING_ROW_SNAPSHOT_INTERVAL) then
      C3UIDrawToggleSwitch(ValRect, Item.IsHighlighted, IsRowHover, 1.0)
    else
      C3UIDrawButton(ValRect, Item.ValueText, C3UI_FONT_SMALL, IsRowHover, False, False, 1.0);
  end;

  C3UIDrawOrnamentalDivider(FSettingsPanelRect.X + 16.0,
    FSettingsPanelRect.X + FSettingsPanelRect.W - 16.0,
    FSettingsSaveRect.Y - 10.0, 1.0);

  if Docked then SaveLabel := cLocSave[GetPortUILang] else SaveLabel := cLocSaveAndClose[GetPortUILang];
  C3UIDrawButton(FSettingsSaveRect, SaveLabel, C3UI_FONT_BODY,
    FHoveredControl = ocSettingsSave, False, True, 1.0);
end;

procedure TReplayLiveOverlay.RenderToast;
var
  Elapsed, Remaining: Int64;
  S, Alpha, ToastW, ToastH, ToastX, ToastY: Single;
  ToastRect: TOverlayRect;
begin
  if not HasActiveToast then
    Exit;

  Elapsed := GetMonotonicMs - FToastStartMs;
  Remaining := FToastDurationMs - Elapsed;
  if Remaining <= 0 then
    Exit;

  if Remaining < 400 then
    Alpha := Remaining / 400.0
  else
    Alpha := 1.0;

  S := FUIScale;
  if S < 1.0 then S := 1.0;
  ToastH := Round(30.0 * S);
  ToastW := C3UIMeasureText(C3UI_FONT_BODY, FToastText) + Round(36.0 * S);
  if ToastW < Round(160.0 * S) then
    ToastW := Round(160.0 * S);
  ToastX := Int((FViewportW - ToastW) * 0.5);
  if IsReplayBarActiveAndEnabled then
  begin
    if FState.ReplayCollapsed then
      ToastY := FCollapsedRect.Y - ToastH - Round(8.0 * S)
    else
      ToastY := FBarRect.Y - ToastH - Round(8.0 * S);
  end
  else
    ToastY := FViewportH - Round(68.0 * S);
  if ToastY < 16.0 then
    ToastY := 16.0;

  ToastRect := MakeOverlayRect(ToastX, ToastY, ToastW, ToastH);
  C3UIDrawDarkOakPanel(ToastRect, 0.94 * Alpha);
  C3UIDrawTextCentered(C3UI_FONT_BODY, ToastRect, FToastText,
    C3_GOLD_R, C3_GOLD_G, C3_GOLD_B, Alpha, True);
end;

{ Texts of the engine-drawn panels (XOverlayText): EN, RU, UK, PL; the
  other game languages get English. }
function OvlLang: TOvlLang;
begin
  case GetPortUILang of
    ulRu: Result := olRu;
    ulUk: Result := olUk;
    ulPl: Result := olPl;
  else
    Result := olEn;
  end;
end;

function OT(Id: TOvlText): AnsiString;
begin
  Result := OvlText(Id, OvlLang);
end;

function OTF(Id: TOvlText; const Args: array of const): AnsiString;
begin
  Result := OvlTextFmt(Id, OvlLang, Args);
end;

procedure TReplayLiveOverlay.RenderUpdateBanner;
var
  Snap: TUpdaterSnapshot;
  S, PadX, TextY, BarX, BarY, BarW, BarH, FillW, RightLimit, MaxTextW: Single;
  TitleText, RightText, BtnApplyLbl, BtnDismissLbl, VerStr: AnsiString;
  DownMB, TotMB: Double;
  TrackRect: TOverlayRect;
begin
  if not IsUpdateBannerShown(IsInstallWarnVisible, Snap) then
    Exit;

  S := FUIScale;
  if S < 1.0 then S := 1.0;
  PadX := Round(14.0 * S);

  C3UIDrawDarkOakPanel(FUpdateBannerRect, 0.96);
  C3UIDrawHLine(FUpdateBannerRect.X + 4.0, FUpdateBannerRect.X + FUpdateBannerRect.W - 4.0,
    FUpdateBannerRect.Y + 3.0, C3_SUBGOLD_R, C3_SUBGOLD_G, C3_SUBGOLD_B, 0.72);

  VerStr := Snap.LatestVersion;
  if (Length(VerStr) > 0) and ((VerStr[1] = 'v') or (VerStr[1] = 'V')) then
    Delete(VerStr, 1, 1);

  case Snap.State of
    usUpdateAvailable:
      begin
        TitleText := OTF(otUpdAvailable, [VerStr]);
        BtnApplyLbl := OT(otUpdApply);
        BtnDismissLbl := OT(otUpdLater);
        MaxTextW := (FUpdateBannerApplyRect.X - Round(10.0 * S)) - (FUpdateBannerRect.X + PadX);
        TitleText := TruncateOverlayTextUtf8(C3UI_FONT_BODY, TitleText, MaxTextW);
        TextY := FUpdateBannerRect.Y + (FUpdateBannerRect.H - C3UILineHeight(C3UI_FONT_BODY)) * 0.5 - 0.5;
        C3UIDrawText(C3UI_FONT_BODY, FUpdateBannerRect.X + PadX, TextY, TitleText,
          C3_GOLD_R, C3_GOLD_G, C3_GOLD_B, 1.0, True);

        C3UIDrawButton(FUpdateBannerApplyRect, BtnApplyLbl, C3UI_FONT_SMALL,
          FHoveredControl = ocUpdateBannerApply, False, True, 1.0);
        C3UIDrawButton(FUpdateBannerDismissRect, BtnDismissLbl, C3UI_FONT_SMALL,
          FHoveredControl = ocUpdateBannerDismiss, False, False, 1.0);
      end;

    usDownloading:
      begin
        TitleText := OTF(otUpdDownloading, [Snap.DownloadPercent]);

        TextY := FUpdateBannerRect.Y + Round(8.0 * S);
        C3UIDrawText(C3UI_FONT_BODY, FUpdateBannerRect.X + PadX, TextY, TitleText,
          C3_GOLD_R, C3_GOLD_G, C3_GOLD_B, 1.0, True);

        if Snap.BytesTotal > 0 then
        begin
          DownMB := Snap.BytesDownloaded / (1024.0 * 1024.0);
          TotMB := Snap.BytesTotal / (1024.0 * 1024.0);
          RightText := FormatOverlayFloat1(DownMB) + ' / ' + FormatOverlayFloat1(TotMB) +
            ' ' + C3UILocalizeMBUnit;
          C3UIDrawTextRight(C3UI_FONT_SMALL, FUpdateBannerRect.X + FUpdateBannerRect.W - PadX,
            TextY + Round(2.0 * S), RightText, C3_TEXT_R, C3_TEXT_G, C3_TEXT_B, 0.95, True);
        end;

        BarX := FUpdateBannerRect.X + PadX;
        BarW := FUpdateBannerRect.W - PadX * 2.0;
        BarH := Round(10.0 * S);
        BarY := FUpdateBannerRect.Y + FUpdateBannerRect.H - BarH - Round(10.0 * S);
        TrackRect := MakeOverlayRect(BarX, BarY, BarW, BarH);
        C3UIDrawFilledRect(TrackRect.X, TrackRect.Y, TrackRect.W, TrackRect.H,
          C3_TRACK_R, C3_TRACK_G, C3_TRACK_B, 0.98);
        C3UIDrawRectBorder(TrackRect.X, TrackRect.Y, TrackRect.W, TrackRect.H,
          C3_BRONZE_R, C3_BRONZE_G, C3_BRONZE_B, 0.85);
        FillW := (TrackRect.W - 2.0) * ClampDouble(Snap.DownloadPercent / 100.0, 0.0, 1.0);
        if FillW > 0.5 then
          C3UIDrawGradientRectV(TrackRect.X + 1.0, TrackRect.Y + 1.0, FillW, TrackRect.H - 2.0,
            C3_FILL_TOP_R, C3_FILL_TOP_G, C3_FILL_TOP_B, 0.98,
            C3_FILL_BOT_R, C3_FILL_BOT_G, C3_FILL_BOT_B, 0.98);
      end;

    usReadyToApply:
      begin
        TitleText := OT(otUpdApplying);
        C3UIDrawTextCentered(C3UI_FONT_BODY, FUpdateBannerRect, TitleText,
          C3_GOLD_R, C3_GOLD_G, C3_GOLD_B, 1.0, True);
      end;

    usError:
      begin
        TitleText := OTF(otUpdError, [Snap.ErrorText]);
        BtnDismissLbl := OT(otClose);
        RightLimit := FUpdateBannerDismissRect.X - Round(10.0 * S);
        MaxTextW := RightLimit - (FUpdateBannerRect.X + PadX);
        TitleText := TruncateOverlayTextUtf8(C3UI_FONT_SMALL, TitleText, MaxTextW);
        TextY := FUpdateBannerRect.Y + (FUpdateBannerRect.H - C3UILineHeight(C3UI_FONT_SMALL)) * 0.5 - 0.5;
        C3UIDrawText(C3UI_FONT_SMALL, FUpdateBannerRect.X + PadX, TextY, TitleText,
          0.95, 0.48, 0.40, 1.0, True);

        C3UIDrawButton(FUpdateBannerDismissRect, BtnDismissLbl, C3UI_FONT_SMALL,
          FHoveredControl = ocUpdateBannerDismiss, False, False, 1.0);
      end;
  end;
end;

procedure TReplayLiveOverlay.RenderInstallWarningOverlay;
var
  IsCrit: Boolean;
  S, PadX, CurY, ListY, ListH, RowH, PillW, PillH, TextX, MaxTextW: Single;
  HeaderRect, ListRect, PillRect: TOverlayRect;
  TitleText, SubText, FixLine1, FixLine2: AnsiString;
  BtnOpenLbl, BtnContLbl, BtnExitLbl: AnsiString;
  ItemName, StatusTag, Detail, RowLine, PillText, MoreLine: AnsiString;
  TotalIssues, ShownCount, MaxRows, Pass, I: Integer;
  PillBgR, PillBgG, PillBgB, PillBdR, PillBdG, PillBdB, PillTxtR, PillTxtG, PillTxtB: Single;
begin
  if not IsInstallWarnVisible then
    Exit;

  S := FUIScale;
  if S < 1.0 then S := 1.0;
  PadX := Round(22.0 * S);

  { Full-screen translucent dark backdrop rgba(8, 6, 4, 0.86) }
  C3UIDrawFilledRect(0.0, 0.0, FViewportW, FViewportH, 0.031, 0.024, 0.016, 0.86);

  { Centered Cossacks-styled forged-bronze dark smoked-oak modal panel }
  C3UIDrawDarkOakPanel(FInstallWarnRect, 0.98);

  { Crimson-bronze warning header bar }
  HeaderRect := MakeOverlayRect(FInstallWarnRect.X + 4.0, FInstallWarnRect.Y + 4.0,
    FInstallWarnRect.W - 8.0, Round(42.0 * S));
  C3UIDrawGradientRectV(HeaderRect.X, HeaderRect.Y, HeaderRect.W, HeaderRect.H,
    0.34, 0.13, 0.08, 0.96, 0.19, 0.08, 0.05, 0.96);
  C3UIDrawHLine(HeaderRect.X, HeaderRect.X + HeaderRect.W, HeaderRect.Y + HeaderRect.H,
    C3_BRONZE_R, C3_BRONZE_G, C3_BRONZE_B, 0.95);
  C3UIDrawHLine(HeaderRect.X, HeaderRect.X + HeaderRect.W, HeaderRect.Y + HeaderRect.H + 1.0,
    C3_SUBGOLD_R, C3_SUBGOLD_G, C3_SUBGOLD_B, 0.55);

  TitleText  := OT(otInstTitle);
  SubText    := OT(otInstSub);
  FixLine1   := OT(otInstFix1);
  FixLine2   := OT(otInstFix2);
  BtnOpenLbl := OT(otInstOpen);
  BtnContLbl := OT(otInstContinue);
  BtnExitLbl := OT(otInstExit);

  C3UIDrawTextCentered(C3UI_FONT_TITLE, HeaderRect, TitleText,
    C3_GOLD_R, C3_GOLD_G, C3_GOLD_B, 1.0, True);

  { Subtitle }
  CurY := HeaderRect.Y + HeaderRect.H + Round(14.0 * S);
  SubText := TruncateOverlayTextUtf8(C3UI_FONT_BODY, SubText, FInstallWarnRect.W - PadX * 2.0);
  C3UIDrawText(C3UI_FONT_BODY, FInstallWarnRect.X + PadX, CurY, SubText,
    C3_TEXT_R, C3_TEXT_G, C3_TEXT_B, 1.0, True);

  { Sunken issue list container }
  ListY := CurY + C3UILineHeight(C3UI_FONT_BODY) + Round(12.0 * S);
  ListH := (FInstallWarnOpenDirRect.Y - Round(66.0 * S)) - ListY;
  if ListH < Round(110.0 * S) then
    ListH := Round(110.0 * S);
  ListRect := MakeOverlayRect(FInstallWarnRect.X + PadX, ListY,
    FInstallWarnRect.W - PadX * 2.0, ListH);
  C3UIDrawFilledRect(ListRect.X, ListRect.Y, ListRect.W, ListRect.H,
    0.055, 0.039, 0.025, 0.94);
  C3UIDrawRectBorder(ListRect.X, ListRect.Y, ListRect.W, ListRect.H,
    C3_BRONZE_R, C3_BRONZE_G, C3_BRONZE_B, 0.80);

  RowH := Round(28.0 * S);
  MaxRows := Trunc((ListRect.H - Round(12.0 * S)) / RowH);
  if MaxRows < 1 then
    MaxRows := 1;
  PillW := Round(104.0 * S);
  PillH := Round(20.0 * S);

  TotalIssues := DiagGetInstallIssueCount;
  ShownCount := 0;
  CurY := ListRect.Y + Round(6.0 * S);

  { Pass 0: critical issues first; Pass 1: non-critical warnings if room remains }
  for Pass := 0 to 1 do
  begin
    for I := 0 to TotalIssues - 1 do
    begin
      if ShownCount >= MaxRows then
        Break;
      if not DiagGetInstallIssue(I, ItemName, StatusTag, Detail, IsCrit) then
        Continue;
      if (Pass = 0) and (not IsCrit) then
        Continue;
      if (Pass = 1) and IsCrit then
        Continue;

      if (ShownCount and 1) = 1 then
        C3UIDrawFilledRect(ListRect.X + 2.0, CurY, ListRect.W - 4.0, RowH - 1.0,
          0.16, 0.11, 0.06, 0.25);

      { Color-coded status pill }
      if AnsiCompareText(StatusTag, '32-BIT DLL') = 0 then
      begin
        PillBgR := 0.42; PillBgG := 0.24; PillBgB := 0.05;
        PillBdR := 0.92; PillBdG := 0.62; PillBdB := 0.20;
        PillTxtR := 1.00; PillTxtG := 0.84; PillTxtB := 0.45;
      end
      else if IsCrit then
      begin
        PillBgR := 0.42; PillBgG := 0.10; PillBgB := 0.08;
        PillBdR := 0.88; PillBdG := 0.32; PillBdB := 0.26;
        PillTxtR := 1.00; PillTxtG := 0.68; PillTxtB := 0.62;
      end
      else
      begin
        PillBgR := 0.24; PillBgG := 0.20; PillBgB := 0.11;
        PillBdR := 0.65; PillBdG := 0.54; PillBdB := 0.30;
        PillTxtR := 0.90; PillTxtG := 0.82; PillTxtB := 0.58;
      end;

      PillRect := MakeOverlayRect(ListRect.X + Round(8.0 * S),
        CurY + (RowH - PillH) * 0.5, PillW, PillH);
      C3UIDrawFilledRect(PillRect.X, PillRect.Y, PillRect.W, PillRect.H,
        PillBgR, PillBgG, PillBgB, 0.92);
      C3UIDrawRectBorder(PillRect.X, PillRect.Y, PillRect.W, PillRect.H,
        PillBdR, PillBdG, PillBdB, 0.90);
      PillText := '[' + StatusTag + ']';
      C3UIDrawTextCentered(C3UI_FONT_SMALL, PillRect, PillText,
        PillTxtR, PillTxtG, PillTxtB, 1.0, True);

      TextX := PillRect.X + PillRect.W + Round(10.0 * S);
      MaxTextW := (ListRect.X + ListRect.W - Round(10.0 * S)) - TextX;
      if Detail <> '' then
        RowLine := ItemName + '  -  ' + Detail
      else
        RowLine := ItemName;
      RowLine := TruncateOverlayTextUtf8(C3UI_FONT_SMALL, RowLine, MaxTextW);
      C3UIDrawText(C3UI_FONT_SMALL, TextX,
        CurY + (RowH - C3UILineHeight(C3UI_FONT_SMALL)) * 0.5 - 0.5,
        RowLine, C3_TEXT_R, C3_TEXT_G, C3_TEXT_B, 0.98, True);

      CurY := CurY + RowH;
      Inc(ShownCount);
    end;
  end;

  if TotalIssues > ShownCount then
  begin
    MoreLine := OTF(otInstMore, [TotalIssues - ShownCount]);
    C3UIDrawText(C3UI_FONT_SMALL, ListRect.X + Round(10.0 * S),
      ListRect.Y + ListRect.H - C3UILineHeight(C3UI_FONT_SMALL) - Round(4.0 * S),
      MoreLine, C3_MUTED_R + 0.12, C3_MUTED_G + 0.10, C3_MUTED_B + 0.08, 1.0, True);
  end;

  { Two-line fix instruction above bottom action buttons }
  CurY := ListRect.Y + ListRect.H + Round(12.0 * S);
  FixLine1 := TruncateOverlayTextUtf8(C3UI_FONT_BODY, FixLine1, FInstallWarnRect.W - PadX * 2.0);
  FixLine2 := TruncateOverlayTextUtf8(C3UI_FONT_SMALL, FixLine2, FInstallWarnRect.W - PadX * 2.0);
  C3UIDrawText(C3UI_FONT_BODY, FInstallWarnRect.X + PadX, CurY, FixLine1,
    C3_GOLD_R, C3_GOLD_G, C3_GOLD_B, 1.0, True);
  C3UIDrawText(C3UI_FONT_SMALL, FInstallWarnRect.X + PadX,
    CurY + C3UILineHeight(C3UI_FONT_BODY) + Round(4.0 * S), FixLine2,
    C3_MUTED_R + 0.18, C3_MUTED_G + 0.15, C3_MUTED_B + 0.12, 1.0, True);

  C3UIDrawOrnamentalDivider(FInstallWarnRect.X + PadX,
    FInstallWarnRect.X + FInstallWarnRect.W - PadX,
    FInstallWarnOpenDirRect.Y - Round(10.0 * S), 0.90);

  { Bottom interactive Cossacks-styled buttons }
  C3UIDrawButton(FInstallWarnOpenDirRect, BtnOpenLbl, C3UI_FONT_BODY,
    FHoveredControl = ocInstallWarnOpenDir, False, True, 1.0);
  C3UIDrawButton(FInstallWarnContinueRect, BtnContLbl, C3UI_FONT_BODY,
    FHoveredControl = ocInstallWarnContinue, False, False, 1.0);
  C3UIDrawButton(FInstallWarnExitRect, BtnExitLbl, C3UI_FONT_BODY,
    FHoveredControl = ocInstallWarnExit, False, False, 1.0);
end;

{ ============================================================================
  In-game error report (XErrorReport): a card in the top-right corner and a
  panel with the full text, so a player can screenshot or copy an error.
  The first error of a session opens the panel by itself; the game goes on.
  ============================================================================ }

function IfThenSingle(Cond: Boolean; A, B: Single): Single;
begin
  if Cond then Result := A else Result := B;
end;

function ErrSourceLabel(Source: TErrSource): AnsiString;
begin
  case Source of
    esScript:        Result := OT(otErrGame);
    esScriptCompile: Result := OT(otErrScriptCompile);
    esModCompile:    Result := OT(otErrModScript);
    esAssert:        Result := OT(otErrAssert);
    esEngine:        Result := OT(otErrEngine);
    esCrash:         Result := OT(otErrCrash);
  else
    Result := OT(otErrGame);
  end;
end;

{ The entry's one-line title in the game's language where it is ours to
  word (a stopped script); engine and assert titles are the engine's own
  English text, the Detail stays English for the developers. }
function ErrEntryTitle(const Entry: TErrEntry): AnsiString;
begin
  Result := Entry.Title;
  if (Entry.Source = esScript) and (Entry.Subject <> '') then
    Result := OTF(otErrScriptStopped, [Entry.Subject]);
end;

{ One or two plain sentences on what the error means, from the detail text. }
function ErrEntryExplain(const Entry: TErrEntry): AnsiString;
var
  D: AnsiString;

  function Has(const S: AnsiString): Boolean;
  begin
    Result := Pos(S, D) > 0;
  end;

begin
  Result := '';
  D := Entry.Detail;
  case Entry.Source of
    esScriptCompile, esModCompile:
      Exit;   { the header and the compiler's message say it all }
    esCrash:
      Exit;   { the header says it; the box shows where it crashed }
  end;
  if Has('nil object') or Has('vmErrNullPointer') then
    Result := OT(otExNil)
  else if Has('EAccessViolation') then
    Result := OT(otExAccess)
  else if Has('EDivByZero') or Has('EZeroDivide') or Has('vmErrDivByZero') then
    Result := OT(otExDivZero)
  else if Has('ERangeError') or Has('vmErrBoundsCheck') or Has('OutOfRange') then
    Result := OT(otExRange)
  else if Has('EStackOverflow') or Has('vmErrCallStackOverflow') or Has('vmErrStackOverflow') then
    Result := OT(otExStack)
  else if Has('vmErrInstructionLimit') then
    Result := OT(otExLimit)
  else if Has('EOutOfMemory') then
    Result := OT(otExMemory)
  else if Has('EInvalidOp') or Has('EOverflow') or Has('EUnderflow') then
    Result := OT(otExFloat)
  else if Has('EConvertError') then
    Result := OT(otExConvert)
  else if Has('EInvalidPointer') then
    Result := OT(otExPointer);
end;

{ Splits Text into lines no wider than MaxW (words, then characters for very
  long words). Stops after MaxLines and marks the last line with '...'. }
function ErrWrapText(FontId: Integer; const Text: AnsiString; MaxW: Single;
  MaxLines: Integer; var Lines: TStringList): Boolean;
var
  Paras: TStringList;
  P, Idx, NextIdx: Integer;
  Para, Word_, Cur, Cand: AnsiString;

  function Full: Boolean;
  begin
    Result := Lines.Count >= MaxLines;
  end;

  procedure Emit(const S: AnsiString);
  begin
    if not Full then
      Lines.Add(S);
  end;

  procedure AddWord(const W: AnsiString);
  var
    Piece: AnsiString;
  begin
    if Cur = '' then Cand := W else Cand := Cur + ' ' + W;
    if C3UIMeasureText(FontId, Cand) <= MaxW then
    begin
      Cur := Cand;
      Exit;
    end;
    if Cur <> '' then
    begin
      Emit(Cur);
      Cur := '';
    end;
    if C3UIMeasureText(FontId, W) <= MaxW then
    begin
      Cur := W;
      Exit;
    end;
    { a word wider than the line: break it by characters }
    Piece := '';
    Idx := 1;
    while Idx <= Length(W) do
    begin
      NextIdx := Idx;
      DecodeUtf8Next(W, NextIdx);
      if NextIdx <= Idx then NextIdx := Idx + 1;
      Cand := Piece + Copy(W, Idx, NextIdx - Idx);
      if (Piece <> '') and (C3UIMeasureText(FontId, Cand) > MaxW) then
      begin
        Emit(Piece);
        Piece := Copy(W, Idx, NextIdx - Idx);
      end
      else
        Piece := Cand;
      Idx := NextIdx;
    end;
    Cur := Piece;
  end;

begin
  Lines.Clear;
  Result := False;
  Paras := TStringList.Create;
  try
    Paras.Text := StringReplace(Text, #9, '  ', [rfReplaceAll]);
    for P := 0 to Paras.Count - 1 do
    begin
      if Full then
      begin
        Result := True;
        Break;
      end;
      Para := Paras[P];
      Cur := '';
      { keep the indent of indented lines (stack frames) }
      while (Para <> '') and (Para[1] = ' ') do
      begin
        Cur := Cur + ' ';
        Delete(Para, 1, 1);
      end;
      while Para <> '' do
      begin
        Idx := Pos(' ', Para);
        if Idx = 0 then
        begin
          Word_ := Para;
          Para := '';
        end
        else
        begin
          Word_ := Copy(Para, 1, Idx - 1);
          Delete(Para, 1, Idx);
        end;
        if Word_ <> '' then
          AddWord(Word_);
      end;
      Emit(Cur);
    end;
    if (not Result) and Full and (Lines.Count >= MaxLines) then
      Result := P < Paras.Count - 1;
  finally
    Paras.Free;
  end;
  if Result and (Lines.Count > 0) then
    Lines[Lines.Count - 1] := TruncateOverlayTextUtf8(FontId, Lines[Lines.Count - 1] + ' ...', MaxW);
end;

procedure ErrCopyTextToClipboard(const Utf8Text: AnsiString);
var
  WLen: Integer;
  H: HGLOBAL;
  P: Pointer;
begin
  if Utf8Text = '' then
    Exit;
  WLen := MultiByteToWideChar(CP_UTF8, 0, PAnsiChar(Utf8Text), Length(Utf8Text), nil, 0);
  if WLen <= 0 then
    Exit;
  if not OpenClipboard(0) then
    Exit;
  try
    EmptyClipboard;
    H := GlobalAlloc(GMEM_MOVEABLE, (WLen + 1) * SizeOf(WideChar));
    if H = 0 then
      Exit;
    P := GlobalLock(H);
    if P = nil then
    begin
      GlobalFree(H);
      Exit;
    end;
    MultiByteToWideChar(CP_UTF8, 0, PAnsiChar(Utf8Text), Length(Utf8Text), PWideChar(P), WLen);
    PWideChar(P)[WLen] := #0;
    GlobalUnlock(H);
    if SetClipboardData(CF_UNICODETEXT, H) = 0 then
      GlobalFree(H);
  finally
    CloseClipboard;
  end;
end;

{ Saves the current frame (with the error panel on it) as
  logs\screenshot_<time>.png and returns 'logs\<name>', or '' on failure.
  Call after everything is drawn, before the buffers swap. }
function ErrSaveScreenshot(W, H: Integer): AnsiString;
const
  GL_PIXEL_PACK_BUFFER = $88EB;
  GL_PIXEL_PACK_BUFFER_BINDING = $88ED;
  PngSig: array[0..7] of Byte = (137, 80, 78, 71, 13, 10, 26, 10);
var
  Pix, Raw, Zip: array of Byte;
  ZipLen: Cardinal;
  Row, X, Src, Dst: Integer;
  PackBuf: GLint;
  FS: TFileStream;
  Name: AnsiString;

  procedure PutBE(V: Cardinal);
  var
    B: array[0..3] of Byte;
  begin
    B[0] := V shr 24; B[1] := (V shr 16) and $FF; B[2] := (V shr 8) and $FF; B[3] := V and $FF;
    FS.WriteBuffer(B, 4);
  end;

  procedure Chunk(const Kind: AnsiString; Data: PByte; Len: Cardinal);
  var
    C: Cardinal;
  begin
    PutBE(Len);
    FS.WriteBuffer(Kind[1], 4);
    if Len > 0 then
      FS.WriteBuffer(Data^, Len);
    C := crc32(0, nil, 0);
    C := crc32(C, PByte(@Kind[1]), 4);
    if Len > 0 then
      C := crc32(C, Data, Len);
    PutBE(C);
  end;

var
  Hdr: array[0..12] of Byte;
begin
  Result := '';
  if (W <= 0) or (H <= 0) or not Assigned(GGL.glReadPixels) then
    Exit;
  try
    SetLength(Pix, W * H * 4);
    PackBuf := 0;
    if Assigned(GGL.glGetIntegerv) and Assigned(GGL.glBindBuffer) then
    begin
      GGL.glGetIntegerv(GL_PIXEL_PACK_BUFFER_BINDING, @PackBuf);
      if PackBuf <> 0 then
        GGL.glBindBuffer(GL_PIXEL_PACK_BUFFER, 0);
    end;
    GGL.glReadPixels(0, 0, W, H, GL_RGBA, GL_UNSIGNED_BYTE, @Pix[0]);
    if PackBuf <> 0 then
      GGL.glBindBuffer(GL_PIXEL_PACK_BUFFER, PackBuf);

    { PNG rows: top first, each with filter byte 0, RGB }
    SetLength(Raw, H * (1 + W * 3));
    Dst := 0;
    for Row := H - 1 downto 0 do
    begin
      Raw[Dst] := 0;
      Inc(Dst);
      Src := Row * W * 4;
      for X := 0 to W - 1 do
      begin
        Raw[Dst] := Pix[Src];
        Raw[Dst + 1] := Pix[Src + 1];
        Raw[Dst + 2] := Pix[Src + 2];
        Inc(Dst, 3);
        Inc(Src, 4);
      end;
    end;
    Pix := nil;
    ZipLen := Length(Raw) + Length(Raw) div 100 + 64;
    SetLength(Zip, ZipLen);
    if compress2(@Zip[0], ZipLen, Raw, Length(Raw), 6) <> 0 then
      Exit;
    Raw := nil;

    ForceDirectories(ErrLogDir);
    Name := 'screenshot_' + AnsiString(FormatDateTime('yyyymmdd_hhnnss', Now)) + '.png';
    FS := TFileStream.Create(string(IncludeTrailingPathDelimiter(ErrLogDir) + Name), fmCreate);
    try
      FS.WriteBuffer(PngSig, 8);
      Hdr[0] := W shr 24; Hdr[1] := (W shr 16) and $FF; Hdr[2] := (W shr 8) and $FF; Hdr[3] := W and $FF;
      Hdr[4] := H shr 24; Hdr[5] := (H shr 16) and $FF; Hdr[6] := (H shr 8) and $FF; Hdr[7] := H and $FF;
      Hdr[8] := 8;    { bit depth }
      Hdr[9] := 2;    { RGB }
      Hdr[10] := 0; Hdr[11] := 0; Hdr[12] := 0;
      Chunk('IHDR', @Hdr[0], 13);
      Chunk('IDAT', @Zip[0], ZipLen);
      Chunk('IEND', nil, 0);
    finally
      FS.Free;
    end;
    Result := 'logs\' + Name;
  except
    Result := '';
  end;
end;

procedure ErrOpenLogFolder;
var
  LogPath: AnsiString;
  Params: UnicodeString;
begin
  LogPath := ErrLogFilePath;
  if (LogPath <> '') and FileExists(LogPath) then
  begin
    Params := '/select,"' + UnicodeString(LogPath) + '"';
    ShellExecuteW(0, 'open', 'explorer.exe', PWideChar(Params), nil, SW_SHOWNORMAL);
  end
  else
  begin
    ForceDirectories(ErrLogDir);
    ShellExecuteW(0, 'open', PWideChar(UnicodeString(ErrLogDir)), nil, nil, SW_SHOWNORMAL);
  end;
end;

procedure TReplayLiveOverlay.UpdateErrState;
var
  N: Integer;
begin
  N := ErrEntryCount;
  if N <= 0 then
  begin
    FErrExpanded := False;
    Exit;
  end;
  if not FErrAutoShown then
  begin
    { the first error of the session opens the panel by itself }
    FErrAutoShown := True;
    FErrExpanded := True;
    FErrIndex := 0;
  end;
  if FErrIndex >= N then
    FErrIndex := N - 1;
  if FErrIndex < 0 then
    FErrIndex := 0;
end;

function TReplayLiveOverlay.IsErrCardVisible: Boolean;
var
  N: Integer;
begin
  N := ErrEntryCount;
  Result := (N > 0) and (not FErrExpanded) and (N > FErrHiddenCount) and
    (not IsInstallWarnVisible);
end;

function TReplayLiveOverlay.IsErrPanelVisible: Boolean;
begin
  Result := FErrExpanded and (ErrEntryCount > 0) and (not IsInstallWarnVisible);
end;

procedure TReplayLiveOverlay.LayoutErrCard;
var
  S, W, H, Gap, X, Y, CloseW: Single;
begin
  S := FUIScale;
  if S < 1.0 then S := 1.0;
  CloseW := Round(24.0 * S);
  W := Round(16.0 * S) + C3UIMeasureText(C3UI_FONT_BODY, ErrCardText) + Round(8.0 * S) + CloseW;
  Gap := Round(6.0 * S);
  if FFpsPillShown then
  begin
    { same row and height as the FPS pill, on its inner side }
    H := FFpsPillRect.H;
    Y := FFpsPillRect.Y;
    if FFpsPillRect.X + FFpsPillRect.W * 0.5 > FViewportW * 0.5 then
      X := FFpsPillRect.X - Gap - W
    else
      X := FFpsPillRect.X + FFpsPillRect.W + Gap;
  end
  else
  begin
    H := Round(28.0 * S);
    Y := Round(44.0 * S);
    X := FViewportW - W - Round(14.0 * S);
  end;
  if X < 8.0 then X := 8.0;
  FErrCardRect := MakeOverlayRect(X, Y, W, H);
  FErrCardCloseRect := MakeOverlayRect(X + W - CloseW - Round(2.0 * S), Y, CloseW, H);
end;

{ The card's one line: how many different errors this session. }
function TReplayLiveOverlay.ErrCardText: AnsiString;
begin
  Result := OTF(otErrCount, [ErrEntryCount]);
end;

{ Lays out the panel for Entry and returns its wrapped text pieces. }
procedure TReplayLiveOverlay.LayoutErrPanel(const Title, Explain, Detail: AnsiString; HasDump: Boolean;
  TitleLines, ExplainLines, DetailLines: TStringList);
var
  S, W, H, PadX, InnerW, BtnH, BtnGap, BtnY, ShotW, CopyW, DirW, CloseW, RowW, RowX, NavS: Single;
  MaxDetail: Integer;
begin
  S := FUIScale;
  if S < 1.0 then S := 1.0;
  PadX := Round(20.0 * S);
  W := Round(840.0 * S);
  if W > FViewportW - 32.0 then W := FViewportW - 32.0;
  InnerW := W - PadX * 2.0;

  if Title <> '' then
    ErrWrapText(C3UI_FONT_BODY, Title, InnerW, 2, TitleLines)
  else
    TitleLines.Clear;
  if Explain <> '' then
    ErrWrapText(C3UI_FONT_SMALL, Explain, InnerW, 3, ExplainLines)
  else
    ExplainLines.Clear;
  MaxDetail := Trunc((FViewportH * 0.85 - Round(250.0 * S)) / C3UILineHeight(C3UI_FONT_SMALL));
  if MaxDetail > 18 then MaxDetail := 18;
  if MaxDetail < 3 then MaxDetail := 3;
  if (Detail <> '') and (Detail <> Title) then
    ErrWrapText(C3UI_FONT_SMALL, Detail, InnerW - Round(16.0 * S), MaxDetail, DetailLines)
  else
    DetailLines.Clear;

  BtnH := Round(32.0 * S);
  H := Round(42.0 * S) + Round(14.0 * S) +
    TitleLines.Count * C3UILineHeight(C3UI_FONT_BODY) + Round(6.0 * S) +
    C3UILineHeight(C3UI_FONT_SMALL) + Round(10.0 * S);
  if ExplainLines.Count > 0 then
    H := H + ExplainLines.Count * C3UILineHeight(C3UI_FONT_SMALL) + Round(8.0 * S);
  if DetailLines.Count > 0 then
    H := H + DetailLines.Count * C3UILineHeight(C3UI_FONT_SMALL) + Round(16.0 * S) + Round(10.0 * S);
  H := H + C3UILineHeight(C3UI_FONT_SMALL) * 2.0 + Round(14.0 * S) + BtnH + Round(18.0 * S);
  if HasDump then
    H := H + C3UILineHeight(C3UI_FONT_SMALL);

  FErrPanelRect := MakeOverlayRect(Int((FViewportW - W) * 0.5), Int((FViewportH - H) * 0.42), W, H);
  if FErrPanelRect.Y < 8.0 then FErrPanelRect.Y := 8.0;

  NavS := Round(26.0 * S);
  FErrNextRect := MakeOverlayRect(FErrPanelRect.X + W - Round(12.0 * S) - NavS,
    FErrPanelRect.Y + Round(12.0 * S), NavS, NavS);
  FErrPrevRect := MakeOverlayRect(FErrNextRect.X - Round(64.0 * S) - NavS, FErrNextRect.Y, NavS, NavS);

  BtnGap := Round(10.0 * S);
  ShotW := Round(170.0 * S);
  CopyW := Round(190.0 * S);
  DirW := Round(180.0 * S);
  CloseW := Round(160.0 * S);
  RowW := ShotW + CopyW + DirW + CloseW + BtnGap * 3.0;
  if RowW > InnerW then
  begin
    CopyW := Int((InnerW - BtnGap * 3.0) / 4.0);
    ShotW := CopyW;
    DirW := CopyW;
    CloseW := CopyW;
    RowW := CopyW * 4.0 + BtnGap * 3.0;
  end;
  RowX := FErrPanelRect.X + W - PadX - RowW;
  BtnY := FErrPanelRect.Y + H - BtnH - Round(16.0 * S);
  FErrShotRect := MakeOverlayRect(RowX, BtnY, ShotW, BtnH);
  RowX := RowX + ShotW + BtnGap;
  FErrCopyRect := MakeOverlayRect(RowX, BtnY, CopyW, BtnH);
  FErrOpenDirRect := MakeOverlayRect(RowX + CopyW + BtnGap, BtnY, DirW, BtnH);
  FErrCloseRect := MakeOverlayRect(RowX + CopyW + DirW + BtnGap * 2.0, BtnY, CloseW, BtnH);
end;

function TReplayLiveOverlay.HitTestErr(X, Y: Integer): TOverlayControlId;
begin
  Result := ocNone;
  if IsErrPanelVisible then
  begin
    if not PtInOverlayRect(FErrPanelRect, X, Y) then
      Exit;
    if PtInOverlayRect(FErrShotRect, X, Y) then Result := ocErrShot
    else if PtInOverlayRect(FErrCopyRect, X, Y) then Result := ocErrCopy
    else if PtInOverlayRect(FErrOpenDirRect, X, Y) then Result := ocErrOpenDir
    else if PtInOverlayRect(FErrCloseRect, X, Y) then Result := ocErrClose
    else if (ErrEntryCount > 1) and PtInOverlayRect(FErrPrevRect, X, Y) then Result := ocErrPrev
    else if (ErrEntryCount > 1) and PtInOverlayRect(FErrNextRect, X, Y) then Result := ocErrNext
    else Result := ocErrPanel;
  end
  else if IsErrCardVisible then
  begin
    LayoutErrCard;
    if PtInOverlayRect(FErrCardCloseRect, X, Y) then Result := ocErrCardClose
    else if PtInOverlayRect(FErrCardRect, X, Y) then Result := ocErrCard;
  end;
end;

procedure TReplayLiveOverlay.ErrClick(Hit: TOverlayControlId);
var
  Entry: TErrEntry;
  N: Integer;
begin
  N := ErrEntryCount;
  case Hit of
    ocErrCard:
      begin
        FErrExpanded := True;
        FErrIndex := N - 1;
      end;
    ocErrCardClose:
      FErrHiddenCount := N;
    ocErrClose:
      FErrExpanded := False;
    ocErrPrev:
      if N > 0 then FErrIndex := (FErrIndex + N - 1) mod N;
    ocErrNext:
      if N > 0 then FErrIndex := (FErrIndex + 1) mod N;
    ocErrCopy:
      if ErrGetEntry(FErrIndex, Entry) then
      begin
        ErrCopyTextToClipboard(ErrEntryReportText(Entry));
        FErrCopiedMs := GetTickCount64;
      end;
    ocErrOpenDir:
      ErrOpenLogFolder;
    ocErrShot:
      FErrShotPending := True;   { taken at the end of this frame, panel included }
  end;
end;

procedure TReplayLiveOverlay.RenderErrorReport;
var
  Entry: TErrEntry;
  S, PadX, CurY, LineH, X0: Single;
  N, I: Integer;
  HeaderRect, BoxRect, TextRect: TOverlayRect;
  TitleLines, ExplainLines, DetailLines: TStringList;
  Line1, Line2, Meta, CopyLbl, LogPath: AnsiString;
begin
  UpdateErrState;
  N := ErrEntryCount;
  if N <= 0 then
    Exit;
  S := FUIScale;
  if S < 1.0 then S := 1.0;

  if IsErrCardVisible then
  begin
    LayoutErrCard;
    C3UIDrawDarkOakPanel(FErrCardRect, 0.96);
    C3UIDrawFilledRect(FErrCardRect.X + 3.0, FErrCardRect.Y + 3.0, Round(4.0 * S),
      FErrCardRect.H - 6.0, 0.80, 0.18, 0.14, 0.95);
    C3UIDrawText(C3UI_FONT_BODY, FErrCardRect.X + Round(14.0 * S),
      FErrCardRect.Y + (FErrCardRect.H - C3UILineHeight(C3UI_FONT_BODY)) * 0.5 - 0.5,
      ErrCardText, 1.0, 0.62, 0.50, 1.0, True);
    if FHoveredControl = ocErrCardClose then
      C3UIDrawFilledRect(FErrCardCloseRect.X, FErrCardCloseRect.Y + 3.0, FErrCardCloseRect.W,
        FErrCardCloseRect.H - 6.0, 1.0, 1.0, 1.0, 0.12);
    C3UIDrawTextCentered(C3UI_FONT_BODY, FErrCardCloseRect, '×',
      C3_TEXT_R, C3_TEXT_G, C3_TEXT_B, 0.9, True);
    if FHoveredControl = ocErrCard then
      C3UIDrawRectBorder(FErrCardRect.X, FErrCardRect.Y, FErrCardRect.W, FErrCardRect.H,
        C3_GOLD_R, C3_GOLD_G, C3_GOLD_B, 0.8);
    Exit;
  end;

  if not IsErrPanelVisible then
    Exit;
  if not ErrGetEntry(FErrIndex, Entry) then
    Exit;

  TitleLines := TStringList.Create;
  ExplainLines := TStringList.Create;
  DetailLines := TStringList.Create;
  try
    { compile errors: the header and the explanation already say it all }
    if Entry.Source in [esScriptCompile, esModCompile, esCrash] then
      Line1 := ''
    else
      Line1 := ErrEntryTitle(Entry);
    LayoutErrPanel(Line1, ErrEntryExplain(Entry), Entry.Detail, Entry.DumpPath <> '',
      TitleLines, ExplainLines, DetailLines);
    PadX := Round(20.0 * S);

    C3UIDrawFilledRect(FErrPanelRect.X + 6.0, FErrPanelRect.Y + 8.0, FErrPanelRect.W,
      FErrPanelRect.H, 0.0, 0.0, 0.0, 0.35);
    C3UIDrawDarkOakPanel(FErrPanelRect, 0.98);

    HeaderRect := MakeOverlayRect(FErrPanelRect.X + 4.0, FErrPanelRect.Y + 4.0,
      FErrPanelRect.W - 8.0, Round(42.0 * S));
    C3UIDrawGradientRectV(HeaderRect.X, HeaderRect.Y, HeaderRect.W, HeaderRect.H,
      0.40, 0.11, 0.08, 0.97, 0.22, 0.06, 0.05, 0.97);
    C3UIDrawHLine(HeaderRect.X, HeaderRect.X + HeaderRect.W, HeaderRect.Y + HeaderRect.H,
      C3_BRONZE_R, C3_BRONZE_G, C3_BRONZE_B, 0.95);
    C3UIDrawText(C3UI_FONT_TITLE, HeaderRect.X + PadX - 4.0,
      HeaderRect.Y + (HeaderRect.H - C3UILineHeight(C3UI_FONT_TITLE)) * 0.5,
      ErrSourceLabel(Entry.Source), C3_GOLD_R, C3_GOLD_G, C3_GOLD_B, 1.0, True);

    if N > 1 then
    begin
      C3UIDrawArrowTriangle(FErrPrevRect.X + FErrPrevRect.W * 0.5, FErrPrevRect.Y + FErrPrevRect.H * 0.5,
        Round(7.0 * S), C3UI_ARROW_LEFT, C3_GOLD_R, C3_GOLD_G, C3_GOLD_B,
        IfThenSingle(FHoveredControl = ocErrPrev, 1.0, 0.7));
      C3UIDrawArrowTriangle(FErrNextRect.X + FErrNextRect.W * 0.5, FErrNextRect.Y + FErrNextRect.H * 0.5,
        Round(7.0 * S), C3UI_ARROW_RIGHT, C3_GOLD_R, C3_GOLD_G, C3_GOLD_B,
        IfThenSingle(FHoveredControl = ocErrNext, 1.0, 0.7));
      TextRect := MakeOverlayRect(FErrPrevRect.X + FErrPrevRect.W, FErrPrevRect.Y,
        FErrNextRect.X - FErrPrevRect.X - FErrPrevRect.W, FErrPrevRect.H);
      C3UIDrawTextCentered(C3UI_FONT_SMALL, TextRect,
        AnsiString(IntToStr(FErrIndex + 1)) + ' / ' + AnsiString(IntToStr(N)),
        C3_TEXT_R, C3_TEXT_G, C3_TEXT_B, 1.0, True);
    end;

    CurY := HeaderRect.Y + HeaderRect.H + Round(14.0 * S);
    LineH := C3UILineHeight(C3UI_FONT_BODY);
    for I := 0 to TitleLines.Count - 1 do
    begin
      C3UIDrawText(C3UI_FONT_BODY, FErrPanelRect.X + PadX, CurY, TitleLines[I],
        1.0, 0.86, 0.62, 1.0, True);
      CurY := CurY + LineH;
    end;
    CurY := CurY + Round(6.0 * S);

    Meta := OTF(otErrMeta, [Entry.Count, FormatDateTime('hh:nn:ss', Entry.FirstTime),
      FormatDateTime('hh:nn:ss', Entry.LastTime), cOpenCossacks3Version]);
    C3UIDrawText(C3UI_FONT_SMALL, FErrPanelRect.X + PadX, CurY,
      TruncateOverlayTextUtf8(C3UI_FONT_SMALL, Meta, FErrPanelRect.W - PadX * 2.0),
      C3_MUTED_R + 0.14, C3_MUTED_G + 0.12, C3_MUTED_B + 0.10, 1.0, True);
    LineH := C3UILineHeight(C3UI_FONT_SMALL);
    CurY := CurY + LineH + Round(10.0 * S);

    if ExplainLines.Count > 0 then
    begin
      for I := 0 to ExplainLines.Count - 1 do
      begin
        C3UIDrawText(C3UI_FONT_SMALL, FErrPanelRect.X + PadX, CurY, ExplainLines[I],
          C3_TEXT_R, C3_TEXT_G, C3_TEXT_B, 1.0, True);
        CurY := CurY + LineH;
      end;
      CurY := CurY + Round(8.0 * S);
    end;

    if DetailLines.Count > 0 then
    begin
      BoxRect := MakeOverlayRect(FErrPanelRect.X + PadX, CurY, FErrPanelRect.W - PadX * 2.0,
        DetailLines.Count * LineH + Round(16.0 * S));
      C3UIDrawFilledRect(BoxRect.X, BoxRect.Y, BoxRect.W, BoxRect.H, 0.055, 0.039, 0.025, 0.94);
      C3UIDrawRectBorder(BoxRect.X, BoxRect.Y, BoxRect.W, BoxRect.H,
        C3_BRONZE_R, C3_BRONZE_G, C3_BRONZE_B, 0.80);
      CurY := BoxRect.Y + Round(8.0 * S);
      for I := 0 to DetailLines.Count - 1 do
      begin
        C3UIDrawText(C3UI_FONT_SMALL, BoxRect.X + Round(8.0 * S), CurY, DetailLines[I],
          C3_TEXT_R, C3_TEXT_G, C3_TEXT_B, 0.95, False);
        CurY := CurY + LineH;
      end;
      CurY := BoxRect.Y + BoxRect.H + Round(10.0 * S);
    end;

    if Entry.ReportPath <> '' then
      LogPath := Entry.ReportPath
    else
      LogPath := ErrLogFilePath;
    if LogPath <> '' then
    begin
      LogPath := 'logs\' + AnsiString(ExtractFileName(string(LogPath)));
      if Entry.ReportPath <> '' then
        Line1 := OTF(otFileReport, [LogPath])
      else
        Line1 := OTF(otFileLog, [LogPath]);
      C3UIDrawText(C3UI_FONT_SMALL, FErrPanelRect.X + PadX, CurY,
        TruncateOverlayTextUtf8(C3UI_FONT_SMALL, Line1, FErrPanelRect.W - PadX * 2.0),
        C3_MUTED_R + 0.14, C3_MUTED_G + 0.12, C3_MUTED_B + 0.10, 1.0, True);
    end;
    CurY := CurY + LineH;
    if Entry.DumpPath <> '' then
    begin
      Line2 := 'logs\' + AnsiString(ExtractFileName(string(Entry.DumpPath)));
      Line1 := OTF(otFileDump, [Line2]);
      C3UIDrawText(C3UI_FONT_SMALL, FErrPanelRect.X + PadX, CurY,
        TruncateOverlayTextUtf8(C3UI_FONT_SMALL, Line1, FErrPanelRect.W - PadX * 2.0),
        C3_MUTED_R + 0.14, C3_MUTED_G + 0.12, C3_MUTED_B + 0.10, 1.0, True);
      CurY := CurY + LineH;
    end;
    if Entry.DumpPath <> '' then
      Line2 := OT(otSendTwoFiles)
    else
      Line2 := OT(otSendOneFile);
    if Entry.Source <> esCrash then
      Line2 := OT(otGameRuns) + Line2;
    C3UIDrawText(C3UI_FONT_SMALL, FErrPanelRect.X + PadX, CurY,
      TruncateOverlayTextUtf8(C3UI_FONT_SMALL, Line2, FErrPanelRect.W - PadX * 2.0),
      C3_TEXT_R, C3_TEXT_G, C3_TEXT_B, 1.0, True);

    if (FErrCopiedMs <> 0) and (GetTickCount64 - FErrCopiedMs < 1500) then
      CopyLbl := OT(otCopied)
    else
      CopyLbl := OT(otCopyText);
    if (FErrShotMs <> 0) and (GetTickCount64 - FErrShotMs < 1500) then
      Line1 := OT(otSaved)
    else
      Line1 := OT(otScreenshot);
    C3UIDrawButton(FErrShotRect, Line1, C3UI_FONT_SMALL, FHoveredControl = ocErrShot, False, False, 1.0);
    C3UIDrawButton(FErrCopyRect, CopyLbl, C3UI_FONT_SMALL, FHoveredControl = ocErrCopy, False, True, 1.0);
    Line1 := OT(otLogsFolder);
    C3UIDrawButton(FErrOpenDirRect, Line1, C3UI_FONT_SMALL, FHoveredControl = ocErrOpenDir, False, False, 1.0);
    Line1 := OT(otCloseEsc);
    C3UIDrawButton(FErrCloseRect, Line1, C3UI_FONT_SMALL, FHoveredControl = ocErrClose, False, False, 1.0);
  finally
    TitleLines.Free;
    ExplainLines.Free;
    DetailLines.Free;
  end;
end;

procedure TReplayLiveOverlay.Render(ViewportW, ViewportH: Integer);
var
  NeedDraw: Boolean;
  ShotName: AnsiString;
  UpdSnap: TUpdaterSnapshot;
begin
  if (ViewportW <= 0) or (ViewportH <= 0) then
    Exit;

  FViewportW := ViewportW;
  FViewportH := ViewportH;
  EnsureLayout(ViewportW, ViewportH);

  NeedDraw := IsReplayBarActiveAndEnabled or
              (EffectiveFpsMode <> OVERLAY_FPS_OFF) or
              IsFrameTimeBreakdownActive or
              ScriptPerfIsCapturing or
              IsSettingsVisible or
              HasActiveToast or
              IsInstallWarnVisible or
              IsUpdateBannerShown(IsInstallWarnVisible, UpdSnap) or
              (ErrEntryCount > 0);
  if not NeedDraw then
    Exit;

  if not C3UIBegin2D(ViewportW, ViewportH) then
    Exit;
  try
    RenderFpsBadge;
    RenderReplayBar;
    RenderToast;
    RenderSettingsPanel;
    RenderUpdateBanner;
    RenderErrorReport;
    RenderInstallWarningOverlay;
    if FErrShotPending then
    begin
      FErrShotPending := False;
      ShotName := ErrSaveScreenshot(ViewportW, ViewportH);
      FErrShotMs := GetTickCount64;
      if ShotName <> '' then
        ShowToast(OTF(otShotSaved, [ShotName]), 3.0)
      else
        ShowToast(OT(otShotFailed), 3.0);
    end;
  finally
    C3UIEnd2D;
  end;
end;

{ ============================================================================
  Built-in Deterministic Self-Test (Win64, no OpenGL context required)
  ============================================================================ }

var
  GSelfTestSeekCalls: Integer = 0;
  GSelfTestLastSeekNorm: Double = -1.0;
  GSelfTestLastSeekTick: Integer = -1;
  GSelfTestStepCalls: Integer = 0;
  GSelfTestLastStepSec: Double = 0.0;
  GSelfTestPauseCalls: Integer = 0;
  GSelfTestSpeedCalls: Integer = 0;
  GSelfTestLastSpeed: Double = 0.0;
  GSelfTestSnapCalls: Integer = 0;
  GSelfTestCollapseCalls: Integer = 0;
  GSelfTestLastCollapsed: Boolean = False;
  GSelfTestSaveCalls: Integer = 0;
  GSelfTestSavedSettings: TPortSettingsView;

procedure SelfTestOnSeek(TargetNorm: Double; TargetTick: Integer);
begin
  Inc(GSelfTestSeekCalls);
  GSelfTestLastSeekNorm := TargetNorm;
  GSelfTestLastSeekTick := TargetTick;
end;

procedure SelfTestOnStep(DeltaSeconds: Double);
begin
  Inc(GSelfTestStepCalls);
  GSelfTestLastStepSec := DeltaSeconds;
end;

procedure SelfTestOnPause;
begin
  Inc(GSelfTestPauseCalls);
end;

procedure SelfTestOnSpeed(SpeedMultiplier: Double);
begin
  Inc(GSelfTestSpeedCalls);
  GSelfTestLastSpeed := SpeedMultiplier;
end;

procedure SelfTestOnSnap;
begin
  Inc(GSelfTestSnapCalls);
end;

procedure SelfTestOnCollapsed(Collapsed: Boolean);
begin
  Inc(GSelfTestCollapseCalls);
  GSelfTestLastCollapsed := Collapsed;
end;

procedure SelfTestOnSave(const Settings: TPortSettingsView);
begin
  Inc(GSelfTestSaveCalls);
  GSelfTestSavedSettings := Settings;
end;

function RunReplayLiveOverlaySelfTest: Boolean;
var
  Ov: TReplayLiveOverlay;
  St: TReplayOverlayState;
  Cb: TReplayOverlayCallbacks;
  R: TOverlayRect;
  W0, W1, W8: Single;
  Idx: Integer;
  CP: Word;
  MidX, MidY: Integer;
  SavedLang, ParsedLang, L: TPortUILang;
  GI, QMarkIdx: Integer;
  PS: PPortSettings;
  SavedReplayMod, SavedFpsMod, SavedBreakdown: Boolean;
begin
  Result := False;
  SavedLang := GetPortUILang;
  PS := GetPortSettings;
  SavedReplayMod := BuiltinModIsEnabled(bmReplayScrubber);
  SavedFpsMod := BuiltinModIsEnabled(bmFpsHud);
  if PS <> nil then SavedBreakdown := PS^.ShowFrameTimeBreakdown else SavedBreakdown := False;
  BuiltinModSetEnabled(bmReplayScrubber, True);
  BuiltinModSetEnabled(bmFpsHud, True);
  if PS <> nil then PS^.ShowFrameTimeBreakdown := False;
  GSelfTestSeekCalls := 0;
  GSelfTestLastSeekNorm := -1.0;
  GSelfTestLastSeekTick := -1;
  GSelfTestStepCalls := 0;
  GSelfTestLastStepSec := 0.0;
  GSelfTestPauseCalls := 0;
  GSelfTestSpeedCalls := 0;
  GSelfTestLastSpeed := 0.0;
  GSelfTestSnapCalls := 0;
  GSelfTestCollapseCalls := 0;
  GSelfTestLastCollapsed := False;
  GSelfTestSaveCalls := 0;

  Ov := TReplayLiveOverlay.Create;
  try
    Ov.SetViewportSize(1920, 1080);

    { 1. Verify UTF-8 decoding (Cyrillic + Latin-1 + Latin Extended-A) & tabular fixed-width digits }
    Idx := 1;
    CP := DecodeUtf8Next(cLocPanelTitle[ulRu], Idx);
    if CP <> $041D then Exit; { Cyrillic capital N }
    Idx := 1;
    CP := DecodeUtf8Next('•', Idx);
    if CP <> $2022 then Exit;
    Idx := 1;
    CP := DecodeUtf8Next('Ł', Idx);
    if CP <> $0141 then Exit; { Polish capital L with stroke }
    Idx := 1;
    CP := DecodeUtf8Next('Ğ', Idx);
    if CP <> $011E then Exit; { Turkish capital G with breve }
    Idx := 1;
    CP := DecodeUtf8Next('Ґ', Idx);
    if CP <> $0490 then Exit; { Ukrainian capital Ghe with upturn }

    W0 := C3UIMeasureText(C3UI_FONT_BODY, '0000');
    W1 := C3UIMeasureText(C3UI_FONT_BODY, '1111');
    W8 := C3UIMeasureText(C3UI_FONT_BODY, '8888');
    if (W0 <= 0.0) or (Abs(W0 - W1) > 0.01) or (Abs(W0 - W8) > 0.01) then Exit;

    { Verify every 11-locale glyph is packed in the font atlas (no fallback to '?') }
    QMarkIdx := GFonts[C3UI_FONT_BODY].AsciiMap[Ord('?')];
    for L := Low(TPortUILang) to High(TPortUILang) do
    begin
      if not TryParsePortUILangFromPath('.\data\locale\' + PortUILangToCode(L) + '\table.lng', ParsedLang) then Exit;
      if ParsedLang <> L then Exit;
      SetPortUILang(L);
      if C3UILocalizePanelTitle = '' then Exit;
      if cLocFrameTimeHud[L] = '' then Exit;
      Idx := 1;
      while Idx <= Length(cLocFrameTimeHud[L]) do
      begin
        CP := DecodeUtf8Next(cLocFrameTimeHud[L], Idx);
        if CP = 0 then Break;
        GI := LookupGlyphIndex(GFonts[C3UI_FONT_BODY], CP);
        if (GI < 0) or ((CP <> Ord('?')) and (GI = QMarkIdx)) then Exit;
      end;
      Idx := 1;
      while Idx <= Length(cLocPanelTitle[L]) do
      begin
        CP := DecodeUtf8Next(cLocPanelTitle[L], Idx);
        if CP = 0 then Break;
        GI := LookupGlyphIndex(GFonts[C3UI_FONT_BODY], CP);
        if (GI < 0) or ((CP <> Ord('?')) and (GI = QMarkIdx)) then Exit;
      end;
    end;
    SetPortUILang(ulEn);
    if C3UILocalizePanelTitle <> 'Win64 Port Settings' then Exit;

    if FormatOverlayTimeMMSS(252.0) <> '04:12' then Exit;
    if FormatOverlayTimeMMSS(3665.0) <> '1:01:05' then Exit;
    if FormatOverlayFloat1(6.94) <> '6.9' then Exit;

    { 2. Configure replay state & callbacks }
    St := DefaultReplayOverlayState;
    St.ReplayActive := True;
    St.ShowReplayBar := True;
    St.FpsOverlayMode := OVERLAY_FPS_FULL;
    St.ShowFpsOverlay := True;
    St.FpsOverlayCorner := OVERLAY_CORNER_TOP_RIGHT;
    St.CurrentTick := 2400;
    St.TotalTicks := 12000;
    St.TicksPerSecond := 20.0;
    St.SpeedMultiplier := 1.0;
    Ov.SetState(St);
    Ov.SetSnapshotPositions([0.1, 0.25, 0.5, 0.75]);
    Ov.SetPerfMetrics(144.0, 6.9, 612, True);

    Cb := EmptyReplayOverlayCallbacks;
    Cb.OnSeek := SelfTestOnSeek;
    Cb.OnStepSeconds := SelfTestOnStep;
    Cb.OnTogglePause := SelfTestOnPause;
    Cb.OnSetSpeed := SelfTestOnSpeed;
    Cb.OnRequestSnapshot := SelfTestOnSnap;
    Cb.OnToggleCollapsed := SelfTestOnCollapsed;
    Cb.OnSaveSettings := SelfTestOnSave;
    Ov.SetCallbacks(Cb);

    { 3. Test scrubber click + drag + release }
    R := Ov.GetControlRect(ocScrubber);
    if R.W < 100.0 then Exit;
    MidX := Round(R.X + R.W * 0.5);
    MidY := Round(R.Y + R.H * 0.5);
    if not Ov.HandleMouseDown(MidX, MidY, OVERLAY_MOUSE_LEFT) then Exit;
    if not Ov.IsDraggingScrubber then Exit;
    if not Ov.HandleMouseMove(Round(R.X + R.W * 0.75), MidY) then Exit;
    if not Ov.HandleMouseUp(Round(R.X + R.W * 0.75), MidY, OVERLAY_MOUSE_LEFT) then Exit;
    if Ov.IsDraggingScrubber then Exit;
    if (GSelfTestSeekCalls <> 1) or (Abs(GSelfTestLastSeekNorm - 0.75) > 0.02) then Exit;

    { 4. Test transport, speed, manual snapshot & collapse toggle buttons }
    R := Ov.GetControlRect(ocBtnPlayPause);
    if not Ov.HandleMouseDown(Round(R.X + 4), Round(R.Y + 4), OVERLAY_MOUSE_LEFT) then Exit;
    if (GSelfTestPauseCalls <> 1) or (not Ov.GetState.IsPaused) then Exit;

    R := Ov.GetControlRect(ocBtnBack30);
    if not Ov.HandleMouseDown(Round(R.X + 4), Round(R.Y + 4), OVERLAY_MOUSE_LEFT) then Exit;
    if (GSelfTestStepCalls <> 1) or (Abs(GSelfTestLastStepSec + 30.0) > 0.01) then Exit;

    R := Ov.GetControlRect(ocBtnFwd10);
    if not Ov.HandleMouseDown(Round(R.X + 4), Round(R.Y + 4), OVERLAY_MOUSE_LEFT) then Exit;
    if (GSelfTestStepCalls <> 2) or (Abs(GSelfTestLastStepSec - 10.0) > 0.01) then Exit;

    R := Ov.GetControlRect(ocBtnSpeed3); { 4x }
    if not Ov.HandleMouseDown(Round(R.X + 4), Round(R.Y + 4), OVERLAY_MOUSE_LEFT) then Exit;
    if (GSelfTestSpeedCalls <> 1) or (Abs(GSelfTestLastSpeed - 4.0) > 0.01) then Exit;

    R := Ov.GetControlRect(ocBtnSnapshot);
    if not Ov.HandleMouseDown(Round(R.X + 4), Round(R.Y + 4), OVERLAY_MOUSE_LEFT) then Exit;
    if GSelfTestSnapCalls <> 1 then Exit;

    { Collapse & expand }
    R := Ov.GetControlRect(ocBtnCollapse);
    if not Ov.HandleMouseDown(Round(R.X + 4), Round(R.Y + 4), OVERLAY_MOUSE_LEFT) then Exit;
    if (not Ov.GetState.ReplayCollapsed) or (GSelfTestCollapseCalls <> 1) or (not GSelfTestLastCollapsed) then Exit;
    R := Ov.GetControlRect(ocBtnCollapse);
    if not Ov.HandleMouseDown(Round(R.X + 10), Round(R.Y + 10), OVERLAY_MOUSE_LEFT) then Exit;
    if Ov.GetState.ReplayCollapsed or (GSelfTestCollapseCalls <> 2) or GSelfTestLastCollapsed then Exit;

    { 5. Click outside replay bar must NOT be consumed }
    if Ov.HandleMouseDown(20, 20, OVERLAY_MOUSE_LEFT) then Exit;

    { 6. Test F11 4-state FPS + Frame-Time Breakdown cycle: Full(2) -> Breakdown -> Off(0) -> Simple(1) }
    if not Ov.HandleKeyDown(OVERLAY_VK_F11, False, False) then Exit;
    if (PS <> nil) and (not PS^.ShowFrameTimeBreakdown) then Exit;
    if not Ov.HandleKeyDown(OVERLAY_VK_F11, False, False) then Exit;
    if Ov.GetState.FpsOverlayMode <> OVERLAY_FPS_OFF then Exit;
    if (PS <> nil) and PS^.ShowFrameTimeBreakdown then Exit;
    if not Ov.HandleKeyDown(OVERLAY_VK_F11, False, False) then Exit;
    if Ov.GetState.FpsOverlayMode <> OVERLAY_FPS_SIMPLE then Exit;

    { 6b. Test BuiltinMod gating for bmReplayScrubber and bmFpsHud }
    BuiltinModSetEnabled(bmReplayScrubber, False);
    R := Ov.GetControlRect(ocBtnPlayPause);
    if Ov.HandleMouseDown(Round(R.X + 4), Round(R.Y + 4), OVERLAY_MOUSE_LEFT) then Exit;
    BuiltinModSetEnabled(bmReplayScrubber, True);

    BuiltinModSetEnabled(bmFpsHud, False);
    if Ov.EffectiveFpsMode <> OVERLAY_FPS_OFF then Exit;
    if Ov.IsFrameTimeBreakdownActive then Exit;
    if Ov.HandleKeyDown(OVERLAY_VK_F11, False, False) then Exit;
    BuiltinModSetEnabled(bmFpsHud, True);

    { 7. Verify Render() safely no-ops without an active OpenGL context (with stage timings populated) }
    gFrameStageTimings.CullMs := 0.4;
    gFrameStageTimings.ShadowMs := 0.8;
    gFrameStageTimings.MainMs := 1.1;
    gFrameStageTimings.TerrainMs := 0.3;
    gFrameStageTimings.PostMs := 0.5;
    gFrameStageTimings.GuiMs := 0.2;
    gFrameStageTimings.TotalMs := 3.3;
    if PS <> nil then PS^.ShowFrameTimeBreakdown := True;
    Ov.Render(1920, 1080);

    { 8. Verify 1440p & 4K scaling + non-overlapping spacious button layout }
    Ov.SetViewportSize(2560, 1440);
    R := Ov.GetControlRect(ocBtnPlayPause);
    if R.W < 85.0 then Exit; { 1.33x scaled from 68px base }
    if R.X + R.W >= Ov.GetControlRect(ocBtnBack30).X then Exit;
    if Ov.GetControlRect(ocBtnFwd30).X + Ov.GetControlRect(ocBtnFwd30).W >=
       Ov.GetControlRect(ocBtnSpeed0).X then Exit;
    if Ov.GetControlRect(ocBtnSpeed5).X + Ov.GetControlRect(ocBtnSpeed5).W >=
       Ov.GetControlRect(ocBtnSnapshot).X then Exit;
    if not Ov.HandleMouseDown(Round(R.X + 8), Round(R.Y + 8), OVERLAY_MOUSE_LEFT) then Exit;
    if GSelfTestPauseCalls <> 2 then Exit;

    Ov.SetViewportSize(3840, 2160);
    if Ov.GetControlRect(ocBtnPlayPause).W < 98.0 then Exit; { 1.5x scaled }

    Result := True;
  finally
    BuiltinModSetEnabled(bmReplayScrubber, SavedReplayMod);
    BuiltinModSetEnabled(bmFpsHud, SavedFpsMod);
    if PS <> nil then PS^.ShowFrameTimeBreakdown := SavedBreakdown;
    SetPortUILang(SavedLang);
    Ov.Free;
  end;
end;

{$ELSE}
{ ============================================================================
  WIN32 / NON-WIN64 CLEAN NO-OP STUB (Delphi 7.1 compatible, 0 warnings)
  ============================================================================ }

function MeasureOverlayTextWidth(const Text: AnsiString; Scale: Single): Single;
begin
  if (Text = '') or (Scale <= 0.0) then
    Result := 0.0
  else
    Result := Length(Text) * 7.5 * Scale;
end;

function C3UIBegin2D(ViewportW, ViewportH: Integer): Boolean;
begin
  Result := (ViewportW < 0) and (ViewportH < 0);
end;

procedure C3UIEnd2D; begin end;
procedure C3UIDrawFilledRect(X, Y, W, H, R, G, B, A: Single); begin if X+Y+W+H+R+G+B+A < -1e30 then Exit; end;
procedure C3UIDrawGradientRectV(X, Y, W, H, TopR, TopG, TopB, TopA, BotR, BotG, BotB, BotA: Single);
begin if X+Y+W+H+TopR+TopG+TopB+TopA+BotR+BotG+BotB+BotA < -1e30 then Exit; end;
procedure C3UIDrawRectBorder(X, Y, W, H, R, G, B, A: Single); begin if X+Y+W+H+R+G+B+A < -1e30 then Exit; end;
procedure C3UIDrawHLine(X1, X2, Y, R, G, B, A: Single); begin if X1+X2+Y+R+G+B+A < -1e30 then Exit; end;
procedure C3UIDrawVLine(X, Y1, Y2, R, G, B, A: Single); begin if X+Y1+Y2+R+G+B+A < -1e30 then Exit; end;
procedure C3UIDrawBevelFrame(const Rect: TOverlayRect; OuterBevel, GoldHairline, CornerAccents: Boolean; Alpha: Single);
begin if (Rect.W < 0) and OuterBevel and GoldHairline and CornerAccents and (Alpha < 0) then Exit; end;
procedure C3UIDrawParchmentPanel(const Rect: TOverlayRect; Alpha: Single);
begin if (Rect.W < 0) and (Alpha < 0) then Exit; end;
procedure C3UIDrawDarkOakPanel(const Rect: TOverlayRect; Alpha: Single);
begin if (Rect.W < 0) and (Alpha < 0) then Exit; end;
procedure C3UIDrawButton(const Rect: TOverlayRect; const Caption: AnsiString; FontId: Integer;
  IsHover, IsActive: Boolean; IsPrimary: Boolean; Alpha: Single);
begin if (Rect.W < 0) and (Caption <> '') and (FontId < 0) and IsHover and IsActive and IsPrimary and (Alpha < 0) then Exit; end;
procedure C3UIDrawToggleSwitch(const Rect: TOverlayRect; Checked, IsHover: Boolean; Alpha: Single);
begin if (Rect.W < 0) and Checked and IsHover and (Alpha < 0) then Exit; end;
procedure C3UIDrawSelectorBox(const Rect: TOverlayRect; const ValueText: AnsiString;
  IsHoverLeft, IsHoverRight, IsHoverBody: Boolean; Alpha: Single);
begin if (Rect.W < 0) and (ValueText <> '') and IsHoverLeft and IsHoverRight and IsHoverBody and (Alpha < 0) then Exit; end;
procedure C3UIDrawArrowTriangle(CX, CY, Size: Single; Dir: Integer; R, G, B, A: Single);
begin if (CX+CY+Size+R+G+B+A < -1e30) and (Dir < 0) then Exit; end;
procedure C3UIDrawDiamond(CX, CY, Radius: Single; FillR, FillG, FillB, FillA, OutR, OutG, OutB, OutA: Single);
begin if CX+CY+Radius+FillR+FillG+FillB+FillA+OutR+OutG+OutB+OutA < -1e30 then Exit; end;
procedure C3UIDrawOrnamentalDivider(X1, X2, Y: Single; Alpha: Single);
begin if X1+X2+Y+Alpha < -1e30 then Exit; end;
function C3UIMeasureText(FontId: Integer; const Text: AnsiString): Single;
begin if FontId < 0 then Result := 0 else Result := Length(Text) * 7.5; end;
function C3UILineHeight(FontId: Integer): Single;
begin if FontId = C3UI_FONT_TITLE then Result := 20.0 else Result := 15.0; end;
function C3UIGetDigitWidth(FontId: Integer): Single;
begin if FontId = C3UI_FONT_TITLE then Result := 10.0 else Result := 8.0; end;
procedure C3UIDrawText(FontId: Integer; X, Y: Single; const Text: AnsiString; R, G, B, A: Single; Shadow: Boolean);
begin if (FontId < 0) and (X+Y+R+G+B+A < -1e30) and (Text <> '') and Shadow then Exit; end;
procedure C3UIDrawTextRight(FontId: Integer; RightX, Y: Single; const Text: AnsiString; R, G, B, A: Single; Shadow: Boolean);
begin if (FontId < 0) and (RightX+Y+R+G+B+A < -1e30) and (Text <> '') and Shadow then Exit; end;
procedure C3UIDrawTextCentered(FontId: Integer; const Rect: TOverlayRect; const Text: AnsiString; R, G, B, A: Single; Shadow: Boolean);
begin if (FontId < 0) and (Rect.W+R+G+B+A < -1e30) and (Text <> '') and Shadow then Exit; end;
procedure C3UIDrawTextOnParchment(FontId: Integer; X, Y: Single; const Text: AnsiString; R, G, B, A: Single);
begin if (FontId < 0) and (X+Y+R+G+B+A < -1e30) and (Text <> '') then Exit; end;

constructor TReplayLiveOverlay.Create;
begin
  inherited Create;
  FViewportW := 1280;
  FViewportH := 720;
  FUseExternalSettingsPanel := False;
  ResetDefaults;
end;

destructor TReplayLiveOverlay.Destroy;
begin
  inherited Destroy;
end;

procedure TReplayLiveOverlay.ResetDefaults;
begin
  FState := DefaultReplayOverlayState;
  FSettings := DefaultPortSettingsView;
  FCallbacks := EmptyReplayOverlayCallbacks;
  FMouseX := -1;
  FMouseY := -1;
  FHoveredControl := ocNone;
  FIsDraggingScrubber := False;
  FDragNorm := 0.0;
  FScrubberHoverActive := False;
  FScrubberHoverNorm := 0.0;
  FSettingsFocusRow := 0;
  FToastText := '';
  FToastStartMs := 0;
  FToastDurationMs := 0;
  FInstallWarnDismissed := False;
  FSmoothFps := 60.0;
  FSmoothFrameMs := 16.6;
  FDisplayFps := 60;
  FDisplayFrameMs := 16.6;
  FDisplayMemMB := 0;
  FLastHudUpdateMs := 0;
  FHasPerfSample := False;
end;

procedure TReplayLiveOverlay.SetState(const AState: TReplayOverlayState); begin FState := AState; end;
function TReplayLiveOverlay.GetState: TReplayOverlayState; begin Result := FState; end;
procedure TReplayLiveOverlay.SetSettings(const ASettings: TPortSettingsView); begin FSettings := ASettings; end;
function TReplayLiveOverlay.GetSettings: TPortSettingsView; begin Result := FSettings; end;
procedure TReplayLiveOverlay.SetCallbacks(const ACallbacks: TReplayOverlayCallbacks); begin FCallbacks := ACallbacks; end;
procedure TReplayLiveOverlay.SetViewportSize(ViewportW, ViewportH: Integer); begin FViewportW := ViewportW; FViewportH := ViewportH; end;
procedure TReplayLiveOverlay.SetReplayActive(Active: Boolean); begin FState.ReplayActive := Active; end;
procedure TReplayLiveOverlay.SetShowReplayBar(Show: Boolean); begin FState.ShowReplayBar := Show; end;
procedure TReplayLiveOverlay.SetReplayCollapsed(Collapsed: Boolean); begin FState.ReplayCollapsed := Collapsed; end;
procedure TReplayLiveOverlay.SetShowFpsOverlay(Show: Boolean); begin FState.ShowFpsOverlay := Show; end;
procedure TReplayLiveOverlay.SetFpsOverlayMode(Mode: Integer); begin FState.FpsOverlayMode := Mode; end;
procedure TReplayLiveOverlay.SetFpsOverlayCorner(Corner: Integer); begin FState.FpsOverlayCorner := Corner; end;
procedure TReplayLiveOverlay.SetShowSettingsPanel(Show: Boolean); begin FState.ShowSettingsPanel := Show; end;
procedure TReplayLiveOverlay.SetNativeSettingsOpen(Visible: Boolean; PanelRightX, PanelTopY, PanelHeight: Integer);
begin
  FState.NativeSettingsOpen := Visible;
  FState.NativeSettingsAnchorX := PanelRightX;
  FState.NativeSettingsAnchorY := PanelTopY;
  FState.NativeSettingsAnchorH := PanelHeight;
end;
procedure TReplayLiveOverlay.SetUseExternalSettingsPanel(UseExternal: Boolean); begin FUseExternalSettingsPanel := UseExternal; end;
procedure TReplayLiveOverlay.SetPerfMetrics(Fps, FrameTimeMs: Double; MemoryMB: Integer; Jit64Active: Boolean);
begin
  FState.Fps := Fps; FState.FrameTimeMs := FrameTimeMs; FState.MemoryMB := MemoryMB; FState.Jit64Active := Jit64Active;
end;
procedure TReplayLiveOverlay.SetSnapshotPositions(const Positions: array of Double);
var I, N: Integer;
begin
  N := Length(Positions);
  SetLength(FState.SnapshotPositions, N);
  for I := 0 to N - 1 do FState.SnapshotPositions[I] := Positions[I];
  FState.SnapshotCount := N;
end;
procedure TReplayLiveOverlay.TriggerManualSnapshot; begin end;
function TReplayLiveOverlay.GetSettingsItem(RowIndex: Integer): TPortSettingsOverlayItem;
begin Result.Id := RowIndex; Result.LabelText := ''; Result.ValueText := ''; Result.IsHighlighted := False; end;
function TReplayLiveOverlay.HandleMouseMove(X, Y: Integer): Boolean; begin FMouseX := X; FMouseY := Y; Result := False; end;
function TReplayLiveOverlay.HandleMouseDown(X, Y: Integer; Button: Integer): Boolean;
begin FMouseX := X; FMouseY := Y; Result := (Button < -999); end;
function TReplayLiveOverlay.HandleMouseUp(X, Y: Integer; Button: Integer): Boolean;
begin FMouseX := X; FMouseY := Y; Result := (Button < -999); end;
function TReplayLiveOverlay.HandleKeyDown(Key: Word; ShiftCtrl, ShiftShift: Boolean): Boolean;
begin Result := (Key = $FFFF) and ShiftCtrl and ShiftShift; end;
procedure TReplayLiveOverlay.Render(ViewportW, ViewportH: Integer); begin FViewportW := ViewportW; FViewportH := ViewportH; end;
procedure TReplayLiveOverlay.ShowToast(const Msg: AnsiString; DurationSec: Double);
begin FToastText := Msg; FToastDurationMs := Round(DurationSec * 1000.0); end;
function TReplayLiveOverlay.HasActiveToast: Boolean; begin Result := False; end;
function TReplayLiveOverlay.ActiveToastText: AnsiString; begin Result := ''; end;
function TReplayLiveOverlay.GetControlRect(ControlId: TOverlayControlId): TOverlayRect;
begin FillChar(Result, SizeOf(Result), 0); if ControlId = ocNone then Result.W := 0; end;

function RunReplayLiveOverlaySelfTest: Boolean;
var Ov: TReplayLiveOverlay;
begin
  Ov := TReplayLiveOverlay.Create;
  try
    Ov.Render(1280, 720);
    Result := (FormatOverlayTimeMMSS(252.0) = '04:12');
  finally
    Ov.Free;
  end;
end;

{$ENDIF}

initialization

finalization
  FreeReplayLiveOverlay;

end.
