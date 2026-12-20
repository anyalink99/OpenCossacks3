unit XPortSettings;

{===============================================================================
  Cossacks 3 Engine Extension: Centralized Win64 Port Settings Manager
  File: src/engine_ext/XPortSettings.pas

  Compatibility:
    - Free Pascal Compiler 3.2.2 (x86_64-win64, -Mdelphi, -O3)
    - Borland Delphi 7.1 (DCC32.EXE, i386-win32)

  Dependencies:
    - Standard RTL only (Windows, SysUtils, Classes, IniFiles)
      with zero LCL/VCL or external DLL imports.

  Features:
    - Centralized TPortSettings record for all Win64 port options
      (ScriptJIT64, FastBoot, FPS overlay/limiter, VSync, borderless fullscreen,
       OpenAL Soft audio tuning, extended camera zoom, replay scrubber & HUD).
    - Polyglot-safe INI persistence via TMemIniFile: preserves all existing
      sections AND any Cossacks 3 `section.begin ... section.end` preamble
      in `cossacks64.ini`, writes `[Win64Port]`, syncs `[FastBoot]`
      `SkipHelloScreen`, and regenerates `alsoft.ini` when audio settings change.
    - Locale-independent floating-point serialization (always dot decimal).
    - Built-in self-test suite (`RunPortSettingsSelfTest`).
===============================================================================}

{$IFDEF FPC}
  {$MODE DELPHI}
  {$INLINE ON}
{$ENDIF}
{$H+}
{$R-}
{$Q-}

interface

uses
  Windows, SysUtils, Classes, IniFiles;

const
  cPortSettingsIniFile        = 'cossacks64.ini';
  cPortSettingsSection        = 'Win64Port';
  cPortSettingsFastBootSec    = 'FastBoot';
  cPortSettingsBuiltinModsSec = 'BuiltinMods';

  cVSyncOff      = 0;
  cVSyncOn       = 1;
  cVSyncAdaptive = 2;

  cFpsOverlayOff      = 0;
  cFpsOverlaySimple   = 1;
  cFpsOverlayDetailed = 2;

  cCornerTopLeft     = 0;
  cCornerTopRight    = 1;
  cCornerBottomLeft  = 2;
  cCornerBottomRight = 3;

  cAnimDetailFull     = 0;
  cAnimDetailBalanced = 1;
  cAnimDetailMinimal  = 2;

  cUnitLodVeryHigh   = 0;
  cUnitLodHigh       = 1;
  cUnitLodMedium     = 2;
  cUnitLodLow        = 3;
  { Backward-compatible aliases }
  cUnitLodVanilla    = cUnitLodVeryHigh;
  cUnitLodAggressive = cUnitLodHigh;
  cUnitLodBillboards = cUnitLodLow;

  cFastGraphicsNormal = 0;
  cFastGraphicsFast   = 1;
  cFastGraphicsUltra  = 2;

  cPerfPresetMaxFps     = 0;
  cPerfPresetMegaBattle = 1;
  cPerfPresetUltraFast  = 2;
  cPerfPresetVanilla    = 3;
  cPerfPresetCustom     = 4;

type
  PPortSettings = ^TPortSettings;
  TPortSettings = record
    ScriptJIT64: Boolean;                { default True }
    FastBoot: Boolean;                   { default True }
    ShowFpsOverlay: Boolean;             { default True; synced with FpsOverlayMode > 0 }
    FpsOverlayMode: Integer;             { 0 = Off, 1 = FPS, 2 = FPS+ms+RAM; default 1 }
    FpsOverlayCorner: Integer;           { 0 = TopLeft, 1 = TopRight, 2 = BottomLeft, 3 = BottomRight; default 1 }
    FpsLimit: Integer;                   { 0 = Unlimited, 60, 120, 144, 240; default 0 }
    VSyncMode: Integer;                  { 0 = Off, 1 = On, 2 = Adaptive; default 0 }
    BorderlessFullscreen: Boolean;       { default False }
    RefreshRateHz: Integer;              { 0 = Auto/Monitor native max; default 0 }
    FastUnitResponse: Boolean;           { default True }
    AudioDisableHRTF: Boolean;           { default True }
    AudioOutputLimiter: Boolean;         { default True }
    AudioMaxVoices: Integer;             { 64, 128, 256; default 256 }
    ExtendedCameraZoom: Boolean;         { default True }
    CameraZoomSpeed: Single;             { 0.5..3.0; default 1.2 }
    ReplayScrubberEnabled: Boolean;      { default False (Experimental/Unstable) }
    ReplayAutoSnapshots: Boolean;        { default False (synced with ModReplayScrubber) }
    ReplaySnapshotIntervalSec: Integer;  { 10..300; default 30 }
    ReplaySnapshotMinRealSec: Integer;   { 5..300; default 25 (min wall-clock sec between auto snapshots) }
    ReplayMaxSnapshots: Integer;         { 16, 32, 48, 64, 120; default 48 }
    ShowReplayHud: Boolean;              { default False (synced with ModReplayScrubber) }
    ReplayOverlayCollapsed: Boolean;     { default False }
    KeepAssetsResidentWin64: Boolean;    { default True; keeps assets resident in Win64 RAM/VRAM across matches }
    ShadowUpdateInterval: Integer;       { 1 or 2; default 1 (2 updates shadow map every 2nd frame) }
    ShowFrameTimeBreakdown: Boolean;     { default False; toggled via F11 or settings }
    ModReplayScrubber: Boolean;          { default False (Experimental/Unstable) }
    ModFpsHud: Boolean;                  { always True; FpsOverlayMode is sole FPS HUD toggle }
    ModExtendedZoom: Boolean;            { default True }
    GpuSkinnedInstancing: Boolean;       { default True }
    AutoSkinnedLod: Boolean;             { default True }
    MtInstancePrep: Boolean;             { default True }
    RenderSimDecoupling: Boolean;        { default True }
    IdleMovementFastPath: Boolean;       { default True }
    ModPerfScripts: Boolean;             { default True }
    MtSimPool: Boolean;                  { default True }
    FastParserAndIO: Boolean;            { default True }
    FastMinimap: Boolean;                { default True }
    FastPathAndSpatial: Boolean;         { default True }
    AnimDetailMode: Integer;             { 0 = High, 1 = Medium, 2 = Low; default 0 }
    UnitLodMode: Integer;                { 0 = Very High, 1 = High, 2 = Medium, 3 = Low (2D Far); default 1 }
    FastGraphicsMode: Integer;           { 0 = High, 1 = Medium, 2 = Low; default 0 }
    AutoCheckUpdates: Boolean;           { default True }
    AutoApplyUpdates: Boolean;           { default False }
  end;

  TFrameStageTimings = record
    CullMs: Single;
    ShadowMs: Single;
    MainMs: Single;
    TerrainMs: Single;
    PostMs: Single;
    GuiMs: Single;
    FowMs: Single;
    UiMs: Single;
    HudMs: Single;
    SimMs: Single;
    SceneSimMs: Single;
    SwapMs: Single;
    TotalMs: Single;
    DrawCalls: Integer;
    Triangles: Integer;
    TexBinds: Integer;
  end;

var
  gPortSettings: TPortSettings;
  gFrameStageTimings: TFrameStageTimings;
  gSimDecoupleBlocked: Boolean = False;
  gActiveSimUnitLoad: Integer = 0;
  {$IFDEF FPC}
  {$IFNDEF LINUX}
  gSimDecoupleActive: Boolean = False;
  gSimDecoupleAlpha: Single = 1.0;
  gSimDecoupleExtraAnimSec: Single = 0.0;
  gSimDecoupleRenderTime: Double = 0.0;
  {$ENDIF}
  {$ENDIF}

function DefaultPortSettings: TPortSettings;
procedure NormalizePortSettings(var S: TPortSettings);
function GetPortSettings: PPortSettings;
function PortSettingGetBoolByKey(const Key: AnsiString; DefaultVal: Boolean = True): Boolean;

function LoadPortSettings(const IniPath: AnsiString = cPortSettingsIniFile): Boolean;
function SavePortSettings(const IniPath: AnsiString = cPortSettingsIniFile): Boolean;

function OpenALSoftConfigText(const S: TPortSettings): AnsiString;
function WriteOpenALSoftConfig(const S: TPortSettings; const AlSoftPath: AnsiString): Boolean;

procedure SetFpsOverlayMode(var S: TPortSettings; Mode: Integer);
procedure SetShowFpsOverlay(var S: TPortSettings; Show: Boolean);
procedure SetReplayScrubberEnabled(var S: TPortSettings; Enabled: Boolean);

procedure ApplyPerfPresetToSettings(var S: TPortSettings; PresetIdx: Integer);
function DetectPerfPresetForSettings(const S: TPortSettings): Integer;
procedure PortSettingsApplyPreset(PresetIdx: Integer);
function PortSettingsDetectPreset: Integer;

procedure CycleFpsLimit(var S: TPortSettings);
procedure CycleVSyncMode(var S: TPortSettings);
procedure CycleFpsOverlayMode(var S: TPortSettings);
procedure CycleFpsOverlayCorner(var S: TPortSettings);
procedure CycleReplaySnapshotInterval(var S: TPortSettings);

function FpsLimitToString(FpsLimit: Integer): AnsiString;
function VSyncModeToString(VSyncMode: Integer): AnsiString;
function FpsOverlayModeToString(Mode: Integer): AnsiString;
function FpsOverlayCornerToString(Corner: Integer): AnsiString;
function RefreshRateToString(Hz: Integer): AnsiString;

function RunPortSettingsSelfTest: Boolean;

{$IFDEF FPC}{$IFNDEF LINUX}
procedure BlockLocalSimulationShortcuts;
{$ENDIF}{$ENDIF}

implementation

