unit XCameraModern;

{$IFDEF FPC}
  {$MODE DELPHI}
{$ENDIF}

{******************************************************************************
  XCameraModern - Modern RTS Camera Upgrade Module for Cossacks 3 (Act 2)

  Standalone, pure-math camera controller with zero VCL/OpenGL dependencies.
  Compiles cleanly under both Free Pascal 3.2.2 (x86_64-win64, -Mdelphi) and
  Borland Delphi 7.1 (DCC32.EXE).

  Features:
    - Opt-in [ModernCamera] configuration loader/saver for cossacks.ini
    - Unlocked altitude zoom range (e.g. MinHeight 60 .. MaxHeight 1600+)
    - Frame-rate independent exponential damping for zoom, pitch, yaw, and pan
    - Tactical auto-pitch curve coupled to zoom + optional free-pitch hold
    - Smoothly accelerated/decelerated WASD, edge-scroll, and middle-drag pan
    - Automatic ultrawide (21:9 / 32:9) FOV and TOSWCamera focal-length scaling
    - Built-in deterministic self-test suite (RunModernCameraSelfTest)
******************************************************************************}

interface

uses
  SysUtils, Classes, Math, IniFiles;

const
  MODERN_CAMERA_INI_SECTION = 'ModernCamera';
  MODERN_CAMERA_MAX_DT      = 0.25;  // Clamp frame spikes for pan integration

type
  TCameraVec2 = record
    X: Double;
    Y: Double;
  end;

  TCameraVec3 = record
    X: Double;
    Y: Double;
    Z: Double;
  end;

  TCameraBounds2D = record
    Enabled: Boolean;
    MinX: Double;
    MaxX: Double;
    MinZ: Double;
    MaxZ: Double;
  end;

  TModernCameraConfig = record
    // Opt-in master toggle (False by default when [ModernCamera] is absent)
    Enabled: Boolean;

    // Unlocked zoom / altitude limits (world units above target terrain)
    MinHeight: Double;
    MaxHeight: Double;
    DefaultHeight: Double;
    ZoomStep: Double;
    ProportionalZoom: Boolean;

    // Exponential damping rates in 1/seconds: alpha = 1 - exp(-rate * dt)
    // A per-axis rate <= 0 falls back to SmoothFactor.
    SmoothFactor: Double;
    ZoomSmoothFactor: Double;
    PitchSmoothFactor: Double;
    YawSmoothFactor: Double;
    PanSmoothFactor: Double;

    // Tactical pitch/tilt curve & optional free-pitch hold (degrees from horizon)
    AutoPitchCurve: Boolean;
    AutoPitchPower: Double;
    MinPitchDeg: Double;
    MaxPitchDeg: Double;
    AllowFreePitchHold: Boolean;
    FreePitchMinDeg: Double;
    FreePitchMaxDeg: Double;
    ReturnToPitchCurveOnZoom: Boolean;

    // Panning: edge-scroll, WASD, middle-mouse drag with smooth accel/decel
    EdgeScrollEnabled: Boolean;
    EdgeScrollMarginPx: Integer;
    EdgeScrollSpeed: Double;
    WasdPanEnabled: Boolean;
    WasdPanSpeed: Double;
    MiddleDragPanEnabled: Boolean;
    MiddleDragSensitivity: Double;
    PanAcceleration: Double;
    PanDeceleration: Double;
    PanHeightScale: Double;
    YawRotateSpeedDeg: Double;
    MouseRotateSensitivity: Double;

    // Ultrawide (21:9 / 32:9) aspect-ratio FOV & focal-length compensation
    UltrawideFOVCompensation: Boolean;
    BaseVerticalFOVDeg: Double;
    ReferenceAspectRatio: Double;
    MaxHorizontalFOVDeg: Double;
    UltrawideBlend: Double;
    BaseFocalLength: Double;
    ReferenceViewportHeight: Integer;
    BaseDepthOfView: Double;
    DepthOfViewHeightFactor: Double;
  end;

  TModernCameraController = class(TObject)
  private
    FConfig: TModernCameraConfig;
    FBounds: TCameraBounds2D;

    // Smoothed live camera state
    FTargetPos: TCameraVec3;
    FCameraPos: TCameraVec3;
    FCameraOffset: TCameraVec3;
    FCurrentHeight: Double;
    FCurrentPitchDeg: Double;
    FCurrentYawDeg: Double;
    FPanVelocity: TCameraVec2;

    // Desired target state chased by exponential dampers
    FDesiredTargetPos: TCameraVec3;
    FDesiredHeight: Double;
    FDesiredPitchDeg: Double;
    FDesiredYawDeg: Double;
    FTerrainHeight: Double;

    // Free-pitch state
    FFreePitchHold: Boolean;
    FFreePitchActive: Boolean;

    // Per-frame input accumulators
    FWasdInput: TCameraVec2;
    FEdgeScrollInput: TCameraVec2;
    FDragPanDeltaPx: TCameraVec2;
    FYawInputRate: Double;

    // Viewport & derived optical state
    FViewportWidth: Integer;
    FViewportHeight: Integer;
    FEffectiveVFOVDeg: Double;
    FEffectiveHFOVDeg: Double;
    FEffectiveFocalLength: Double;
    FEffectiveFarClip: Double;

    function EffectiveRate(SpecificRate: Double): Double;
    procedure ClampPointToBounds(var X, Z: Double; ZeroVelocityOnClamp: Boolean);
    procedure RecomputeDerivedVectors;
    procedure RecomputeOpticalState;
  public
    constructor Create;
    constructor CreateWithConfig(const AConfig: TModernCameraConfig);

    // Configuration & environment setup
    procedure SetConfig(const AConfig: TModernCameraConfig);
    procedure Reset(TargetX, TargetY, TargetZ: Double);
    procedure SetMapBounds(MinX, MaxX, MinZ, MaxZ: Double; Enabled: Boolean = True);
    procedure SetViewportSize(Width, Height: Integer);
    procedure SetTerrainHeight(Height: Double);

    // Zoom control (WheelSteps > 0 zooms in / lowers height, < 0 zooms out)
    procedure AddZoomDelta(WheelSteps: Double);
    procedure SetTargetHeight(Height: Double; Immediate: Boolean = False);
    function GetZoomRatio: Double;
    function GetDesiredZoomRatio: Double;

    // Pitch & yaw control
    procedure SetFreePitchHold(Held: Boolean);
    procedure AddPitchDelta(DeltaDeg: Double);
    procedure SetTargetPitch(PitchDeg: Double; Immediate: Boolean = False);
    procedure AddYawDelta(DeltaDeg: Double);
    procedure SetTargetYaw(YawDeg: Double; Immediate: Boolean = False);
    procedure SetYawInput(Rate: Double);
    function EvaluateAutoPitch(ZoomRatio: Double): Double;

    // Panning control (WASD, edge-scroll, middle-mouse drag)
    procedure SetWasdInput(RightAxis, ForwardAxis: Double);
    procedure UpdateEdgeScrollFromCursor(CursorX, CursorY: Integer; WindowFocused: Boolean = True);
    procedure AddMiddleMouseDrag(DeltaPixelsX, DeltaPixelsY: Double);
    procedure PanByLocalDelta(RightUnits, ForwardUnits: Double);
    procedure SetTargetPosition(X, Z: Double; Immediate: Boolean = False);
    procedure StopPanning;

    // Main pure-math simulation step
    procedure Update(DeltaSeconds: Double);

    // TXCamera bridge helpers (Single precision for OSWVectorTypes.TAffineVector)
    procedure SyncFromEngine(TargetX, TargetY, TargetZ, OffsetX, OffsetY, OffsetZ: Single);
    procedure GetEnginePositions(out TargetX, TargetY, TargetZ, OffsetX, OffsetY, OffsetZ: Single);
    procedure GetGroundBasis(out ForwardX, ForwardZ, RightX, RightZ: Double);

    // Read-only state inspection properties
    property Config: TModernCameraConfig read FConfig;
    property Bounds: TCameraBounds2D read FBounds;
    property TargetPos: TCameraVec3 read FTargetPos;
    property CameraPos: TCameraVec3 read FCameraPos;
    property CameraOffset: TCameraVec3 read FCameraOffset;
    property DesiredTargetPos: TCameraVec3 read FDesiredTargetPos;
    property CurrentHeight: Double read FCurrentHeight;
    property DesiredHeight: Double read FDesiredHeight;
    property CurrentPitchDeg: Double read FCurrentPitchDeg;
    property DesiredPitchDeg: Double read FDesiredPitchDeg;
    property CurrentYawDeg: Double read FCurrentYawDeg;
    property DesiredYawDeg: Double read FDesiredYawDeg;
    property PanVelocity: TCameraVec2 read FPanVelocity;
    property FreePitchHold: Boolean read FFreePitchHold;
    property FreePitchActive: Boolean read FFreePitchActive;
    property ViewportWidth: Integer read FViewportWidth;
    property ViewportHeight: Integer read FViewportHeight;
    property EffectiveVFOVDeg: Double read FEffectiveVFOVDeg;
    property EffectiveHFOVDeg: Double read FEffectiveHFOVDeg;
    property EffectiveFocalLength: Double read FEffectiveFocalLength;
    property EffectiveFarClip: Double read FEffectiveFarClip;
  end;

// Vector constructors
function CameraVec2(X, Y: Double): TCameraVec2;
function CameraVec3(X, Y, Z: Double): TCameraVec3;

// Configuration defaults, sanitization, and INI persistence
function DefaultModernCameraConfig: TModernCameraConfig;
procedure SanitizeModernCameraConfig(var Cfg: TModernCameraConfig);
function LoadModernCameraConfigFromIni(Ini: TCustomIniFile; out Cfg: TModernCameraConfig): Boolean;
procedure SaveModernCameraConfigToIni(Ini: TCustomIniFile; const Cfg: TModernCameraConfig);
function LoadModernCameraConfig(const IniFileName: string; out Cfg: TModernCameraConfig): Boolean;
function SaveModernCameraConfig(const IniFileName: string; const Cfg: TModernCameraConfig): Boolean;

