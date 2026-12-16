unit XNativeSettingsInjector;

{******************************************************************************
  XNativeSettingsInjector - Lightweight Compatibility Stub
  =============================================================================
  Settings UI (Engine & Mods tabs) is handled natively by Cossacks 3's own DWS
  scripts via oc3_mods/oc3_core_ui.

  This unit intentionally does NOT dock onto 'Settings.main', does NOT touch
  'col1'/'col2'/'col3', and does NOT draw any OpenGL boxes over native Settings
  or overhaul mods (such as Renaissance).

  All public constants, types, and entry points remain intact as zero-overhead
  no-op stubs so XProject.pas, XRenderer.pas, and XLiveModSwitcher.pas compile
  cleanly on both Win64 FPC (-Mdelphi) and Win32 Delphi 7 (DCC32).
******************************************************************************}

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
  SysUtils, Types, OSWGui, XReplayLiveOverlay;

const
  NSI_ROW_BORDERLESS         = 0;
  NSI_ROW_FPS_MODE           = 1;
  NSI_ROW_FPS_CORNER         = 2;
  NSI_ROW_FAST_UNIT_RESPONSE = 3;
  NSI_ROW_AUTO_SNAPSHOTS     = 4;
  NSI_ROW_SNAPSHOT_INTERVAL  = 5;
  NSI_ROW_REPLAY_BAR         = 6;
  NSI_ROW_JIT64              = 7;
  NSI_ROW_VSYNC              = 8;
  NSI_ROW_FPS_LIMIT          = 9;
  NSI_ROW_RESIDENT_ASSETS    = 10;
  NSI_ROW_FAST_SHADOWS       = 11;
  NSI_ROW_FRAME_TIME_HUD     = 12;
  NSI_ROW_COUNT              = 13;

type
  TNativeSettingsNotifyProc = procedure;
  TNativeSettingsTab = (nstNone, nstEngine, nstMods);

{ Always returns False: native Settings is managed solely by game DWS scripts }
function IsNativeSettingsOpen(GuiRoot: TOSWBaseGuiControl; out MainBounds: TRect): Boolean;

{ Clean no-op: never inspects or mutates native Settings / col1 / col2 / col3 }
procedure UpdateNativeSettingsInjector(GuiRoot: TOSWBaseGuiControl);

{ Standalone toggle & visibility state stubs }
procedure ToggleNativeSettingsPanel;
procedure SetNativeSettingsManualOpen(Open: Boolean);
function IsNativeSettingsVisible: Boolean;
function IsNativeSettingsDocked: Boolean;

{ Callback registration stub }
procedure SetNativeSettingsCallbacks(OnChanged, OnSaved: TNativeSettingsNotifyProc);

{ OpenGL 2D render pass stub (renders nothing) }
procedure RenderNativeSettingsPanel(ViewportW, ViewportH: Integer);

{ Mouse & keyboard input stubs (never consume events) }
function HandleNativeSettingsMouseMove(X, Y: Integer): Boolean;
function HandleNativeSettingsMouseDown(X, Y: Integer; Button: Integer): Boolean;
function HandleNativeSettingsMouseUp(X, Y: Integer; Button: Integer): Boolean;
function HandleNativeSettingsMouseWheel(Delta: Integer): Boolean;
function HandleNativeSettingsKeyDown(Key: Word): Boolean;

{ Built-in deterministic self-test (no OpenGL context required) }
function RunNativeSettingsInjectorSelfTest: Boolean;

implementation

function IsNativeSettingsOpen(GuiRoot: TOSWBaseGuiControl; out MainBounds: TRect): Boolean;
begin
  MainBounds.Left := 0;
  MainBounds.Top := 0;
  MainBounds.Right := 0;
  MainBounds.Bottom := 0;
  if GuiRoot = nil then
  begin
    Result := False;
    Exit;
  end;
  Result := False;
end;

procedure UpdateNativeSettingsInjector(GuiRoot: TOSWBaseGuiControl);
begin
  if GuiRoot = nil then Exit;
end;

procedure ToggleNativeSettingsPanel;
begin
end;

procedure SetNativeSettingsManualOpen(Open: Boolean);
begin
  if Open then Exit;
end;

function IsNativeSettingsVisible: Boolean;
begin
  Result := False;
end;

function IsNativeSettingsDocked: Boolean;
begin
  Result := False;
end;

procedure SetNativeSettingsCallbacks(OnChanged, OnSaved: TNativeSettingsNotifyProc);
begin
  if Assigned(OnChanged) or Assigned(OnSaved) then Exit;
end;

procedure RenderNativeSettingsPanel(ViewportW, ViewportH: Integer);
begin
  if (ViewportW <= 0) or (ViewportH <= 0) then Exit;
end;

function HandleNativeSettingsMouseMove(X, Y: Integer): Boolean;
begin
  if (X < 0) and (Y < 0) then
  begin
    Result := False;
    Exit;
  end;
  Result := False;
end;

function HandleNativeSettingsMouseDown(X, Y: Integer; Button: Integer): Boolean;
begin
  if (X < 0) and (Y < 0) and (Button < 0) then
  begin
    Result := False;
    Exit;
  end;
  Result := False;
end;

function HandleNativeSettingsMouseUp(X, Y: Integer; Button: Integer): Boolean;
begin
  if (X < 0) and (Y < 0) and (Button < 0) then
  begin
    Result := False;
    Exit;
  end;
  Result := False;
end;

function HandleNativeSettingsMouseWheel(Delta: Integer): Boolean;
begin
  if Delta = 0 then
  begin
    Result := False;
    Exit;
  end;
  Result := False;
end;

function HandleNativeSettingsKeyDown(Key: Word): Boolean;
begin
  if Key = 0 then
  begin
    Result := False;
    Exit;
  end;
  Result := False;
end;

function RunNativeSettingsInjectorSelfTest: Boolean;
var
  Bounds: TRect;
begin
  Result := (not IsNativeSettingsDocked) and
            (not IsNativeSettingsVisible) and
            (not IsNativeSettingsOpen(nil, Bounds)) and
            (not HandleNativeSettingsMouseMove(10, 10)) and
            (not HandleNativeSettingsMouseDown(10, 10, 0)) and
            (not HandleNativeSettingsMouseUp(10, 10, 0)) and
            (not HandleNativeSettingsMouseWheel(120)) and
            (not HandleNativeSettingsKeyDown(OVERLAY_VK_F10));
end;

end.