{$IFDEF FPC}{$IFNDEF LINUX}
procedure BlockLocalSimulationShortcuts;
begin
  { A LAN connection can start between two UI updates. Discard any
    visual extrapolation immediately, before the next scene tick. }
  gSimDecoupleBlocked := True;
  gSimDecoupleActive := False;
  gSimDecoupleExtraAnimSec := 0;
  gSimDecoupleAlpha := 1;
end;
{$ENDIF}{$ENDIF}

var
  gPortSettingsLoaded: Boolean = False;
  gAudioBaselineValid: Boolean = False;
  gLastAudioDisableHRTF: Boolean = True;
  gLastAudioOutputLimiter: Boolean = True;
  gLastAudioMaxVoices: Integer = 256;
  gFpsSyncBaselineValid: Boolean = False;
  gLastFpsOverlayMode: Integer = cFpsOverlaySimple;
  gLastShowFpsOverlay: Boolean = True;

function DefaultPortSettings: TPortSettings;
begin
  Result.ScriptJIT64 := True;
  Result.FastBoot := True;
  Result.ShowFpsOverlay := True;
  Result.FpsOverlayMode := cFpsOverlaySimple;
  Result.FpsOverlayCorner := cCornerTopRight;
  Result.FpsLimit := 0;
  Result.VSyncMode := cVSyncOff;
  Result.BorderlessFullscreen := False;
  Result.RefreshRateHz := 0;
  Result.FastUnitResponse := True;
  Result.AudioDisableHRTF := True;
  Result.AudioOutputLimiter := True;
  Result.AudioMaxVoices := 256;
  Result.ExtendedCameraZoom := True;
  Result.CameraZoomSpeed := 1.2;
  Result.ReplayScrubberEnabled := False;
  Result.ReplayAutoSnapshots := False;
  Result.ReplaySnapshotIntervalSec := 30;
  Result.ReplaySnapshotMinRealSec := 25;
  Result.ReplayMaxSnapshots := 48;
  Result.ShowReplayHud := False;
  Result.ReplayOverlayCollapsed := False;
  Result.KeepAssetsResidentWin64 := True;
  Result.ShadowUpdateInterval := 1;
  Result.ShowFrameTimeBreakdown := False;
  Result.ModReplayScrubber := False;
  Result.ModFpsHud := True;
  Result.ModExtendedZoom := True;
  Result.GpuSkinnedInstancing := True;
  Result.AutoSkinnedLod := True;
  Result.MtInstancePrep := True;
  Result.RenderSimDecoupling := True;
  Result.IdleMovementFastPath := True;
  Result.ModPerfScripts := True;
  Result.MtSimPool := True;
  Result.FastParserAndIO := True;
  Result.FastMinimap := True;
  Result.FastPathAndSpatial := True;
  Result.AnimDetailMode := cAnimDetailFull;
  Result.UnitLodMode := cUnitLodAggressive;
  Result.FastGraphicsMode := cFastGraphicsNormal;
  Result.AutoCheckUpdates := True;
  Result.AutoApplyUpdates := False;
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

function ClampSingle(Value, MinVal, MaxVal: Single): Single;
begin
  if Value < MinVal then
    Result := MinVal
  else if Value > MaxVal then
    Result := MaxVal
  else
    Result := Value;
end;

function NormalizeFpsLimit(Value: Integer): Integer;
begin
  if Value <= 0 then
    Result := 0
  else if Value <= 60 then
    Result := 60
  else if Value <= 120 then
    Result := 120
  else if Value <= 144 then
    Result := 144
  else if Value <= 165 then
    Result := 165
  else
    Result := 240;
end;

function NormalizeAudioMaxVoices(Value: Integer): Integer;
begin
  if Value <= 64 then
    Result := 64
  else if Value <= 128 then
    Result := 128
  else
    Result := 256;
end;

function NormalizeReplayInterval(Value: Integer): Integer;
begin
  Result := ClampInt(Value, 10, 300);
end;

function NormalizeRefreshRateHz(Value: Integer): Integer;
begin
  if Value <= 0 then
    Result := 0
  else
    Result := ClampInt(Value, 24, 1000);
end;

function NormalizeReplayMaxSnapshots(Value: Integer): Integer;
begin
  if Value <= 16 then
    Result := 16
  else if Value <= 32 then
    Result := 32
  else if Value <= 48 then
    Result := 48
  else if Value <= 64 then
    Result := 64
  else
    Result := 120;
end;

function NormalizeShadowUpdateInterval(Value: Integer): Integer;
begin
  if Value >= 2 then
    Result := 2
  else
    Result := 1;
end;

procedure NormalizePortSettings(var S: TPortSettings);
begin
  S.FpsOverlayMode := ClampInt(S.FpsOverlayMode, cFpsOverlayOff, cFpsOverlayDetailed);
  S.ShowFpsOverlay := S.FpsOverlayMode > cFpsOverlayOff;
  S.FpsOverlayCorner := ClampInt(S.FpsOverlayCorner, cCornerTopLeft, cCornerBottomRight);
  S.FpsLimit := NormalizeFpsLimit(S.FpsLimit);
  S.VSyncMode := ClampInt(S.VSyncMode, cVSyncOff, cVSyncAdaptive);
  S.RefreshRateHz := NormalizeRefreshRateHz(S.RefreshRateHz);
  S.AudioMaxVoices := NormalizeAudioMaxVoices(S.AudioMaxVoices);
  S.CameraZoomSpeed := ClampSingle(S.CameraZoomSpeed, 0.5, 3.0);
  S.ReplaySnapshotIntervalSec := NormalizeReplayInterval(S.ReplaySnapshotIntervalSec);
  S.ReplaySnapshotMinRealSec := ClampInt(S.ReplaySnapshotMinRealSec, 5, 300);
  S.ReplayMaxSnapshots := NormalizeReplayMaxSnapshots(S.ReplayMaxSnapshots);
  S.ShadowUpdateInterval := NormalizeShadowUpdateInterval(S.ShadowUpdateInterval);
  S.ModFpsHud := True;
  S.AnimDetailMode := ClampInt(S.AnimDetailMode, cAnimDetailFull, cAnimDetailMinimal);
  S.UnitLodMode := ClampInt(S.UnitLodMode, cUnitLodVeryHigh, cUnitLodLow);
  S.FastGraphicsMode := ClampInt(S.FastGraphicsMode, cFastGraphicsNormal, cFastGraphicsUltra);
end;

procedure SetFpsOverlayMode(var S: TPortSettings; Mode: Integer);
begin
  S.FpsOverlayMode := ClampInt(Mode, cFpsOverlayOff, cFpsOverlayDetailed);
  S.ShowFpsOverlay := S.FpsOverlayMode > cFpsOverlayOff;
  S.ModFpsHud := True;
end;

procedure SetShowFpsOverlay(var S: TPortSettings; Show: Boolean);
begin
  S.ShowFpsOverlay := Show;
  if not Show then
    S.FpsOverlayMode := cFpsOverlayOff
  else if S.FpsOverlayMode <= cFpsOverlayOff then
    S.FpsOverlayMode := cFpsOverlaySimple;
  S.ModFpsHud := True;
end;

procedure SetReplayScrubberEnabled(var S: TPortSettings; Enabled: Boolean);
begin
  S.ModReplayScrubber := Enabled;
  S.ReplayScrubberEnabled := Enabled;
  S.ShowReplayHud := Enabled;
  S.ReplayAutoSnapshots := Enabled;
end;

procedure ApplyPerfPresetToSettings(var S: TPortSettings; PresetIdx: Integer);
begin
  case PresetIdx of
    cPerfPresetMaxFps:
      begin
        S.ScriptJIT64 := True;
        S.KeepAssetsResidentWin64 := True;
        S.GpuSkinnedInstancing := True;
        S.AutoSkinnedLod := True;
        S.MtInstancePrep := True;
        S.MtSimPool := True;
        S.RenderSimDecoupling := True;
        S.FastParserAndIO := True;
        S.FastMinimap := True;
        S.FastPathAndSpatial := True;
        S.IdleMovementFastPath := True;
        S.ShadowUpdateInterval := 1;
        S.AnimDetailMode := cAnimDetailFull;
        S.UnitLodMode := cUnitLodAggressive;
        S.FastGraphicsMode := cFastGraphicsNormal;
      end;
    cPerfPresetMegaBattle:
      begin
        S.ScriptJIT64 := True;
        S.KeepAssetsResidentWin64 := True;
        S.GpuSkinnedInstancing := True;
        S.AutoSkinnedLod := True;
        S.MtInstancePrep := True;
        S.MtSimPool := True;
        S.RenderSimDecoupling := True;
        S.FastParserAndIO := True;
        S.FastMinimap := True;
        S.FastPathAndSpatial := True;
        S.IdleMovementFastPath := True;
        S.ShadowUpdateInterval := 2;
        S.AnimDetailMode := cAnimDetailBalanced;
        S.UnitLodMode := cUnitLodMedium;
        S.FastGraphicsMode := cFastGraphicsFast;
      end;
    cPerfPresetUltraFast:
      begin
        S.ScriptJIT64 := True;
        S.KeepAssetsResidentWin64 := True;
        S.GpuSkinnedInstancing := True;
        S.AutoSkinnedLod := True;
        S.MtInstancePrep := True;
        S.MtSimPool := True;
        S.RenderSimDecoupling := True;
        S.FastParserAndIO := True;
        S.FastMinimap := True;
        S.FastPathAndSpatial := True;
        S.IdleMovementFastPath := True;
        S.ShadowUpdateInterval := 2;
        S.AnimDetailMode := cAnimDetailMinimal;
        S.UnitLodMode := cUnitLodLow;
        S.FastGraphicsMode := cFastGraphicsUltra;
      end;
    cPerfPresetVanilla:
      begin
        S.ScriptJIT64 := False;
        S.KeepAssetsResidentWin64 := False;
        S.GpuSkinnedInstancing := False;
        S.AutoSkinnedLod := False;
        S.MtInstancePrep := False;
        S.MtSimPool := False;
        S.RenderSimDecoupling := False;
        S.FastParserAndIO := False;
        S.FastMinimap := False;
        S.FastPathAndSpatial := False;
        S.IdleMovementFastPath := False;
        S.ShadowUpdateInterval := 1;
        S.AnimDetailMode := cAnimDetailFull;
        S.UnitLodMode := cUnitLodVanilla;
        S.FastGraphicsMode := cFastGraphicsNormal;
      end;
  end;
  NormalizePortSettings(S);