// Frame-rate independent math & angle helpers
function ClampDouble(Value, MinVal, MaxVal: Double): Double;
function ExpDampFactor(SmoothRate, DeltaSeconds: Double): Double;
function ExpDamp(Current, Target, SmoothRate, DeltaSeconds: Double): Double;
function WrapAngleDeg(AngleDeg: Double): Double;
function ShortestAngleDeltaDeg(FromDeg, ToDeg: Double): Double;

// Ultrawide FOV & TOSWCamera focal-length compensation
function ComputeHorizontalFOVDeg(VerticalFOVDeg, AspectRatio: Double): Double;
function ComputeVerticalFOVDeg(HorizontalFOVDeg, AspectRatio: Double): Double;
procedure ComputeUltrawideFOV(BaseVFOVDeg, RefAspect, MaxHFOVDeg, Blend: Double;
  ViewportWidth, ViewportHeight: Integer; out OutVFOVDeg, OutHFOVDeg: Double);
function ComputeCompensatedFocalLength(BaseFocalLength: Double; RefHeightPx: Integer;
  BaseVFOVDeg, EffectiveVFOVDeg: Double; ViewportHeight: Integer): Double;

// Built-in pure-math self-test (returns True iff all assertions pass)
function RunModernCameraSelfTest: Boolean;

implementation

const
  DEG_TO_RAD = Pi / 180.0;
  RAD_TO_DEG = 180.0 / Pi;
  EPSILON    = 1.0e-6;

{ Locale-independent float serialization using System.Str / System.Val so
  cossacks.ini always uses '.' regardless of Windows regional settings. }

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

function FormatInvariantFloat(Value: Double): string;
var
  S: string;
  DotPos, EndPos: Integer;
begin
  Str(Value:0:6, S);
  S := Trim(S);
  DotPos := Pos('.', S);
  if DotPos > 0 then
  begin
    EndPos := Length(S);
    while (EndPos > DotPos + 1) and (S[EndPos] = '0') do
      Dec(EndPos);
    S := Copy(S, 1, EndPos);
  end;
  if S = '-0.0' then
    S := '0.0';
  Result := S;
end;

function ReadIniFloat(Ini: TCustomIniFile; const Section, Key: string; DefaultVal: Double): Double;
begin
  Result := ParseInvariantFloat(Ini.ReadString(Section, Key, ''), DefaultVal);
end;

procedure WriteIniFloat(Ini: TCustomIniFile; const Section, Key: string; Value: Double);
begin
  Ini.WriteString(Section, Key, FormatInvariantFloat(Value));
end;

function CameraVec2(X, Y: Double): TCameraVec2;
begin
  Result.X := X;
  Result.Y := Y;
end;

function CameraVec3(X, Y, Z: Double): TCameraVec3;
begin
  Result.X := X;
  Result.Y := Y;
  Result.Z := Z;
end;

function ClampDouble(Value, MinVal, MaxVal: Double): Double;
begin
  if Value < MinVal then
    Result := MinVal
  else if Value > MaxVal then
    Result := MaxVal
  else
    Result := Value;
end;

function ExpDampFactor(SmoothRate, DeltaSeconds: Double): Double;
begin
  if DeltaSeconds <= 0.0 then
    Result := 0.0
  else if SmoothRate <= 0.0 then
    Result := 1.0
  else if SmoothRate * DeltaSeconds > 50.0 then
    Result := 1.0
  else
    Result := 1.0 - Exp(-SmoothRate * DeltaSeconds);
end;

function ExpDamp(Current, Target, SmoothRate, DeltaSeconds: Double): Double;
var
  Alpha: Double;
begin
  Alpha := ExpDampFactor(SmoothRate, DeltaSeconds);
  Result := Current + (Target - Current) * Alpha;
end;

function WrapAngleDeg(AngleDeg: Double): Double;
begin
  Result := AngleDeg - 360.0 * Floor((AngleDeg + 180.0) / 360.0);
  if Result >= 180.0 then
    Result := Result - 360.0;
end;

function ShortestAngleDeltaDeg(FromDeg, ToDeg: Double): Double;
begin
  Result := WrapAngleDeg(ToDeg - FromDeg);
end;

function ComputeHorizontalFOVDeg(VerticalFOVDeg, AspectRatio: Double): Double;
var
  HalfVRad, TanHalfH: Double;
begin
  if AspectRatio <= EPSILON then
    AspectRatio := 1.0;
  HalfVRad := ClampDouble(VerticalFOVDeg, 1.0, 175.0) * 0.5 * DEG_TO_RAD;
  TanHalfH := Tan(HalfVRad) * AspectRatio;
  Result := 2.0 * ArcTan(TanHalfH) * RAD_TO_DEG;
end;

function ComputeVerticalFOVDeg(HorizontalFOVDeg, AspectRatio: Double): Double;
var
  HalfHRad, TanHalfV: Double;
begin
  if AspectRatio <= EPSILON then
    AspectRatio := 1.0;
  HalfHRad := ClampDouble(HorizontalFOVDeg, 1.0, 175.0) * 0.5 * DEG_TO_RAD;
  TanHalfV := Tan(HalfHRad) / AspectRatio;
  Result := 2.0 * ArcTan(TanHalfV) * RAD_TO_DEG;
end;

procedure ComputeUltrawideFOV(BaseVFOVDeg, RefAspect, MaxHFOVDeg, Blend: Double;
  ViewportWidth, ViewportHeight: Integer; out OutVFOVDeg, OutHFOVDeg: Double);
var
  Aspect, ClampedBlend, BaseHFOV, HorPlusHFOV, VertMinusVFOV: Double;
  TargetVFOV, TargetHFOV: Double;
begin
  BaseVFOVDeg := ClampDouble(BaseVFOVDeg, 15.0, 110.0);
  if RefAspect <= EPSILON then
    RefAspect := 16.0 / 9.0;
  MaxHFOVDeg := ClampDouble(MaxHFOVDeg, 60.0, 165.0);
  ClampedBlend := ClampDouble(Blend, 0.0, 1.0);

  if (ViewportWidth <= 0) or (ViewportHeight <= 0) then
    Aspect := RefAspect
  else
    Aspect := ViewportWidth / ViewportHeight;

  if Aspect <= RefAspect + EPSILON then
  begin
    // Standard or narrower display (e.g. 16:9, 16:10, 4:3): preserve BaseVFOVDeg
    // or gently expand VFOV on narrow screens to keep horizontal visibility.
    if Aspect < RefAspect - EPSILON then
    begin
      BaseHFOV := ComputeHorizontalFOVDeg(BaseVFOVDeg, RefAspect);
      VertMinusVFOV := ComputeVerticalFOVDeg(BaseHFOV, Aspect);
      // Blend=0 keeps Hor+ constant VFOV; Blend>0 preserves more HFOV on 4:3
      TargetVFOV := BaseVFOVDeg + (VertMinusVFOV - BaseVFOVDeg) * ClampedBlend;
      TargetVFOV := ClampDouble(TargetVFOV, BaseVFOVDeg, 90.0);
    end
    else
      TargetVFOV := BaseVFOVDeg;
    TargetHFOV := ComputeHorizontalFOVDeg(TargetVFOV, Aspect);
  end
  else
  begin
    // Ultrawide display (21:9, 32:9, etc.):
    // Blend = 0.0 -> pure Hor+ (constant VFOV, expanded HFOV)
    // Blend > 0.0 -> partial Vert- compression to reduce edge stretching
    BaseHFOV := ComputeHorizontalFOVDeg(BaseVFOVDeg, RefAspect);
    HorPlusHFOV := ComputeHorizontalFOVDeg(BaseVFOVDeg, Aspect);
    TargetHFOV := HorPlusHFOV + (BaseHFOV - HorPlusHFOV) * ClampedBlend;

    // Enforce hard upper bound on HFOV (critical for 32:9 / triple-monitor)
    if TargetHFOV > MaxHFOVDeg then
      TargetHFOV := MaxHFOVDeg;

    TargetVFOV := ComputeVerticalFOVDeg(TargetHFOV, Aspect);
  end;

  OutVFOVDeg := TargetVFOV;
  OutHFOVDeg := TargetHFOV;
end;

function ComputeCompensatedFocalLength(BaseFocalLength: Double; RefHeightPx: Integer;
  BaseVFOVDeg, EffectiveVFOVDeg: Double; ViewportHeight: Integer): Double;
var
  HeightScale, FovScale, BaseTan, EffTan: Double;
begin
  if BaseFocalLength <= EPSILON then
    BaseFocalLength := 50.0;
  if RefHeightPx <= 0 then
    RefHeightPx := 1080;
  if ViewportHeight <= 0 then
    ViewportHeight := RefHeightPx;

  HeightScale := ViewportHeight / RefHeightPx;
  BaseTan := Tan(ClampDouble(BaseVFOVDeg, 5.0, 170.0) * 0.5 * DEG_TO_RAD);
  EffTan := Tan(ClampDouble(EffectiveVFOVDeg, 5.0, 170.0) * 0.5 * DEG_TO_RAD);
  if EffTan <= EPSILON then
    FovScale := 1.0
  else
    FovScale := BaseTan / EffTan;

  // Derived from OSWScene.pas TOSWCamera.ApplyPerspective:
  //   tan(VFOV / 2) = (25.4 * ViewportHeight) / (4 * DPI * FocalLength * SceneScaleY)
  Result := BaseFocalLength * HeightScale * FovScale;
end;

