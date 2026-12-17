unit XBuiltinMods;

{===============================================================================
  Cossacks 3 Engine Extension: Built-in Engine Mods Registry
  File: src/engine_ext/XBuiltinMods.pas

  Compatibility:
    - Free Pascal Compiler 3.2.2 (x86_64-win64, -Mdelphi, -O3)
    - Borland Delphi 7.1 (DCC32.EXE, i386-win32)

  Overview:
    Centralized registry for built-in Win64 engine enhancements exposed as
    toggleable built-in mods with explicit multiplayer safety metadata
    (MpSafe = False marks single-player-only mods that stay disabled in LAN).
    Each TBuiltinModId maps directly to its corresponding field in
    XPortSettings.TPortSettings.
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
  SysUtils, XPortSettings;

type
  TBuiltinModId = (
    bmReplayScrubber,
    bmFpsHud,
    bmFastUnitResponse,
    bmExtendedZoom,
    bmResidentAssets,
    bmFastShadows,
    bmGpuSkinnedInstancing,
    bmAutoSkinnedLod,
    bmMtInstancePrep,
    bmRenderSimDecoupling,
    bmIdleMovementFastPath,
    bmPerfScripts,
    bmMtSimPool,
    bmFastParserAndIO,
    bmFastMinimap,
    bmFastPathAndSpatial
  );

  TBuiltinModInfo = record
    Id: TBuiltinModId;
    Key: AnsiString;
    MpSafe: Boolean;
    Enabled: Boolean;
  end;

function BuiltinModCount: Integer;
function BuiltinModGetInfo(Index: Integer): TBuiltinModInfo;
function BuiltinModIsEnabled(Id: TBuiltinModId): Boolean;
procedure BuiltinModSetEnabled(Id: TBuiltinModId; Enabled: Boolean);
procedure BuiltinModsSyncFromSettings;
procedure BuiltinModsSyncToSettings;

implementation

const
  cBuiltinModCount = Ord(High(TBuiltinModId)) - Ord(Low(TBuiltinModId)) + 1;

var
  gBuiltinMods: array[TBuiltinModId] of TBuiltinModInfo;
  gBuiltinModsInitialized: Boolean = False;

procedure InitBuiltinModsMeta;
begin
  if gBuiltinModsInitialized then
    Exit;

  gBuiltinMods[bmReplayScrubber].Id := bmReplayScrubber;
  gBuiltinMods[bmReplayScrubber].Key := 'replay_scrubber';
  gBuiltinMods[bmReplayScrubber].MpSafe := True;
  gBuiltinMods[bmReplayScrubber].Enabled := False;

  gBuiltinMods[bmFpsHud].Id := bmFpsHud;
  gBuiltinMods[bmFpsHud].Key := 'fps_hud';
  gBuiltinMods[bmFpsHud].MpSafe := True;
  gBuiltinMods[bmFpsHud].Enabled := True;

  gBuiltinMods[bmFastUnitResponse].Id := bmFastUnitResponse;
  gBuiltinMods[bmFastUnitResponse].Key := 'fast_unit_response';
  gBuiltinMods[bmFastUnitResponse].MpSafe := False;
  gBuiltinMods[bmFastUnitResponse].Enabled := True;

  gBuiltinMods[bmExtendedZoom].Id := bmExtendedZoom;
  gBuiltinMods[bmExtendedZoom].Key := 'extended_zoom';
  gBuiltinMods[bmExtendedZoom].MpSafe := True;
  gBuiltinMods[bmExtendedZoom].Enabled := True;

  gBuiltinMods[bmResidentAssets].Id := bmResidentAssets;
  gBuiltinMods[bmResidentAssets].Key := 'resident_assets';
  gBuiltinMods[bmResidentAssets].MpSafe := True;
  gBuiltinMods[bmResidentAssets].Enabled := True;

  gBuiltinMods[bmFastShadows].Id := bmFastShadows;
  gBuiltinMods[bmFastShadows].Key := 'fast_shadows';
  gBuiltinMods[bmFastShadows].MpSafe := True;
  gBuiltinMods[bmFastShadows].Enabled := False;

  gBuiltinMods[bmGpuSkinnedInstancing].Id := bmGpuSkinnedInstancing;
  gBuiltinMods[bmGpuSkinnedInstancing].Key := 'gpu_skinned_instancing';
  gBuiltinMods[bmGpuSkinnedInstancing].MpSafe := True;
  gBuiltinMods[bmGpuSkinnedInstancing].Enabled := True;

  gBuiltinMods[bmAutoSkinnedLod].Id := bmAutoSkinnedLod;
  gBuiltinMods[bmAutoSkinnedLod].Key := 'auto_skinned_lod';
  gBuiltinMods[bmAutoSkinnedLod].MpSafe := True;
  gBuiltinMods[bmAutoSkinnedLod].Enabled := True;

  gBuiltinMods[bmMtInstancePrep].Id := bmMtInstancePrep;
  gBuiltinMods[bmMtInstancePrep].Key := 'mt_instance_prep';
  gBuiltinMods[bmMtInstancePrep].MpSafe := True;
  gBuiltinMods[bmMtInstancePrep].Enabled := True;

  gBuiltinMods[bmRenderSimDecoupling].Id := bmRenderSimDecoupling;
  gBuiltinMods[bmRenderSimDecoupling].Key := 'render_sim_decoupling';
  gBuiltinMods[bmRenderSimDecoupling].MpSafe := True;
  gBuiltinMods[bmRenderSimDecoupling].Enabled := True;

  gBuiltinMods[bmIdleMovementFastPath].Id := bmIdleMovementFastPath;
  gBuiltinMods[bmIdleMovementFastPath].Key := 'idle_movement_fastpath';
  gBuiltinMods[bmIdleMovementFastPath].MpSafe := True;
  gBuiltinMods[bmIdleMovementFastPath].Enabled := True;

  gBuiltinMods[bmPerfScripts].Id := bmPerfScripts;
  gBuiltinMods[bmPerfScripts].Key := 'perf_scripts';
  gBuiltinMods[bmPerfScripts].MpSafe := False;
  gBuiltinMods[bmPerfScripts].Enabled := True;

  gBuiltinMods[bmMtSimPool].Id := bmMtSimPool;
  gBuiltinMods[bmMtSimPool].Key := 'mt_sim_pool';
  gBuiltinMods[bmMtSimPool].MpSafe := True;
  gBuiltinMods[bmMtSimPool].Enabled := True;

  gBuiltinMods[bmFastParserAndIO].Id := bmFastParserAndIO;
  gBuiltinMods[bmFastParserAndIO].Key := 'fast_parser_io';
  gBuiltinMods[bmFastParserAndIO].MpSafe := True;
  gBuiltinMods[bmFastParserAndIO].Enabled := True;

  gBuiltinMods[bmFastMinimap].Id := bmFastMinimap;
  gBuiltinMods[bmFastMinimap].Key := 'fast_minimap';
  gBuiltinMods[bmFastMinimap].MpSafe := True;
  gBuiltinMods[bmFastMinimap].Enabled := True;

  gBuiltinMods[bmFastPathAndSpatial].Id := bmFastPathAndSpatial;
  gBuiltinMods[bmFastPathAndSpatial].Key := 'fast_path_spatial';
  gBuiltinMods[bmFastPathAndSpatial].MpSafe := True;
  gBuiltinMods[bmFastPathAndSpatial].Enabled := True;

  gBuiltinModsInitialized := True;
end;

function ReadModStateFromSettings(const S: TPortSettings; Id: TBuiltinModId): Boolean;
begin
  case Id of
    bmReplayScrubber:   Result := S.ModReplayScrubber;
    bmFpsHud:           Result := True;
    bmFastUnitResponse: Result := S.FastUnitResponse;
    bmExtendedZoom:     Result := S.ModExtendedZoom and S.ExtendedCameraZoom;
    bmResidentAssets:       Result := S.KeepAssetsResidentWin64;
    bmFastShadows:          Result := S.ShadowUpdateInterval >= 2;
    bmGpuSkinnedInstancing: Result := S.GpuSkinnedInstancing;
    bmAutoSkinnedLod:       Result := S.AutoSkinnedLod;
    bmMtInstancePrep:       Result := S.MtInstancePrep;
    bmRenderSimDecoupling:  Result := S.RenderSimDecoupling;
    bmIdleMovementFastPath: Result := S.IdleMovementFastPath;
    bmPerfScripts:          Result := S.ModPerfScripts;
    bmMtSimPool:            Result := S.MtSimPool;
    bmFastParserAndIO:      Result := S.FastParserAndIO;
    bmFastMinimap:          Result := S.FastMinimap;
    bmFastPathAndSpatial:   Result := S.FastPathAndSpatial;
  else
    Result := False;
  end;
end;

procedure WriteModStateToSettings(var S: TPortSettings; Id: TBuiltinModId; Enabled: Boolean);
begin
  case Id of
    bmReplayScrubber:
      SetReplayScrubberEnabled(S, Enabled);
    bmFpsHud:
      S.ModFpsHud := True;
    bmFastUnitResponse:
      S.FastUnitResponse := Enabled;
    bmExtendedZoom:
      begin
        S.ModExtendedZoom := Enabled;
        S.ExtendedCameraZoom := Enabled;
      end;
    bmResidentAssets:
      S.KeepAssetsResidentWin64 := Enabled;
    bmFastShadows:
      if Enabled then
        S.ShadowUpdateInterval := 2
      else
        S.ShadowUpdateInterval := 1;
    bmGpuSkinnedInstancing:
      S.GpuSkinnedInstancing := Enabled;
    bmAutoSkinnedLod:
      S.AutoSkinnedLod := Enabled;
    bmMtInstancePrep:
      S.MtInstancePrep := Enabled;
    bmRenderSimDecoupling:
      S.RenderSimDecoupling := Enabled;
    bmIdleMovementFastPath:
      S.IdleMovementFastPath := Enabled;
    bmPerfScripts:
      S.ModPerfScripts := Enabled;
    bmMtSimPool:
      S.MtSimPool := Enabled;
    bmFastParserAndIO:
      S.FastParserAndIO := Enabled;
    bmFastMinimap:
      S.FastMinimap := Enabled;
    bmFastPathAndSpatial:
      S.FastPathAndSpatial := Enabled;
  end;
end;

function BuiltinModCount: Integer;
begin
  InitBuiltinModsMeta;
  Result := cBuiltinModCount;
end;

function BuiltinModGetInfo(Index: Integer): TBuiltinModInfo;
var
  Id: TBuiltinModId;
  S: PPortSettings;
begin
  InitBuiltinModsMeta;
  if (Index < 0) or (Index >= cBuiltinModCount) then
  begin
    Result.Id := bmReplayScrubber;
    Result.Key := '';
    Result.MpSafe := True;
    Result.Enabled := False;
    Exit;
  end;
  Id := TBuiltinModId(Index);
  S := GetPortSettings;
  if S <> nil then
    gBuiltinMods[Id].Enabled := ReadModStateFromSettings(S^, Id);
  Result := gBuiltinMods[Id];
end;

function BuiltinModIsEnabled(Id: TBuiltinModId): Boolean;
var
  S: PPortSettings;
begin
  InitBuiltinModsMeta;
  if Id = bmFpsHud then
  begin
    gBuiltinMods[bmFpsHud].Enabled := True;
    Result := True;
    Exit;
  end;
  S := GetPortSettings;
  if S <> nil then
    gBuiltinMods[Id].Enabled := ReadModStateFromSettings(S^, Id);
  Result := gBuiltinMods[Id].Enabled;
end;

procedure BuiltinModSetEnabled(Id: TBuiltinModId; Enabled: Boolean);
var
  S: PPortSettings;
begin
  InitBuiltinModsMeta;
  if Id = bmFpsHud then
    Enabled := True;
  gBuiltinMods[Id].Enabled := Enabled;
  S := GetPortSettings;
  if S <> nil then
    WriteModStateToSettings(S^, Id, Enabled);
end;

procedure BuiltinModsSyncFromSettings;
var
  Id: TBuiltinModId;
  S: PPortSettings;
begin
  InitBuiltinModsMeta;
  S := GetPortSettings;
  if S = nil then
    Exit;
  for Id := Low(TBuiltinModId) to High(TBuiltinModId) do
    gBuiltinMods[Id].Enabled := ReadModStateFromSettings(S^, Id);
end;

procedure BuiltinModsSyncToSettings;
var
  Id: TBuiltinModId;
  S: PPortSettings;
begin
  InitBuiltinModsMeta;
  S := GetPortSettings;
  if S = nil then
    Exit;
  for Id := Low(TBuiltinModId) to High(TBuiltinModId) do
    WriteModStateToSettings(S^, Id, gBuiltinMods[Id].Enabled);
  NormalizePortSettings(S^);
end;

initialization
  InitBuiltinModsMeta;

end.