end;

function DetectPerfPresetForSettings(const S: TPortSettings): Integer;
var
  AllPerfOn, AllPerfOff, FastShadowsOn: Boolean;
begin
  AllPerfOn := S.ScriptJIT64 and
               S.KeepAssetsResidentWin64 and
               S.GpuSkinnedInstancing and
               S.AutoSkinnedLod and
               S.MtInstancePrep and
               S.MtSimPool and
               S.RenderSimDecoupling and
               S.FastParserAndIO and
               S.FastMinimap and
               S.FastPathAndSpatial and
               S.IdleMovementFastPath;

  AllPerfOff := (not S.ScriptJIT64) and
                (not S.KeepAssetsResidentWin64) and
                (not S.GpuSkinnedInstancing) and
                (not S.AutoSkinnedLod) and
                (not S.MtInstancePrep) and
                (not S.MtSimPool) and
                (not S.RenderSimDecoupling) and
                (not S.FastParserAndIO) and
                (not S.FastMinimap) and
                (not S.FastPathAndSpatial) and
                (not S.IdleMovementFastPath);

  FastShadowsOn := S.ShadowUpdateInterval >= 2;

  if AllPerfOn and (not FastShadowsOn) and
     (S.AnimDetailMode = cAnimDetailFull) and
     (S.UnitLodMode = cUnitLodHigh) and
     (S.FastGraphicsMode = cFastGraphicsNormal) then
    Result := cPerfPresetMaxFps
  else if AllPerfOn and FastShadowsOn and
          (S.AnimDetailMode = cAnimDetailBalanced) and
          (S.UnitLodMode = cUnitLodMedium) and
          (S.FastGraphicsMode = cFastGraphicsFast) then
    Result := cPerfPresetMegaBattle
  else if AllPerfOn and FastShadowsOn and
          (S.AnimDetailMode = cAnimDetailMinimal) and
          (S.UnitLodMode = cUnitLodLow) and
          (S.FastGraphicsMode = cFastGraphicsUltra) then
    Result := cPerfPresetUltraFast
  else if AllPerfOff and (not FastShadowsOn) and
          (S.AnimDetailMode = cAnimDetailFull) and
          (S.UnitLodMode = cUnitLodVeryHigh) and
          (S.FastGraphicsMode = cFastGraphicsNormal) then
    Result := cPerfPresetVanilla
  else
    Result := cPerfPresetCustom;
end;

procedure PortSettingsApplyPreset(PresetIdx: Integer);
var
  S: PPortSettings;
begin
  S := GetPortSettings;
  if S <> nil then
    ApplyPerfPresetToSettings(S^, PresetIdx);
end;

function PortSettingsDetectPreset: Integer;
var
  S: PPortSettings;
begin
  S := GetPortSettings;
  if S <> nil then
    Result := DetectPerfPresetForSettings(S^)
  else
    Result := cPerfPresetMaxFps;
end;

function FormatSingleInvariant(Value: Single): AnsiString;
var
  S: ShortString;
begin
  System.Str(Value:0:2, S);
  Result := Trim(AnsiString(S));
end;

function ParseSingleInvariant(const Raw: AnsiString; DefaultVal: Single): Single;
var
  S: AnsiString;
  I, Code: Integer;
  Parsed: Double;
begin
  Result := DefaultVal;
  S := Trim(Raw);
  if S = '' then
    Exit;
  for I := 1 to Length(S) do
    if S[I] = ',' then
      S[I] := '.';
  Val(S, Parsed, Code);
  if Code = 0 then
    Result := Parsed;
end;

function ReadIniBoolFlexible(Ini: TCustomIniFile;
  const Section, Key: AnsiString; DefaultVal: Boolean): Boolean;
var
  S: AnsiString;
begin
  S := LowerCase(Trim(Ini.ReadString(Section, Key, '')));
  if S = '' then
    Result := DefaultVal
  else if (S = '1') or (S = 'true') or (S = 'yes') or (S = 'on') then
    Result := True
  else if (S = '0') or (S = 'false') or (S = 'no') or (S = 'off') then
    Result := False
  else
    Result := DefaultVal;
end;

function IsSectionHeaderLine(const Line: AnsiString): Boolean;
var
  S: AnsiString;
begin
  S := Trim(Line);
  Result := (Length(S) >= 3) and (S[1] = '[') and (S[Length(S)] = ']');
end;

procedure RecordAudioBaseline(const S: TPortSettings);
begin
  gLastAudioDisableHRTF := S.AudioDisableHRTF;
  gLastAudioOutputLimiter := S.AudioOutputLimiter;
  gLastAudioMaxVoices := S.AudioMaxVoices;
  gAudioBaselineValid := True;
end;

procedure RecordFpsOverlayBaseline(const S: TPortSettings);
begin
  gLastFpsOverlayMode := S.FpsOverlayMode;
  gLastShowFpsOverlay := S.ShowFpsOverlay;
  gFpsSyncBaselineValid := True;
end;

procedure ReconcileFpsOverlayFields(var S: TPortSettings);
begin
  { Keep FpsOverlayMode and legacy ShowFpsOverlay synchronized regardless of
    which field a caller mutated before calling SavePortSettings. }
  if gFpsSyncBaselineValid then
  begin
    if S.FpsOverlayMode <> gLastFpsOverlayMode then
      SetFpsOverlayMode(S, S.FpsOverlayMode)
    else if S.ShowFpsOverlay <> gLastShowFpsOverlay then
      SetShowFpsOverlay(S, S.ShowFpsOverlay)
    else
      SetFpsOverlayMode(S, S.FpsOverlayMode);
  end
  else
  begin
    if (not S.ShowFpsOverlay) and (S.FpsOverlayMode = cFpsOverlaySimple) then
      S.FpsOverlayMode := cFpsOverlayOff
    else
      SetFpsOverlayMode(S, S.FpsOverlayMode);
  end;
end;

function AudioSettingsChanged(const S: TPortSettings): Boolean;
begin
  if not gAudioBaselineValid then
  begin
    Result := True;
    Exit;
  end;
  Result := (S.AudioDisableHRTF <> gLastAudioDisableHRTF) or
            (S.AudioOutputLimiter <> gLastAudioOutputLimiter) or
            (S.AudioMaxVoices <> gLastAudioMaxVoices);
end;

function GetPortSettings: PPortSettings;
begin
  if not gPortSettingsLoaded then
  begin
    gPortSettings := DefaultPortSettings;
    LoadPortSettings(cPortSettingsIniFile);
  end;
  Result := @gPortSettings;
end;

function PortSettingGetBoolByKey(const Key: AnsiString; DefaultVal: Boolean): Boolean;
var
  S: PPortSettings;
  K: AnsiString;
begin
  Result := DefaultVal;
  S := GetPortSettings;
  if S = nil then
    Exit;
  K := LowerCase(Trim(Key));
  if (K = 'gpu_skinned_instancing') or (K = 'gpuskinnedinstancing') then
    Result := S^.GpuSkinnedInstancing
  else if (K = 'auto_skinned_lod') or (K = 'autoskinnedlod') then
    Result := S^.AutoSkinnedLod
  else if (K = 'mt_instance_prep') or (K = 'mtinstanceprep') then
    Result := S^.MtInstancePrep
  else if (K = 'render_sim_decoupling') or (K = 'rendersimdecoupling') then
    Result := S^.RenderSimDecoupling
  else if (K = 'idle_movement_fastpath') or (K = 'idlemovementfastpath') then
    Result := S^.IdleMovementFastPath
  else if (K = 'perf_scripts') or (K = 'perfscripts') or (K = 'modperfscripts') then
    Result := S^.ModPerfScripts
  else if (K = 'mt_sim_pool') or (K = 'mtsimpool') then
    Result := S^.MtSimPool
  else if (K = 'fast_parser_io') or (K = 'fastparserio') then
    Result := S^.FastParserAndIO
  else if (K = 'fast_minimap') or (K = 'fastminimap') then
    Result := S^.FastMinimap
  else if (K = 'fast_path_spatial') or (K = 'fastpathspatial') then
    Result := S^.FastPathAndSpatial
  else if K = 'jit64' then
    Result := S^.ScriptJIT64
  else if (K = 'fastunitresponse') or (K = 'fastunit') or (K = 'fast_unit_response') then
    Result := S^.FastUnitResponse
  else if (K = 'fastshadows') or (K = 'fast_shadows') then
    Result := S^.ShadowUpdateInterval >= 2
  else if (K = 'residentassets') or (K = 'resident_assets') then
    Result := S^.KeepAssetsResidentWin64
  else if (K = 'replayscrubber') or (K = 'replay_scrubber') then
    Result := S^.ModReplayScrubber
  else if (K = 'fpshud') or (K = 'fps_hud') then
    Result := True
  else if (K = 'extendedzoom') or (K = 'extended_zoom') or
          (K = 'extendedcamerazoom') or (K = 'extended_camera_zoom') then
    Result := S^.ExtendedCameraZoom and S^.ModExtendedZoom
  else if (K = 'autocheckupdates') or (K = 'auto_check_updates') then
    Result := S^.AutoCheckUpdates
  else if (K = 'autoapplyupdates') or (K = 'auto_apply_updates') then
    Result := S^.AutoApplyUpdates
  else if K = 'borderless' then
    Result := S^.BorderlessFullscreen
  else if (K = 'frametime') or (K = 'frametimehud') then
    Result := S^.ShowFrameTimeBreakdown;