function DefaultModernCameraConfig: TModernCameraConfig;
begin
  FillChar(Result, SizeOf(Result), 0);

  // Opt-in by default so vanilla installs behave identically until enabled
  Result.Enabled := False;

  // Unlocked zoom altitude (vanilla ceiling is much lower)
  Result.MinHeight := 60.0;
  Result.MaxHeight := 1600.0;
  Result.DefaultHeight := 420.0;
  Result.ZoomStep := 85.0;
  Result.ProportionalZoom := True;

  // Frame-rate independent exponential smoothing rates (1/sec)
  Result.SmoothFactor := 12.0;
  Result.ZoomSmoothFactor := 10.0;
  Result.PitchSmoothFactor := 12.0;
  Result.YawSmoothFactor := 14.0;
  Result.PanSmoothFactor := 14.0;

  // Tactical auto-pitch curve + optional free-pitch hold
  Result.AutoPitchCurve := True;
  Result.AutoPitchPower := 0.65;
  Result.MinPitchDeg := 22.0;
  Result.MaxPitchDeg := 78.0;
  Result.AllowFreePitchHold := True;
  Result.FreePitchMinDeg := 12.0;
  Result.FreePitchMaxDeg := 86.0;
  Result.ReturnToPitchCurveOnZoom := True;

  // Smooth panning (edge-scroll, WASD, middle-mouse drag)
  Result.EdgeScrollEnabled := True;
  Result.EdgeScrollMarginPx := 16;
  Result.EdgeScrollSpeed := 650.0;
  Result.WasdPanEnabled := True;
  Result.WasdPanSpeed := 750.0;
  Result.MiddleDragPanEnabled := True;
  Result.MiddleDragSensitivity := 1.0;
  Result.PanAcceleration := 14.0;
  Result.PanDeceleration := 12.0;
  Result.PanHeightScale := 1.0;
  Result.YawRotateSpeedDeg := 90.0;
  Result.MouseRotateSensitivity := 0.25;

  // Ultrawide FOV & TOSWCamera focal-length compensation
  Result.UltrawideFOVCompensation := True;
  Result.BaseVerticalFOVDeg := 45.0;
  Result.ReferenceAspectRatio := 16.0 / 9.0;
  Result.MaxHorizontalFOVDeg := 120.0;
  Result.UltrawideBlend := 0.0; // Pure Hor+ up to MaxHorizontalFOVDeg
  Result.BaseFocalLength := 50.0;
  Result.ReferenceViewportHeight := 1080;
  Result.BaseDepthOfView := 2400.0;
  Result.DepthOfViewHeightFactor := 2.5;
end;

procedure SanitizeModernCameraConfig(var Cfg: TModernCameraConfig);
var
  Tmp: Double;
begin
  if Cfg.MinHeight < 5.0 then
    Cfg.MinHeight := 5.0;
  if Cfg.MaxHeight < Cfg.MinHeight + 10.0 then
    Cfg.MaxHeight := Cfg.MinHeight + 10.0;
  if Cfg.MaxHeight > 8000.0 then
    Cfg.MaxHeight := 8000.0;
  Cfg.DefaultHeight := ClampDouble(Cfg.DefaultHeight, Cfg.MinHeight, Cfg.MaxHeight);
  if Cfg.ZoomStep <= 0.0 then
    Cfg.ZoomStep := 85.0;

  Cfg.SmoothFactor := ClampDouble(Cfg.SmoothFactor, 0.0, 200.0);
  if Cfg.ZoomSmoothFactor < 0.0 then Cfg.ZoomSmoothFactor := 0.0;
  if Cfg.PitchSmoothFactor < 0.0 then Cfg.PitchSmoothFactor := 0.0;
  if Cfg.YawSmoothFactor < 0.0 then Cfg.YawSmoothFactor := 0.0;
  if Cfg.PanSmoothFactor < 0.0 then Cfg.PanSmoothFactor := 0.0;

  Cfg.AutoPitchPower := ClampDouble(Cfg.AutoPitchPower, 0.1, 4.0);
  Cfg.FreePitchMinDeg := ClampDouble(Cfg.FreePitchMinDeg, 5.0, 85.0);
  Cfg.FreePitchMaxDeg := ClampDouble(Cfg.FreePitchMaxDeg, Cfg.FreePitchMinDeg + 1.0, 88.0);
  Cfg.MinPitchDeg := ClampDouble(Cfg.MinPitchDeg, Cfg.FreePitchMinDeg, Cfg.FreePitchMaxDeg);
  Cfg.MaxPitchDeg := ClampDouble(Cfg.MaxPitchDeg, Cfg.FreePitchMinDeg, Cfg.FreePitchMaxDeg);
  if Cfg.MinPitchDeg > Cfg.MaxPitchDeg then
  begin
    Tmp := Cfg.MinPitchDeg;
    Cfg.MinPitchDeg := Cfg.MaxPitchDeg;
    Cfg.MaxPitchDeg := Tmp;
  end;

  if Cfg.EdgeScrollMarginPx < 1 then
    Cfg.EdgeScrollMarginPx := 1
  else if Cfg.EdgeScrollMarginPx > 256 then
    Cfg.EdgeScrollMarginPx := 256;
  if Cfg.EdgeScrollSpeed < 0.0 then Cfg.EdgeScrollSpeed := 0.0;
  if Cfg.WasdPanSpeed < 0.0 then Cfg.WasdPanSpeed := 0.0;
  if Cfg.MiddleDragSensitivity < 0.0 then Cfg.MiddleDragSensitivity := 0.0;
  Cfg.PanAcceleration := ClampDouble(Cfg.PanAcceleration, 0.1, 200.0);
  Cfg.PanDeceleration := ClampDouble(Cfg.PanDeceleration, 0.1, 200.0);
  Cfg.PanHeightScale := ClampDouble(Cfg.PanHeightScale, 0.0, 4.0);
  if Cfg.YawRotateSpeedDeg < 0.0 then Cfg.YawRotateSpeedDeg := 0.0;
  if Cfg.MouseRotateSensitivity < 0.0 then Cfg.MouseRotateSensitivity := 0.0;

  Cfg.BaseVerticalFOVDeg := ClampDouble(Cfg.BaseVerticalFOVDeg, 20.0, 100.0);
  Cfg.ReferenceAspectRatio := ClampDouble(Cfg.ReferenceAspectRatio, 1.0, 4.0);
  Cfg.MaxHorizontalFOVDeg := ClampDouble(Cfg.MaxHorizontalFOVDeg, 70.0, 160.0);
  Cfg.UltrawideBlend := ClampDouble(Cfg.UltrawideBlend, 0.0, 1.0);
  Cfg.BaseFocalLength := ClampDouble(Cfg.BaseFocalLength, 10.0, 200.0);
  if Cfg.ReferenceViewportHeight < 240 then
    Cfg.ReferenceViewportHeight := 1080;
  if Cfg.BaseDepthOfView < 100.0 then
    Cfg.BaseDepthOfView := 100.0;
  Cfg.DepthOfViewHeightFactor := ClampDouble(Cfg.DepthOfViewHeightFactor, 0.0, 20.0);
end;

