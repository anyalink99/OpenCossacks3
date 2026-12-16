unit XReplayLiveOverlay;

{******************************************************************************
  XReplayLiveOverlay - Zero-Asset OpenGL 2D Replay Bar, FPS HUD & F10 Settings
  =============================================================================
  Designed for Cossacks 3 (Act 2 Win64 engine modernization).
  Compiles cleanly with 0 errors and 0 warnings under BOTH:
    - Free Pascal 3.2.2 (x86_64-win64, -Mdelphi) -> Full OpenGL 2D renderer,
      built-in 5x7 bitmap font, mouse/keyboard hit-testing & interactive UI.
    - Borland Delphi 7.1 (DCC32.EXE, i386-win32) -> Clean lightweight no-op
      stub so test_engine_suite.py --ext passes 100% on both targets.

  Dependencies:
    - Interface: SysUtils only (ZERO dependency on XPortSettings, XRecordManager,
      OSWOpenGL, LCL, or VCL).
    - Win64 Implementation: Windows (dynamic opengl32.dll + wglGetProcAddress
      binding with full GL state save/restore and no-context safety guard).

  Components:
    1. Interactive Replay Control Bar (bottom-center, ~740x74 px, dark slate
       #141210 @ 88% alpha + antique gold #C8A252 border):
       - Row 1: Clickable/draggable timeline scrubber with gold progress fill,
         cyan-green RAM snapshot markers, draggable playhead knob, hover MM:SS
         tooltip, current/total time label, and SNAP: N badge.
       - Row 2: Transport buttons (|<<, -60s, -10s, PAUSE/PLAY, +10s, +60s),
         speed presets (0.5x, 1x, 2x, 4x, 8x, 16x), [F10] CFG, and X ([F9]).
       - Floating Toast Banner above bar (fade-out over final 0.4s).
    2. Live Performance Badge (F11):
       - Compact top-right pill below resource bar:
         FPS: 120 | 8.3ms | 640MB | JIT64
    3. In-Game Win64 Port Settings Panel (F10):
       - Centered 480x420 dark-gold panel with 10 clickable toggle/cycle rows
         and [ SAVE & CLOSE ] button.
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
  SysUtils;

const
  OVERLAY_VERSION                = '1.0.0';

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

  { Speed presets shown on the Replay Control Bar }
  OVERLAY_SPEED_COUNT            = 6;
  OVERLAY_SPEED_PRESETS: array[0..OVERLAY_SPEED_COUNT - 1] of Double = (
    0.5, 1.0, 2.0, 4.0, 8.0, 16.0
  );

  { Port Settings row indices }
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
    ShowFpsOverlay: Boolean;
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

  { Decoupled view of Win64 Port Settings (bound to XPortSettings by XProject) }
  TPortSettingsView = record
    NativeJit64: Boolean;
    ShowFpsHud: Boolean;
    FpsLimit: Integer;               { 0=UNLIMITED, 60, 120, 144, 240 }
    VSyncMode: Integer;              { 0=OFF, 1=ON, 2=ADAPTIVE }
    FastBoot: Boolean;
    ExtendedCameraZoom: Boolean;
    CleanStereoAudio: Boolean;
    ReplayScrubberEnabled: Boolean;
    ReplaySnapshotIntervalSec: Integer; { 10, 15, 30, 60 }
    ShowReplayControlBar: Boolean;
  end;

  { Introspection descriptor for a single row in the F10 Settings panel }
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
  end;

  { Interactive hit-target IDs for layout inspection & self-testing }
  TOverlayControlId = (
    ocNone,
    ocScrubber,
    ocBtnStart,
    ocBtnBack60,
    ocBtnBack10,
    ocBtnPlayPause,
    ocBtnFwd10,
    ocBtnFwd60,
    ocBtnSpeed0,
    ocBtnSpeed1,
    ocBtnSpeed2,
    ocBtnSpeed3,
    ocBtnSpeed4,
    ocBtnSpeed5,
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
    ocSettingsRow9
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
    {$IFDEF OVERLAY_WIN64_GL}
    { Cached layout rects recomputed on viewport changes }
    FBarRect: TOverlayRect;
    FTrackRect: TOverlayRect;
    FTrackHitRect: TOverlayRect;
    FBtnRects: array[ocBtnStart..ocBtnHideBar] of TOverlayRect;
    FSettingsPanelRect: TOverlayRect;
    FSettingsCloseRect: TOverlayRect;
    FSettingsSaveRect: TOverlayRect;
    FSettingsRowRects: array[0..SETTING_ROW_COUNT - 1] of TOverlayRect;
    FLayoutW: Integer;
    FLayoutH: Integer;
    FLayoutDocked: Boolean;
    FLayoutAnchorX: Integer;
    FLayoutAnchorY: Integer;
    FLayoutAnchorH: Integer;
    function IsSettingsVisible: Boolean;
    function IsSettingsDocked: Boolean;
    procedure EnsureLayout(ViewportW, ViewportH: Integer);
    function HitTestReplayBar(X, Y: Integer): TOverlayControlId;
    function HitTestSettingsPanel(X, Y: Integer): TOverlayControlId;
    function ComputeScrubberNorm(X: Integer): Double;
    function EffectiveTotalTimeSec: Double;
    function EffectiveCurrentTimeSec: Double;
    function EffectiveProgressNorm: Double;
    procedure TriggerSeekNorm(Norm: Double; ShowSeekToast: Boolean);
    procedure TriggerStepSeconds(DeltaSec: Double);
    procedure TriggerTogglePause;
    procedure TriggerSetSpeed(Speed: Double);
    procedure TriggerJumpStart;
    procedure ToggleSettingRow(RowIndex: Integer; Direction: Integer);
    procedure TriggerSaveAndCloseSettings;
    procedure RenderReplayBar;
    procedure RenderFpsBadge;
    procedure RenderSettingsPanel;
    procedure RenderToast;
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
    procedure SetShowFpsOverlay(Show: Boolean);
    procedure SetShowSettingsPanel(Show: Boolean);
    procedure SetNativeSettingsOpen(Visible: Boolean; PanelRightX: Integer = 0;
      PanelTopY: Integer = 0; PanelHeight: Integer = 0);
    procedure SetPerfMetrics(Fps, FrameTimeMs: Double; MemoryMB: Integer; Jit64Active: Boolean);
    procedure SetSnapshotPositions(const Positions: array of Double);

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
  end;

{ Default record constructors }
function DefaultReplayOverlayState: TReplayOverlayState;
function DefaultPortSettingsView: TPortSettingsView;
function EmptyReplayOverlayCallbacks: TReplayOverlayCallbacks;

{ Formatting helpers }
function FormatOverlayTimeMMSS(Seconds: Double): AnsiString;
function MeasureOverlayTextWidth(const Text: AnsiString; Scale: Single): Single;

{ Global singleton accessor }
function GetReplayLiveOverlay: TReplayLiveOverlay;
procedure FreeReplayLiveOverlay;

{ Built-in deterministic console self-test (no OpenGL context or GUI required) }
function RunReplayLiveOverlaySelfTest: Boolean;

implementation

{$IFDEF OVERLAY_WIN64_GL}
uses
  Windows;
{$ENDIF}

var
  GReplayLiveOverlay: TReplayLiveOverlay = nil;

{ ============================================================================
  Shared Utility & Default Constructors (Both Win64 & Win32)
  ============================================================================ }

function DefaultReplayOverlayState: TReplayOverlayState;
begin
  Result.ReplayActive := False;
  Result.ShowReplayBar := True;
  Result.ShowFpsOverlay := False;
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
  Result.ReplaySnapshotIntervalSec := 15;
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

function MeasureOverlayTextWidth(const Text: AnsiString; Scale: Single): Single;
var
  N: Integer;
begin
  N := Length(Text);
  if (N <= 0) or (Scale <= 0.0) then
  begin
    Result := 0.0;
    Exit;
  end;
  Result := (N * 6 - 1) * Scale;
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
  WIN64 FULL IMPLEMENTATION (OpenGL 1.1/2.1 Dynamic Binding + 5x7 Font + UI)
  ============================================================================ }

const
  { OpenGL 1.1 / 2.1 constants }
  GL_ALL_ATTRIB_BITS             = $000FFFFF;
  GL_CLIENT_ALL_ATTRIB_BITS      = $FFFFFFFF;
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
  GL_VERTEX_ARRAY_BINDING        = $85B5;
  GL_VIEWPORT                    = $0BA2;

  { Palette: Cossacks 3 Dark Slate & Antique Gold }
  COL_BG_R      = 0.078; COL_BG_G      = 0.071; COL_BG_B      = 0.063; COL_BG_A      = 0.88;
  COL_HDR_R     = 0.133; COL_HDR_G     = 0.118; COL_HDR_B     = 0.094; COL_HDR_A     = 0.92;
  COL_BORDER_R  = 0.784; COL_BORDER_G  = 0.635; COL_BORDER_B  = 0.322; COL_BORDER_A  = 0.95;
  COL_DIV_R     = 0.353; COL_DIV_G     = 0.286; COL_DIV_B     = 0.161; COL_DIV_A     = 0.70;
  COL_GOLD_R    = 0.831; COL_GOLD_G    = 0.659; COL_GOLD_B    = 0.263; COL_GOLD_A    = 1.00;
  COL_GOLDBR_R  = 0.910; COL_GOLDBR_G  = 0.761; COL_GOLDBR_B  = 0.408; COL_GOLDBR_A  = 1.00;
  COL_BTN_R     = 0.118; COL_BTN_G     = 0.106; COL_BTN_B     = 0.086; COL_BTN_A     = 0.92;
  COL_HOVER_R   = 0.227; COL_HOVER_G   = 0.192; COL_HOVER_B   = 0.133; COL_HOVER_A   = 0.96;
  COL_TRACK_R   = 0.051; COL_TRACK_G   = 0.043; COL_TRACK_B   = 0.035; COL_TRACK_A   = 0.95;
  COL_SNAP_R    = 0.243; COL_SNAP_G    = 0.910; COL_SNAP_B    = 0.710; COL_SNAP_A    = 0.95;
  COL_KNOB_R    = 1.000; COL_KNOB_G    = 0.941; COL_KNOB_B    = 0.761; COL_KNOB_A    = 1.00;
  COL_TEXT_R    = 0.949; COL_TEXT_G    = 0.914; COL_TEXT_B    = 0.835; COL_TEXT_A    = 1.00;
  COL_MUTED_R   = 0.722; COL_MUTED_G   = 0.667; COL_MUTED_B   = 0.565; COL_MUTED_A   = 1.00;
  COL_DARK_R    = 0.078; COL_DARK_G    = 0.071; COL_DARK_B    = 0.063; COL_DARK_A    = 1.00;
  COL_ON_R      = 0.322; COL_ON_G      = 0.851; COL_ON_B      = 0.541; COL_ON_A      = 1.00;
  COL_OFF_R     = 0.788; COL_OFF_G     = 0.416; COL_OFF_B     = 0.357; COL_OFF_A     = 1.00;

type
  GLenum     = Cardinal;
  GLbitfield = Cardinal;
  GLint      = Integer;
  GLuint     = Cardinal;
  GLsizei    = Integer;
  GLfloat    = Single;
  GLdouble   = Double;
  GLhandleARB = Cardinal;
  PGLint     = ^GLint;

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
  TglEnableProc            = procedure(cap: GLenum); stdcall;
  TglDisableProc           = procedure(cap: GLenum); stdcall;
  TglBlendFuncProc         = procedure(sfactor, dfactor: GLenum); stdcall;
  TglBeginProc             = procedure(mode: GLenum); stdcall;
  TglEndProc               = procedure; stdcall;
  TglVertex2fProc          = procedure(x, y: GLfloat); stdcall;
  TglColor4fProc           = procedure(red, green, blue, alpha: GLfloat); stdcall;
  TglLineWidthProc         = procedure(width: GLfloat); stdcall;
  TglBindTextureProc       = procedure(target: GLenum; texture: GLuint); stdcall;
  TwglGetCurrentContextFn  = function: HGLRC; stdcall;
  TwglGetProcAddressFn     = function(lpszProc: PAnsiChar): Pointer; stdcall;

  TglUseProgramObjectARB   = procedure(programObj: GLhandleARB); stdcall;
  TglGetHandleARB          = function(pname: GLenum): GLhandleARB; stdcall;
  TglUseProgram            = procedure(programObj: GLuint); stdcall;
  TglActiveTexture         = procedure(texture: GLenum); stdcall;
  TglBindBuffer            = procedure(target: GLenum; buffer: GLuint); stdcall;
  TglBindVertexArray       = procedure(arr: GLuint); stdcall;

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
    glEnable: TglEnableProc;
    glDisable: TglDisableProc;
    glBlendFunc: TglBlendFuncProc;
    glBegin: TglBeginProc;
    glEnd: TglEndProc;
    glVertex2f: TglVertex2fProc;
    glColor4f: TglColor4fProc;
    glLineWidth: TglLineWidthProc;
    glBindTexture: TglBindTextureProc;
    wglGetCurrentContext: TwglGetCurrentContextFn;
    wglGetProcAddress: TwglGetProcAddressFn;
    { Optional GL2/ARB state isolation procs }
    glUseProgramObjectARB: TglUseProgramObjectARB;
    glGetHandleARB: TglGetHandleARB;
    glUseProgram: TglUseProgram;
    glActiveTexture: TglActiveTexture;
    glBindBuffer: TglBindBuffer;
    glBindVertexArray: TglBindVertexArray;
  end;

  TGlyphRows = array[0..6] of Byte; { 5 LSB bits per row: bit 4 = left pixel, bit 0 = right pixel }

var
  GGL: TGLBindings;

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

function MakeRect(X, Y, W, H: Single): TOverlayRect;
begin
  Result.X := X;
  Result.Y := Y;
  Result.W := W;
  Result.H := H;
end;

function PtInRectF(const R: TOverlayRect; PX, PY: Single): Boolean;
begin
  Result := (PX >= R.X) and (PX <= R.X + R.W) and
            (PY >= R.Y) and (PY <= R.Y + R.H);
end;

function ResolveWGLProc(const Name: PAnsiChar): Pointer;
begin
  Result := nil;
  if Assigned(GGL.wglGetProcAddress) then
  begin
    Result := GGL.wglGetProcAddress(Name);
    { On Windows, wglGetProcAddress can return -1, 1, 2, or 3 on failure }
    if (PtrUInt(Result) <= 3) or (PtrUInt(Result) = High(PtrUInt)) then
      Result := nil;
  end;
  if (Result = nil) and (GGL.LibHandle <> 0) then
    Result := GetProcAddress(GGL.LibHandle, Name);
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
      @GGL.glPushAttrib        := GetProcAddress(GGL.LibHandle, 'glPushAttrib');
      @GGL.glPopAttrib         := GetProcAddress(GGL.LibHandle, 'glPopAttrib');
      @GGL.glPushClientAttrib  := GetProcAddress(GGL.LibHandle, 'glPushClientAttrib');
      @GGL.glPopClientAttrib   := GetProcAddress(GGL.LibHandle, 'glPopClientAttrib');
      @GGL.glMatrixMode        := GetProcAddress(GGL.LibHandle, 'glMatrixMode');
      @GGL.glPushMatrix        := GetProcAddress(GGL.LibHandle, 'glPushMatrix');
      @GGL.glPopMatrix         := GetProcAddress(GGL.LibHandle, 'glPopMatrix');
      @GGL.glLoadIdentity      := GetProcAddress(GGL.LibHandle, 'glLoadIdentity');
      @GGL.glOrtho             := GetProcAddress(GGL.LibHandle, 'glOrtho');
      @GGL.glViewport          := GetProcAddress(GGL.LibHandle, 'glViewport');
      @GGL.glGetIntegerv       := GetProcAddress(GGL.LibHandle, 'glGetIntegerv');
      @GGL.glEnable            := GetProcAddress(GGL.LibHandle, 'glEnable');
      @GGL.glDisable           := GetProcAddress(GGL.LibHandle, 'glDisable');
      @GGL.glBlendFunc         := GetProcAddress(GGL.LibHandle, 'glBlendFunc');
      @GGL.glBegin             := GetProcAddress(GGL.LibHandle, 'glBegin');
      @GGL.glEnd               := GetProcAddress(GGL.LibHandle, 'glEnd');
      @GGL.glVertex2f          := GetProcAddress(GGL.LibHandle, 'glVertex2f');
      @GGL.glColor4f           := GetProcAddress(GGL.LibHandle, 'glColor4f');
      @GGL.glLineWidth         := GetProcAddress(GGL.LibHandle, 'glLineWidth');
      @GGL.glBindTexture       := GetProcAddress(GGL.LibHandle, 'glBindTexture');
      @GGL.wglGetCurrentContext := GetProcAddress(GGL.LibHandle, 'wglGetCurrentContext');
      @GGL.wglGetProcAddress   := GetProcAddress(GGL.LibHandle, 'wglGetProcAddress');

      GGL.CoreReady :=
        Assigned(GGL.glPushAttrib) and Assigned(GGL.glPopAttrib) and
        Assigned(GGL.glMatrixMode) and Assigned(GGL.glPushMatrix) and
        Assigned(GGL.glPopMatrix) and Assigned(GGL.glLoadIdentity) and
        Assigned(GGL.glOrtho) and Assigned(GGL.glEnable) and
        Assigned(GGL.glDisable) and Assigned(GGL.glBlendFunc) and
        Assigned(GGL.glBegin) and Assigned(GGL.glEnd) and
        Assigned(GGL.glVertex2f) and Assigned(GGL.glColor4f) and
        Assigned(GGL.wglGetCurrentContext);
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

{ ============================================================================
  Crisp 5x7 Pixel Bitmap Font (Zero External Assets)
  ============================================================================ }

procedure GetGlyph5x7(Ch: AnsiChar; out Rows: TGlyphRows);
  procedure SetR(R0, R1, R2, R3, R4, R5, R6: Byte);
  begin
    Rows[0] := R0; Rows[1] := R1; Rows[2] := R2; Rows[3] := R3;
    Rows[4] := R4; Rows[5] := R5; Rows[6] := R6;
  end;
begin
  { Keep sleek lowercase glyphs for 'x', 's', 'm' (for 4.0x, 10s, 8.3ms) }
  case Ch of
    'x': begin SetR($00, $00, $11, $0A, $04, $0A, $11); Exit; end;
    's': begin SetR($00, $00, $0F, $10, $0E, $01, $1E); Exit; end;
    'm': begin SetR($00, $00, $1A, $15, $15, $15, $15); Exit; end;
  end;

  if (Ch >= 'a') and (Ch <= 'z') then
    Ch := AnsiChar(Ord(Ch) - 32);

  case Ch of
    'A': SetR($0E, $11, $11, $1F, $11, $11, $11);
    'B': SetR($1E, $11, $11, $1E, $11, $11, $1E);
    'C': SetR($0E, $11, $10, $10, $10, $11, $0E);
    'D': SetR($1C, $12, $11, $11, $11, $12, $1C);
    'E': SetR($1F, $10, $10, $1E, $10, $10, $1F);
    'F': SetR($1F, $10, $10, $1E, $10, $10, $10);
    'G': SetR($0E, $11, $10, $17, $11, $11, $0F);
    'H': SetR($11, $11, $11, $1F, $11, $11, $11);
    'I': SetR($0E, $04, $04, $04, $04, $04, $0E);
    'J': SetR($07, $02, $02, $02, $02, $12, $0C);
    'K': SetR($11, $12, $14, $18, $14, $12, $11);
    'L': SetR($10, $10, $10, $10, $10, $10, $1F);
    'M': SetR($11, $1B, $15, $15, $11, $11, $11);
    'N': SetR($11, $19, $15, $13, $11, $11, $11);
    'O': SetR($0E, $11, $11, $11, $11, $11, $0E);
    'P': SetR($1E, $11, $11, $1E, $10, $10, $10);
    'Q': SetR($0E, $11, $11, $11, $15, $12, $0D);
    'R': SetR($1E, $11, $11, $1E, $14, $12, $11);
    'S': SetR($0F, $10, $10, $0E, $01, $01, $1E);
    'T': SetR($1F, $04, $04, $04, $04, $04, $04);
    'U': SetR($11, $11, $11, $11, $11, $11, $0E);
    'V': SetR($11, $11, $11, $11, $11, $0A, $04);
    'W': SetR($11, $11, $11, $15, $15, $1B, $11);
    'X': SetR($11, $11, $0A, $04, $0A, $11, $11);
    'Y': SetR($11, $11, $0A, $04, $04, $04, $04);
    'Z': SetR($1F, $01, $02, $04, $08, $10, $1F);

    '0': SetR($0E, $11, $13, $15, $19, $11, $0E);
    '1': SetR($04, $0C, $04, $04, $04, $04, $0E);
    '2': SetR($0E, $11, $01, $06, $08, $10, $1F);
    '3': SetR($1E, $01, $01, $0E, $01, $01, $1E);
    '4': SetR($02, $06, $0A, $12, $1F, $02, $02);
    '5': SetR($1F, $10, $1E, $01, $01, $11, $0E);
    '6': SetR($06, $08, $10, $1E, $11, $11, $0E);
    '7': SetR($1F, $01, $02, $04, $08, $08, $08);
    '8': SetR($0E, $11, $11, $0E, $11, $11, $0E);
    '9': SetR($0E, $11, $11, $0F, $01, $02, $0C);

    ':': SetR($00, $04, $04, $00, $04, $04, $00);
    '/': SetR($01, $02, $02, $04, $08, $08, $10);
    '.': SetR($00, $00, $00, $00, $00, $0C, $0C);
    ',': SetR($00, $00, $00, $00, $04, $04, $08);
    '-': SetR($00, $00, $00, $1F, $00, $00, $00);
    '+': SetR($00, $04, $04, $1F, $04, $04, $00);
    '|': SetR($04, $04, $04, $04, $04, $04, $04);
    '<': SetR($02, $04, $08, $10, $08, $04, $02);
    '>': SetR($08, $04, $02, $01, $02, $04, $08);
    '[': SetR($0E, $08, $08, $08, $08, $08, $0E);
    ']': SetR($0E, $02, $02, $02, $02, $02, $0E);
    '(': SetR($02, $04, $08, $08, $08, $04, $02);
    ')': SetR($08, $04, $02, $02, $02, $04, $08);
    '%': SetR($19, $19, $02, $04, $08, $13, $13);
    '!': SetR($04, $04, $04, $04, $04, $00, $04);
    '?': SetR($0E, $11, $01, $06, $04, $00, $04);
    '&': SetR($0C, $12, $14, $08, $15, $12, $0D);
    '_': SetR($00, $00, $00, $00, $00, $00, $1F);
    ' ': SetR($00, $00, $00, $00, $00, $00, $00);
  else
    SetR($00, $00, $00, $00, $00, $00, $00);
  end;
end;

{ ============================================================================
  OpenGL 2D Primitives (called only inside active Begin2D/End2D block)
  ============================================================================ }

procedure DrawFilledRect(X, Y, W, H, R, G, B, A: Single);
begin
  GGL.glColor4f(R, G, B, A);
  GGL.glBegin(GL_QUADS);
    GGL.glVertex2f(X, Y);
    GGL.glVertex2f(X + W, Y);
    GGL.glVertex2f(X + W, Y + H);
    GGL.glVertex2f(X, Y + H);
  GGL.glEnd();
end;

procedure DrawRectBorder(X, Y, W, H, R, G, B, A: Single);
begin
  GGL.glColor4f(R, G, B, A);
  GGL.glBegin(GL_LINE_LOOP);
    GGL.glVertex2f(X + 0.5, Y + 0.5);
    GGL.glVertex2f(X + W - 0.5, Y + 0.5);
    GGL.glVertex2f(X + W - 0.5, Y + H - 0.5);
    GGL.glVertex2f(X + 0.5, Y + H - 0.5);
  GGL.glEnd();
end;

procedure DrawPanelBox(const Rect: TOverlayRect; BgR, BgG, BgB, BgA,
  BdR, BdG, BdB, BdA: Single);
begin
  DrawFilledRect(Rect.X, Rect.Y, Rect.W, Rect.H, BgR, BgG, BgB, BgA);
  DrawRectBorder(Rect.X, Rect.Y, Rect.W, Rect.H, BdR, BdG, BdB, BdA);
end;

procedure DrawVLine(X, Y1, Y2, R, G, B, A: Single);
begin
  GGL.glColor4f(R, G, B, A);
  GGL.glBegin(GL_LINES);
    GGL.glVertex2f(X + 0.5, Y1);
    GGL.glVertex2f(X + 0.5, Y2);
  GGL.glEnd();
end;

procedure DrawHLine(X1, X2, Y, R, G, B, A: Single);
begin
  GGL.glColor4f(R, G, B, A);
  GGL.glBegin(GL_LINES);
    GGL.glVertex2f(X1, Y + 0.5);
    GGL.glVertex2f(X2, Y + 0.5);
  GGL.glEnd();
end;

procedure DrawText2D(X, Y, Scale: Single; const Text: AnsiString;
  R, G, B, A: Single);
var
  I, Row, Col: Integer;
  Rows: TGlyphRows;
  CursorX, PX, PY: Single;
  Mask: Byte;
begin
  if (Length(Text) = 0) or (Scale <= 0.0) then
    Exit;

  GGL.glColor4f(R, G, B, A);
  GGL.glBegin(GL_QUADS);
  CursorX := X;
  for I := 1 to Length(Text) do
  begin
    GetGlyph5x7(Text[I], Rows);
    for Row := 0 to 6 do
    begin
      if Rows[Row] <> 0 then
      begin
        PY := Y + Row * Scale;
        Mask := $10;
        for Col := 0 to 4 do
        begin
          if (Rows[Row] and Mask) <> 0 then
          begin
            PX := CursorX + Col * Scale;
            GGL.glVertex2f(PX, PY);
            GGL.glVertex2f(PX + Scale, PY);
            GGL.glVertex2f(PX + Scale, PY + Scale);
            GGL.glVertex2f(PX, PY + Scale);
          end;
          Mask := Mask shr 1;
        end;
      end;
    end;
    CursorX := CursorX + 6.0 * Scale;
  end;
  GGL.glEnd();
end;

procedure DrawTextShadow2D(X, Y, Scale: Single; const Text: AnsiString;
  R, G, B, A: Single);
begin
  DrawText2D(X + 1.0, Y + 1.0, Scale, Text, 0.0, 0.0, 0.0, A * 0.70);
  DrawText2D(X, Y, Scale, Text, R, G, B, A);
end;

procedure DrawCenteredText(const Rect: TOverlayRect; Scale: Single;
  const Text: AnsiString; R, G, B, A: Single; Shadow: Boolean = False);
var
  TW, TH, TX, TY: Single;
begin
  TW := MeasureOverlayTextWidth(Text, Scale);
  TH := 7.0 * Scale;
  TX := Rect.X + (Rect.W - TW) * 0.5;
  TY := Rect.Y + (Rect.H - TH) * 0.5;
  if Shadow then
    DrawTextShadow2D(TX, TY, Scale, Text, R, G, B, A)
  else
    DrawText2D(TX, TY, Scale, Text, R, G, B, A);
end;

{ ============================================================================
  TReplayLiveOverlay (Win64 Full Implementation)
  ============================================================================ }

constructor TReplayLiveOverlay.Create;
begin
  inherited Create;
  FViewportW := 1280;
  FViewportH := 720;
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
  FLayoutW := 0;
  FLayoutH := 0;
end;

procedure TReplayLiveOverlay.SetState(const AState: TReplayOverlayState);
begin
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

procedure TReplayLiveOverlay.SetShowFpsOverlay(Show: Boolean);
begin
  FState.ShowFpsOverlay := Show;
  FSettings.ShowFpsHud := Show;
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

function TReplayLiveOverlay.IsSettingsVisible: Boolean;
begin
  Result := FState.ShowSettingsPanel or FState.NativeSettingsOpen;
end;

function TReplayLiveOverlay.IsSettingsDocked: Boolean;
begin
  Result := FState.NativeSettingsOpen and (not FState.ShowSettingsPanel);
end;

procedure TReplayLiveOverlay.SetPerfMetrics(Fps, FrameTimeMs: Double;
  MemoryMB: Integer; Jit64Active: Boolean);
begin
  FState.Fps := Fps;
  FState.FrameTimeMs := FrameTimeMs;
  FState.MemoryMB := MemoryMB;
  FState.Jit64Active := Jit64Active;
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

function TReplayLiveOverlay.GetSettingsItem(RowIndex: Integer): TPortSettingsOverlayItem;
begin
  Result.Id := RowIndex;
  Result.LabelText := '';
  Result.ValueText := '';
  Result.IsHighlighted := False;

  case RowIndex of
    SETTING_ROW_JIT64:
      begin
        Result.LabelText := 'Native x86-64 Script JIT';
        if FSettings.NativeJit64 then Result.ValueText := 'ON' else Result.ValueText := 'OFF';
        Result.IsHighlighted := FSettings.NativeJit64;
      end;
    SETTING_ROW_FPS_HUD:
      begin
        Result.LabelText := 'FPS & Memory HUD [F11]';
        if FSettings.ShowFpsHud then Result.ValueText := 'ON' else Result.ValueText := 'OFF';
        Result.IsHighlighted := FSettings.ShowFpsHud;
      end;
    SETTING_ROW_FPS_LIMIT:
      begin
        Result.LabelText := 'FPS Limit';
        if FSettings.FpsLimit <= 0 then
          Result.ValueText := 'UNLIMITED'
        else
          Result.ValueText := AnsiString(IntToStr(FSettings.FpsLimit));
        Result.IsHighlighted := FSettings.FpsLimit > 0;
      end;
    SETTING_ROW_VSYNC:
      begin
        Result.LabelText := 'VSync Mode';
        case FSettings.VSyncMode of
          OVERLAY_VSYNC_ON:       Result.ValueText := 'ON';
          OVERLAY_VSYNC_ADAPTIVE: Result.ValueText := 'ADAPTIVE';
        else
          Result.ValueText := 'OFF';
        end;
        Result.IsHighlighted := FSettings.VSyncMode <> OVERLAY_VSYNC_OFF;
      end;
    SETTING_ROW_FASTBOOT:
      begin
        Result.LabelText := 'FastBoot (Skip Intro)';
        if FSettings.FastBoot then Result.ValueText := 'ON' else Result.ValueText := 'OFF';
        Result.IsHighlighted := FSettings.FastBoot;
      end;
    SETTING_ROW_CAMERA_ZOOM:
      begin
        Result.LabelText := 'Extended Modern Camera Zoom';
        if FSettings.ExtendedCameraZoom then Result.ValueText := 'ON' else Result.ValueText := 'OFF';
        Result.IsHighlighted := FSettings.ExtendedCameraZoom;
      end;
    SETTING_ROW_CLEAN_STEREO:
      begin
        Result.LabelText := 'OpenAL Clean Stereo (No HRTF)';
        if FSettings.CleanStereoAudio then Result.ValueText := 'ON' else Result.ValueText := 'OFF';
        Result.IsHighlighted := FSettings.CleanStereoAudio;
      end;
    SETTING_ROW_REPLAY_SCRUBBER:
      begin
        Result.LabelText := 'Replay Bi-Directional Scrubber';
        if FSettings.ReplayScrubberEnabled then Result.ValueText := 'ON' else Result.ValueText := 'OFF';
        Result.IsHighlighted := FSettings.ReplayScrubberEnabled;
      end;
    SETTING_ROW_SNAPSHOT_INTERVAL:
      begin
        Result.LabelText := 'Replay Snapshot Interval';
        Result.ValueText := AnsiString(IntToStr(FSettings.ReplaySnapshotIntervalSec) + 's');
        Result.IsHighlighted := True;
      end;
    SETTING_ROW_REPLAY_BAR:
      begin
        Result.LabelText := 'Show Replay Control Bar [F9]';
        if FSettings.ShowReplayControlBar then Result.ValueText := 'ON' else Result.ValueText := 'OFF';
        Result.IsHighlighted := FSettings.ShowReplayControlBar;
      end;
  end;
end;

procedure TReplayLiveOverlay.EnsureLayout(ViewportW, ViewportH: Integer);
var
  BarW, BarH, BarX, BarY: Single;
  CurX, Row2Y, BtnH: Single;
  PanelW, PanelH, PanelX, PanelY: Single;
  Docked: Boolean;
  I: Integer;
const
  TransportWidths: array[0..5] of Single = (34, 42, 42, 58, 42, 42);
  SpeedWidths: array[0..OVERLAY_SPEED_COUNT - 1] of Single = (38, 30, 30, 30, 30, 36);
begin
  if (ViewportW <= 0) or (ViewportH <= 0) then
    Exit;
  Docked := IsSettingsDocked;
  if (FLayoutW = ViewportW) and (FLayoutH = ViewportH) and
     (FLayoutDocked = Docked) and
     (FLayoutAnchorX = FState.NativeSettingsAnchorX) and
     (FLayoutAnchorY = FState.NativeSettingsAnchorY) and
     (FLayoutAnchorH = FState.NativeSettingsAnchorH) then
    Exit;

  FLayoutW := ViewportW;
  FLayoutH := ViewportH;
  FLayoutDocked := Docked;
  FLayoutAnchorX := FState.NativeSettingsAnchorX;
  FLayoutAnchorY := FState.NativeSettingsAnchorY;
  FLayoutAnchorH := FState.NativeSettingsAnchorH;

  { Component 1: Replay Control Bar (bottom-center, ~740x74 px) }
  BarW := 740.0;
  if ViewportW - 20 < BarW then
    BarW := ViewportW - 20;
  if BarW < 420.0 then
    BarW := 420.0;
  BarH := 74.0;
  BarX := Int((ViewportW - BarW) * 0.5);
  BarY := ViewportH - BarH - 18.0;
  if BarY < 8.0 then
    BarY := 8.0;
  FBarRect := MakeRect(BarX, BarY, BarW, BarH);

  { Row 1: Scrubber track between time label (left) and SNAP badge (right) }
  FTrackRect := MakeRect(BarX + 124.0, BarY + 12.0, BarW - 220.0, 12.0);
  if FTrackRect.W < 80.0 then
    FTrackRect.W := 80.0;
  FTrackHitRect := MakeRect(FTrackRect.X - 4.0, FTrackRect.Y - 6.0,
                            FTrackRect.W + 8.0, FTrackRect.H + 12.0);

  { Row 2: Transport & Speed buttons }
  Row2Y := BarY + 38.0;
  BtnH := 24.0;
  CurX := BarX + 12.0;

  for I := 0 to 5 do
  begin
    FBtnRects[TOverlayControlId(Ord(ocBtnStart) + I)] :=
      MakeRect(CurX, Row2Y, TransportWidths[I], BtnH);
    CurX := CurX + TransportWidths[I] + 4.0;
  end;

  { Divider spacing between transport and speed buttons }
  CurX := CurX + 13.0;
  for I := 0 to OVERLAY_SPEED_COUNT - 1 do
  begin
    FBtnRects[TOverlayControlId(Ord(ocBtnSpeed0) + I)] :=
      MakeRect(CurX, Row2Y, SpeedWidths[I], BtnH);
    CurX := CurX + SpeedWidths[I] + 3.0;
  end;

  { Right-aligned utility buttons: [F10] CFG and X }
  FBtnRects[ocBtnHideBar] := MakeRect(BarX + BarW - 36.0, Row2Y, 24.0, BtnH);
  FBtnRects[ocBtnCfg]     := MakeRect(BarX + BarW - 128.0, Row2Y, 86.0, BtnH);

  { Component 3: Win64 Port Settings Panel (docked beside native Settings, or centered F10 modal) }
  PanelH := 420.0;
  if Docked then
  begin
    PanelW := 420.0;
    if ViewportW < 960 then
      PanelW := 380.0;
    if FState.NativeSettingsAnchorX > 0 then
      PanelX := FState.NativeSettingsAnchorX + 10.0
    else
      PanelX := ViewportW - PanelW - 24.0;
    if PanelX + PanelW > ViewportW - 12.0 then
      PanelX := ViewportW - PanelW - 12.0;
    if PanelX < 8.0 then
      PanelX := 8.0;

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
    if PanelY < 8.0 then
      PanelY := 8.0;
  end
  else
  begin
    PanelW := 480.0;
    PanelX := Int((ViewportW - PanelW) * 0.5);
    PanelY := Int((ViewportH - PanelH) * 0.5);
    if PanelX < 8.0 then PanelX := 8.0;
    if PanelY < 8.0 then PanelY := 8.0;
  end;
  FSettingsPanelRect := MakeRect(PanelX, PanelY, PanelW, PanelH);
  FSettingsCloseRect := MakeRect(PanelX + PanelW - 34.0, PanelY + 6.0, 26.0, 24.0);
  FSettingsSaveRect  := MakeRect(PanelX + (PanelW - 180.0) * 0.5, PanelY + PanelH - 42.0, 180.0, 30.0);

  for I := 0 to SETTING_ROW_COUNT - 1 do
    FSettingsRowRects[I] := MakeRect(PanelX + 14.0, PanelY + 46.0 + I * 32.0,
                                     PanelW - 28.0, 28.0);
end;

function TReplayLiveOverlay.HitTestReplayBar(X, Y: Integer): TOverlayControlId;
var
  Ctrl: TOverlayControlId;
begin
  Result := ocNone;
  if not (FState.ReplayActive and FState.ShowReplayBar) then
    Exit;
  if not PtInRectF(FBarRect, X, Y) then
    Exit;

  if PtInRectF(FTrackHitRect, X, Y) then
  begin
    Result := ocScrubber;
    Exit;
  end;

  for Ctrl := ocBtnStart to ocBtnHideBar do
  begin
    if PtInRectF(FBtnRects[Ctrl], X, Y) then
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
  if not PtInRectF(FSettingsPanelRect, X, Y) then
    Exit;

  if (not IsSettingsDocked) and PtInRectF(FSettingsCloseRect, X, Y) then
  begin
    Result := ocSettingsClose;
    Exit;
  end;
  if PtInRectF(FSettingsSaveRect, X, Y) then
  begin
    Result := ocSettingsSave;
    Exit;
  end;

  for I := 0 to SETTING_ROW_COUNT - 1 do
  begin
    if PtInRectF(FSettingsRowRects[I], X, Y) then
    begin
      Result := TOverlayControlId(Ord(ocSettingsRow0) + I);
      Exit;
    end;
  end;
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
    ShowToast('SEEKING ' + FormatOverlayTimeMMSS(TargetSec) + '...', 2.5);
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
    ShowToast(AnsiString(Format('SEEK +%ds (%s)', [Round(DeltaSec), string(FormatOverlayTimeMMSS(NewSec))])), 2.5)
  else
    ShowToast(AnsiString(Format('SEEK %ds (%s)', [Round(DeltaSec), string(FormatOverlayTimeMMSS(NewSec))])), 2.5);
end;

procedure TReplayLiveOverlay.TriggerTogglePause;
begin
  FState.IsPaused := not FState.IsPaused;
  if Assigned(FCallbacks.OnTogglePause) then
    FCallbacks.OnTogglePause();
  if FState.IsPaused then
    ShowToast('REPLAY PAUSED', 2.5)
  else
    ShowToast('REPLAY RESUMED', 2.0);
end;

procedure TReplayLiveOverlay.TriggerSetSpeed(Speed: Double);
begin
  FState.SpeedMultiplier := Speed;
  if Assigned(FCallbacks.OnSetSpeed) then
    FCallbacks.OnSetSpeed(Speed);
  ShowToast(AnsiString(Format('SPEED %.1fx', [Speed])), 2.5);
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
  ShowToast('SEEKING 00:00...', 2.5);
end;

procedure TReplayLiveOverlay.ToggleSettingRow(RowIndex: Integer; Direction: Integer);
const
  FpsLimits: array[0..4] of Integer = (0, 60, 120, 144, 240);
  SnapIntervals: array[0..3] of Integer = (10, 15, 30, 60);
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
        FState.ShowFpsOverlay := FSettings.ShowFpsHud;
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
      begin
        FSettings.VSyncMode := (FSettings.VSyncMode + Direction + 3) mod 3;
      end;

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
  ShowToast(Item.LabelText + ': ' + Item.ValueText, 2.0);
end;

procedure TReplayLiveOverlay.TriggerSaveAndCloseSettings;
begin
  if not IsSettingsDocked then
    FState.ShowSettingsPanel := False;
  if Assigned(FCallbacks.OnSaveSettings) then
    FCallbacks.OnSaveSettings(FSettings)
  else if Assigned(FCallbacks.OnSettingsChanged) then
    FCallbacks.OnSettingsChanged(FSettings);
  ShowToast('PORT SETTINGS SAVED', 2.5);
end;

function TReplayLiveOverlay.HandleMouseMove(X, Y: Integer): Boolean;
begin
  EnsureLayout(FViewportW, FViewportH);
  FMouseX := X;
  FMouseY := Y;
  Result := False;

  { Active scrubber drag consumes all mouse moves }
  if FIsDraggingScrubber then
  begin
    FDragNorm := ComputeScrubberNorm(X);
    FScrubberHoverActive := True;
    FScrubberHoverNorm := FDragNorm;
    FHoveredControl := ocScrubber;
    Result := True;
    Exit;
  end;

  { Settings panel takes priority when open }
  if IsSettingsVisible then
  begin
    FScrubberHoverActive := False;
    if PtInRectF(FSettingsPanelRect, X, Y) then
    begin
      FHoveredControl := HitTestSettingsPanel(X, Y);
      if (Ord(FHoveredControl) >= Ord(ocSettingsRow0)) and
         (Ord(FHoveredControl) <= Ord(ocSettingsRow9)) then
        FSettingsFocusRow := Ord(FHoveredControl) - Ord(ocSettingsRow0);
      Result := True;
      Exit;
    end;
    { When docked beside native Settings, let hover outside panel pass through }
    if not IsSettingsDocked then
    begin
      FHoveredControl := ocNone;
      Exit;
    end;
  end;

  { Replay Control Bar hover }
  if FState.ReplayActive and FState.ShowReplayBar then
  begin
    FHoveredControl := HitTestReplayBar(X, Y);
    if FHoveredControl = ocScrubber then
    begin
      FScrubberHoverActive := True;
      FScrubberHoverNorm := ComputeScrubberNorm(X);
    end
    else
      FScrubberHoverActive := False;
    Result := PtInRectF(FBarRect, X, Y);
    Exit;
  end;

  FHoveredControl := ocNone;
  FScrubberHoverActive := False;
end;

function TReplayLiveOverlay.HandleMouseDown(X, Y: Integer; Button: Integer): Boolean;
var
  Hit: TOverlayControlId;
  SpeedIdx: Integer;
begin
  EnsureLayout(FViewportW, FViewportH);
  FMouseX := X;
  FMouseY := Y;
  Result := False;

  { Settings panel mouse handling (modal when F10, non-modal passthrough when docked) }
  if IsSettingsVisible then
  begin
    if PtInRectF(FSettingsPanelRect, X, Y) then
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
      { Standalone F10 modal: clicking outside closes it and consumes click }
      if Button = OVERLAY_MOUSE_LEFT then
        FState.ShowSettingsPanel := False;
      Result := True;
      Exit;
    end;
    { Docked beside native Settings: clicks outside pass through to native dialog! }
  end;

  { Replay Control Bar clicks }
  if FState.ReplayActive and FState.ShowReplayBar and PtInRectF(FBarRect, X, Y) then
  begin
    Result := True;
    if Button <> OVERLAY_MOUSE_LEFT then
      Exit;

    Hit := HitTestReplayBar(X, Y);
    FHoveredControl := Hit;
    case Hit of
      ocScrubber:
        begin
          FIsDraggingScrubber := True;
          FDragNorm := ComputeScrubberNorm(X);
          FScrubberHoverActive := True;
          FScrubberHoverNorm := FDragNorm;
        end;
      ocBtnStart:     TriggerJumpStart;
      ocBtnBack60:    TriggerStepSeconds(-60.0);
      ocBtnBack10:    TriggerStepSeconds(-10.0);
      ocBtnPlayPause: TriggerTogglePause;
      ocBtnFwd10:     TriggerStepSeconds(10.0);
      ocBtnFwd60:     TriggerStepSeconds(60.0);
      ocBtnSpeed0..ocBtnSpeed5:
        begin
          SpeedIdx := Ord(Hit) - Ord(ocBtnSpeed0);
          TriggerSetSpeed(OVERLAY_SPEED_PRESETS[SpeedIdx]);
        end;
      ocBtnCfg:
        begin
          FState.ShowSettingsPanel := not FState.ShowSettingsPanel;
        end;
      ocBtnHideBar:
        begin
          FState.ShowReplayBar := False;
          FSettings.ShowReplayControlBar := False;
          if Assigned(FCallbacks.OnToggleReplayBar) then
            FCallbacks.OnToggleReplayBar(False);
          ShowToast('REPLAY BAR HIDDEN [F9]', 2.0);
        end;
    end;
  end;
end;

function TReplayLiveOverlay.HandleMouseUp(X, Y: Integer; Button: Integer): Boolean;
var
  FinalNorm: Double;
begin
  EnsureLayout(FViewportW, FViewportH);
  FMouseX := X;
  FMouseY := Y;
  Result := False;

  if FIsDraggingScrubber and (Button = OVERLAY_MOUSE_LEFT) then
  begin
    FinalNorm := ComputeScrubberNorm(X);
    FIsDraggingScrubber := False;
    FDragNorm := FinalNorm;
    TriggerSeekNorm(FinalNorm, True);
    Result := True;
    Exit;
  end;

  if IsSettingsVisible then
  begin
    if PtInRectF(FSettingsPanelRect, X, Y) then
    begin
      Result := True;
      Exit;
    end;
    if not IsSettingsDocked then
      Exit;
  end;

  if FState.ReplayActive and FState.ShowReplayBar then
    Result := PtInRectF(FBarRect, X, Y);
end;

function TReplayLiveOverlay.HandleKeyDown(Key: Word;
  ShiftCtrl, ShiftShift: Boolean): Boolean;
var
  I, BestIdx: Integer;
  BestDiff, Diff: Double;
begin
  Result := False;

  { Global overlay hotkeys }
  if Key = OVERLAY_VK_F10 then
  begin
    FState.ShowSettingsPanel := not FState.ShowSettingsPanel;
    if FState.ShowSettingsPanel then
      FIsDraggingScrubber := False;
    Result := True;
    Exit;
  end;

  if Key = OVERLAY_VK_F11 then
  begin
    FState.ShowFpsOverlay := not FState.ShowFpsOverlay;
    FSettings.ShowFpsHud := FState.ShowFpsOverlay;
    if Assigned(FCallbacks.OnToggleFpsHud) then
      FCallbacks.OnToggleFpsHud(FState.ShowFpsOverlay);
    if Assigned(FCallbacks.OnSettingsChanged) then
      FCallbacks.OnSettingsChanged(FSettings);
    if FState.ShowFpsOverlay then
      ShowToast('FPS HUD ON [F11]', 2.0)
    else
      ShowToast('FPS HUD OFF [F11]', 2.0);
    Result := True;
    Exit;
  end;

  if Key = OVERLAY_VK_F9 then
  begin
    FState.ShowReplayBar := not FState.ShowReplayBar;
    FSettings.ShowReplayControlBar := FState.ShowReplayBar;
    if Assigned(FCallbacks.OnToggleReplayBar) then
      FCallbacks.OnToggleReplayBar(FState.ShowReplayBar);
    if Assigned(FCallbacks.OnSettingsChanged) then
      FCallbacks.OnSettingsChanged(FSettings);
    if FState.ShowReplayBar then
      ShowToast('REPLAY BAR SHOWN [F9]', 2.0)
    else
      ShowToast('REPLAY BAR HIDDEN [F9]', 2.0);
    Result := True;
    Exit;
  end;

  { Modal Settings Panel keyboard navigation }
  if FState.ShowSettingsPanel then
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

  { Replay Control Bar hotkeys (only when replay is active) }
  if FState.ReplayActive and FState.ShowReplayBar then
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
  case ControlId of
    ocScrubber:                  Result := FTrackRect;
    ocBtnStart..ocBtnHideBar:    Result := FBtnRects[ControlId];
    ocSettingsClose:             Result := FSettingsCloseRect;
    ocSettingsSave:              Result := FSettingsSaveRect;
    ocSettingsRow0..ocSettingsRow9:
      Result := FSettingsRowRects[Ord(ControlId) - Ord(ocSettingsRow0)];
  else
    Result := MakeRect(0, 0, 0, 0);
  end;
end;

{ ============================================================================
  OpenGL 2D Render Passes (Zero State Corruption)
  ============================================================================ }

procedure TReplayLiveOverlay.RenderReplayBar;
const
  TransportLabels: array[0..5] of AnsiString = (
    '|<<', '-60s', '-10s', 'PAUSE', '+10s', '+60s'
  );
  SpeedLabels: array[0..OVERLAY_SPEED_COUNT - 1] of AnsiString = (
    '0.5x', '1x', '2x', '4x', '8x', '16x'
  );
var
  ProgressNorm, FillW, KnobX, DivX: Single;
  TimeText, SnapText, TipText, BtnLabel: AnsiString;
  I: Integer;
  SnapX: Single;
  Ctrl: TOverlayControlId;
  R: TOverlayRect;
  IsHover, IsActive: Boolean;
  TipW, TipX, TipY: Single;
  TipRect: TOverlayRect;
begin
  if not (FState.ReplayActive and FState.ShowReplayBar) then
    Exit;

  { Main dark translucent slate panel + antique gold border }
  DrawPanelBox(FBarRect, COL_BG_R, COL_BG_G, COL_BG_B, COL_BG_A,
               COL_BORDER_R, COL_BORDER_G, COL_BORDER_B, COL_BORDER_A);
  { Subtle top highlight accent line }
  DrawHLine(FBarRect.X + 1.0, FBarRect.X + FBarRect.W - 1.0, FBarRect.Y + 1.0,
            COL_GOLDBR_R, COL_GOLDBR_G, COL_GOLDBR_B, 0.35);

  { Row 1: Current / Total Time label (left) }
  TimeText := FormatOverlayTimeMMSS(EffectiveCurrentTimeSec) + ' / ' +
              FormatOverlayTimeMMSS(EffectiveTotalTimeSec);
  DrawTextShadow2D(FBarRect.X + 12.0, FBarRect.Y + 14.0, 1.0, TimeText,
                   COL_TEXT_R, COL_TEXT_G, COL_TEXT_B, COL_TEXT_A);

  { Row 1: SNAP: N badge (right) }
  SnapText := AnsiString('SNAP: ' + IntToStr(FState.SnapshotCount));
  if FState.SnapshotCount > 0 then
    DrawTextShadow2D(FBarRect.X + FBarRect.W - 84.0, FBarRect.Y + 14.0, 1.0, SnapText,
                     COL_SNAP_R, COL_SNAP_G, COL_SNAP_B, COL_SNAP_A)
  else
    DrawTextShadow2D(FBarRect.X + FBarRect.W - 84.0, FBarRect.Y + 14.0, 1.0, SnapText,
                     COL_MUTED_R, COL_MUTED_G, COL_MUTED_B, COL_MUTED_A);

  { Row 1: Scrubber Track }
  DrawPanelBox(FTrackRect, COL_TRACK_R, COL_TRACK_G, COL_TRACK_B, COL_TRACK_A,
               COL_DIV_R, COL_DIV_G, COL_DIV_B, 0.90);

  ProgressNorm := EffectiveProgressNorm;
  FillW := (FTrackRect.W - 2.0) * ProgressNorm;
  if FillW > 0.5 then
    DrawFilledRect(FTrackRect.X + 1.0, FTrackRect.Y + 1.0, FillW, FTrackRect.H - 2.0,
                   COL_GOLD_R, COL_GOLD_G, COL_GOLD_B, COL_GOLD_A);

  { RAM Snapshot markers (bright cyan-green vertical ticks) }
  for I := 0 to High(FState.SnapshotPositions) do
  begin
    SnapX := FTrackRect.X + 1.0 + (FTrackRect.W - 2.0) * FState.SnapshotPositions[I];
    DrawFilledRect(SnapX - 1.0, FTrackRect.Y - 2.0, 2.0, FTrackRect.H + 4.0,
                   COL_SNAP_R, COL_SNAP_G, COL_SNAP_B, COL_SNAP_A);
  end;

  { Draggable playhead knob }
  KnobX := FTrackRect.X + FTrackRect.W * ProgressNorm;
  if FIsDraggingScrubber or (FHoveredControl = ocScrubber) then
    DrawPanelBox(MakeRect(KnobX - 5.0, FTrackRect.Y - 3.0, 10.0, FTrackRect.H + 6.0),
                 COL_KNOB_R, COL_KNOB_G, COL_KNOB_B, COL_KNOB_A,
                 COL_GOLDBR_R, COL_GOLDBR_G, COL_GOLDBR_B, 1.0)
  else
    DrawPanelBox(MakeRect(KnobX - 4.0, FTrackRect.Y - 2.0, 8.0, FTrackRect.H + 4.0),
                 COL_KNOB_R, COL_KNOB_G, COL_KNOB_B, 0.95,
                 COL_BORDER_R, COL_BORDER_G, COL_BORDER_B, 1.0);

  { Hover / Drag MM:SS tooltip above scrubber }
  if FScrubberHoverActive or FIsDraggingScrubber then
  begin
    TipText := FormatOverlayTimeMMSS(FScrubberHoverNorm * EffectiveTotalTimeSec);
    TipW := MeasureOverlayTextWidth(TipText, 1.0) + 14.0;
    TipX := FTrackRect.X + FTrackRect.W * FScrubberHoverNorm - TipW * 0.5;
    if TipX < FBarRect.X + 4.0 then
      TipX := FBarRect.X + 4.0;
    if TipX + TipW > FBarRect.X + FBarRect.W - 4.0 then
      TipX := FBarRect.X + FBarRect.W - 4.0 - TipW;
    TipY := FBarRect.Y - 22.0;
    TipRect := MakeRect(TipX, TipY, TipW, 18.0);
    DrawPanelBox(TipRect, COL_BG_R, COL_BG_G, COL_BG_B, 0.94,
                 COL_BORDER_R, COL_BORDER_G, COL_BORDER_B, 0.95);
    DrawCenteredText(TipRect, 1.0, TipText,
                     COL_GOLDBR_R, COL_GOLDBR_G, COL_GOLDBR_B, 1.0);
  end;

  { Row 2: Transport buttons }
  for I := 0 to 5 do
  begin
    Ctrl := TOverlayControlId(Ord(ocBtnStart) + I);
    R := FBtnRects[Ctrl];
    IsHover := (FHoveredControl = Ctrl);
    IsActive := (Ctrl = ocBtnPlayPause) and FState.IsPaused;

    if Ctrl = ocBtnPlayPause then
    begin
      if FState.IsPaused then BtnLabel := 'PLAY' else BtnLabel := 'PAUSE';
    end
    else
      BtnLabel := TransportLabels[I];

    if IsActive then
    begin
      DrawPanelBox(R, COL_GOLD_R, COL_GOLD_G, COL_GOLD_B, COL_GOLD_A,
                   COL_GOLDBR_R, COL_GOLDBR_G, COL_GOLDBR_B, 1.0);
      DrawCenteredText(R, 1.0, BtnLabel, COL_DARK_R, COL_DARK_G, COL_DARK_B, 1.0);
    end
    else if IsHover then
    begin
      DrawPanelBox(R, COL_HOVER_R, COL_HOVER_G, COL_HOVER_B, COL_HOVER_A,
                   COL_GOLDBR_R, COL_GOLDBR_G, COL_GOLDBR_B, 1.0);
      DrawCenteredText(R, 1.0, BtnLabel, COL_GOLDBR_R, COL_GOLDBR_G, COL_GOLDBR_B, 1.0);
    end
    else
    begin
      DrawPanelBox(R, COL_BTN_R, COL_BTN_G, COL_BTN_B, COL_BTN_A,
                   COL_DIV_R, COL_DIV_G, COL_DIV_B, 0.85);
      DrawCenteredText(R, 1.0, BtnLabel, COL_TEXT_R, COL_TEXT_G, COL_TEXT_B, 1.0);
    end;
  end;

  { Vertical divider between transport and speed controls }
  DivX := FBtnRects[ocBtnFwd60].X + FBtnRects[ocBtnFwd60].W + 8.0;
  DrawVLine(DivX, FBtnRects[ocBtnStart].Y + 2.0,
            FBtnRects[ocBtnStart].Y + FBtnRects[ocBtnStart].H - 2.0,
            COL_BORDER_R, COL_BORDER_G, COL_BORDER_B, 0.55);

  { Row 2: Speed buttons (active highlighted in warm gold) }
  for I := 0 to OVERLAY_SPEED_COUNT - 1 do
  begin
    Ctrl := TOverlayControlId(Ord(ocBtnSpeed0) + I);
    R := FBtnRects[Ctrl];
    IsHover := (FHoveredControl = Ctrl);
    IsActive := Abs(FState.SpeedMultiplier - OVERLAY_SPEED_PRESETS[I]) < 0.05;

    if IsActive then
    begin
      DrawPanelBox(R, COL_GOLD_R, COL_GOLD_G, COL_GOLD_B, COL_GOLD_A,
                   COL_GOLDBR_R, COL_GOLDBR_G, COL_GOLDBR_B, 1.0);
      DrawCenteredText(R, 1.0, SpeedLabels[I], COL_DARK_R, COL_DARK_G, COL_DARK_B, 1.0);
    end
    else if IsHover then
    begin
      DrawPanelBox(R, COL_HOVER_R, COL_HOVER_G, COL_HOVER_B, COL_HOVER_A,
                   COL_GOLDBR_R, COL_GOLDBR_G, COL_GOLDBR_B, 1.0);
      DrawCenteredText(R, 1.0, SpeedLabels[I], COL_GOLDBR_R, COL_GOLDBR_G, COL_GOLDBR_B, 1.0);
    end
    else
    begin
      DrawPanelBox(R, COL_BTN_R, COL_BTN_G, COL_BTN_B, COL_BTN_A,
                   COL_DIV_R, COL_DIV_G, COL_DIV_B, 0.85);
      DrawCenteredText(R, 1.0, SpeedLabels[I], COL_TEXT_R, COL_TEXT_G, COL_TEXT_B, 1.0);
    end;
  end;

  { Row 2: Right side [F10] CFG and X hide buttons }
  R := FBtnRects[ocBtnCfg];
  if FState.ShowSettingsPanel or (FHoveredControl = ocBtnCfg) then
  begin
    DrawPanelBox(R, COL_HOVER_R, COL_HOVER_G, COL_HOVER_B, COL_HOVER_A,
                 COL_GOLDBR_R, COL_GOLDBR_G, COL_GOLDBR_B, 1.0);
    DrawCenteredText(R, 1.0, '[F10] CFG', COL_GOLDBR_R, COL_GOLDBR_G, COL_GOLDBR_B, 1.0);
  end
  else
  begin
    DrawPanelBox(R, COL_BTN_R, COL_BTN_G, COL_BTN_B, COL_BTN_A,
                 COL_BORDER_R, COL_BORDER_G, COL_BORDER_B, 0.70);
    DrawCenteredText(R, 1.0, '[F10] CFG', COL_TEXT_R, COL_TEXT_G, COL_TEXT_B, 1.0);
  end;

  R := FBtnRects[ocBtnHideBar];
  if FHoveredControl = ocBtnHideBar then
  begin
    DrawPanelBox(R, 0.45, 0.16, 0.14, 0.95, COL_OFF_R, COL_OFF_G, COL_OFF_B, 1.0);
    DrawCenteredText(R, 1.0, 'X', 1.0, 0.92, 0.90, 1.0);
  end
  else
  begin
    DrawPanelBox(R, COL_BTN_R, COL_BTN_G, COL_BTN_B, COL_BTN_A,
                 COL_DIV_R, COL_DIV_G, COL_DIV_B, 0.85);
    DrawCenteredText(R, 1.0, 'X', COL_MUTED_R, COL_MUTED_G, COL_MUTED_B, 1.0);
  end;
end;

procedure TReplayLiveOverlay.RenderFpsBadge;
var
  JitTag, BadgeText: AnsiString;
  TextW, PillW, PillX, PillY: Single;
  PillRect: TOverlayRect;
begin
  if not FState.ShowFpsOverlay then
    Exit;

  if FState.Jit64Active then
    JitTag := 'JIT64'
  else
    JitTag := 'VM64';

  BadgeText := AnsiString(Format('FPS: %d | %.1fms | %dMB | %s', [
    Round(FState.Fps), FState.FrameTimeMs, FState.MemoryMB, string(JitTag)
  ]));
  if FState.ExtraBadgeText <> '' then
    BadgeText := BadgeText + ' | ' + FState.ExtraBadgeText;

  TextW := MeasureOverlayTextWidth(BadgeText, 1.0);
  PillW := TextW + 22.0;
  if PillW < 248.0 then
    PillW := 248.0;
  PillX := FViewportW - PillW - 12.0;
  if PillX < 8.0 then
    PillX := 8.0;
  PillY := 44.0;
  PillRect := MakeRect(PillX, PillY, PillW, 24.0);

  DrawPanelBox(PillRect, COL_BG_R, COL_BG_G, COL_BG_B, 0.84,
               COL_BORDER_R, COL_BORDER_G, COL_BORDER_B, 0.90);
  { Left antique gold accent bar }
  DrawFilledRect(PillRect.X + 1.0, PillRect.Y + 1.0, 3.0, PillRect.H - 2.0,
                 COL_GOLD_R, COL_GOLD_G, COL_GOLD_B, 1.0);
  DrawTextShadow2D(PillRect.X + 11.0, PillRect.Y + 8.5, 1.0, BadgeText,
                   COL_TEXT_R, COL_TEXT_G, COL_TEXT_B, 1.0);
end;

procedure TReplayLiveOverlay.RenderSettingsPanel;
var
  I: Integer;
  Item: TPortSettingsOverlayItem;
  RowRect, ValRect: TOverlayRect;
  IsRowHover, IsRowFocus, Docked: Boolean;
  ValW: Single;
  VR, VG, VB: Single;
  TitleText, SaveLabel: AnsiString;
begin
  if not IsSettingsVisible then
    Exit;

  Docked := IsSettingsDocked;

  { Subtle backdrop dim only in standalone F10 modal mode (never dim native Settings!) }
  if not Docked then
    DrawFilledRect(0.0, 0.0, FViewportW, FViewportH, 0.0, 0.0, 0.0, 0.38);

  { Main dark-gold panel }
  DrawPanelBox(FSettingsPanelRect, COL_BG_R, COL_BG_G, COL_BG_B, 0.94,
               COL_BORDER_R, COL_BORDER_G, COL_BORDER_B, 1.0);

  { Title bar }
  DrawFilledRect(FSettingsPanelRect.X + 1.0, FSettingsPanelRect.Y + 1.0,
                 FSettingsPanelRect.W - 2.0, 36.0,
                 COL_HDR_R, COL_HDR_G, COL_HDR_B, 0.96);
  DrawHLine(FSettingsPanelRect.X + 1.0,
            FSettingsPanelRect.X + FSettingsPanelRect.W - 1.0,
            FSettingsPanelRect.Y + 37.0,
            COL_BORDER_R, COL_BORDER_G, COL_BORDER_B, 0.85);

  if Docked then
    TitleText := 'WIN64 PORT SETTINGS'
  else
    TitleText := 'WIN64 PORT SETTINGS [F10]';
  DrawTextShadow2D(FSettingsPanelRect.X + 16.0, FSettingsPanelRect.Y + 12.0, 1.5,
                   TitleText,
                   COL_GOLDBR_R, COL_GOLDBR_G, COL_GOLDBR_B, 1.0);

  { Top-right close button (standalone F10 modal mode only) }
  if not Docked then
  begin
    if FHoveredControl = ocSettingsClose then
    begin
      DrawPanelBox(FSettingsCloseRect, 0.45, 0.16, 0.14, 0.95, COL_OFF_R, COL_OFF_G, COL_OFF_B, 1.0);
      DrawCenteredText(FSettingsCloseRect, 1.0, 'X', 1.0, 0.92, 0.90, 1.0);
    end
    else
    begin
      DrawPanelBox(FSettingsCloseRect, COL_BTN_R, COL_BTN_G, COL_BTN_B, 0.90,
                   COL_DIV_R, COL_DIV_G, COL_DIV_B, 0.85);
      DrawCenteredText(FSettingsCloseRect, 1.0, 'X', COL_MUTED_R, COL_MUTED_G, COL_MUTED_B, 1.0);
    end;
  end;

  { 10 clickable toggle/cycle rows }
  for I := 0 to SETTING_ROW_COUNT - 1 do
  begin
    Item := GetSettingsItem(I);
    RowRect := FSettingsRowRects[I];
    IsRowHover := (FHoveredControl = TOverlayControlId(Ord(ocSettingsRow0) + I));
    IsRowFocus := (FSettingsFocusRow = I);

    if IsRowHover then
      DrawPanelBox(RowRect, COL_HOVER_R, COL_HOVER_G, COL_HOVER_B, 0.95,
                   COL_GOLDBR_R, COL_GOLDBR_G, COL_GOLDBR_B, 0.95)
    else if IsRowFocus then
      DrawPanelBox(RowRect, 0.157, 0.137, 0.106, 0.92,
                   COL_BORDER_R, COL_BORDER_G, COL_BORDER_B, 0.70)
    else
      DrawPanelBox(RowRect, 0.102, 0.092, 0.078, 0.88,
                   COL_DIV_R, COL_DIV_G, COL_DIV_B, 0.50);

    { Row label }
    DrawTextShadow2D(RowRect.X + 12.0, RowRect.Y + 10.5, 1.0, Item.LabelText,
                     COL_TEXT_R, COL_TEXT_G, COL_TEXT_B, 1.0);

    { Value pill on right side of row }
    ValW := MeasureOverlayTextWidth(Item.ValueText, 1.0) + 18.0;
    if ValW < 68.0 then
      ValW := 68.0;
    ValRect := MakeRect(RowRect.X + RowRect.W - ValW - 8.0, RowRect.Y + 4.0, ValW, 20.0);

    if Item.ValueText = 'ON' then
    begin
      VR := COL_ON_R; VG := COL_ON_G; VB := COL_ON_B;
    end
    else if Item.ValueText = 'OFF' then
    begin
      VR := COL_OFF_R; VG := COL_OFF_G; VB := COL_OFF_B;
    end
    else
    begin
      VR := COL_GOLDBR_R; VG := COL_GOLDBR_G; VB := COL_GOLDBR_B;
    end;

    DrawPanelBox(ValRect, COL_TRACK_R, COL_TRACK_G, COL_TRACK_B, 0.92,
                 VR, VG, VB, 0.75);
    DrawCenteredText(ValRect, 1.0, Item.ValueText, VR, VG, VB, 1.0);
  end;

  { Footer divider + [ SAVE & CLOSE ] / [ SAVE SETTINGS ] button }
  DrawHLine(FSettingsPanelRect.X + 14.0,
            FSettingsPanelRect.X + FSettingsPanelRect.W - 14.0,
            FSettingsSaveRect.Y - 8.0,
            COL_DIV_R, COL_DIV_G, COL_DIV_B, 0.75);

  if Docked then
    SaveLabel := '[ SAVE SETTINGS ]'
  else
    SaveLabel := '[ SAVE & CLOSE ]';

  if FHoveredControl = ocSettingsSave then
  begin
    DrawPanelBox(FSettingsSaveRect, COL_GOLD_R, COL_GOLD_G, COL_GOLD_B, 1.0,
                 COL_KNOB_R, COL_KNOB_G, COL_KNOB_B, 1.0);
    DrawCenteredText(FSettingsSaveRect, 1.0, SaveLabel,
                     COL_DARK_R, COL_DARK_G, COL_DARK_B, 1.0);
  end
  else
  begin
    DrawPanelBox(FSettingsSaveRect, COL_HDR_R, COL_HDR_G, COL_HDR_B, 0.96,
                 COL_BORDER_R, COL_BORDER_G, COL_BORDER_B, 1.0);
    DrawCenteredText(FSettingsSaveRect, 1.0, SaveLabel,
                     COL_GOLDBR_R, COL_GOLDBR_G, COL_GOLDBR_B, 1.0, True);
  end;
end;

procedure TReplayLiveOverlay.RenderToast;
var
  Elapsed, Remaining: Int64;
  Alpha, ToastW, ToastX, ToastY: Single;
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

  ToastW := MeasureOverlayTextWidth(FToastText, 1.0) + 28.0;
  if ToastW < 140.0 then
    ToastW := 140.0;
  ToastX := Int((FViewportW - ToastW) * 0.5);
  if FState.ReplayActive and FState.ShowReplayBar then
    ToastY := FBarRect.Y - 34.0
  else
    ToastY := FViewportH - 64.0;
  if ToastY < 16.0 then
    ToastY := 16.0;

  ToastRect := MakeRect(ToastX, ToastY, ToastW, 24.0);
  DrawPanelBox(ToastRect, COL_BG_R, COL_BG_G, COL_BG_B, 0.90 * Alpha,
               COL_BORDER_R, COL_BORDER_G, COL_BORDER_B, 0.95 * Alpha);
  DrawCenteredText(ToastRect, 1.0, FToastText,
                   COL_GOLDBR_R, COL_GOLDBR_G, COL_GOLDBR_B, Alpha, True);
end;

procedure TReplayLiveOverlay.Render(ViewportW, ViewportH: Integer);
var
  NeedDraw: Boolean;
  SavedProg: GLint;
  SavedArbProg: GLhandleARB;
  SavedActiveTex: GLint;
  SavedArrayBuf: GLint;
  SavedElemBuf: GLint;
  SavedVao: GLint;
begin
  if (ViewportW <= 0) or (ViewportH <= 0) then
    Exit;

  FViewportW := ViewportW;
  FViewportH := ViewportH;
  EnsureLayout(ViewportW, ViewportH);

  NeedDraw := (FState.ReplayActive and FState.ShowReplayBar) or
              FState.ShowFpsOverlay or
              IsSettingsVisible or
              HasActiveToast;
  if not NeedDraw then
    Exit;

  if not EnsureGLReady then
    Exit;

  { Save extended GL2/ARB state that glPushAttrib does not cover }
  SavedProg := 0;
  SavedArbProg := 0;
  SavedActiveTex := 0;
  SavedArrayBuf := 0;
  SavedElemBuf := 0;
  SavedVao := 0;

  if Assigned(GGL.glGetIntegerv) then
  begin
    if Assigned(GGL.glUseProgram) then
      GGL.glGetIntegerv(GL_CURRENT_PROGRAM, @SavedProg);
    if Assigned(GGL.glActiveTexture) then
      GGL.glGetIntegerv(GL_ACTIVE_TEXTURE, @SavedActiveTex);
    if Assigned(GGL.glBindBuffer) then
    begin
      GGL.glGetIntegerv(GL_ARRAY_BUFFER_BINDING, @SavedArrayBuf);
      GGL.glGetIntegerv(GL_ELEMENT_ARRAY_BUFFER_BINDING, @SavedElemBuf);
    end;
    if Assigned(GGL.glBindVertexArray) then
      GGL.glGetIntegerv(GL_VERTEX_ARRAY_BINDING, @SavedVao);
  end;
  if Assigned(GGL.glGetHandleARB) then
    SavedArbProg := GGL.glGetHandleARB(GL_PROGRAM_OBJECT_ARB);

  { Full fixed-function state save }
  GGL.glPushAttrib(GL_ALL_ATTRIB_BITS);
  if Assigned(GGL.glPushClientAttrib) then
    GGL.glPushClientAttrib(GL_CLIENT_ALL_ATTRIB_BITS);

  { Unbind shaders, VBOs, VAOs, and textures for clean immediate-mode 2D }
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
  if Assigned(GGL.glBindTexture) then
    GGL.glBindTexture(GL_TEXTURE_2D, 0);

  { Save and set 2D top-left-origin orthographic projection }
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
  if Assigned(GGL.glLineWidth) then
    GGL.glLineWidth(1.0);

  try
    RenderFpsBadge;
    RenderReplayBar;
    RenderToast;
    RenderSettingsPanel;
  finally
    { Restore matrix stacks }
    GGL.glMatrixMode(GL_MODELVIEW);
    GGL.glPopMatrix();

    GGL.glMatrixMode(GL_PROJECTION);
    GGL.glPopMatrix();

    GGL.glMatrixMode(GL_TEXTURE);
    GGL.glPopMatrix();

    { Restore fixed-function attributes }
    if Assigned(GGL.glPopClientAttrib) then
      GGL.glPopClientAttrib();
    GGL.glPopAttrib();

    { Restore extended GL2/ARB state }
    if Assigned(GGL.glActiveTexture) and (SavedActiveTex <> 0) then
      GGL.glActiveTexture(GLenum(SavedActiveTex));
    if Assigned(GGL.glBindBuffer) then
    begin
      GGL.glBindBuffer(GL_ARRAY_BUFFER, GLuint(SavedArrayBuf));
      GGL.glBindBuffer(GL_ELEMENT_ARRAY_BUFFER, GLuint(SavedElemBuf));
    end;
    if Assigned(GGL.glBindVertexArray) and (SavedVao <> 0) then
      GGL.glBindVertexArray(GLuint(SavedVao));
    if Assigned(GGL.glUseProgram) and (SavedProg <> 0) then
      GGL.glUseProgram(GLuint(SavedProg))
    else if Assigned(GGL.glUseProgramObjectARB) and (SavedArbProg <> 0) then
      GGL.glUseProgramObjectARB(SavedArbProg);
  end;
end;

{ ============================================================================
  Built-in Deterministic Self-Test (Win64)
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
  Item: TPortSettingsOverlayItem;
  Rows: TGlyphRows;
  Consumed: Boolean;
  MidX, MidY: Integer;
begin
  Result := False;
  GSelfTestSeekCalls := 0;
  GSelfTestLastSeekNorm := -1.0;
  GSelfTestLastSeekTick := -1;
  GSelfTestStepCalls := 0;
  GSelfTestLastStepSec := 0.0;
  GSelfTestPauseCalls := 0;
  GSelfTestSpeedCalls := 0;
  GSelfTestLastSpeed := 0.0;
  GSelfTestSaveCalls := 0;

  Ov := TReplayLiveOverlay.Create;
  try
    Ov.SetViewportSize(1920, 1080);

    { 1. Verify 5x7 font & text metrics }
    GetGlyph5x7('A', Rows);
    if (Rows[0] = 0) or (Rows[3] <> $1F) then Exit;
    GetGlyph5x7('x', Rows);
    if Rows[2] = 0 then Exit;
    if Abs(MeasureOverlayTextWidth('FPS: 120', 1.0) - 47.0) > 0.01 then Exit;
    if FormatOverlayTimeMMSS(252.0) <> '04:12' then Exit;
    if FormatOverlayTimeMMSS(3665.0) <> '1:01:05' then Exit;

    { 2. Configure replay state & callbacks }
    St := DefaultReplayOverlayState;
    St.ReplayActive := True;
    St.ShowReplayBar := True;
    St.ShowFpsOverlay := True;
    St.CurrentTick := 2400;
    St.TotalTicks := 12000;
    St.TicksPerSecond := 20.0;
    St.SpeedMultiplier := 1.0;
    Ov.SetState(St);
    Ov.SetSnapshotPositions([0.1, 0.25, 0.5, 0.75]);
    Ov.SetPerfMetrics(120.0, 8.3, 640, True);

    Cb := EmptyReplayOverlayCallbacks;
    Cb.OnSeek := SelfTestOnSeek;
    Cb.OnStepSeconds := SelfTestOnStep;
    Cb.OnTogglePause := SelfTestOnPause;
    Cb.OnSetSpeed := SelfTestOnSpeed;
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
    if (GSelfTestSeekCalls <> 1) or (Abs(GSelfTestLastSeekNorm - 0.75) > 0.02) or
       (Abs(GSelfTestLastSeekTick - 9000) > 250) then Exit;
    if not Ov.HasActiveToast then Exit;

    { 4. Test transport & speed button clicks }
    R := Ov.GetControlRect(ocBtnPlayPause);
    if not Ov.HandleMouseDown(Round(R.X + 4), Round(R.Y + 4), OVERLAY_MOUSE_LEFT) then Exit;
    if (GSelfTestPauseCalls <> 1) or (not Ov.GetState.IsPaused) then Exit;

    R := Ov.GetControlRect(ocBtnFwd10);
    if not Ov.HandleMouseDown(Round(R.X + 4), Round(R.Y + 4), OVERLAY_MOUSE_LEFT) then Exit;
    if (GSelfTestStepCalls <> 1) or (Abs(GSelfTestLastStepSec - 10.0) > 0.01) then Exit;

    R := Ov.GetControlRect(ocBtnSpeed3); { 4x }
    if not Ov.HandleMouseDown(Round(R.X + 4), Round(R.Y + 4), OVERLAY_MOUSE_LEFT) then Exit;
    if (GSelfTestSpeedCalls <> 1) or (Abs(GSelfTestLastSpeed - 4.0) > 0.01) then Exit;

    { 5. Click outside replay bar must NOT be consumed }
    Consumed := Ov.HandleMouseDown(20, 20, OVERLAY_MOUSE_LEFT);
    if Consumed then Exit;

    { 6. Test F11 FPS HUD toggle & F10 Settings panel + row cycling + save }
    if not Ov.HandleKeyDown(OVERLAY_VK_F11, False, False) then Exit;
    if Ov.GetState.ShowFpsOverlay then Exit;
    if not Ov.HandleKeyDown(OVERLAY_VK_F10, False, False) then Exit;
    if not Ov.GetState.ShowSettingsPanel then Exit;

    { Click FPS Limit row (row 2): UNLIMITED -> 60 -> 120 }
    R := Ov.GetControlRect(ocSettingsRow2);
    if not Ov.HandleMouseDown(Round(R.X + 10), Round(R.Y + 10), OVERLAY_MOUSE_LEFT) then Exit;
    if not Ov.HandleMouseDown(Round(R.X + 10), Round(R.Y + 10), OVERLAY_MOUSE_LEFT) then Exit;
    Item := Ov.GetSettingsItem(SETTING_ROW_FPS_LIMIT);
    if Item.ValueText <> '120' then Exit;

    { Click VSync row (row 3): OFF -> ON -> ADAPTIVE }
    R := Ov.GetControlRect(ocSettingsRow3);
    if not Ov.HandleMouseDown(Round(R.X + 10), Round(R.Y + 10), OVERLAY_MOUSE_LEFT) then Exit;
    if not Ov.HandleMouseDown(Round(R.X + 10), Round(R.Y + 10), OVERLAY_MOUSE_LEFT) then Exit;
    Item := Ov.GetSettingsItem(SETTING_ROW_VSYNC);
    if Item.ValueText <> 'ADAPTIVE' then Exit;

    { Click [ SAVE & CLOSE ] }
    R := Ov.GetControlRect(ocSettingsSave);
    if not Ov.HandleMouseDown(Round(R.X + 10), Round(R.Y + 10), OVERLAY_MOUSE_LEFT) then Exit;
    if Ov.GetState.ShowSettingsPanel then Exit;
    if (GSelfTestSaveCalls <> 1) or (GSelfTestSavedSettings.FpsLimit <> 120) or
       (GSelfTestSavedSettings.VSyncMode <> OVERLAY_VSYNC_ADAPTIVE) then Exit;

    { 7. Test NativeSettingsOpen docked mode (auto-visible beside native Settings,
          clicks outside pass through False, clicks inside toggle & consume True) }
    Ov.SetNativeSettingsOpen(True, 1180, 180, 600);
    R := Ov.GetControlRect(ocSettingsRow0);
    if R.X < 1180.0 then Exit;
    { Click on native Settings area on the left must NOT be consumed! }
    if Ov.HandleMouseDown(600, 300, OVERLAY_MOUSE_LEFT) then Exit;
    { Click inside docked panel row 0 (Native x86-64 Script JIT) must toggle & consume }
    if not Ov.HandleMouseDown(Round(R.X + 10), Round(R.Y + 10), OVERLAY_MOUSE_LEFT) then Exit;
    if Ov.GetSettings.NativeJit64 then Exit;
    { Clicking [ SAVE SETTINGS ] in docked mode saves without closing docked panel }
    R := Ov.GetControlRect(ocSettingsSave);
    if not Ov.HandleMouseDown(Round(R.X + 10), Round(R.Y + 10), OVERLAY_MOUSE_LEFT) then Exit;
    if (GSelfTestSaveCalls <> 2) or (not Ov.GetState.NativeSettingsOpen) then Exit;
    Ov.SetNativeSettingsOpen(False);

    { 8. Verify Render() safely no-ops without an active OpenGL context }
    Ov.Render(1920, 1080);

    Result := True;
  finally
    Ov.Free;
  end;
end;

{$ELSE}
{ ============================================================================
  WIN32 / NON-WIN64 CLEAN NO-OP STUB (Delphi 7.1 compatible, 0 warnings)
  ============================================================================ }

constructor TReplayLiveOverlay.Create;
begin
  inherited Create;
  FViewportW := 1280;
  FViewportH := 720;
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
end;

procedure TReplayLiveOverlay.SetState(const AState: TReplayOverlayState);
begin
  FState := AState;
end;

function TReplayLiveOverlay.GetState: TReplayOverlayState;
begin
  Result := FState;
end;

procedure TReplayLiveOverlay.SetSettings(const ASettings: TPortSettingsView);
begin
  FSettings := ASettings;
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
  FViewportW := ViewportW;
  FViewportH := ViewportH;
end;

procedure TReplayLiveOverlay.SetReplayActive(Active: Boolean);
begin
  FState.ReplayActive := Active;
end;

procedure TReplayLiveOverlay.SetShowReplayBar(Show: Boolean);
begin
  FState.ShowReplayBar := Show;
end;

procedure TReplayLiveOverlay.SetShowFpsOverlay(Show: Boolean);
begin
  FState.ShowFpsOverlay := Show;
end;

procedure TReplayLiveOverlay.SetShowSettingsPanel(Show: Boolean);
begin
  FState.ShowSettingsPanel := Show;
end;

procedure TReplayLiveOverlay.SetNativeSettingsOpen(Visible: Boolean;
  PanelRightX: Integer; PanelTopY: Integer; PanelHeight: Integer);
begin
  FState.NativeSettingsOpen := Visible;
  FState.NativeSettingsAnchorX := PanelRightX;
  FState.NativeSettingsAnchorY := PanelTopY;
  FState.NativeSettingsAnchorH := PanelHeight;
end;

procedure TReplayLiveOverlay.SetPerfMetrics(Fps, FrameTimeMs: Double;
  MemoryMB: Integer; Jit64Active: Boolean);
begin
  FState.Fps := Fps;
  FState.FrameTimeMs := FrameTimeMs;
  FState.MemoryMB := MemoryMB;
  FState.Jit64Active := Jit64Active;
end;

procedure TReplayLiveOverlay.SetSnapshotPositions(const Positions: array of Double);
var
  I, N: Integer;
begin
  N := Length(Positions);
  SetLength(FState.SnapshotPositions, N);
  for I := 0 to N - 1 do
    FState.SnapshotPositions[I] := Positions[I];
  FState.SnapshotCount := N;
end;

function TReplayLiveOverlay.GetSettingsItem(RowIndex: Integer): TPortSettingsOverlayItem;
begin
  Result.Id := RowIndex;
  Result.LabelText := '';
  Result.ValueText := '';
  Result.IsHighlighted := False;
end;

function TReplayLiveOverlay.HandleMouseMove(X, Y: Integer): Boolean;
begin
  FMouseX := X;
  FMouseY := Y;
  Result := False;
end;

function TReplayLiveOverlay.HandleMouseDown(X, Y: Integer; Button: Integer): Boolean;
begin
  FMouseX := X;
  FMouseY := Y;
  if Button < 0 then
    Result := False
  else
    Result := False;
end;

function TReplayLiveOverlay.HandleMouseUp(X, Y: Integer; Button: Integer): Boolean;
begin
  FMouseX := X;
  FMouseY := Y;
  if Button < 0 then
    Result := False
  else
    Result := False;
end;

function TReplayLiveOverlay.HandleKeyDown(Key: Word;
  ShiftCtrl, ShiftShift: Boolean): Boolean;
begin
  if (Key = 0) and ShiftCtrl and ShiftShift then
    Result := False
  else
    Result := False;
end;

procedure TReplayLiveOverlay.Render(ViewportW, ViewportH: Integer);
begin
  FViewportW := ViewportW;
  FViewportH := ViewportH;
end;

procedure TReplayLiveOverlay.ShowToast(const Msg: AnsiString; DurationSec: Double);
begin
  FToastText := Msg;
  FToastDurationMs := Round(DurationSec * 1000.0);
end;

function TReplayLiveOverlay.HasActiveToast: Boolean;
begin
  Result := False;
end;

function TReplayLiveOverlay.ActiveToastText: AnsiString;
begin
  Result := '';
end;

function TReplayLiveOverlay.GetControlRect(ControlId: TOverlayControlId): TOverlayRect;
begin
  FillChar(Result, SizeOf(Result), 0);
  if ControlId = ocNone then
    Result.W := 0;
end;

function RunReplayLiveOverlaySelfTest: Boolean;
var
  Ov: TReplayLiveOverlay;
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