end;

function LoadPortSettings(const IniPath: AnsiString): Boolean;
var
  PathToUse: AnsiString;
  RawLines, IniLines: TStringList;
  Ini: TMemIniFile;
  I: Integer;
  Trimmed: AnsiString;
  InIniBody: Boolean;
begin
  Result := False;
  gPortSettings := DefaultPortSettings;
  gPortSettingsLoaded := True;

  PathToUse := Trim(IniPath);
  if PathToUse = '' then
    PathToUse := cPortSettingsIniFile;

  if not FileExists(PathToUse) then
  begin
    RecordAudioBaseline(gPortSettings);
    RecordFpsOverlayBaseline(gPortSettings);
    Exit;
  end;

  RawLines := TStringList.Create;
  IniLines := TStringList.Create;
  Ini := TMemIniFile.Create('');
  try
    try
      RawLines.LoadFromFile(PathToUse);
      InIniBody := False;
      for I := 0 to RawLines.Count - 1 do
      begin
        Trimmed := Trim(RawLines[I]);
        if SameText(Trimmed, 'section.end') then
          Continue;
        if (not InIniBody) and IsSectionHeaderLine(Trimmed) then
          InIniBody := True;
        if InIniBody then
          IniLines.Add(RawLines[I]);
      end;

      Ini.SetStrings(IniLines);

      gPortSettings.ScriptJIT64 := ReadIniBoolFlexible(Ini, cPortSettingsSection,
        'ScriptJIT64', gPortSettings.ScriptJIT64);

      if Ini.ValueExists(cPortSettingsSection, 'FastBoot') then
        gPortSettings.FastBoot := ReadIniBoolFlexible(Ini, cPortSettingsSection,
          'FastBoot', gPortSettings.FastBoot)
      else if Ini.ValueExists(cPortSettingsFastBootSec, 'SkipHelloScreen') then
        gPortSettings.FastBoot := ReadIniBoolFlexible(Ini, cPortSettingsFastBootSec,
          'SkipHelloScreen', gPortSettings.FastBoot);

      if Ini.ValueExists(cPortSettingsSection, 'FpsOverlayMode') then
      begin
        gPortSettings.FpsOverlayMode := Ini.ReadInteger(cPortSettingsSection,
          'FpsOverlayMode', gPortSettings.FpsOverlayMode);
        gPortSettings.ShowFpsOverlay := gPortSettings.FpsOverlayMode > cFpsOverlayOff;
      end
      else if Ini.ValueExists(cPortSettingsSection, 'ShowFpsOverlay') then
      begin
        gPortSettings.ShowFpsOverlay := ReadIniBoolFlexible(Ini, cPortSettingsSection,
          'ShowFpsOverlay', gPortSettings.ShowFpsOverlay);
        if gPortSettings.ShowFpsOverlay then
          gPortSettings.FpsOverlayMode := cFpsOverlaySimple
        else
          gPortSettings.FpsOverlayMode := cFpsOverlayOff;
      end;
      gPortSettings.FpsOverlayCorner := Ini.ReadInteger(cPortSettingsSection,
        'FpsOverlayCorner', gPortSettings.FpsOverlayCorner);
      gPortSettings.FpsLimit := Ini.ReadInteger(cPortSettingsSection,
        'FpsLimit', gPortSettings.FpsLimit);
      gPortSettings.VSyncMode := Ini.ReadInteger(cPortSettingsSection,
        'VSyncMode', gPortSettings.VSyncMode);
      gPortSettings.BorderlessFullscreen := ReadIniBoolFlexible(Ini, cPortSettingsSection,
        'BorderlessFullscreen', gPortSettings.BorderlessFullscreen);
      gPortSettings.RefreshRateHz := Ini.ReadInteger(cPortSettingsSection,
        'RefreshRateHz', gPortSettings.RefreshRateHz);
      gPortSettings.FastUnitResponse := ReadIniBoolFlexible(Ini, cPortSettingsSection,
        'FastUnitResponse', gPortSettings.FastUnitResponse);

      gPortSettings.AudioDisableHRTF := ReadIniBoolFlexible(Ini, cPortSettingsSection,
        'AudioDisableHRTF', gPortSettings.AudioDisableHRTF);
      gPortSettings.AudioOutputLimiter := ReadIniBoolFlexible(Ini, cPortSettingsSection,
        'AudioOutputLimiter', gPortSettings.AudioOutputLimiter);
      gPortSettings.AudioMaxVoices := Ini.ReadInteger(cPortSettingsSection,
        'AudioMaxVoices', gPortSettings.AudioMaxVoices);

      gPortSettings.ExtendedCameraZoom := ReadIniBoolFlexible(Ini, cPortSettingsSection,
        'ExtendedCameraZoom', gPortSettings.ExtendedCameraZoom);
      gPortSettings.CameraZoomSpeed := ParseSingleInvariant(
        Ini.ReadString(cPortSettingsSection, 'CameraZoomSpeed', ''),
        gPortSettings.CameraZoomSpeed);

      gPortSettings.ReplayScrubberEnabled := ReadIniBoolFlexible(Ini, cPortSettingsSection,
        'ReplayScrubberEnabled', gPortSettings.ReplayScrubberEnabled);
      gPortSettings.ReplayAutoSnapshots := ReadIniBoolFlexible(Ini, cPortSettingsSection,
        'ReplayAutoSnapshots', gPortSettings.ReplayAutoSnapshots);
      gPortSettings.ReplaySnapshotIntervalSec := Ini.ReadInteger(cPortSettingsSection,
        'ReplaySnapshotIntervalSec', gPortSettings.ReplaySnapshotIntervalSec);
      gPortSettings.ReplaySnapshotMinRealSec := Ini.ReadInteger(cPortSettingsSection,
        'ReplaySnapshotMinRealSec', gPortSettings.ReplaySnapshotMinRealSec);
      gPortSettings.ReplayMaxSnapshots := Ini.ReadInteger(cPortSettingsSection,
        'ReplayMaxSnapshots', gPortSettings.ReplayMaxSnapshots);
      gPortSettings.ShowReplayHud := ReadIniBoolFlexible(Ini, cPortSettingsSection,
        'ShowReplayHud', gPortSettings.ShowReplayHud);
      gPortSettings.ReplayOverlayCollapsed := ReadIniBoolFlexible(Ini, cPortSettingsSection,
        'ReplayOverlayCollapsed', gPortSettings.ReplayOverlayCollapsed);

      gPortSettings.KeepAssetsResidentWin64 := ReadIniBoolFlexible(Ini, cPortSettingsSection,
        'KeepAssetsResidentWin64', gPortSettings.KeepAssetsResidentWin64);
      gPortSettings.ShadowUpdateInterval := Ini.ReadInteger(cPortSettingsSection,
        'ShadowUpdateInterval', gPortSettings.ShadowUpdateInterval);
      gPortSettings.ShowFrameTimeBreakdown := ReadIniBoolFlexible(Ini, cPortSettingsSection,
        'ShowFrameTimeBreakdown', gPortSettings.ShowFrameTimeBreakdown);

      if Ini.ValueExists(cPortSettingsBuiltinModsSec, 'ModReplayScrubber') then
        gPortSettings.ModReplayScrubber := ReadIniBoolFlexible(Ini, cPortSettingsBuiltinModsSec,
          'ModReplayScrubber', gPortSettings.ModReplayScrubber)
      else
        gPortSettings.ModReplayScrubber := ReadIniBoolFlexible(Ini, cPortSettingsSection,
          'ModReplayScrubber', gPortSettings.ModReplayScrubber);

      { FpsOverlayMode is the single source of truth for FPS HUD }
      gPortSettings.ModFpsHud := True;

      if Ini.ValueExists(cPortSettingsBuiltinModsSec, 'ModExtendedZoom') then
        gPortSettings.ModExtendedZoom := ReadIniBoolFlexible(Ini, cPortSettingsBuiltinModsSec,
          'ModExtendedZoom', gPortSettings.ModExtendedZoom)
      else
        gPortSettings.ModExtendedZoom := ReadIniBoolFlexible(Ini, cPortSettingsSection,
          'ModExtendedZoom', gPortSettings.ModExtendedZoom);

      if Ini.ValueExists(cPortSettingsSection, 'GpuSkinnedInstancing') then
        gPortSettings.GpuSkinnedInstancing := ReadIniBoolFlexible(Ini, cPortSettingsSection,
          'GpuSkinnedInstancing', gPortSettings.GpuSkinnedInstancing)
      else
        gPortSettings.GpuSkinnedInstancing := ReadIniBoolFlexible(Ini, cPortSettingsBuiltinModsSec,
          'GpuSkinnedInstancing', gPortSettings.GpuSkinnedInstancing);

      if Ini.ValueExists(cPortSettingsSection, 'AutoSkinnedLod') then
        gPortSettings.AutoSkinnedLod := ReadIniBoolFlexible(Ini, cPortSettingsSection,
          'AutoSkinnedLod', gPortSettings.AutoSkinnedLod)
      else
        gPortSettings.AutoSkinnedLod := ReadIniBoolFlexible(Ini, cPortSettingsBuiltinModsSec,
          'AutoSkinnedLod', gPortSettings.AutoSkinnedLod);

      if Ini.ValueExists(cPortSettingsSection, 'MtInstancePrep') then
        gPortSettings.MtInstancePrep := ReadIniBoolFlexible(Ini, cPortSettingsSection,
          'MtInstancePrep', gPortSettings.MtInstancePrep)
      else
        gPortSettings.MtInstancePrep := ReadIniBoolFlexible(Ini, cPortSettingsBuiltinModsSec,
          'MtInstancePrep', gPortSettings.MtInstancePrep);

      if Ini.ValueExists(cPortSettingsSection, 'RenderSimDecoupling') then
        gPortSettings.RenderSimDecoupling := ReadIniBoolFlexible(Ini, cPortSettingsSection,
          'RenderSimDecoupling', gPortSettings.RenderSimDecoupling)
      else
        gPortSettings.RenderSimDecoupling := ReadIniBoolFlexible(Ini, cPortSettingsBuiltinModsSec,
          'RenderSimDecoupling', gPortSettings.RenderSimDecoupling);

      if Ini.ValueExists(cPortSettingsSection, 'IdleMovementFastPath') then
        gPortSettings.IdleMovementFastPath := ReadIniBoolFlexible(Ini, cPortSettingsSection,
          'IdleMovementFastPath', gPortSettings.IdleMovementFastPath)
      else
        gPortSettings.IdleMovementFastPath := ReadIniBoolFlexible(Ini, cPortSettingsBuiltinModsSec,
          'IdleMovementFastPath', gPortSettings.IdleMovementFastPath);

      if Ini.ValueExists(cPortSettingsBuiltinModsSec, 'ModPerfScripts') then
        gPortSettings.ModPerfScripts := ReadIniBoolFlexible(Ini, cPortSettingsBuiltinModsSec,
          'ModPerfScripts', gPortSettings.ModPerfScripts)
      else
        gPortSettings.ModPerfScripts := ReadIniBoolFlexible(Ini, cPortSettingsSection,
          'ModPerfScripts', gPortSettings.ModPerfScripts);

      if Ini.ValueExists(cPortSettingsSection, 'MtSimPool') then
        gPortSettings.MtSimPool := ReadIniBoolFlexible(Ini, cPortSettingsSection,
          'MtSimPool', gPortSettings.MtSimPool)
      else
        gPortSettings.MtSimPool := ReadIniBoolFlexible(Ini, cPortSettingsBuiltinModsSec,
          'MtSimPool', gPortSettings.MtSimPool);

      if Ini.ValueExists(cPortSettingsSection, 'FastParserAndIO') then
        gPortSettings.FastParserAndIO := ReadIniBoolFlexible(Ini, cPortSettingsSection,
          'FastParserAndIO', gPortSettings.FastParserAndIO)
      else
        gPortSettings.FastParserAndIO := ReadIniBoolFlexible(Ini, cPortSettingsBuiltinModsSec,
          'FastParserAndIO', gPortSettings.FastParserAndIO);

      if Ini.ValueExists(cPortSettingsSection, 'FastMinimap') then
        gPortSettings.FastMinimap := ReadIniBoolFlexible(Ini, cPortSettingsSection,
          'FastMinimap', gPortSettings.FastMinimap)
      else
        gPortSettings.FastMinimap := ReadIniBoolFlexible(Ini, cPortSettingsBuiltinModsSec,
          'FastMinimap', gPortSettings.FastMinimap);

      if Ini.ValueExists(cPortSettingsSection, 'FastPathAndSpatial') then
        gPortSettings.FastPathAndSpatial := ReadIniBoolFlexible(Ini, cPortSettingsSection,
          'FastPathAndSpatial', gPortSettings.FastPathAndSpatial)
      else
        gPortSettings.FastPathAndSpatial := ReadIniBoolFlexible(Ini, cPortSettingsBuiltinModsSec,
          'FastPathAndSpatial', gPortSettings.FastPathAndSpatial);

      gPortSettings.AnimDetailMode := Ini.ReadInteger(cPortSettingsSection,
        'AnimDetailMode', gPortSettings.AnimDetailMode);
      gPortSettings.UnitLodMode := Ini.ReadInteger(cPortSettingsSection,
        'UnitLodMode', gPortSettings.UnitLodMode);
      gPortSettings.FastGraphicsMode := Ini.ReadInteger(cPortSettingsSection,
        'FastGraphicsMode', gPortSettings.FastGraphicsMode);
      gPortSettings.AutoCheckUpdates := ReadIniBoolFlexible(Ini, cPortSettingsSection,
        'AutoCheckUpdates', gPortSettings.AutoCheckUpdates);
      gPortSettings.AutoApplyUpdates := ReadIniBoolFlexible(Ini, cPortSettingsSection,
        'AutoApplyUpdates', gPortSettings.AutoApplyUpdates);

      NormalizePortSettings(gPortSettings);
      RecordAudioBaseline(gPortSettings);
      RecordFpsOverlayBaseline(gPortSettings);
      Result := True;
    except
      Result := False;
    end;
  finally
    Ini.Free;
    IniLines.Free;
    RawLines.Free;
  end;