function LoadModernCameraConfigFromIni(Ini: TCustomIniFile; out Cfg: TModernCameraConfig): Boolean;
begin
  Cfg := DefaultModernCameraConfig;
  if (Ini = nil) or (not Ini.SectionExists(MODERN_CAMERA_INI_SECTION)) then
  begin
    Result := False;
    Exit;
  end;

  Result := True;
  Cfg.Enabled := Ini.ReadBool(MODERN_CAMERA_INI_SECTION, 'Enabled', Cfg.Enabled);

  Cfg.MinHeight := ReadIniFloat(Ini, MODERN_CAMERA_INI_SECTION, 'MinHeight', Cfg.MinHeight);
  Cfg.MaxHeight := ReadIniFloat(Ini, MODERN_CAMERA_INI_SECTION, 'MaxHeight', Cfg.MaxHeight);
  Cfg.DefaultHeight := ReadIniFloat(Ini, MODERN_CAMERA_INI_SECTION, 'DefaultHeight', Cfg.DefaultHeight);
  Cfg.ZoomStep := ReadIniFloat(Ini, MODERN_CAMERA_INI_SECTION, 'ZoomStep', Cfg.ZoomStep);
  Cfg.ProportionalZoom := Ini.ReadBool(MODERN_CAMERA_INI_SECTION, 'ProportionalZoom', Cfg.ProportionalZoom);

  Cfg.SmoothFactor := ReadIniFloat(Ini, MODERN_CAMERA_INI_SECTION, 'SmoothFactor', Cfg.SmoothFactor);
  Cfg.ZoomSmoothFactor := ReadIniFloat(Ini, MODERN_CAMERA_INI_SECTION, 'ZoomSmoothFactor', Cfg.ZoomSmoothFactor);
  Cfg.PitchSmoothFactor := ReadIniFloat(Ini, MODERN_CAMERA_INI_SECTION, 'PitchSmoothFactor', Cfg.PitchSmoothFactor);
  Cfg.YawSmoothFactor := ReadIniFloat(Ini, MODERN_CAMERA_INI_SECTION, 'YawSmoothFactor', Cfg.YawSmoothFactor);
  Cfg.PanSmoothFactor := ReadIniFloat(Ini, MODERN_CAMERA_INI_SECTION, 'PanSmoothFactor', Cfg.PanSmoothFactor);

  Cfg.AutoPitchCurve := Ini.ReadBool(MODERN_CAMERA_INI_SECTION, 'AutoPitchCurve', Cfg.AutoPitchCurve);
  Cfg.AutoPitchPower := ReadIniFloat(Ini, MODERN_CAMERA_INI_SECTION, 'AutoPitchPower', Cfg.AutoPitchPower);
  Cfg.MinPitchDeg := ReadIniFloat(Ini, MODERN_CAMERA_INI_SECTION, 'MinPitchDeg', Cfg.MinPitchDeg);
  Cfg.MaxPitchDeg := ReadIniFloat(Ini, MODERN_CAMERA_INI_SECTION, 'MaxPitchDeg', Cfg.MaxPitchDeg);
  Cfg.AllowFreePitchHold := Ini.ReadBool(MODERN_CAMERA_INI_SECTION, 'AllowFreePitchHold', Cfg.AllowFreePitchHold);
  Cfg.FreePitchMinDeg := ReadIniFloat(Ini, MODERN_CAMERA_INI_SECTION, 'FreePitchMinDeg', Cfg.FreePitchMinDeg);
  Cfg.FreePitchMaxDeg := ReadIniFloat(Ini, MODERN_CAMERA_INI_SECTION, 'FreePitchMaxDeg', Cfg.FreePitchMaxDeg);
  Cfg.ReturnToPitchCurveOnZoom := Ini.ReadBool(MODERN_CAMERA_INI_SECTION, 'ReturnToPitchCurveOnZoom', Cfg.ReturnToPitchCurveOnZoom);

  Cfg.EdgeScrollEnabled := Ini.ReadBool(MODERN_CAMERA_INI_SECTION, 'EdgeScrollEnabled', Cfg.EdgeScrollEnabled);
  Cfg.EdgeScrollMarginPx := Ini.ReadInteger(MODERN_CAMERA_INI_SECTION, 'EdgeScrollMarginPx', Cfg.EdgeScrollMarginPx);
  Cfg.EdgeScrollSpeed := ReadIniFloat(Ini, MODERN_CAMERA_INI_SECTION, 'EdgeScrollSpeed', Cfg.EdgeScrollSpeed);
  Cfg.WasdPanEnabled := Ini.ReadBool(MODERN_CAMERA_INI_SECTION, 'WasdPanEnabled', Cfg.WasdPanEnabled);
  Cfg.WasdPanSpeed := ReadIniFloat(Ini, MODERN_CAMERA_INI_SECTION, 'WasdPanSpeed', Cfg.WasdPanSpeed);
  Cfg.MiddleDragPanEnabled := Ini.ReadBool(MODERN_CAMERA_INI_SECTION, 'MiddleDragPanEnabled', Cfg.MiddleDragPanEnabled);
  Cfg.MiddleDragSensitivity := ReadIniFloat(Ini, MODERN_CAMERA_INI_SECTION, 'MiddleDragSensitivity', Cfg.MiddleDragSensitivity);
  Cfg.PanAcceleration := ReadIniFloat(Ini, MODERN_CAMERA_INI_SECTION, 'PanAcceleration', Cfg.PanAcceleration);
  Cfg.PanDeceleration := ReadIniFloat(Ini, MODERN_CAMERA_INI_SECTION, 'PanDeceleration', Cfg.PanDeceleration);
  Cfg.PanHeightScale := ReadIniFloat(Ini, MODERN_CAMERA_INI_SECTION, 'PanHeightScale', Cfg.PanHeightScale);
  Cfg.YawRotateSpeedDeg := ReadIniFloat(Ini, MODERN_CAMERA_INI_SECTION, 'YawRotateSpeedDeg', Cfg.YawRotateSpeedDeg);
  Cfg.MouseRotateSensitivity := ReadIniFloat(Ini, MODERN_CAMERA_INI_SECTION, 'MouseRotateSensitivity', Cfg.MouseRotateSensitivity);

  Cfg.UltrawideFOVCompensation := Ini.ReadBool(MODERN_CAMERA_INI_SECTION, 'UltrawideFOVCompensation', Cfg.UltrawideFOVCompensation);
  Cfg.BaseVerticalFOVDeg := ReadIniFloat(Ini, MODERN_CAMERA_INI_SECTION, 'BaseVerticalFOVDeg', Cfg.BaseVerticalFOVDeg);
  Cfg.ReferenceAspectRatio := ReadIniFloat(Ini, MODERN_CAMERA_INI_SECTION, 'ReferenceAspectRatio', Cfg.ReferenceAspectRatio);
  Cfg.MaxHorizontalFOVDeg := ReadIniFloat(Ini, MODERN_CAMERA_INI_SECTION, 'MaxHorizontalFOVDeg', Cfg.MaxHorizontalFOVDeg);
  Cfg.UltrawideBlend := ReadIniFloat(Ini, MODERN_CAMERA_INI_SECTION, 'UltrawideBlend', Cfg.UltrawideBlend);
  Cfg.BaseFocalLength := ReadIniFloat(Ini, MODERN_CAMERA_INI_SECTION, 'BaseFocalLength', Cfg.BaseFocalLength);
  Cfg.ReferenceViewportHeight := Ini.ReadInteger(MODERN_CAMERA_INI_SECTION, 'ReferenceViewportHeight', Cfg.ReferenceViewportHeight);
  Cfg.BaseDepthOfView := ReadIniFloat(Ini, MODERN_CAMERA_INI_SECTION, 'BaseDepthOfView', Cfg.BaseDepthOfView);
  Cfg.DepthOfViewHeightFactor := ReadIniFloat(Ini, MODERN_CAMERA_INI_SECTION, 'DepthOfViewHeightFactor', Cfg.DepthOfViewHeightFactor);

  SanitizeModernCameraConfig(Cfg);
end;

procedure SaveModernCameraConfigToIni(Ini: TCustomIniFile; const Cfg: TModernCameraConfig);
var
  Clean: TModernCameraConfig;
begin
  if Ini = nil then
    Exit;
  Clean := Cfg;
  SanitizeModernCameraConfig(Clean);

  Ini.WriteBool(MODERN_CAMERA_INI_SECTION, 'Enabled', Clean.Enabled);

  WriteIniFloat(Ini, MODERN_CAMERA_INI_SECTION, 'MinHeight', Clean.MinHeight);
  WriteIniFloat(Ini, MODERN_CAMERA_INI_SECTION, 'MaxHeight', Clean.MaxHeight);
  WriteIniFloat(Ini, MODERN_CAMERA_INI_SECTION, 'DefaultHeight', Clean.DefaultHeight);
  WriteIniFloat(Ini, MODERN_CAMERA_INI_SECTION, 'ZoomStep', Clean.ZoomStep);
  Ini.WriteBool(MODERN_CAMERA_INI_SECTION, 'ProportionalZoom', Clean.ProportionalZoom);

  WriteIniFloat(Ini, MODERN_CAMERA_INI_SECTION, 'SmoothFactor', Clean.SmoothFactor);
  WriteIniFloat(Ini, MODERN_CAMERA_INI_SECTION, 'ZoomSmoothFactor', Clean.ZoomSmoothFactor);
  WriteIniFloat(Ini, MODERN_CAMERA_INI_SECTION, 'PitchSmoothFactor', Clean.PitchSmoothFactor);
  WriteIniFloat(Ini, MODERN_CAMERA_INI_SECTION, 'YawSmoothFactor', Clean.YawSmoothFactor);
  WriteIniFloat(Ini, MODERN_CAMERA_INI_SECTION, 'PanSmoothFactor', Clean.PanSmoothFactor);

  Ini.WriteBool(MODERN_CAMERA_INI_SECTION, 'AutoPitchCurve', Clean.AutoPitchCurve);
  WriteIniFloat(Ini, MODERN_CAMERA_INI_SECTION, 'AutoPitchPower', Clean.AutoPitchPower);
  WriteIniFloat(Ini, MODERN_CAMERA_INI_SECTION, 'MinPitchDeg', Clean.MinPitchDeg);
  WriteIniFloat(Ini, MODERN_CAMERA_INI_SECTION, 'MaxPitchDeg', Clean.MaxPitchDeg);
  Ini.WriteBool(MODERN_CAMERA_INI_SECTION, 'AllowFreePitchHold', Clean.AllowFreePitchHold);
  WriteIniFloat(Ini, MODERN_CAMERA_INI_SECTION, 'FreePitchMinDeg', Clean.FreePitchMinDeg);
  WriteIniFloat(Ini, MODERN_CAMERA_INI_SECTION, 'FreePitchMaxDeg', Clean.FreePitchMaxDeg);
  Ini.WriteBool(MODERN_CAMERA_INI_SECTION, 'ReturnToPitchCurveOnZoom', Clean.ReturnToPitchCurveOnZoom);

  Ini.WriteBool(MODERN_CAMERA_INI_SECTION, 'EdgeScrollEnabled', Clean.EdgeScrollEnabled);
  Ini.WriteInteger(MODERN_CAMERA_INI_SECTION, 'EdgeScrollMarginPx', Clean.EdgeScrollMarginPx);
  WriteIniFloat(Ini, MODERN_CAMERA_INI_SECTION, 'EdgeScrollSpeed', Clean.EdgeScrollSpeed);
  Ini.WriteBool(MODERN_CAMERA_INI_SECTION, 'WasdPanEnabled', Clean.WasdPanEnabled);
  WriteIniFloat(Ini, MODERN_CAMERA_INI_SECTION, 'WasdPanSpeed', Clean.WasdPanSpeed);
  Ini.WriteBool(MODERN_CAMERA_INI_SECTION, 'MiddleDragPanEnabled', Clean.MiddleDragPanEnabled);
  WriteIniFloat(Ini, MODERN_CAMERA_INI_SECTION, 'MiddleDragSensitivity', Clean.MiddleDragSensitivity);
  WriteIniFloat(Ini, MODERN_CAMERA_INI_SECTION, 'PanAcceleration', Clean.PanAcceleration);
  WriteIniFloat(Ini, MODERN_CAMERA_INI_SECTION, 'PanDeceleration', Clean.PanDeceleration);
  WriteIniFloat(Ini, MODERN_CAMERA_INI_SECTION, 'PanHeightScale', Clean.PanHeightScale);
  WriteIniFloat(Ini, MODERN_CAMERA_INI_SECTION, 'YawRotateSpeedDeg', Clean.YawRotateSpeedDeg);
  WriteIniFloat(Ini, MODERN_CAMERA_INI_SECTION, 'MouseRotateSensitivity', Clean.MouseRotateSensitivity);

  Ini.WriteBool(MODERN_CAMERA_INI_SECTION, 'UltrawideFOVCompensation', Clean.UltrawideFOVCompensation);
  WriteIniFloat(Ini, MODERN_CAMERA_INI_SECTION, 'BaseVerticalFOVDeg', Clean.BaseVerticalFOVDeg);
  WriteIniFloat(Ini, MODERN_CAMERA_INI_SECTION, 'ReferenceAspectRatio', Clean.ReferenceAspectRatio);
  WriteIniFloat(Ini, MODERN_CAMERA_INI_SECTION, 'MaxHorizontalFOVDeg', Clean.MaxHorizontalFOVDeg);
  WriteIniFloat(Ini, MODERN_CAMERA_INI_SECTION, 'UltrawideBlend', Clean.UltrawideBlend);
  WriteIniFloat(Ini, MODERN_CAMERA_INI_SECTION, 'BaseFocalLength', Clean.BaseFocalLength);
  Ini.WriteInteger(MODERN_CAMERA_INI_SECTION, 'ReferenceViewportHeight', Clean.ReferenceViewportHeight);
  WriteIniFloat(Ini, MODERN_CAMERA_INI_SECTION, 'BaseDepthOfView', Clean.BaseDepthOfView);
  WriteIniFloat(Ini, MODERN_CAMERA_INI_SECTION, 'DepthOfViewHeightFactor', Clean.DepthOfViewHeightFactor);
end;

function LoadModernCameraConfig(const IniFileName: string; out Cfg: TModernCameraConfig): Boolean;
var
  Ini: TMemIniFile;
begin
  Cfg := DefaultModernCameraConfig;
  if (IniFileName = '') or (not FileExists(IniFileName)) then
  begin
    Result := False;
    Exit;
  end;
  Ini := TMemIniFile.Create(IniFileName);
  try
    Result := LoadModernCameraConfigFromIni(Ini, Cfg);
  finally
    Ini.Free;
  end;
end;

function SaveModernCameraConfig(const IniFileName: string; const Cfg: TModernCameraConfig): Boolean;
var
  Ini: TMemIniFile;
begin
  Result := False;
  if IniFileName = '' then
    Exit;
  Ini := TMemIniFile.Create(IniFileName);
  try
    SaveModernCameraConfigToIni(Ini, Cfg);
    Ini.UpdateFile;
    Result := True;
  finally
    Ini.Free;
  end;
end;

{ TModernCameraController }

constructor TModernCameraController.Create;
begin
  CreateWithConfig(DefaultModernCameraConfig);
end;

constructor TModernCameraController.CreateWithConfig(const AConfig: TModernCameraConfig);
begin
  inherited Create;
  FConfig := AConfig;
  SanitizeModernCameraConfig(FConfig);

  FBounds.Enabled := False;
  FBounds.MinX := -2048.0;
  FBounds.MaxX := 2048.0;
  FBounds.MinZ := -2048.0;
  FBounds.MaxZ := 2048.0;

  FViewportWidth := 1920;
  FViewportHeight := 1080;

  Reset(0.0, 0.0, 0.0);
end;

function TModernCameraController.EffectiveRate(SpecificRate: Double): Double;
begin
  if SpecificRate > 0.0 then
    Result := SpecificRate
  else
    Result := FConfig.SmoothFactor;
end;

procedure TModernCameraController.ClampPointToBounds(var X, Z: Double; ZeroVelocityOnClamp: Boolean);
begin
  if not FBounds.Enabled then
    Exit;

  if X < FBounds.MinX then
  begin
    X := FBounds.MinX;
    if ZeroVelocityOnClamp and (FPanVelocity.X < 0.0) then
      FPanVelocity.X := 0.0;
  end
  else if X > FBounds.MaxX then
  begin
    X := FBounds.MaxX;
    if ZeroVelocityOnClamp and (FPanVelocity.X > 0.0) then
      FPanVelocity.X := 0.0;
  end;

  if Z < FBounds.MinZ then
  begin
    Z := FBounds.MinZ;
    if ZeroVelocityOnClamp and (FPanVelocity.Y < 0.0) then
      FPanVelocity.Y := 0.0;
  end
  else if Z > FBounds.MaxZ then
  begin
    Z := FBounds.MaxZ;
    if ZeroVelocityOnClamp and (FPanVelocity.Y > 0.0) then
      FPanVelocity.Y := 0.0;
  end;
end;

procedure TModernCameraController.RecomputeDerivedVectors;
var
  PitchRad, YawRad, HorizDist: Double;
begin
  PitchRad := ClampDouble(FCurrentPitchDeg, 5.0, 88.0) * DEG_TO_RAD;
  YawRad := FCurrentYawDeg * DEG_TO_RAD;

  // Height is vertical elevation above focus target; HorizDist follows depression angle
  HorizDist := FCurrentHeight / Tan(PitchRad);

  // Right-handed OpenGL convention matching TXCamera.ResetCamera:
  //   Yaw = 0 -> camera sits at +Z looking toward -Z, Right is +X.
  FCameraOffset.X := -Sin(YawRad) * HorizDist;
  FCameraOffset.Y := FCurrentHeight;
  FCameraOffset.Z := Cos(YawRad) * HorizDist;

  FCameraPos.X := FTargetPos.X + FCameraOffset.X;
  FCameraPos.Y := FTargetPos.Y + FCameraOffset.Y;
  FCameraPos.Z := FTargetPos.Z + FCameraOffset.Z;
end;

procedure TModernCameraController.RecomputeOpticalState;
var
  Aspect: Double;
begin
  if FConfig.UltrawideFOVCompensation then
  begin
    ComputeUltrawideFOV(
      FConfig.BaseVerticalFOVDeg,
      FConfig.ReferenceAspectRatio,
      FConfig.MaxHorizontalFOVDeg,
      FConfig.UltrawideBlend,
      FViewportWidth,
      FViewportHeight,
      FEffectiveVFOVDeg,
      FEffectiveHFOVDeg
    );
  end
  else
  begin
    if (FViewportWidth > 0) and (FViewportHeight > 0) then
      Aspect := FViewportWidth / FViewportHeight
    else
      Aspect := FConfig.ReferenceAspectRatio;
    FEffectiveVFOVDeg := FConfig.BaseVerticalFOVDeg;
    FEffectiveHFOVDeg := ComputeHorizontalFOVDeg(FEffectiveVFOVDeg, Aspect);
  end;

  FEffectiveFocalLength := ComputeCompensatedFocalLength(
    FConfig.BaseFocalLength,
    FConfig.ReferenceViewportHeight,
    FConfig.BaseVerticalFOVDeg,
    FEffectiveVFOVDeg,
    FViewportHeight
  );

  // Extend far clip / depth of view dynamically with unlocked altitude
  FEffectiveFarClip := FConfig.BaseDepthOfView + FCurrentHeight * FConfig.DepthOfViewHeightFactor;
end;

procedure TModernCameraController.SetConfig(const AConfig: TModernCameraConfig);
var
  MinP, MaxP: Double;
begin
  FConfig := AConfig;
  SanitizeModernCameraConfig(FConfig);

  FDesiredHeight := ClampDouble(FDesiredHeight, FConfig.MinHeight, FConfig.MaxHeight);
  FCurrentHeight := ClampDouble(FCurrentHeight, FConfig.MinHeight, FConfig.MaxHeight);

  if FConfig.AllowFreePitchHold and FFreePitchActive then
  begin
    MinP := FConfig.FreePitchMinDeg;
    MaxP := FConfig.FreePitchMaxDeg;
  end
  else
  begin
    MinP := FConfig.MinPitchDeg;
    MaxP := FConfig.MaxPitchDeg;
  end;

  FDesiredPitchDeg := ClampDouble(FDesiredPitchDeg, MinP, MaxP);
  FCurrentPitchDeg := ClampDouble(FCurrentPitchDeg, MinP, MaxP);

  RecomputeDerivedVectors;
  RecomputeOpticalState;
end;

procedure TModernCameraController.Reset(TargetX, TargetY, TargetZ: Double);
begin
  FTerrainHeight := TargetY;
  FTargetPos := CameraVec3(TargetX, TargetY, TargetZ);
  FDesiredTargetPos := FTargetPos;
  ClampPointToBounds(FTargetPos.X, FTargetPos.Z, False);
  FDesiredTargetPos := FTargetPos;

  FCurrentHeight := ClampDouble(FConfig.DefaultHeight, FConfig.MinHeight, FConfig.MaxHeight);
  FDesiredHeight := FCurrentHeight;

  FFreePitchHold := False;
  FFreePitchActive := False;
  FCurrentPitchDeg := EvaluateAutoPitch(GetZoomRatio);
  FDesiredPitchDeg := FCurrentPitchDeg;

  FCurrentYawDeg := 0.0;
  FDesiredYawDeg := 0.0;

  FPanVelocity := CameraVec2(0.0, 0.0);
  FWasdInput := CameraVec2(0.0, 0.0);
  FEdgeScrollInput := CameraVec2(0.0, 0.0);
  FDragPanDeltaPx := CameraVec2(0.0, 0.0);
  FYawInputRate := 0.0;

  RecomputeDerivedVectors;
  RecomputeOpticalState;
end;

procedure TModernCameraController.SetMapBounds(MinX, MaxX, MinZ, MaxZ: Double; Enabled: Boolean);
var
  Tmp: Double;
begin
  if MinX > MaxX then
  begin
    Tmp := MinX;
    MinX := MaxX;
    MaxX := Tmp;
  end;
  if MinZ > MaxZ then
  begin
    Tmp := MinZ;
    MinZ := MaxZ;
    MaxZ := Tmp;
  end;
  FBounds.Enabled := Enabled;
  FBounds.MinX := MinX;
  FBounds.MaxX := MaxX;
  FBounds.MinZ := MinZ;
  FBounds.MaxZ := MaxZ;

  ClampPointToBounds(FDesiredTargetPos.X, FDesiredTargetPos.Z, True);
  ClampPointToBounds(FTargetPos.X, FTargetPos.Z, False);
  RecomputeDerivedVectors;
end;

procedure TModernCameraController.SetViewportSize(Width, Height: Integer);
begin
  if Width > 0 then
    FViewportWidth := Width;
  if Height > 0 then
    FViewportHeight := Height;
  RecomputeOpticalState;
end;

procedure TModernCameraController.SetTerrainHeight(Height: Double);
begin
  FTerrainHeight := Height;
end;

function TModernCameraController.GetZoomRatio: Double;
var
  Span: Double;
begin
  Span := FConfig.MaxHeight - FConfig.MinHeight;
  if Span <= EPSILON then
    Result := 0.0
  else
    Result := ClampDouble((FCurrentHeight - FConfig.MinHeight) / Span, 0.0, 1.0);
end;

function TModernCameraController.GetDesiredZoomRatio: Double;
var
  Span: Double;
begin
  Span := FConfig.MaxHeight - FConfig.MinHeight;
  if Span <= EPSILON then
    Result := 0.0
  else
    Result := ClampDouble((FDesiredHeight - FConfig.MinHeight) / Span, 0.0, 1.0);
end;

function TModernCameraController.EvaluateAutoPitch(ZoomRatio: Double): Double;
var
  ClampedRatio, Curved: Double;