end;

{ The original game runs on Creative's old OpenAL32.dll ("Generic Software"),
  which mixes at 22050 Hz with linear interpolation and no filtering: nothing
  above 11 kHz is heard, and 44.1 kHz sounds are taken every second sample.
  OpenAL Soft at the device rate plays the 11-20 kHz content of the sound files,
  which players hear as harsh, whistling highs. The port mixes the way the
  original does, linear at 22050 Hz, and outputs through DirectSound as the
  original does, so Windows converts 22050 Hz to the device rate: flat up to
  11 kHz. OpenAL Soft's own converter (WASAPI) rolls off from 8.5 kHz, which
  players heard as cut highs; it stays as the fallback. 4 x 512 frames: 4 x 256
  dropped out for 5-10 ms several times a second on a player's machine (heard as
  wooden knocks); 4 x 512 starts a sound as late as the original does, ~120 ms
  after alSourcePlay. Measured against the original by recording the output of
  both (docs/WIN64_RUNTIME_DLLS.md). }
function OpenALSoftConfigText(const S: TPortSettings): AnsiString;
begin
  Result := '# OpenAL Soft configuration for Cossacks 3 (Win64)'#13#10 +
    '# Written by the game from [Win64Port] in cossacks64.ini at every start'#13#10 +
    '[general]'#13#10;
  if S.AudioDisableHRTF then
    Result := Result + 'stereo-mode = speakers'#13#10 + 'stereo-encoding = panpot'#13#10 + 'hrtf = false'#13#10
  else
    Result := Result + 'stereo-mode = auto'#13#10 + 'hrtf = auto'#13#10;
  Result := Result + 'drivers = dsound,'#13#10 + 'period_size = 512'#13#10 + 'periods = 4'#13#10 +
    'cf_level = 0'#13#10 + 'frequency = 22050'#13#10 + 'resampler = linear'#13#10;
  Result := Result + 'sources = ' + AnsiString(IntToStr(NormalizeAudioMaxVoices(S.AudioMaxVoices))) + #13#10;
  if S.AudioOutputLimiter then
    Result := Result + 'output-limiter = true'#13#10
  else
    Result := Result + 'output-limiter = false'#13#10;
end;

function WriteOpenALSoftConfig(const S: TPortSettings; const AlSoftPath: AnsiString): Boolean;
var
  F: TFileStream;
  Text: AnsiString;
begin
  Result := False;
  if Trim(AlSoftPath) = '' then
    Exit;
  Text := OpenALSoftConfigText(S);
  try
    F := TFileStream.Create(AlSoftPath, fmCreate);
    try
      F.WriteBuffer(Text[1], Length(Text));
    finally
      F.Free;
    end;
    Result := True;
  except
    Result := False;
  end;
end;

function SavePortSettings(const IniPath: AnsiString): Boolean;
var
  PathToUse, AlSoftPath: AnsiString;
  RawLines, PreambleLines, IniLines, OutLines: TStringList;
  Ini: TMemIniFile;
  I: Integer;
  Trimmed: AnsiString;
  InIniBody, HasSectionBegin, HasSectionEnd, NeedAlSoft: Boolean;