begin
  ClampedRatio := ClampDouble(ZoomRatio, 0.0, 1.0);
  if ClampedRatio <= 0.0 then
    Curved := 0.0
  else if ClampedRatio >= 1.0 then
    Curved := 1.0
  else
    Curved := Power(ClampedRatio, FConfig.AutoPitchPower);
  Result := FConfig.MinPitchDeg + (FConfig.MaxPitchDeg - FConfig.MinPitchDeg) * Curved;
end;

procedure TModernCameraController.AddZoomDelta(WheelSteps: Double);
var
  DeltaHeight, RefHeight, Scale: Double;
begin
  if Abs(WheelSteps) <= EPSILON then
    Exit;

  // Positive WheelSteps = scroll up = zoom in (lower altitude), matching XManager.pas
  if FConfig.ProportionalZoom then
  begin
    RefHeight := FConfig.DefaultHeight;
    if RefHeight < FConfig.MinHeight then
      RefHeight := FConfig.MinHeight;
    Scale := ClampDouble(FDesiredHeight / RefHeight, 0.35, 3.0);
    DeltaHeight := -WheelSteps * FConfig.ZoomStep * Scale;
  end
  else
    DeltaHeight := -WheelSteps * FConfig.ZoomStep;

  FDesiredHeight := ClampDouble(FDesiredHeight + DeltaHeight, FConfig.MinHeight, FConfig.MaxHeight);

  if FConfig.AutoPitchCurve and FConfig.ReturnToPitchCurveOnZoom and (not FFreePitchHold) then
  begin
    FFreePitchActive := False;
    FDesiredPitchDeg := EvaluateAutoPitch(GetDesiredZoomRatio);
  end;
end;

procedure TModernCameraController.SetTargetHeight(Height: Double; Immediate: Boolean);
begin
  FDesiredHeight := ClampDouble(Height, FConfig.MinHeight, FConfig.MaxHeight);
  if Immediate then
    FCurrentHeight := FDesiredHeight;

  if FConfig.AutoPitchCurve and (not FFreePitchActive) then
  begin
    FDesiredPitchDeg := EvaluateAutoPitch(GetDesiredZoomRatio);
    if Immediate then
      FCurrentPitchDeg := EvaluateAutoPitch(GetZoomRatio);
  end;

  if Immediate then
  begin
    RecomputeDerivedVectors;
    RecomputeOpticalState;
  end;
end;

procedure TModernCameraController.SetFreePitchHold(Held: Boolean);
begin
  if not FConfig.AllowFreePitchHold then
  begin
    FFreePitchHold := False;
    Exit;
  end;
  FFreePitchHold := Held;
  if Held then
    FFreePitchActive := True;
end;

procedure TModernCameraController.AddPitchDelta(DeltaDeg: Double);
var
  MinP, MaxP: Double;
begin
  if Abs(DeltaDeg) <= EPSILON then
    Exit;

  if FConfig.AllowFreePitchHold then
  begin
    FFreePitchActive := True;
    MinP := FConfig.FreePitchMinDeg;
    MaxP := FConfig.FreePitchMaxDeg;
  end
  else
  begin
    MinP := FConfig.MinPitchDeg;
    MaxP := FConfig.MaxPitchDeg;
  end;

  FDesiredPitchDeg := ClampDouble(FDesiredPitchDeg + DeltaDeg, MinP, MaxP);
end;

procedure TModernCameraController.SetTargetPitch(PitchDeg: Double; Immediate: Boolean);
var
  MinP, MaxP: Double;
begin
  if FConfig.AllowFreePitchHold then
  begin
    FFreePitchActive := True;
    MinP := FConfig.FreePitchMinDeg;
    MaxP := FConfig.FreePitchMaxDeg;
  end
  else
  begin
    MinP := FConfig.MinPitchDeg;
    MaxP := FConfig.MaxPitchDeg;
  end;

  FDesiredPitchDeg := ClampDouble(PitchDeg, MinP, MaxP);
  if Immediate then
  begin
    FCurrentPitchDeg := FDesiredPitchDeg;
    RecomputeDerivedVectors;
  end;
end;

procedure TModernCameraController.AddYawDelta(DeltaDeg: Double);
begin
  FDesiredYawDeg := WrapAngleDeg(FDesiredYawDeg + DeltaDeg);
end;

procedure TModernCameraController.SetTargetYaw(YawDeg: Double; Immediate: Boolean);
begin
  FDesiredYawDeg := WrapAngleDeg(YawDeg);
  if Immediate then
  begin
    FCurrentYawDeg := FDesiredYawDeg;
    RecomputeDerivedVectors;
  end;
end;

procedure TModernCameraController.SetYawInput(Rate: Double);
begin
  FYawInputRate := ClampDouble(Rate, -1.0, 1.0);
end;

procedure TModernCameraController.SetWasdInput(RightAxis, ForwardAxis: Double);
begin
  if FConfig.WasdPanEnabled then
  begin
    FWasdInput.X := ClampDouble(RightAxis, -1.0, 1.0);
    FWasdInput.Y := ClampDouble(ForwardAxis, -1.0, 1.0);
  end
  else
    FWasdInput := CameraVec2(0.0, 0.0);
end;

procedure TModernCameraController.UpdateEdgeScrollFromCursor(CursorX, CursorY: Integer; WindowFocused: Boolean);
var
  Margin: Integer;
  Ex, Ey: Double;
begin
  if (not FConfig.EdgeScrollEnabled) or (not WindowFocused) or
     (FViewportWidth <= 0) or (FViewportHeight <= 0) then
  begin
    FEdgeScrollInput := CameraVec2(0.0, 0.0);
    Exit;
  end;

  Margin := FConfig.EdgeScrollMarginPx;
  Ex := 0.0;
  Ey := 0.0;

  if CursorX < Margin then
    Ex := -ClampDouble((Margin - CursorX) / Margin, 0.0, 1.0)
  else if CursorX >= FViewportWidth - Margin then
    Ex := ClampDouble((CursorX - (FViewportWidth - Margin) + 1) / Margin, 0.0, 1.0);

  // Screen Y=0 is top edge (pan forward = +1), Y=Height-1 is bottom edge (-1)
  if CursorY < Margin then
    Ey := ClampDouble((Margin - CursorY) / Margin, 0.0, 1.0)
  else if CursorY >= FViewportHeight - Margin then
    Ey := -ClampDouble((CursorY - (FViewportHeight - Margin) + 1) / Margin, 0.0, 1.0);

  FEdgeScrollInput := CameraVec2(Ex, Ey);
end;

procedure TModernCameraController.AddMiddleMouseDrag(DeltaPixelsX, DeltaPixelsY: Double);
begin
  if not FConfig.MiddleDragPanEnabled then
    Exit;
  FDragPanDeltaPx.X := FDragPanDeltaPx.X + DeltaPixelsX;
  FDragPanDeltaPx.Y := FDragPanDeltaPx.Y + DeltaPixelsY;
end;

procedure TModernCameraController.GetGroundBasis(out ForwardX, ForwardZ, RightX, RightZ: Double);
var
  YawRad: Double;
begin
  YawRad := FCurrentYawDeg * DEG_TO_RAD;
  // Yaw = 0 -> Forward = (0, -1), Right = (+1, 0)
  ForwardX := -Sin(YawRad);
  ForwardZ := -Cos(YawRad);
  RightX := Cos(YawRad);
  RightZ := -Sin(YawRad);
end;

procedure TModernCameraController.PanByLocalDelta(RightUnits, ForwardUnits: Double);
var
  FwdX, FwdZ, RgtX, RgtZ: Double;
begin
  GetGroundBasis(FwdX, FwdZ, RgtX, RgtZ);
  FDesiredTargetPos.X := FDesiredTargetPos.X + RgtX * RightUnits + FwdX * ForwardUnits;
  FDesiredTargetPos.Z := FDesiredTargetPos.Z + RgtZ * RightUnits + FwdZ * ForwardUnits;
  ClampPointToBounds(FDesiredTargetPos.X, FDesiredTargetPos.Z, False);
end;

procedure TModernCameraController.SetTargetPosition(X, Z: Double; Immediate: Boolean);
begin
  FDesiredTargetPos.X := X;
  FDesiredTargetPos.Z := Z;
  ClampPointToBounds(FDesiredTargetPos.X, FDesiredTargetPos.Z, False);
  if Immediate then
  begin
    FTargetPos.X := FDesiredTargetPos.X;
    FTargetPos.Z := FDesiredTargetPos.Z;
    FPanVelocity := CameraVec2(0.0, 0.0);
    RecomputeDerivedVectors;
  end;
end;

procedure TModernCameraController.StopPanning;
begin
  FWasdInput := CameraVec2(0.0, 0.0);
  FEdgeScrollInput := CameraVec2(0.0, 0.0);
  FDragPanDeltaPx := CameraVec2(0.0, 0.0);
  FPanVelocity := CameraVec2(0.0, 0.0);
  FDesiredTargetPos.X := FTargetPos.X;
  FDesiredTargetPos.Z := FTargetPos.Z;
end;

procedure TModernCameraController.Update(DeltaSeconds: Double);
var
  Dt, PanDt: Double;
  LocalRight, LocalFwd, InputLen: Double;
  WasdLen, EdgeLen, BaseSpeed, HeightScale, RefHeight: Double;
  FwdX, FwdZ, RgtX, RgtZ: Double;
  TargetVelX, TargetVelZ, VelRate: Double;
  DragWorldScale, DragRight, DragFwd: Double;
  YawDelta: Double;
  MinP, MaxP: Double;