begin
  Result := False;
  if not gPortSettingsLoaded then
  begin
    gPortSettings := DefaultPortSettings;
    gPortSettingsLoaded := True;
  end;
  ReconcileFpsOverlayFields(gPortSettings);
  NormalizePortSettings(gPortSettings);
  RecordFpsOverlayBaseline(gPortSettings);

  PathToUse := Trim(IniPath);
  if PathToUse = '' then
    PathToUse := cPortSettingsIniFile;

  NeedAlSoft := AudioSettingsChanged(gPortSettings);

  RawLines := TStringList.Create;
  PreambleLines := TStringList.Create;
  IniLines := TStringList.Create;
  OutLines := TStringList.Create;
  Ini := TMemIniFile.Create('');
  try
    try
      HasSectionBegin := False;
      HasSectionEnd := False;
      if FileExists(PathToUse) then
      begin
        RawLines.LoadFromFile(PathToUse);
        InIniBody := False;
        for I := 0 to RawLines.Count - 1 do
        begin
          Trimmed := Trim(RawLines[I]);
          if SameText(Trimmed, 'section.begin') then
            HasSectionBegin := True;
          if SameText(Trimmed, 'section.end') then
          begin
            HasSectionEnd := True;
            Continue;
          end;
          if (not InIniBody) and IsSectionHeaderLine(Trimmed) then
            InIniBody := True;
          if InIniBody then
            IniLines.Add(RawLines[I])
          else
            PreambleLines.Add(RawLines[I]);
        end;
        Ini.SetStrings(IniLines);
      end;

      Ini.WriteBool(cPortSettingsSection, 'ScriptJIT64', gPortSettings.ScriptJIT64);
      Ini.WriteBool(cPortSettingsSection, 'FastBoot', gPortSettings.FastBoot);
      Ini.WriteBool(cPortSettingsSection, 'ShowFpsOverlay', gPortSettings.ShowFpsOverlay);
      Ini.WriteInteger(cPortSettingsSection, 'FpsOverlayMode', gPortSettings.FpsOverlayMode);
      Ini.WriteInteger(cPortSettingsSection, 'FpsOverlayCorner', gPortSettings.FpsOverlayCorner);
      Ini.WriteInteger(cPortSettingsSection, 'FpsLimit', gPortSettings.FpsLimit);
      Ini.WriteInteger(cPortSettingsSection, 'VSyncMode', gPortSettings.VSyncMode);
      Ini.WriteBool(cPortSettingsSection, 'BorderlessFullscreen', gPortSettings.BorderlessFullscreen);
      Ini.WriteInteger(cPortSettingsSection, 'RefreshRateHz', gPortSettings.RefreshRateHz);
      Ini.WriteBool(cPortSettingsSection, 'FastUnitResponse', gPortSettings.FastUnitResponse);

      Ini.WriteBool(cPortSettingsSection, 'AudioDisableHRTF', gPortSettings.AudioDisableHRTF);
      Ini.WriteBool(cPortSettingsSection, 'AudioOutputLimiter', gPortSettings.AudioOutputLimiter);
      Ini.WriteInteger(cPortSettingsSection, 'AudioMaxVoices', gPortSettings.AudioMaxVoices);

      Ini.WriteBool(cPortSettingsSection, 'ExtendedCameraZoom', gPortSettings.ExtendedCameraZoom);
      Ini.WriteString(cPortSettingsSection, 'CameraZoomSpeed',
        FormatSingleInvariant(gPortSettings.CameraZoomSpeed));

      Ini.WriteBool(cPortSettingsSection, 'ReplayScrubberEnabled', gPortSettings.ReplayScrubberEnabled);
      Ini.WriteBool(cPortSettingsSection, 'ReplayAutoSnapshots', gPortSettings.ReplayAutoSnapshots);
      Ini.WriteInteger(cPortSettingsSection, 'ReplaySnapshotIntervalSec', gPortSettings.ReplaySnapshotIntervalSec);
      Ini.WriteInteger(cPortSettingsSection, 'ReplaySnapshotMinRealSec', gPortSettings.ReplaySnapshotMinRealSec);
      Ini.WriteInteger(cPortSettingsSection, 'ReplayMaxSnapshots', gPortSettings.ReplayMaxSnapshots);
      Ini.WriteBool(cPortSettingsSection, 'ShowReplayHud', gPortSettings.ShowReplayHud);
      Ini.WriteBool(cPortSettingsSection, 'ReplayOverlayCollapsed', gPortSettings.ReplayOverlayCollapsed);

      Ini.WriteBool(cPortSettingsSection, 'KeepAssetsResidentWin64', gPortSettings.KeepAssetsResidentWin64);
      Ini.WriteInteger(cPortSettingsSection, 'ShadowUpdateInterval', gPortSettings.ShadowUpdateInterval);
      Ini.WriteBool(cPortSettingsSection, 'ShowFrameTimeBreakdown', gPortSettings.ShowFrameTimeBreakdown);
      Ini.WriteBool(cPortSettingsSection, 'GpuSkinnedInstancing', gPortSettings.GpuSkinnedInstancing);
      Ini.WriteBool(cPortSettingsSection, 'AutoSkinnedLod', gPortSettings.AutoSkinnedLod);
      Ini.WriteBool(cPortSettingsSection, 'MtInstancePrep', gPortSettings.MtInstancePrep);
      Ini.WriteBool(cPortSettingsSection, 'RenderSimDecoupling', gPortSettings.RenderSimDecoupling);
      Ini.WriteBool(cPortSettingsSection, 'IdleMovementFastPath', gPortSettings.IdleMovementFastPath);
      Ini.WriteBool(cPortSettingsSection, 'MtSimPool', gPortSettings.MtSimPool);
      Ini.WriteBool(cPortSettingsSection, 'FastParserAndIO', gPortSettings.FastParserAndIO);
      Ini.WriteBool(cPortSettingsSection, 'FastMinimap', gPortSettings.FastMinimap);
      Ini.WriteBool(cPortSettingsSection, 'FastPathAndSpatial', gPortSettings.FastPathAndSpatial);
      Ini.WriteInteger(cPortSettingsSection, 'AnimDetailMode', gPortSettings.AnimDetailMode);
      Ini.WriteInteger(cPortSettingsSection, 'UnitLodMode', gPortSettings.UnitLodMode);
      Ini.WriteInteger(cPortSettingsSection, 'FastGraphicsMode', gPortSettings.FastGraphicsMode);
      Ini.WriteBool(cPortSettingsSection, 'AutoCheckUpdates', gPortSettings.AutoCheckUpdates);
      Ini.WriteBool(cPortSettingsSection, 'AutoApplyUpdates', gPortSettings.AutoApplyUpdates);

      { Persist built-in engine mod toggles under [BuiltinMods] }
      Ini.WriteBool(cPortSettingsBuiltinModsSec, 'ModReplayScrubber', gPortSettings.ModReplayScrubber);
      Ini.WriteBool(cPortSettingsBuiltinModsSec, 'ModFpsHud', gPortSettings.ModFpsHud);
      Ini.WriteBool(cPortSettingsBuiltinModsSec, 'ModExtendedZoom', gPortSettings.ModExtendedZoom);
      Ini.WriteBool(cPortSettingsBuiltinModsSec, 'ModPerfScripts', gPortSettings.ModPerfScripts);

      { Keep [FastBoot] SkipHelloScreen synchronized with FastBoot }
      Ini.WriteBool(cPortSettingsFastBootSec, 'SkipHelloScreen', gPortSettings.FastBoot);

      Ini.GetStrings(OutLines);

      RawLines.Clear;
      for I := 0 to PreambleLines.Count - 1 do
        RawLines.Add(PreambleLines[I]);
      for I := 0 to OutLines.Count - 1 do
        RawLines.Add(OutLines[I]);
      if HasSectionBegin or HasSectionEnd then
        RawLines.Add('section.end');

      RawLines.SaveToFile(PathToUse);

      if NeedAlSoft then
      begin
        { OpenAL Soft reads the alsoft.ini next to the 64-bit OpenAL32.dll
          (ALSOFT_CONF, see OSWSMOpenAL); the game also rewrites it at every start }
        AlSoftPath := ExtractFilePath(PathToUse) + 'win64\alsoft.ini';
        if not DirectoryExists(ExtractFilePath(PathToUse) + 'win64') then
          AlSoftPath := ExtractFilePath(PathToUse) + 'alsoft.ini';
        WriteOpenALSoftConfig(gPortSettings, AlSoftPath);
        RecordAudioBaseline(gPortSettings);
      end;

      Result := True;
    except
      Result := False;
    end;
  finally
    Ini.Free;
    OutLines.Free;
    IniLines.Free;
    PreambleLines.Free;
    RawLines.Free;
  end;
end;

procedure CycleFpsLimit(var S: TPortSettings);
begin
  case NormalizeFpsLimit(S.FpsLimit) of
    0:   S.FpsLimit := 60;
    60:  S.FpsLimit := 120;
    120: S.FpsLimit := 144;
    144: S.FpsLimit := 165;
    165: S.FpsLimit := 240;
  else
    S.FpsLimit := 0;
  end;
end;

procedure CycleVSyncMode(var S: TPortSettings);
begin
  case ClampInt(S.VSyncMode, cVSyncOff, cVSyncAdaptive) of
    cVSyncOff: S.VSyncMode := cVSyncOn;
    cVSyncOn:  S.VSyncMode := cVSyncAdaptive;
  else
    S.VSyncMode := cVSyncOff;
  end;
end;

procedure CycleFpsOverlayMode(var S: TPortSettings);
begin
  case ClampInt(S.FpsOverlayMode, cFpsOverlayOff, cFpsOverlayDetailed) of
    cFpsOverlayOff:    SetFpsOverlayMode(S, cFpsOverlaySimple);
    cFpsOverlaySimple: SetFpsOverlayMode(S, cFpsOverlayDetailed);
  else
    SetFpsOverlayMode(S, cFpsOverlayOff);
  end;
end;

procedure CycleFpsOverlayCorner(var S: TPortSettings);
begin
  case ClampInt(S.FpsOverlayCorner, cCornerTopLeft, cCornerBottomRight) of
    cCornerTopLeft:    S.FpsOverlayCorner := cCornerTopRight;
    cCornerTopRight:   S.FpsOverlayCorner := cCornerBottomLeft;
    cCornerBottomLeft: S.FpsOverlayCorner := cCornerBottomRight;
  else
    S.FpsOverlayCorner := cCornerTopLeft;
  end;
end;

procedure CycleReplaySnapshotInterval(var S: TPortSettings);
var
  Cur: Integer;
begin
  Cur := NormalizeReplayInterval(S.ReplaySnapshotIntervalSec);
  if Cur < 15 then
    S.ReplaySnapshotIntervalSec := 15
  else if Cur < 30 then
    S.ReplaySnapshotIntervalSec := 30
  else if Cur < 60 then
    S.ReplaySnapshotIntervalSec := 60
  else if Cur < 120 then
    S.ReplaySnapshotIntervalSec := 120
  else
    S.ReplaySnapshotIntervalSec := 10;
end;

function FpsLimitToString(FpsLimit: Integer): AnsiString;
begin
  if FpsLimit <= 0 then
    Result := 'Unlimited'
  else
    Result := IntToStr(FpsLimit) + ' FPS';
end;

function VSyncModeToString(VSyncMode: Integer): AnsiString;
begin
  case VSyncMode of
    cVSyncOn:       Result := 'On';
    cVSyncAdaptive: Result := 'Adaptive';
  else
    Result := 'Off';
  end;