begin
  if DeltaSeconds <= 0.0 then
  begin
    RecomputeDerivedVectors;
    RecomputeOpticalState;
    Exit;
  end;

  Dt := DeltaSeconds;
  if Dt > MODERN_CAMERA_MAX_DT then
    PanDt := MODERN_CAMERA_MAX_DT
  else
    PanDt := Dt;

  // 1. Continuous yaw input (e.g. Q/E keys)
  if Abs(FYawInputRate) > EPSILON then
    FDesiredYawDeg := WrapAngleDeg(FDesiredYawDeg + FYawInputRate * FConfig.YawRotateSpeedDeg * PanDt);

  // 2. Compute camera-local pan vector combining WASD + edge-scroll
  LocalRight := 0.0;
  LocalFwd := 0.0;
  WasdLen := Sqrt(Sqr(FWasdInput.X) + Sqr(FWasdInput.Y));
  EdgeLen := Sqrt(Sqr(FEdgeScrollInput.X) + Sqr(FEdgeScrollInput.Y));

  if FConfig.WasdPanEnabled then
  begin
    LocalRight := LocalRight + FWasdInput.X;
    LocalFwd := LocalFwd + FWasdInput.Y;
  end;
  if FConfig.EdgeScrollEnabled then
  begin
    LocalRight := LocalRight + FEdgeScrollInput.X;
    LocalFwd := LocalFwd + FEdgeScrollInput.Y;
  end;

  InputLen := Sqrt(Sqr(LocalRight) + Sqr(LocalFwd));
  if InputLen > 1.0 then
  begin
    LocalRight := LocalRight / InputLen;
    LocalFwd := LocalFwd / InputLen;
  end;

  // Pick effective pan speed based on active source(s)
  if (WasdLen > EPSILON) and (EdgeLen > EPSILON) then
    BaseSpeed := Max(FConfig.WasdPanSpeed, FConfig.EdgeScrollSpeed)
  else if WasdLen > EPSILON then
    BaseSpeed := FConfig.WasdPanSpeed
  else
    BaseSpeed := FConfig.EdgeScrollSpeed;

  RefHeight := FConfig.DefaultHeight;
  if RefHeight < FConfig.MinHeight then
    RefHeight := FConfig.MinHeight;
  HeightScale := 1.0 + (FCurrentHeight / RefHeight - 1.0) * FConfig.PanHeightScale;
  if HeightScale < 0.25 then
    HeightScale := 0.25;

  GetGroundBasis(FwdX, FwdZ, RgtX, RgtZ);
  TargetVelX := (RgtX * LocalRight + FwdX * LocalFwd) * BaseSpeed * HeightScale;
  TargetVelZ := (RgtZ * LocalRight + FwdZ * LocalFwd) * BaseSpeed * HeightScale;

  // 3. Smooth pan acceleration / deceleration
  if InputLen > EPSILON then
    VelRate := FConfig.PanAcceleration
  else
    VelRate := FConfig.PanDeceleration;

  FPanVelocity.X := ExpDamp(FPanVelocity.X, TargetVelX, VelRate, PanDt);
  FPanVelocity.Y := ExpDamp(FPanVelocity.Y, TargetVelZ, VelRate, PanDt);
  if (InputLen <= EPSILON) and (Sqrt(Sqr(FPanVelocity.X) + Sqr(FPanVelocity.Y)) < 0.05) then
    FPanVelocity := CameraVec2(0.0, 0.0);

  FDesiredTargetPos.X := FDesiredTargetPos.X + FPanVelocity.X * PanDt;
  FDesiredTargetPos.Z := FDesiredTargetPos.Z + FPanVelocity.Y * PanDt;

  // 4. Apply middle-mouse drag panning (grab-and-pull world feel: drag right moves camera left)
  if (Abs(FDragPanDeltaPx.X) > EPSILON) or (Abs(FDragPanDeltaPx.Y) > EPSILON) then
  begin
    if FViewportHeight > 0 then
      DragWorldScale := (2.0 * FCurrentHeight * Tan(FEffectiveVFOVDeg * 0.5 * DEG_TO_RAD) / FViewportHeight)
                        * FConfig.MiddleDragSensitivity
    else
      DragWorldScale := 0.5 * FConfig.MiddleDragSensitivity;

    DragRight := -FDragPanDeltaPx.X * DragWorldScale;
    DragFwd := FDragPanDeltaPx.Y * DragWorldScale;
    FDesiredTargetPos.X := FDesiredTargetPos.X + RgtX * DragRight + FwdX * DragFwd;
    FDesiredTargetPos.Z := FDesiredTargetPos.Z + RgtZ * DragRight + FwdZ * DragFwd;
    FDragPanDeltaPx := CameraVec2(0.0, 0.0);
  end;

  ClampPointToBounds(FDesiredTargetPos.X, FDesiredTargetPos.Z, True);
  FDesiredTargetPos.Y := FTerrainHeight;

  // 5. Clamp desired zoom & evaluate auto-pitch curve when not in free-pitch mode
  FDesiredHeight := ClampDouble(FDesiredHeight, FConfig.MinHeight, FConfig.MaxHeight);
  if FConfig.AutoPitchCurve and (not FFreePitchActive) then
    FDesiredPitchDeg := EvaluateAutoPitch(GetDesiredZoomRatio);

  if FConfig.AllowFreePitchHold and FFreePitchActive then
  begin
    MinP := FConfig.FreePitchMinDeg;
    MaxP := FConfig.FreePitchMaxDeg;
  end
  else
  begin
    MinP := FConfig.MinPitchDeg;
    MaxP := FConfig.MaxPitchDeg;
  end;
  FDesiredPitchDeg := ClampDouble(FDesiredPitchDeg, MinP, MaxP);

  // 6. Frame-rate independent exponential damping for all camera axes
  FCurrentHeight := ExpDamp(FCurrentHeight, FDesiredHeight, EffectiveRate(FConfig.ZoomSmoothFactor), Dt);
  FCurrentHeight := ClampDouble(FCurrentHeight, FConfig.MinHeight, FConfig.MaxHeight);

  FCurrentPitchDeg := ExpDamp(FCurrentPitchDeg, FDesiredPitchDeg, EffectiveRate(FConfig.PitchSmoothFactor), Dt);
  FCurrentPitchDeg := ClampDouble(FCurrentPitchDeg, MinP, MaxP);

  YawDelta := ShortestAngleDeltaDeg(FCurrentYawDeg, FDesiredYawDeg);
  FCurrentYawDeg := WrapAngleDeg(
    FCurrentYawDeg + YawDelta * ExpDampFactor(EffectiveRate(FConfig.YawSmoothFactor), Dt)
  );

  FTargetPos.X := ExpDamp(FTargetPos.X, FDesiredTargetPos.X, EffectiveRate(FConfig.PanSmoothFactor), Dt);
  FTargetPos.Z := ExpDamp(FTargetPos.Z, FDesiredTargetPos.Z, EffectiveRate(FConfig.PanSmoothFactor), Dt);
  FTargetPos.Y := ExpDamp(FTargetPos.Y, FDesiredTargetPos.Y, EffectiveRate(FConfig.ZoomSmoothFactor), Dt);
  ClampPointToBounds(FTargetPos.X, FTargetPos.Z, False);

  // 7. Recompute 3D eye offset, absolute position, and ultrawide optics
  RecomputeDerivedVectors;
  RecomputeOpticalState;
end;

procedure TModernCameraController.SyncFromEngine(TargetX, TargetY, TargetZ, OffsetX, OffsetY, OffsetZ: Single);
var
  OX, OY, OZ, HorizDist, PitchDeg, YawDeg: Double;
begin
  OX := OffsetX;
  OY := OffsetY;
  OZ := OffsetZ;

  FTerrainHeight := TargetY;
  FTargetPos := CameraVec3(TargetX, TargetY, TargetZ);
  FDesiredTargetPos := FTargetPos;
  FPanVelocity := CameraVec2(0.0, 0.0);

  FCurrentHeight := ClampDouble(OY, FConfig.MinHeight, FConfig.MaxHeight);
  FDesiredHeight := FCurrentHeight;

  HorizDist := Sqrt(Sqr(OX) + Sqr(OZ));
  if HorizDist > EPSILON then
  begin
    PitchDeg := ArcTan2(OY, HorizDist) * RAD_TO_DEG;
    YawDeg := ArcTan2(-OX, OZ) * RAD_TO_DEG;
  end
  else
  begin
    PitchDeg := FConfig.MaxPitchDeg;
    YawDeg := 0.0;
  end;

  FCurrentPitchDeg := ClampDouble(PitchDeg, FConfig.FreePitchMinDeg, FConfig.FreePitchMaxDeg);
  FDesiredPitchDeg := FCurrentPitchDeg;
  FCurrentYawDeg := WrapAngleDeg(YawDeg);
  FDesiredYawDeg := FCurrentYawDeg;

  RecomputeDerivedVectors;
  RecomputeOpticalState;
end;

procedure TModernCameraController.GetEnginePositions(out TargetX, TargetY, TargetZ, OffsetX, OffsetY, OffsetZ: Single);
begin
  TargetX := FTargetPos.X;
  TargetY := FTargetPos.Y;
  TargetZ := FTargetPos.Z;
  OffsetX := FCameraOffset.X;
  OffsetY := FCameraOffset.Y;
  OffsetZ := FCameraOffset.Z;
end;

{ Self-Test Suite }

function RunModernCameraSelfTest: Boolean;

  function NearEqual(A, B, Tol: Double): Boolean;
  begin
    Result := Abs(A - B) <= Tol;
  end;

var
  Cfg, LoadedCfg: TModernCameraConfig;
  Ini: TMemIniFile;
  Lines: TStringList;
  CamA, CamB: TModernCameraController;
  I: Integer;
  VFov16, HFov16, VFov21, HFov21, VFov32, HFov32, VFovExtreme, HFovExtreme: Double;
  Focal1080, Focal1440, Focal21x1080: Double;
  TX, TY, TZ, OX, OY, OZ: Single;
  PrevX, VelPeak: Double;