end;

function FpsOverlayModeToString(Mode: Integer): AnsiString;
begin
  case Mode of
    cFpsOverlaySimple:   Result := 'FPS';
    cFpsOverlayDetailed: Result := 'FPS+ms+RAM';
  else
    Result := 'Off';
  end;
end;

function FpsOverlayCornerToString(Corner: Integer): AnsiString;
begin
  case Corner of
    cCornerTopLeft:     Result := 'Top-Left';
    cCornerBottomLeft:  Result := 'Bottom-Left';
    cCornerBottomRight: Result := 'Bottom-Right';
  else
    Result := 'Top-Right';
  end;
end;

function RefreshRateToString(Hz: Integer): AnsiString;
begin
  if Hz <= 0 then
    Result := 'Auto'
  else
    Result := IntToStr(Hz) + ' Hz';
end;

function RunPortSettingsSelfTest: Boolean;
var
  SavedSettings: TPortSettings;
  SavedLoaded, SavedAudioValid, SavedFpsValid: Boolean;
  SavedHRTF, SavedLimiter, SavedShowFps: Boolean;
  SavedVoices, SavedFpsMode: Integer;
  S: TPortSettings;
  TempBuf: array[0..MAX_PATH] of AnsiChar;
  TempDir, TestDir, IniFile, AlSoftFile, Content: AnsiString;
  SL: TStringList;
begin
  Result := False;

  { Preserve global state }
  SavedSettings := gPortSettings;
  SavedLoaded := gPortSettingsLoaded;
  SavedAudioValid := gAudioBaselineValid;
  SavedHRTF := gLastAudioDisableHRTF;
  SavedLimiter := gLastAudioOutputLimiter;
  SavedVoices := gLastAudioMaxVoices;
  SavedFpsValid := gFpsSyncBaselineValid;
  SavedFpsMode := gLastFpsOverlayMode;
  SavedShowFps := gLastShowFpsOverlay;

  TestDir := '';
  try
    { 1. Verify defaults }
    S := DefaultPortSettings;
    if (not S.ScriptJIT64) or (not S.FastBoot) or (not S.ShowFpsOverlay) or
       (S.FpsOverlayMode <> cFpsOverlaySimple) or (S.FpsOverlayCorner <> cCornerTopRight) or
       (S.FpsLimit <> 0) or (S.VSyncMode <> 0) or S.BorderlessFullscreen or
       (S.RefreshRateHz <> 0) or (not S.FastUnitResponse) or
       (not S.AudioDisableHRTF) or (not S.AudioOutputLimiter) or (S.AudioMaxVoices <> 256) or
       (not S.ExtendedCameraZoom) or (Abs(S.CameraZoomSpeed - 1.2) > 0.01) or
       S.ReplayScrubberEnabled or S.ReplayAutoSnapshots or
       (S.ReplaySnapshotIntervalSec <> 30) or (S.ReplaySnapshotMinRealSec <> 25) or
       (S.ReplayMaxSnapshots <> 48) or S.ShowReplayHud or S.ReplayOverlayCollapsed or
       (not S.KeepAssetsResidentWin64) or (S.ShadowUpdateInterval <> 1) or
       S.ShowFrameTimeBreakdown or S.ModReplayScrubber or
       (not S.ModFpsHud) or (not S.ModExtendedZoom) or
       (not S.GpuSkinnedInstancing) or (not S.AutoSkinnedLod) or
       (not S.MtInstancePrep) or (not S.RenderSimDecoupling) or
       (not S.IdleMovementFastPath) or (not S.ModPerfScripts) or
       (not S.MtSimPool) or (not S.FastParserAndIO) or
       (not S.FastMinimap) or (not S.FastPathAndSpatial) or
       (S.AnimDetailMode <> cAnimDetailFull) or
       (S.UnitLodMode <> cUnitLodAggressive) or
       (S.FastGraphicsMode <> cFastGraphicsNormal) or
       (not S.AutoCheckUpdates) or S.AutoApplyUpdates then
      Exit;

    { 1b. Verify 1-click performance presets }
    if DetectPerfPresetForSettings(S) <> cPerfPresetMaxFps then Exit;
    ApplyPerfPresetToSettings(S, cPerfPresetMegaBattle);
    if (DetectPerfPresetForSettings(S) <> cPerfPresetMegaBattle) or
       (S.ShadowUpdateInterval <> 2) or (S.AnimDetailMode <> cAnimDetailBalanced) or
       (S.UnitLodMode <> cUnitLodBillboards) or (S.FastGraphicsMode <> cFastGraphicsFast) then
      Exit;
    ApplyPerfPresetToSettings(S, cPerfPresetUltraFast);
    if (DetectPerfPresetForSettings(S) <> cPerfPresetUltraFast) or
       (S.AnimDetailMode <> cAnimDetailMinimal) or (S.FastGraphicsMode <> cFastGraphicsUltra) then
      Exit;
    ApplyPerfPresetToSettings(S, cPerfPresetVanilla);
    if (DetectPerfPresetForSettings(S) <> cPerfPresetVanilla) or
       S.ScriptJIT64 or S.GpuSkinnedInstancing or (S.UnitLodMode <> cUnitLodVanilla) then
      Exit;
    S.ScriptJIT64 := True;
    if DetectPerfPresetForSettings(S) <> cPerfPresetCustom then Exit;
    ApplyPerfPresetToSettings(S, cPerfPresetMaxFps);
    if DetectPerfPresetForSettings(S) <> cPerfPresetMaxFps then Exit;

    { 1c. Verify ReplayScrubber helper sync }
    SetReplayScrubberEnabled(S, True);
    if (not S.ModReplayScrubber) or (not S.ReplayScrubberEnabled) or
       (not S.ShowReplayHud) or (not S.ReplayAutoSnapshots) then
      Exit;
    SetReplayScrubberEnabled(S, False);
    if S.ModReplayScrubber or S.ReplayScrubberEnabled or
       S.ShowReplayHud or S.ReplayAutoSnapshots then
      Exit;

    { 2. Verify cycling helpers }
    CycleFpsLimit(S); if S.FpsLimit <> 60 then Exit;
    CycleFpsLimit(S); if S.FpsLimit <> 120 then Exit;
    CycleFpsLimit(S); if S.FpsLimit <> 144 then Exit;
    CycleFpsLimit(S); if S.FpsLimit <> 165 then Exit;
    CycleFpsLimit(S); if S.FpsLimit <> 240 then Exit;
    CycleFpsLimit(S); if S.FpsLimit <> 0 then Exit;

    CycleVSyncMode(S); if S.VSyncMode <> 1 then Exit;
    CycleVSyncMode(S); if S.VSyncMode <> 2 then Exit;
    CycleVSyncMode(S); if S.VSyncMode <> 0 then Exit;

    CycleFpsOverlayMode(S); if (S.FpsOverlayMode <> 2) or (not S.ShowFpsOverlay) then Exit;
    CycleFpsOverlayMode(S); if (S.FpsOverlayMode <> 0) or S.ShowFpsOverlay then Exit;
    CycleFpsOverlayMode(S); if (S.FpsOverlayMode <> 1) or (not S.ShowFpsOverlay) then Exit;

    CycleFpsOverlayCorner(S); if S.FpsOverlayCorner <> cCornerBottomLeft then Exit;
    CycleFpsOverlayCorner(S); if S.FpsOverlayCorner <> cCornerBottomRight then Exit;
    CycleFpsOverlayCorner(S); if S.FpsOverlayCorner <> cCornerTopLeft then Exit;
    CycleFpsOverlayCorner(S); if S.FpsOverlayCorner <> cCornerTopRight then Exit;

    CycleReplaySnapshotInterval(S); if S.ReplaySnapshotIntervalSec <> 60 then Exit;
    CycleReplaySnapshotInterval(S); if S.ReplaySnapshotIntervalSec <> 120 then Exit;
    CycleReplaySnapshotInterval(S); if S.ReplaySnapshotIntervalSec <> 10 then Exit;
    CycleReplaySnapshotInterval(S); if S.ReplaySnapshotIntervalSec <> 15 then Exit;
    CycleReplaySnapshotInterval(S); if S.ReplaySnapshotIntervalSec <> 30 then Exit;

    { 3. Verify normalization & clamping }
    S.CameraZoomSpeed := 9.9;
    S.VSyncMode := 99;
    S.AudioMaxVoices := 100;
    S.FpsOverlayMode := 7;
    S.FpsOverlayCorner := -3;
    S.RefreshRateHz := -50;
    S.ReplaySnapshotIntervalSec := 500;
    S.ReplaySnapshotMinRealSec := 1;
    S.ShadowUpdateInterval := 9;
    NormalizePortSettings(S);
    if (Abs(S.CameraZoomSpeed - 3.0) > 0.01) or (S.VSyncMode <> 2) or (S.AudioMaxVoices <> 128) or
       (S.FpsOverlayMode <> 2) or (not S.ShowFpsOverlay) or (S.FpsOverlayCorner <> 0) or
       (S.RefreshRateHz <> 0) or (S.ReplaySnapshotIntervalSec <> 300) or
       (S.ReplaySnapshotMinRealSec <> 5) or (S.ShadowUpdateInterval <> 2) then
      Exit;
    S.ShadowUpdateInterval := 0;
    NormalizePortSettings(S);
    if S.ShadowUpdateInterval <> 1 then
      Exit;

    { 4. Verify polyglot INI round-trip + section preservation + alsoft.ini regeneration }
    if GetTempPathA(MAX_PATH, @TempBuf[0]) = 0 then
      Exit;
    TempDir := AnsiString(PAnsiChar(@TempBuf[0]));
    if (Length(TempDir) > 0) and (TempDir[Length(TempDir)] <> '\') then
      TempDir := TempDir + '\';
    TestDir := TempDir + 'c3_port_settings_selftest_' + IntToStr(GetCurrentProcessId) + '\';
    if not ForceDirectories(TestDir) then
      Exit;

    IniFile := TestDir + 'cossacks64.ini';
    AlSoftFile := TestDir + 'alsoft.ini';

    SL := TStringList.Create;
    try
      SL.Add('section.begin');
      SL.Add('   GameSaveDirectoryPath = .');
      SL.Add('   LogFileEnabled = true');
      SL.Add('[CustomUserSection]');
      SL.Add('KeepMe=42');
      SL.Add('[Win64Port]');
      SL.Add('ShowFpsOverlay=0');
      SL.Add('[FastBoot]');
      SL.Add('SkipHelloScreen=true');
      SL.Add('section.end');
      SL.SaveToFile(IniFile);
    finally
      SL.Free;
    end;

    if not LoadPortSettings(IniFile) then
      Exit;
    { Legacy ShowFpsOverlay=0 without FpsOverlayMode must yield FpsOverlayMode=0 }
    if (gPortSettings.FpsOverlayMode <> 0) or gPortSettings.ShowFpsOverlay then
      Exit;

    gPortSettings.ScriptJIT64 := False;
    gPortSettings.FastBoot := False;
    gPortSettings.FpsOverlayMode := cFpsOverlayDetailed;
    gPortSettings.FpsOverlayCorner := cCornerBottomLeft;
    gPortSettings.FpsLimit := 144;
    gPortSettings.VSyncMode := cVSyncAdaptive;
    gPortSettings.BorderlessFullscreen := True;
    gPortSettings.RefreshRateHz := 165;
    gPortSettings.FastUnitResponse := False;
    gPortSettings.AudioDisableHRTF := False;
    gPortSettings.AudioOutputLimiter := False;
    gPortSettings.AudioMaxVoices := 128;
    gPortSettings.ExtendedCameraZoom := False;
    gPortSettings.CameraZoomSpeed := 2.25;
    gPortSettings.ReplayScrubberEnabled := False;
    gPortSettings.ReplayAutoSnapshots := False;
    gPortSettings.ReplaySnapshotIntervalSec := 45;
    gPortSettings.ReplaySnapshotMinRealSec := 60;
    gPortSettings.ReplayMaxSnapshots := 64;
    gPortSettings.ShowReplayHud := False;
    gPortSettings.ReplayOverlayCollapsed := True;
    gPortSettings.KeepAssetsResidentWin64 := False;
    gPortSettings.ShadowUpdateInterval := 2;
    gPortSettings.ShowFrameTimeBreakdown := True;
    gPortSettings.ModReplayScrubber := False;
    gPortSettings.ModFpsHud := False;
    gPortSettings.ModExtendedZoom := False;
    gPortSettings.GpuSkinnedInstancing := False;
    gPortSettings.AutoSkinnedLod := False;
    gPortSettings.MtInstancePrep := False;
    gPortSettings.RenderSimDecoupling := False;
    gPortSettings.IdleMovementFastPath := False;
    gPortSettings.ModPerfScripts := False;
    gPortSettings.MtSimPool := False;
    gPortSettings.FastParserAndIO := False;
    gPortSettings.FastMinimap := False;
    gPortSettings.FastPathAndSpatial := False;
    gPortSettings.AnimDetailMode := cAnimDetailMinimal;
    gPortSettings.UnitLodMode := cUnitLodBillboards;
    gPortSettings.FastGraphicsMode := cFastGraphicsUltra;
    gPortSettings.AutoCheckUpdates := False;
    gPortSettings.AutoApplyUpdates := True;

    if not SavePortSettings(IniFile) then
      Exit;

    { Check preserved polyglot header, custom section, and [BuiltinMods]/[FastBoot] sync }
    SL := TStringList.Create;
    try
      SL.LoadFromFile(IniFile);
      Content := SL.Text;
      if (Pos('section.begin', Content) = 0) or
         (Pos('GameSaveDirectoryPath = .', Content) = 0) or
         (Pos('[CustomUserSection]', Content) = 0) or
         (Pos('KeepMe=42', Content) = 0) or
         (Pos('[BuiltinMods]', Content) = 0) or
         (Pos('section.end', Content) = 0) then
        Exit;
    finally
      SL.Free;
    end;

    { Check alsoft.ini was regenerated with updated audio settings }
    if not FileExists(AlSoftFile) then
      Exit;
    SL := TStringList.Create;
    try
      SL.LoadFromFile(AlSoftFile);
      Content := SL.Text;
      if (Pos('sources = 128', Content) = 0) or
         (Pos('output-limiter = false', Content) = 0) or
         (Pos('hrtf = auto', Content) = 0) then
        Exit;
    finally
      SL.Free;
    end;

    { Reload and verify every single field }
    gPortSettings := DefaultPortSettings;
    if not LoadPortSettings(IniFile) then
      Exit;

    if gPortSettings.ScriptJIT64 or gPortSettings.FastBoot or (not gPortSettings.ShowFpsOverlay) or
       (gPortSettings.FpsOverlayMode <> cFpsOverlayDetailed) or
       (gPortSettings.FpsOverlayCorner <> cCornerBottomLeft) or
       (gPortSettings.FpsLimit <> 144) or (gPortSettings.VSyncMode <> cVSyncAdaptive) or
       (not gPortSettings.BorderlessFullscreen) or (gPortSettings.RefreshRateHz <> 165) or
       gPortSettings.FastUnitResponse or
       gPortSettings.AudioDisableHRTF or gPortSettings.AudioOutputLimiter or
       (gPortSettings.AudioMaxVoices <> 128) or
       gPortSettings.ExtendedCameraZoom or (Abs(gPortSettings.CameraZoomSpeed - 2.25) > 0.01) or
       gPortSettings.ReplayScrubberEnabled or gPortSettings.ReplayAutoSnapshots or
       (gPortSettings.ReplaySnapshotIntervalSec <> 45) or
       (gPortSettings.ReplaySnapshotMinRealSec <> 60) or
       (gPortSettings.ReplayMaxSnapshots <> 64) or gPortSettings.ShowReplayHud or
       (not gPortSettings.ReplayOverlayCollapsed) or
       gPortSettings.KeepAssetsResidentWin64 or
       (gPortSettings.ShadowUpdateInterval <> 2) or
       (not gPortSettings.ShowFrameTimeBreakdown) or
       gPortSettings.ModReplayScrubber or (not gPortSettings.ModFpsHud) or
       gPortSettings.ModExtendedZoom or
       gPortSettings.GpuSkinnedInstancing or gPortSettings.AutoSkinnedLod or
       gPortSettings.MtInstancePrep or gPortSettings.RenderSimDecoupling or
       gPortSettings.IdleMovementFastPath or gPortSettings.ModPerfScripts or
       gPortSettings.MtSimPool or gPortSettings.FastParserAndIO or
       gPortSettings.FastMinimap or gPortSettings.FastPathAndSpatial or
       (gPortSettings.AnimDetailMode <> cAnimDetailMinimal) or
       (gPortSettings.UnitLodMode <> cUnitLodBillboards) or
       (gPortSettings.FastGraphicsMode <> cFastGraphicsUltra) or
       gPortSettings.AutoCheckUpdates or (not gPortSettings.AutoApplyUpdates) then
      Exit;

    if PortSettingGetBoolByKey('gpu_skinned_instancing', True) or
       PortSettingGetBoolByKey('gpuskinnedinstancing', True) or
       PortSettingGetBoolByKey('auto_skinned_lod', True) or
       PortSettingGetBoolByKey('mt_instance_prep', True) or
       PortSettingGetBoolByKey('render_sim_decoupling', True) or
       PortSettingGetBoolByKey('idle_movement_fastpath', True) or
       PortSettingGetBoolByKey('perf_scripts', True) or
       PortSettingGetBoolByKey('mt_sim_pool', True) or
       PortSettingGetBoolByKey('mtsimpool', True) or
       PortSettingGetBoolByKey('fast_parser_io', True) or
       PortSettingGetBoolByKey('fastparserio', True) or
       PortSettingGetBoolByKey('fast_minimap', True) or
       PortSettingGetBoolByKey('fastminimap', True) or
       PortSettingGetBoolByKey('fast_path_spatial', True) or
       PortSettingGetBoolByKey('fastpathspatial', True) or
       (not PortSettingGetBoolByKey('borderless', False)) or
       (not PortSettingGetBoolByKey('fastshadows', False)) or
       (not PortSettingGetBoolByKey('frametime', False)) or
       (not PortSettingGetBoolByKey('unknown_key_xyz', True)) then
      Exit;

    Result := True;
  finally
    if TestDir <> '' then
    begin
      DeleteFile(TestDir + 'cossacks64.ini');
      DeleteFile(TestDir + 'alsoft.ini');
      RemoveDir(TestDir);
    end;
    gPortSettings := SavedSettings;
    gPortSettingsLoaded := SavedLoaded;
    gAudioBaselineValid := SavedAudioValid;
    gLastAudioDisableHRTF := SavedHRTF;
    gLastAudioOutputLimiter := SavedLimiter;
    gLastAudioMaxVoices := SavedVoices;
    gFpsSyncBaselineValid := SavedFpsValid;
    gLastFpsOverlayMode := SavedFpsMode;
    gLastShowFpsOverlay := SavedShowFps;
  end;
end;

initialization
  gPortSettings := DefaultPortSettings;
  FillChar(gFrameStageTimings, SizeOf(gFrameStageTimings), 0);
  gPortSettingsLoaded := False;
  gAudioBaselineValid := False;
  gFpsSyncBaselineValid := False;

end.