begin
  Result := False;

  // 1. Default config opt-in & sanitization check
  Cfg := DefaultModernCameraConfig;
  if Cfg.Enabled then Exit;
  if (Cfg.MaxHeight < 1600.0) or (Cfg.MinHeight >= Cfg.MaxHeight) then Exit;

  Cfg.MinHeight := -50.0;
  Cfg.MaxHeight := 2.0;
  Cfg.FreePitchMaxDeg := 95.0; // invalid gimbal singularity
  SanitizeModernCameraConfig(Cfg);
  if (Cfg.MinHeight < 5.0) or (Cfg.MaxHeight <= Cfg.MinHeight) then Exit;
  if Cfg.FreePitchMaxDeg >= 90.0 then Exit;

  // 2. INI round-trip persistence via TMemIniFile (locale-independent '.')
  Cfg := DefaultModernCameraConfig;
  Cfg.Enabled := True;
  Cfg.MaxHeight := 1850.5;
  Cfg.MinHeight := 55.25;
  Cfg.SmoothFactor := 9.75;
  Cfg.AutoPitchCurve := True;
  Cfg.MaxHorizontalFOVDeg := 118.0;

  Ini := TMemIniFile.Create('');
  Lines := TStringList.Create;
  try
    SaveModernCameraConfigToIni(Ini, Cfg);
    Ini.GetStrings(Lines);
    Ini.Clear;
    Ini.SetStrings(Lines);
    if not LoadModernCameraConfigFromIni(Ini, LoadedCfg) then Exit;
    if not LoadedCfg.Enabled then Exit;
    if not NearEqual(LoadedCfg.MaxHeight, 1850.5, 1.0e-4) then Exit;
    if not NearEqual(LoadedCfg.MinHeight, 55.25, 1.0e-4) then Exit;
    if not NearEqual(LoadedCfg.SmoothFactor, 9.75, 1.0e-4) then Exit;
    if not NearEqual(LoadedCfg.MaxHorizontalFOVDeg, 118.0, 1.0e-4) then Exit;

    // Absent section must return False and keep opt-in Enabled = False
    Ini.Clear;
    if LoadModernCameraConfigFromIni(Ini, LoadedCfg) then Exit;
    if LoadedCfg.Enabled then Exit;
  finally
    Lines.Free;
    Ini.Free;
  end;

  // 3. Frame-rate independence of exponential damping (60 Hz vs 240 Hz over 1.0s)
  Cfg := DefaultModernCameraConfig;
  Cfg.Enabled := True;
  CamA := TModernCameraController.CreateWithConfig(Cfg);
  CamB := TModernCameraController.CreateWithConfig(Cfg);
  try
    CamA.Reset(0.0, 0.0, 0.0);
    CamB.Reset(0.0, 0.0, 0.0);

    // Command unlocked high-altitude zoom (1600) and yaw wrap across +/-180
    CamA.SetTargetHeight(1600.0, False);
    CamB.SetTargetHeight(1600.0, False);
    CamA.SetTargetYaw(170.0, True);
    CamB.SetTargetYaw(170.0, True);
    CamA.SetTargetYaw(-170.0, False); // shortest arc = +20 deg
    CamB.SetTargetYaw(-170.0, False);

    for I := 1 to 60 do
      CamA.Update(1.0 / 60.0);
    for I := 1 to 240 do
      CamB.Update(1.0 / 240.0);

    if not NearEqual(CamA.CurrentHeight, CamB.CurrentHeight, 1.0e-7) then Exit;
    if not NearEqual(CamA.CurrentPitchDeg, CamB.CurrentPitchDeg, 1.0e-7) then Exit;
    if not NearEqual(ShortestAngleDeltaDeg(CamA.CurrentYawDeg, CamB.CurrentYawDeg), 0.0, 1.0e-7) then Exit;

    // Verify yaw actually crossed +180 toward -170 (not backwards through 0)
    if (CamA.CurrentYawDeg > -165.0) and (CamA.CurrentYawDeg < 165.0) then Exit;

    // Verify unlocked altitude converged close to 1600 and auto-pitch increased toward MaxPitchDeg
    if CamA.CurrentHeight < 1590.0 then Exit;
    if CamA.CurrentPitchDeg < Cfg.MaxPitchDeg - 1.0 then Exit;

    // 4. Zoom clamping & close tactical pitch
    CamA.SetTargetHeight(10.0, True);
    if not NearEqual(CamA.CurrentHeight, Cfg.MinHeight, 1.0e-6) then Exit;
    if not NearEqual(CamA.CurrentPitchDeg, Cfg.MinPitchDeg, 1.0e-6) then Exit;

    CamA.SetTargetHeight(9999.0, True);
    if not NearEqual(CamA.CurrentHeight, Cfg.MaxHeight, 1.0e-6) then Exit;
    if not NearEqual(CamA.CurrentPitchDeg, Cfg.MaxPitchDeg, 1.0e-6) then Exit;

    // 5. Free-pitch hold override & safe gimbal clamping
    CamA.SetFreePitchHold(True);
    CamA.AddPitchDelta(-200.0); // try to go below FreePitchMinDeg
    CamA.Update(0.5);
    if CamA.DesiredPitchDeg < Cfg.FreePitchMinDeg - 1.0e-6 then Exit;
    CamA.AddPitchDelta(200.0);  // try to exceed FreePitchMaxDeg (< 90)
    CamA.Update(0.5);
    if CamA.DesiredPitchDeg > Cfg.FreePitchMaxDeg + 1.0e-6 then Exit;
    CamA.SetFreePitchHold(False);
    CamA.AddZoomDelta(1.0);     // should re-engage AutoPitchCurve
    if CamA.FreePitchActive then Exit;

    // 6. Panning: WASD accel/decel, edge-scroll, middle-mouse drag, map bounds
    CamA.Reset(0.0, 0.0, 0.0);
    CamA.SetMapBounds(-500.0, 500.0, -500.0, 500.0, True);
    CamA.SetWasdInput(1.0, 0.0); // pan +X at Yaw=0
    for I := 1 to 30 do
      CamA.Update(1.0 / 60.0);
    VelPeak := CamA.PanVelocity.X;
    PrevX := CamA.TargetPos.X;
    if (VelPeak <= 100.0) or (PrevX <= 10.0) then Exit;

    // Release WASD -> velocity must smoothly decay to 0 while coasting slightly
    CamA.SetWasdInput(0.0, 0.0);
    for I := 1 to 60 do
      CamA.Update(1.0 / 60.0);
    if Abs(CamA.PanVelocity.X) > 1.0 then Exit;
    if CamA.TargetPos.X <= PrevX then Exit;

    // Edge-scroll on left edge pushes negative X
    PrevX := CamA.TargetPos.X;
    CamA.SetViewportSize(1920, 1080);
    CamA.UpdateEdgeScrollFromCursor(0, 540, True);
    for I := 1 to 30 do
      CamA.Update(1.0 / 60.0);
    if CamA.TargetPos.X >= PrevX then Exit;
    CamA.UpdateEdgeScrollFromCursor(960, 540, True);

    // Middle-mouse drag right shifts camera target left (-X)
    CamA.StopPanning;
    PrevX := CamA.TargetPos.X;
    CamA.AddMiddleMouseDrag(100.0, 0.0);
    for I := 1 to 30 do
      CamA.Update(1.0 / 60.0);
    if CamA.TargetPos.X >= PrevX then Exit;

    // Bounds clamping
    CamA.SetTargetPosition(9999.0, -9999.0, True);
    if not NearEqual(CamA.TargetPos.X, 500.0, 1.0e-6) then Exit;
    if not NearEqual(CamA.TargetPos.Z, -500.0, 1.0e-6) then Exit;

    // 7. Ultrawide FOV & TOSWCamera focal-length compensation
    ComputeUltrawideFOV(45.0, 16.0 / 9.0, 120.0, 0.0, 1920, 1080, VFov16, HFov16);
    ComputeUltrawideFOV(45.0, 16.0 / 9.0, 120.0, 0.0, 3440, 1440, VFov21, HFov21);
    ComputeUltrawideFOV(45.0, 16.0 / 9.0, 120.0, 0.0, 5120, 1440, VFov32, HFov32);
    ComputeUltrawideFOV(55.0, 16.0 / 9.0, 120.0, 0.0, 5760, 1080, VFovExtreme, HFovExtreme);

    if not NearEqual(VFov16, 45.0, 1.0e-4) then Exit;
    if not NearEqual(VFov21, 45.0, 1.0e-4) then Exit; // Hor+ preserves vertical FOV on 21:9
    if not (HFov21 > HFov16 + 10.0) then Exit;        // 21:9 expands horizontal FOV
    if not (HFov32 > HFov21 + 15.0) then Exit;        // 32:9 expands further
    if HFov32 > 120.0 + 1.0e-4 then Exit;
    if HFovExtreme > 120.0 + 1.0e-4 then Exit;        // Extreme 48:9 capped at MaxHFOV

    Focal1080 := ComputeCompensatedFocalLength(50.0, 1080, 45.0, VFov16, 1080);
    Focal21x1080 := ComputeCompensatedFocalLength(50.0, 1080, 45.0, VFov21, 1080);
    Focal1440 := ComputeCompensatedFocalLength(50.0, 1080, 45.0, VFov21, 1440);
    if not NearEqual(Focal1080, 50.0, 1.0e-4) then Exit;
    if not NearEqual(Focal21x1080, 50.0, 1.0e-4) then Exit;
    if not NearEqual(Focal1440, 50.0 * (1440.0 / 1080.0), 1.0e-4) then Exit;

    // 8. SyncFromEngine / GetEnginePositions round-trip
    CamA.SetMapBounds(-5000.0, 5000.0, -5000.0, 5000.0, False);
    CamA.Reset(120.0, 15.0, -80.0);
    CamA.SetTargetHeight(600.0, True);
    CamA.SetTargetPitch(52.0, True);
    CamA.SetTargetYaw(35.0, True);
    CamA.GetEnginePositions(TX, TY, TZ, OX, OY, OZ);

    CamB.SyncFromEngine(TX, TY, TZ, OX, OY, OZ);
    if not NearEqual(CamB.TargetPos.X, 120.0, 1.0e-2) then Exit;
    if not NearEqual(CamB.TargetPos.Y, 15.0, 1.0e-2) then Exit;
    if not NearEqual(CamB.TargetPos.Z, -80.0, 1.0e-2) then Exit;
    if not NearEqual(CamB.CurrentHeight, 600.0, 1.0e-1) then Exit;
    if not NearEqual(CamB.CurrentPitchDeg, 52.0, 1.0e-2) then Exit;
    if not NearEqual(ShortestAngleDeltaDeg(CamB.CurrentYawDeg, 35.0), 0.0, 1.0e-2) then Exit;
  finally
    CamA.Free;
    CamB.Free;
  end;

  Result := True;
end;

end.
