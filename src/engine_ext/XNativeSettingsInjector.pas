unit XNativeSettingsInjector;

{******************************************************************************
  XNativeSettingsInjector - Native Cossacks 3 Settings Win64 Parchment Panel
  =============================================================================
  Detects the native Cossacks 3 settings screen (GUI element 'Settings' and its
  centered child dialog 'main' -- fixing the legacy 'ShowSettings' mismatch)
  and renders an authentic Cossacks 3 aged-parchment & forged-steel side panel
  ("Win64 Port Settings", localized across all 11 official Cossacks 3 locales
  with English default) neatly docked right beside the native dialog.

  Also supports F10 standalone quick-toggle anywhere in-game.
  Shares the cached TrueType serif font atlas (ASCII + Latin-1 + Latin
  Extended-A + Russian/Ukrainian Cyrillic + tabular digits) and procedural
  parchment/oak OpenGL 2D toolkit from XReplayLiveOverlay.

  Compatibility:
    - Free Pascal 3.2.2 (x86_64-win64, -Mdelphi): Full OpenGL 2D UI & input.
    - Delphi 7.1 / Linux: Clean lightweight no-op stub.
******************************************************************************}

{$IFDEF FPC}
  {$MODE DELPHI}
  {$H+}
  {$IFNDEF LINUX}
    {$DEFINE NATIVE_SETTINGS_WIN64}
  {$ENDIF}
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
  NSI_ROW_COUNT              = 10;

type
  TNativeSettingsNotifyProc = procedure;

{ Root-cause detector: locates native 'Settings' (visible) & its child 'main' screen rect }
function IsNativeSettingsOpen(GuiRoot: TOSWBaseGuiControl; out MainBounds: TRect): Boolean;

{ Call once per frame from XProject to track native 'Settings' visibility & dock coordinates }
procedure UpdateNativeSettingsInjector(GuiRoot: TOSWBaseGuiControl);

{ Standalone F10 quick-toggle & visibility state }
procedure ToggleNativeSettingsPanel;
procedure SetNativeSettingsManualOpen(Open: Boolean);
function IsNativeSettingsVisible: Boolean;
function IsNativeSettingsDocked: Boolean;

{ Optional hooks for XProject to apply live engine settings (VSync, Borderless, JIT64, etc.) }
procedure SetNativeSettingsCallbacks(OnChanged, OnSaved: TNativeSettingsNotifyProc);

{ OpenGL 2D render pass (safe no-op if hidden or no active GL context) }
procedure RenderNativeSettingsPanel(ViewportW, ViewportH: Integer);

{ Mouse & keyboard input handlers (return True when consumed so clicks never leak through) }
function HandleNativeSettingsMouseMove(X, Y: Integer): Boolean;
function HandleNativeSettingsMouseDown(X, Y: Integer; Button: Integer): Boolean;
function HandleNativeSettingsMouseUp(X, Y: Integer; Button: Integer): Boolean;
function HandleNativeSettingsKeyDown(Key: Word): Boolean;

{ Built-in deterministic self-test (no OpenGL context required) }
function RunNativeSettingsInjectorSelfTest: Boolean;

implementation

{$IFDEF NATIVE_SETTINGS_WIN64}
uses
  Windows, OSWScene, XPortSettings;

type
  TNativeFlashKind = (nfkNone, nfkSaved, nfkReset);

  TNativeHitZone = (
    nhNone,
    nhPanelBody,
    nhCloseBtn,
    nhSaveBtn,
    nhDefaultsBtn,
    nhRowToggle,
    nhRowLeftArrow,
    nhRowRightArrow,
    nhRowSelectorBody
  );

  TNativeHitResult = record
    Zone: TNativeHitZone;
    RowIndex: Integer;
  end;

  TNativeSettingsState = record
    NativeOpen: Boolean;
    ManualOpen: Boolean;
    MainBounds: TRect;
    ViewportW: Integer;
    ViewportH: Integer;
    LayoutValid: Boolean;
    PanelRect: TOverlayRect;
    HeaderRect: TOverlayRect;
    CloseRect: TOverlayRect;
    RowRects: array[0..NSI_ROW_COUNT - 1] of TOverlayRect;
    CtrlRects: array[0..NSI_ROW_COUNT - 1] of TOverlayRect;
    SaveBtnRect: TOverlayRect;
    DefaultsBtnRect: TOverlayRect;
    HoverHit: TNativeHitResult;
    FocusRow: Integer;
    FlashKind: TNativeFlashKind;
    FlashText: AnsiString;
    FlashStartMs: Int64;
    FlashDurationMs: Int64;
    OnChanged: TNativeSettingsNotifyProc;
    OnSaved: TNativeSettingsNotifyProc;
  end;

const
  PANEL_WIDTH      = 404.0;
  PANEL_HEIGHT     = 452.0;
  HEADER_HEIGHT    = 36.0;
  ROW_HEIGHT       = 32.0;
  ROW_STRIDE       = 34.0;
  TOGGLE_WIDTH     = 96.0;
  SELECTOR_WIDTH   = 152.0;
  ARROW_HIT_WIDTH  = 20.0;
  CTRL_HEIGHT      = 24.0;

  { 11-Language Localization Tables (en, ru, uk, de, fr, pl, es, it, cs, po, tu) }
  cRowLabels: array[0..NSI_ROW_COUNT - 1, TPortUILang] of AnsiString = (
    { NSI_ROW_BORDERLESS }
    (
      'Borderless Fullscreen',    { en }
      'Режим без рамки',          { ru }
      'Режим без рамки',          { uk }
      'Randloser Vollbildmodus',  { de }
      'Plein écran sans bordure', { fr }
      'Pełny ekran bez ramki',    { pl }
      'Pantalla sin bordes',      { es }
      'Schermo senza bordi',      { it }
      'Bezrámečkový režim',       { cs }
      'Ecrã inteiro sem bordas',  { po }
      'Çerçevesiz Tam Ekran'      { tu }
    ),
    { NSI_ROW_FPS_MODE }
    (
      'FPS Counter',              { en }
      'Счётчик FPS',              { ru }
      'Лічильник FPS',            { uk }
      'FPS-Zähler',               { de }
      'Compteur FPS',             { fr }
      'Licznik FPS',              { pl }
      'Contador de FPS',          { es }
      'Contatore FPS',            { it }
      'Počitadlo FPS',            { cs }
      'Contador de FPS',          { po }
      'FPS Sayacı'                { tu }
    ),
    { NSI_ROW_FPS_CORNER }
    (
      'FPS Corner',               { en }
      'Угол FPS',                 { ru }
      'Кут FPS',                  { uk }
      'FPS-Ecke',                 { de }
      'Coin FPS',                 { fr }
      'Róg FPS',                  { pl }
      'Esquina FPS',              { es }
      'Angolo FPS',               { it }
      'Roh FPS',                  { cs }
      'Canto FPS',                { po }
      'FPS Köşesi'                { tu }
    ),
    { NSI_ROW_FAST_UNIT_RESPONSE }
    (
      'Fast Unit Response',       { en }
      'Быстрый отклик юнитов',    { ru }
      'Швидкий відгук юнітів',    { uk }
      'Schnelle Einheitenreakt.', { de }
      'Réponse rapide unités',    { fr }
      'Szybka reakcja jednostek', { pl }
      'Respuesta rápida unid.',   { es }
      'Risposta rapida unità',    { it }
      'Rychlá odezva jednotek',   { cs }
      'Resposta rápida unid.',    { po }
      'Hızlı Birim Tepkisi'       { tu }
    ),
    { NSI_ROW_AUTO_SNAPSHOTS }
    (
      'Auto Replay Snapshots',    { en }
      'Авто-снапшоты реплея',     { ru }
      'Авто-знімки реплею',       { uk }
      'Auto-Replay-Snapshots',    { de }
      'Instantanés auto replay',  { fr }
      'Auto-migawki powtórek',    { pl }
      'Auto-capturas de replay',  { es }
      'Auto-istantanee replay',   { it }
      'Auto-snímky záznamu',      { cs }
      'Auto-capturas de replay',  { po }
      'Oto. Tekrar Anlık Görüntü' { tu }
    ),
    { NSI_ROW_SNAPSHOT_INTERVAL }
    (
      'Snapshot Interval',        { en }
      'Интервал снапшотов',       { ru }
      'Інтервал знімків',         { uk }
      'Snapshot-Intervall',       { de }
      'Intervalle instantanés',   { fr }
      'Interwał migawek',         { pl }
      'Intervalo de capturas',    { es }
      'Intervallo istantanee',    { it }
      'Interval snímků',          { cs }
      'Intervalo de capturas',    { po }
      'Anlık Görüntü Aralığı'     { tu }
    ),
    { NSI_ROW_REPLAY_BAR }
    (
      'Replay Control Bar',       { en }
      'Панель реплея',            { ru }
      'Панель реплею',            { uk }
      'Replay-Steuerleiste',      { de }
      'Barre de replay',          { fr }
      'Pasek powtórki',           { pl }
      'Barra de repetición',      { es }
      'Barra replay',             { it }
      'Panel záznamu',            { cs }
      'Barra de repetição',       { po }
      'Tekrar Kontrol Çubuğu'     { tu }
    ),
    { NSI_ROW_JIT64 }
    (
      'Script Accelerator (JIT64)',{ en }
      'Ускоритель (JIT64)',       { ru }
      'Прискорювач (JIT64)',      { uk }
      'Skript-Turbo (JIT64)',     { de }
      'Accélérateur (JIT64)',     { fr }
      'Akcelerator (JIT64)',      { pl }
      'Acelerador (JIT64)',       { es }
      'Acceleratore (JIT64)',     { it }
      'Akcelerátor (JIT64)',      { cs }
      'Acelerador (JIT64)',       { po }
      'Hızlandırıcı (JIT64)'      { tu }
    ),
    { NSI_ROW_VSYNC }
    (
      'VSync (Vertical Sync)',    { en }
      'VSync (верт. синхр.)',     { ru }
      'VSync (верт. синхр.)',     { uk }
      'VSync (Vert. Synchr.)',    { de }
      'VSync (Synchro vert.)',    { fr }
      'VSync (Synchr. pion.)',    { pl }
      'VSync (Sincr. vert.)',     { es }
      'VSync (Sincr. vert.)',     { it }
      'VSync (Vert. synchr.)',    { cs }
      'VSync (Sincr. vert.)',     { po }
      'VSync (Dikey Eşitleme)'    { tu }
    ),
    { NSI_ROW_FPS_LIMIT }
    (
      'FPS Limit',                { en }
      'Лимит FPS',                { ru }
      'Ліміт FPS',                { uk }
      'FPS-Limit',                { de }
      'Limite FPS',               { fr }
      'Limit FPS',                { pl }
      'Límite de FPS',            { es }
      'Limite FPS',               { it }
      'Limit FPS',                { cs }
      'Limite de FPS',            { po }
      'FPS Sınırı'                { tu }
    )
  );

  cCornerLabels: array[0..3, TPortUILang] of AnsiString = (
    { 0: Top-Left }
    (
      'Top-Left',    { en }
      'Слев.-верх',  { ru }
      'Зліва-верх',  { uk }
      'Oben-Links',  { de }
      'Haut-Gauche', { fr }
      'Góra-Lewo',   { pl }
      'Arr.-Izq.',   { es }
      'Alto-Sin.',   { it }
      'Vlevo nah.',  { cs }
      'Sup.-Esq.',   { po }
      'Üst-Sol'      { tu }
    ),
    { 1: Top-Right }
    (
      'Top-Right',   { en }
      'Справ.-верх', { ru }
      'Справа-верх', { uk }
      'Oben-Rechts', { de }
      'Haut-Droite', { fr }
      'Góra-Prawo',  { pl }
      'Arr.-Der.',   { es }
      'Alto-Des.',   { it }
      'Vpravo nah.', { cs }
      'Sup.-Dir.',   { po }
      'Üst-Sağ'      { tu }
    ),
    { 2: Bottom-Left }
    (
      'Bot.-Left',   { en }
      'Слев.-низ',   { ru }
      'Зліва-низ',   { uk }
      'Unten-Links', { de }
      'Bas-Gauche',  { fr }
      'Dół-Lewo',    { pl }
      'Ab.-Izq.',    { es }
      'Basso-Sin.',  { it }
      'Vlevo dole',  { cs }
      'Inf.-Esq.',   { po }
      'Alt-Sol'      { tu }
    ),
    { 3: Bottom-Right }
    (
      'Bot.-Right',   { en }
      'Справ.-низ',   { ru }
      'Справа-низ',   { uk }
      'Unten-Rechts', { de }
      'Bas-Droite',   { fr }
      'Dół-Prawo',    { pl }
      'Ab.-Der.',     { es }
      'Basso-Des.',   { it }
      'Vpravo dole',  { cs }
      'Inf.-Dir.',    { po }
      'Alt-Sağ'       { tu }
    )
  );

  cBtnDefaults: array[TPortUILang] of AnsiString = (
    'Defaults',     { en }
    'По умолчанию', { ru }
    'За замовч.',   { uk }
    'Standard',     { de }
    'Par défaut',   { fr }
    'Domyślne',     { pl }
    'Por defecto',  { es }
    'Predefiniti',  { it }
    'Výchozí',      { cs }
    'Padrão',       { po }
    'Varsayılan'    { tu }
  );

  cFlashSaved: array[TPortUILang] of AnsiString = (
    '✓ Saved!',       { en }
    '✓ Сохранено!',   { ru }
    '✓ Збережено!',   { uk }
    '✓ Gespeichert!', { de }
    '✓ Enregistré!',  { fr }
    '✓ Zapisano!',    { pl }
    '✓ ¡Guardado!',   { es }
    '✓ Salvato!',     { it }
    '✓ Uloženo!',     { cs }
    '✓ Guardado!',    { po }
    '✓ Kaydedildi!'   { tu }
  );

  cFlashReset: array[TPortUILang] of AnsiString = (
    'Reset to defaults',     { en }
    'Сброшено по умолчанию', { ru }
    'Скинуто за замовч.',    { uk }
    'Zurückgesetzt',         { de }
    'Réinitialisé',          { fr }
    'Przywrócono domyślne',  { pl }
    'Restablecido',          { es }
    'Ripristinato',          { it }
    'Obnoveno výchozí',      { cs }
    'Reposto padrão',        { po }
    'Varsayılana sıfırlandı' { tu }
  );

  { Warm sepia & antique gold palette }
  INK_R     = 0.145; INK_G     = 0.086; INK_B     = 0.039;
  GOLD_R    = 1.000; GOLD_G    = 0.898; GOLD_B    = 0.588;
  SUBGOLD_R = 0.784; SUBGOLD_G = 0.643; SUBGOLD_B = 0.369;
  BRONZE_R  = 0.494; BRONZE_G  = 0.400; BRONZE_B  = 0.259;

var
  GState: TNativeSettingsState;

function GetNowMs: Int64;
begin
  Result := Int64(GetTickCount64);
end;

function FindGuiControlByNameRecursive(Root: TOSWBaseSceneObject;
  const TargetName: AnsiString): TOSWBaseGuiControl;
var
  I: Integer;
  Child: TOSWBaseSceneObject;
begin
  Result := nil;
  if Root = nil then
    Exit;
  if (Root is TOSWBaseGuiControl) and SameText(TOSWBaseGuiControl(Root).FName, TargetName) then
  begin
    Result := TOSWBaseGuiControl(Root);
    Exit;
  end;
  for I := 0 to Root.GetCount - 1 do
  begin
    Child := Root.Get(I);
    if Child <> nil then
    begin
      Result := FindGuiControlByNameRecursive(Child, TargetName);
      if Result <> nil then
        Exit;
    end;
  end;
end;

function IsControlChainVisible(Ctrl: TOSWBaseSceneObject; StopAt: TOSWBaseSceneObject): Boolean;
var
  Cur: TOSWBaseSceneObject;
begin
  Result := False;
  if Ctrl = nil then
    Exit;
  Cur := Ctrl;
  while Cur <> nil do
  begin
    if not Cur.FVisible then
      Exit;
    if Cur = StopAt then
      Break;
    Cur := Cur.FParent;
  end;
  Result := True;
end;

function ComputeControlScreenBounds(Ctrl: TOSWBaseGuiControl): TRect;
var
  ScaleX, ScaleY: Single;
  W, H, X, Y: Integer;
begin
  FillChar(Result, SizeOf(Result), 0);
  if Ctrl = nil then
    Exit;

  { Prefer exact engine-computed render bounds when valid }
  if (Ctrl.FRenderBounds.Right > Ctrl.FRenderBounds.Left + 32) and
     (Ctrl.FRenderBounds.Bottom > Ctrl.FRenderBounds.Top + 32) then
  begin
    Result := Ctrl.FRenderBounds;
    Exit;
  end;

  ScaleX := Ctrl.FScreenScaleX;
  if ScaleX <= 0.01 then ScaleX := 1.0;
  ScaleY := Ctrl.FScreenScaleY;
  if ScaleY <= 0.01 then ScaleY := 1.0;

  W := Ctrl.FLogicWidth;
  if Ctrl.FWidth > W then W := Ctrl.FWidth;
  H := Ctrl.FLogicHeight;
  if Ctrl.FHeight > H then H := Ctrl.FHeight;

  X := Ctrl.AlignX;
  Y := Ctrl.AlignY;
  Result.Left := X;
  Result.Top := Y;
  Result.Right := X + System.Round(W * ScaleX);
  Result.Bottom := Y + System.Round(H * ScaleY);
end;

function IsNativeSettingsOpen(GuiRoot: TOSWBaseGuiControl; out MainBounds: TRect): Boolean;
var
  SettingsCtrl, MainCtrl, Col3Ctrl: TOSWBaseGuiControl;
  Col3Bounds: TRect;
begin
  Result := False;
  FillChar(MainBounds, SizeOf(MainBounds), 0);
  if (GuiRoot = nil) or (not GuiRoot.FVisible) then
    Exit;

  { Native Cossacks 3 settings screen element is named 'Settings' (NOT 'ShowSettings'!) }
  SettingsCtrl := FindGuiControlByNameRecursive(GuiRoot, 'Settings');
  if SettingsCtrl = nil then
    Exit;
  if not IsControlChainVisible(SettingsCtrl, GuiRoot) then
    Exit;

  { Locate centered dialog container 'main' inside 'Settings' }
  MainCtrl := SettingsCtrl.ChildElementByName('main');
  if MainCtrl = nil then
    MainCtrl := FindGuiControlByNameRecursive(SettingsCtrl, 'main');

  if MainCtrl <> nil then
    MainBounds := ComputeControlScreenBounds(MainCtrl)
  else
    MainBounds := ComputeControlScreenBounds(SettingsCtrl);

  { If right column 'col3' is visible and extends slightly past 'main', respect its right edge }
  Col3Ctrl := SettingsCtrl.ChildElementByName('col3');
  if (Col3Ctrl <> nil) and Col3Ctrl.FVisible then
  begin
    Col3Bounds := ComputeControlScreenBounds(Col3Ctrl);
    if Col3Bounds.Right > MainBounds.Right then
      MainBounds.Right := Col3Bounds.Right;
  end;

  Result := True;
end;

function IsRowToggle(RowIdx: Integer): Boolean;
begin
  case RowIdx of
    NSI_ROW_BORDERLESS,
    NSI_ROW_FAST_UNIT_RESPONSE,
    NSI_ROW_AUTO_SNAPSHOTS,
    NSI_ROW_REPLAY_BAR,
    NSI_ROW_JIT64,
    NSI_ROW_VSYNC:
      Result := True;
  else
    Result := False;
  end;
end;

function GetRowLabel(RowIdx: Integer): AnsiString;
begin
  if (RowIdx >= 0) and (RowIdx < NSI_ROW_COUNT) then
    Result := cRowLabels[RowIdx, GetPortUILang]
  else
    Result := '';
end;

function GetRowToggleValue(RowIdx: Integer; const S: TPortSettings): Boolean;
begin
  case RowIdx of
    NSI_ROW_BORDERLESS:         Result := S.BorderlessFullscreen;
    NSI_ROW_FAST_UNIT_RESPONSE: Result := S.FastUnitResponse;
    NSI_ROW_AUTO_SNAPSHOTS:     Result := S.ReplayAutoSnapshots;
    NSI_ROW_REPLAY_BAR:         Result := S.ShowReplayHud;
    NSI_ROW_JIT64:              Result := S.ScriptJIT64;
    NSI_ROW_VSYNC:              Result := (S.VSyncMode <> cVSyncOff);
  else
    Result := False;
  end;
end;

function GetRowSelectorText(RowIdx: Integer; const S: TPortSettings): AnsiString;
var
  L: TPortUILang;
begin
  L := GetPortUILang;
  case RowIdx of
    NSI_ROW_FPS_MODE:
      case S.FpsOverlayMode of
        1: Result := 'FPS';
        2: Result := C3UILocalizeFpsFullMode;
      else
        Result := C3UILocalizeOnOff(False);
      end;
    NSI_ROW_FPS_CORNER:
      if (S.FpsOverlayCorner >= 0) and (S.FpsOverlayCorner <= 3) then
        Result := cCornerLabels[S.FpsOverlayCorner, L]
      else
        Result := cCornerLabels[1, L];
    NSI_ROW_SNAPSHOT_INTERVAL:
      Result := AnsiString(IntToStr(S.ReplaySnapshotMinRealSec)) + C3UILocalizeSecUnit;
    NSI_ROW_FPS_LIMIT:
      if S.FpsLimit <= 0 then
        Result := C3UILocalizeUnlimited
      else
        Result := AnsiString(IntToStr(S.FpsLimit));
  else
    Result := '';
  end;
end;

procedure SyncOverlayFromPortSettings;
var
  S: PPortSettings;
  Ov: TReplayLiveOverlay;
begin
  S := GetPortSettings;
  if S = nil then
    Exit;
  Ov := GetReplayLiveOverlay;
  if Ov = nil then
    Exit;
  Ov.SetFpsOverlayMode(S^.FpsOverlayMode);
  Ov.SetFpsOverlayCorner(S^.FpsOverlayCorner);
  Ov.SetShowReplayBar(S^.ShowReplayHud);
  Ov.SetReplayCollapsed(S^.ReplayOverlayCollapsed);
end;

procedure TriggerFlash(Kind: TNativeFlashKind; const Msg: AnsiString; DurationMs: Int64);
begin
  GState.FlashKind := Kind;
  GState.FlashText := Msg;
  GState.FlashStartMs := GetNowMs;
  GState.FlashDurationMs := DurationMs;
end;

function HasActiveFlash: Boolean;
var
  Elapsed: Int64;
begin
  if (GState.FlashKind = nfkNone) or (GState.FlashText = '') or (GState.FlashDurationMs <= 0) then
  begin
    Result := False;
    Exit;
  end;
  Elapsed := GetNowMs - GState.FlashStartMs;
  Result := (Elapsed >= 0) and (Elapsed < GState.FlashDurationMs);
  if not Result then
  begin
    GState.FlashKind := nfkNone;
    GState.FlashText := '';
  end;
end;

procedure ApplyRowStep(RowIdx: Integer; Dir: Integer);
const
  SnapIntervals: array[0..4] of Integer = (15, 25, 45, 60, 120);
  FpsLimits: array[0..5] of Integer = (0, 60, 120, 144, 165, 240);
var
  S: PPortSettings;
  I, Idx: Integer;
begin
  S := GetPortSettings;
  if S = nil then
    Exit;
  if Dir = 0 then
    Dir := 1;

  case RowIdx of
    NSI_ROW_BORDERLESS:
      S^.BorderlessFullscreen := not S^.BorderlessFullscreen;

    NSI_ROW_FPS_MODE:
      begin
        S^.FpsOverlayMode := (S^.FpsOverlayMode + Dir + 3) mod 3;
        S^.ShowFpsOverlay := (S^.FpsOverlayMode > 0);
      end;

    NSI_ROW_FPS_CORNER:
      S^.FpsOverlayCorner := (S^.FpsOverlayCorner + Dir + 4) mod 4;

    NSI_ROW_FAST_UNIT_RESPONSE:
      S^.FastUnitResponse := not S^.FastUnitResponse;

    NSI_ROW_AUTO_SNAPSHOTS:
      S^.ReplayAutoSnapshots := not S^.ReplayAutoSnapshots;

    NSI_ROW_SNAPSHOT_INTERVAL:
      begin
        Idx := 1;
        for I := 0 to High(SnapIntervals) do
          if S^.ReplaySnapshotMinRealSec = SnapIntervals[I] then
          begin
            Idx := I;
            Break;
          end;
        Idx := (Idx + Dir + Length(SnapIntervals)) mod Length(SnapIntervals);
        S^.ReplaySnapshotMinRealSec := SnapIntervals[Idx];
      end;

    NSI_ROW_REPLAY_BAR:
      S^.ShowReplayHud := not S^.ShowReplayHud;

    NSI_ROW_JIT64:
      S^.ScriptJIT64 := not S^.ScriptJIT64;

    NSI_ROW_VSYNC:
      begin
        if S^.VSyncMode = cVSyncOff then
          S^.VSyncMode := cVSyncOn
        else
          S^.VSyncMode := cVSyncOff;
      end;

    NSI_ROW_FPS_LIMIT:
      begin
        Idx := 0;
        for I := 0 to High(FpsLimits) do
          if S^.FpsLimit = FpsLimits[I] then
          begin
            Idx := I;
            Break;
          end;
        Idx := (Idx + Dir + Length(FpsLimits)) mod Length(FpsLimits);
        S^.FpsLimit := FpsLimits[Idx];
      end;
  else
    Exit;
  end;

  SyncOverlayFromPortSettings;
  if Assigned(GState.OnChanged) then
    GState.OnChanged();
end;

procedure TriggerSaveSettings;
begin
  SavePortSettings;
  SyncOverlayFromPortSettings;
  if Assigned(GState.OnSaved) then
    GState.OnSaved()
  else if Assigned(GState.OnChanged) then
    GState.OnChanged();
  TriggerFlash(nfkSaved, cFlashSaved[GetPortUILang], 2200);
end;

procedure TriggerResetDefaults;
var
  S: PPortSettings;
begin
  S := GetPortSettings;
  if S = nil then
    Exit;
  S^ := DefaultPortSettings;
  SyncOverlayFromPortSettings;
  if Assigned(GState.OnChanged) then
    GState.OnChanged();
  TriggerFlash(nfkReset, cFlashReset[GetPortUILang], 1800);
end;

procedure EnsurePanelLayout(ViewportW, ViewportH: Integer);
var
  PX, PY, PW, PH: Single;
  MainH, RowY, CtrlW, BtnW, BtnY: Single;
  I: Integer;
begin
  if (ViewportW <= 0) or (ViewportH <= 0) then
    Exit;

  GState.ViewportW := ViewportW;
  GState.ViewportH := ViewportH;

  PW := PANEL_WIDTH;
  if ViewportW - 20.0 < PW then
    PW := ViewportW - 20.0;
  PH := PANEL_HEIGHT;
  if ViewportH - 20.0 < PH then
    PH := ViewportH - 20.0;

  if IsNativeSettingsDocked then
  begin
    { Dock cleanly right beside native 'main' dialog; clamp safely inside viewport }
    if GState.MainBounds.Right > 0 then
      PX := GState.MainBounds.Right + 12.0
    else
      PX := ViewportW - PW - 14.0;
    if PX + PW > ViewportW - 12.0 then
      PX := ViewportW - PW - 12.0;
    if PX < 10.0 then
      PX := 10.0;

    MainH := GState.MainBounds.Bottom - GState.MainBounds.Top;
    if (GState.MainBounds.Top > 0) and (MainH > 64.0) then
      PY := GState.MainBounds.Top + Int((MainH - PH) * 0.5)
    else
      PY := Int((ViewportH - PH) * 0.5);
    if PY + PH > ViewportH - 12.0 then
      PY := ViewportH - PH - 12.0;
    if PY < 10.0 then
      PY := 10.0;
  end
  else
  begin
    { Standalone F10 modal: neatly centered }
    PX := Int((ViewportW - PW) * 0.5);
    PY := Int((ViewportH - PH) * 0.5);
    if PX < 10.0 then PX := 10.0;
    if PY < 10.0 then PY := 10.0;
  end;

  GState.PanelRect := MakeOverlayRect(PX, PY, PW, PH);
  GState.HeaderRect := MakeOverlayRect(PX + 4.0, PY + 4.0, PW - 8.0, HEADER_HEIGHT);
  GState.CloseRect := MakeOverlayRect(PX + PW - 32.0, PY + 9.0, 24.0, 24.0);

  for I := 0 to NSI_ROW_COUNT - 1 do
  begin
    RowY := PY + 48.0 + I * ROW_STRIDE;
    GState.RowRects[I] := MakeOverlayRect(PX + 12.0, RowY, PW - 24.0, ROW_HEIGHT);
    if IsRowToggle(I) then
      CtrlW := TOGGLE_WIDTH
    else
      CtrlW := SELECTOR_WIDTH;
    GState.CtrlRects[I] := MakeOverlayRect(
      PX + PW - 14.0 - CtrlW,
      RowY + (ROW_HEIGHT - CTRL_HEIGHT) * 0.5,
      CtrlW, CTRL_HEIGHT);
  end;

  BtnW := Int((PW - 38.0) * 0.5);
  BtnY := PY + PH - 44.0;
  GState.SaveBtnRect     := MakeOverlayRect(PX + 14.0, BtnY, BtnW, 32.0);
  GState.DefaultsBtnRect := MakeOverlayRect(PX + PW - 14.0 - BtnW, BtnY, BtnW, 32.0);
  GState.LayoutValid := True;
end;

function HitTestPanel(X, Y: Integer): TNativeHitResult;
var
  I: Integer;
  CR: TOverlayRect;
begin
  Result.Zone := nhNone;
  Result.RowIndex := -1;

  if (not IsNativeSettingsVisible) or (not GState.LayoutValid) then
    Exit;
  if not PtInOverlayRect(GState.PanelRect, X, Y) then
    Exit;

  if (not IsNativeSettingsDocked) and PtInOverlayRect(GState.CloseRect, X, Y) then
  begin
    Result.Zone := nhCloseBtn;
    Exit;
  end;

  if PtInOverlayRect(GState.SaveBtnRect, X, Y) then
  begin
    Result.Zone := nhSaveBtn;
    Exit;
  end;

  if PtInOverlayRect(GState.DefaultsBtnRect, X, Y) then
  begin
    Result.Zone := nhDefaultsBtn;
    Exit;
  end;

  for I := 0 to NSI_ROW_COUNT - 1 do
  begin
    CR := GState.CtrlRects[I];
    if PtInOverlayRect(CR, X, Y) then
    begin
      Result.RowIndex := I;
      if IsRowToggle(I) then
        Result.Zone := nhRowToggle
      else if X < CR.X + ARROW_HIT_WIDTH then
        Result.Zone := nhRowLeftArrow
      else if X >= CR.X + CR.W - ARROW_HIT_WIDTH then
        Result.Zone := nhRowRightArrow
      else
        Result.Zone := nhRowSelectorBody;
      Exit;
    end;
    if PtInOverlayRect(GState.RowRects[I], X, Y) then
    begin
      Result.RowIndex := I;
      if IsRowToggle(I) then
        Result.Zone := nhRowToggle
      else
        Result.Zone := nhRowSelectorBody;
      Exit;
    end;
  end;

  Result.Zone := nhPanelBody;
end;

procedure UpdateNativeSettingsInjector(GuiRoot: TOSWBaseGuiControl);
var
  Bounds: TRect;
  NowOpen: Boolean;
begin
  NowOpen := IsNativeSettingsOpen(GuiRoot, Bounds);
  if (NowOpen <> GState.NativeOpen) or
     (Bounds.Left <> GState.MainBounds.Left) or
     (Bounds.Top <> GState.MainBounds.Top) or
     (Bounds.Right <> GState.MainBounds.Right) or
     (Bounds.Bottom <> GState.MainBounds.Bottom) then
  begin
    GState.NativeOpen := NowOpen;
    GState.MainBounds := Bounds;
    GState.LayoutValid := False;
  end;
end;

procedure ToggleNativeSettingsPanel;
begin
  GState.ManualOpen := not GState.ManualOpen;
  GState.LayoutValid := False;
end;

procedure SetNativeSettingsManualOpen(Open: Boolean);
begin
  if GState.ManualOpen <> Open then
  begin
    GState.ManualOpen := Open;
    GState.LayoutValid := False;
  end;
end;

function IsNativeSettingsVisible: Boolean;
begin
  Result := GState.NativeOpen or GState.ManualOpen;
end;

function IsNativeSettingsDocked: Boolean;
begin
  Result := GState.NativeOpen and (not GState.ManualOpen);
end;

procedure SetNativeSettingsCallbacks(OnChanged, OnSaved: TNativeSettingsNotifyProc);
begin
  GState.OnChanged := OnChanged;
  GState.OnSaved := OnSaved;
end;

function HandleNativeSettingsMouseMove(X, Y: Integer): Boolean;
begin
  Result := False;
  if not IsNativeSettingsVisible then
    Exit;
  if (GState.ViewportW > 0) and (GState.ViewportH > 0) then
    EnsurePanelLayout(GState.ViewportW, GState.ViewportH);

  GState.HoverHit := HitTestPanel(X, Y);
  if GState.HoverHit.RowIndex >= 0 then
    GState.FocusRow := GState.HoverHit.RowIndex;

  if GState.HoverHit.Zone <> nhNone then
    Result := True;
end;

function HandleNativeSettingsMouseDown(X, Y: Integer; Button: Integer): Boolean;
var
  Hit: TNativeHitResult;
begin
  Result := False;
  if not IsNativeSettingsVisible then
    Exit;
  if (GState.ViewportW > 0) and (GState.ViewportH > 0) then
    EnsurePanelLayout(GState.ViewportW, GState.ViewportH);

  Hit := HitTestPanel(X, Y);
  GState.HoverHit := Hit;

  if Hit.Zone = nhNone then
  begin
    { Standalone F10 modal: clicking outside closes it; docked: let native Settings receive clicks! }
    if not IsNativeSettingsDocked then
    begin
      if Button = OVERLAY_MOUSE_LEFT then
        GState.ManualOpen := False;
      Result := True;
    end;
    Exit;
  end;

  { Click landed inside our parchment panel -> always consume! }
  Result := True;
  if Button <> OVERLAY_MOUSE_LEFT then
    Exit;

  case Hit.Zone of
    nhCloseBtn:
      GState.ManualOpen := False;
    nhSaveBtn:
      TriggerSaveSettings;
    nhDefaultsBtn:
      TriggerResetDefaults;
    nhRowToggle:
      begin
        GState.FocusRow := Hit.RowIndex;
        ApplyRowStep(Hit.RowIndex, 1);
      end;
    nhRowLeftArrow:
      begin
        GState.FocusRow := Hit.RowIndex;
        ApplyRowStep(Hit.RowIndex, -1);
      end;
    nhRowRightArrow, nhRowSelectorBody:
      begin
        GState.FocusRow := Hit.RowIndex;
        ApplyRowStep(Hit.RowIndex, 1);
      end;
  end;
end;

function HandleNativeSettingsMouseUp(X, Y: Integer; Button: Integer): Boolean;
begin
  Result := False;
  if not IsNativeSettingsVisible then
    Exit;
  if Button < 0 then
    Exit;
  if GState.LayoutValid and PtInOverlayRect(GState.PanelRect, X, Y) then
    Result := True;
end;

function HandleNativeSettingsKeyDown(Key: Word): Boolean;
begin
  Result := False;

  if Key = OVERLAY_VK_F10 then
  begin
    ToggleNativeSettingsPanel;
    Result := True;
    Exit;
  end;

  { Keyboard navigation only when standalone F10 modal is active (never hijack native Settings keys!) }
  if not GState.ManualOpen then
    Exit;

  case Key of
    OVERLAY_VK_ESCAPE:
      GState.ManualOpen := False;
    OVERLAY_VK_UP:
      GState.FocusRow := (GState.FocusRow - 1 + NSI_ROW_COUNT) mod NSI_ROW_COUNT;
    OVERLAY_VK_DOWN:
      GState.FocusRow := (GState.FocusRow + 1) mod NSI_ROW_COUNT;
    OVERLAY_VK_LEFT:
      ApplyRowStep(GState.FocusRow, -1);
    OVERLAY_VK_RIGHT, OVERLAY_VK_SPACE:
      ApplyRowStep(GState.FocusRow, 1);
    OVERLAY_VK_RETURN:
      TriggerSaveSettings;
  else
    Exit;
  end;
  Result := True;
end;

procedure RenderNativeSettingsPanel(ViewportW, ViewportH: Integer);
var
  S: PPortSettings;
  I: Integer;
  Docked, IsRowHover, IsHoverL, IsHoverR, IsHoverBody, SavedFlash: Boolean;
  RowR, CtrlR: TOverlayRect;
  LabelY: Single;
  SaveCaption: AnsiString;
begin
  if not IsNativeSettingsVisible then
    Exit;
  if (ViewportW <= 0) or (ViewportH <= 0) then
    Exit;

  S := GetPortSettings;
  if S = nil then
    Exit;

  EnsurePanelLayout(ViewportW, ViewportH);
  Docked := IsNativeSettingsDocked;

  if not C3UIBegin2D(ViewportW, ViewportH) then
    Exit;
  try
    { Soft vignette only for standalone F10 modal; never dim native Settings! }
    if not Docked then
      C3UIDrawFilledRect(0.0, 0.0, ViewportW, ViewportH, 0.04, 0.03, 0.02, 0.42);

    { Aged Cossacks 3 Parchment Panel with Forged-Steel & Bronze Frame }
    C3UIDrawParchmentPanel(GState.PanelRect, 1.0);

    { Dark Smoked-Oak Header Plaque + 19px Antique Gold Serif Title }
    C3UIDrawGradientRectV(
      GState.HeaderRect.X, GState.HeaderRect.Y,
      GState.HeaderRect.W, GState.HeaderRect.H,
      0.165, 0.118, 0.075, 0.98,
      0.095, 0.065, 0.038, 0.98);
    C3UIDrawHLine(GState.HeaderRect.X, GState.HeaderRect.X + GState.HeaderRect.W,
      GState.HeaderRect.Y + GState.HeaderRect.H, BRONZE_R, BRONZE_G, BRONZE_B, 0.95);
    C3UIDrawHLine(GState.HeaderRect.X, GState.HeaderRect.X + GState.HeaderRect.W,
      GState.HeaderRect.Y + GState.HeaderRect.H + 1.0, SUBGOLD_R, SUBGOLD_G, SUBGOLD_B, 0.55);

    C3UIDrawTextCentered(C3UI_FONT_TITLE, GState.HeaderRect, C3UILocalizePanelTitle,
      GOLD_R, GOLD_G, GOLD_B, 1.0, True);

    { Standalone F10 close button (×) }
    if not Docked then
      C3UIDrawButton(GState.CloseRect, '×', C3UI_FONT_BODY,
        GState.HoverHit.Zone = nhCloseBtn, False, False, 1.0);

    { 10 Interactive Win64 Settings Rows }
    for I := 0 to NSI_ROW_COUNT - 1 do
    begin
      RowR := GState.RowRects[I];
      CtrlR := GState.CtrlRects[I];
      IsRowHover := (GState.HoverHit.RowIndex = I);

      if IsRowHover then
      begin
        C3UIDrawFilledRect(RowR.X, RowR.Y, RowR.W, RowR.H, 0.28, 0.18, 0.08, 0.16);
        C3UIDrawHLine(RowR.X + 4.0, RowR.X + RowR.W - 4.0, RowR.Y + RowR.H - 1.0,
          SUBGOLD_R, SUBGOLD_G, SUBGOLD_B, 0.65);
      end
      else if (not Docked) and (GState.FocusRow = I) then
        C3UIDrawFilledRect(RowR.X, RowR.Y, RowR.W, RowR.H, 0.25, 0.16, 0.07, 0.10)
      else if (I and 1) = 1 then
        C3UIDrawFilledRect(RowR.X, RowR.Y, RowR.W, RowR.H, 0.22, 0.14, 0.06, 0.05);

      { Left label in crisp dark sepia-ink serif on parchment }
      LabelY := RowR.Y + (RowR.H - C3UILineHeight(C3UI_FONT_BODY)) * 0.5 - 0.5;
      C3UIDrawTextOnParchment(C3UI_FONT_BODY, RowR.X + 6.0, LabelY,
        GetRowLabel(I), INK_R, INK_G, INK_B, 1.0);

      { Right interactive leather/steel control }
      if IsRowToggle(I) then
      begin
        C3UIDrawToggleSwitch(CtrlR, GetRowToggleValue(I, S^),
          IsRowHover and (GState.HoverHit.Zone = nhRowToggle), 1.0);
      end
      else
      begin
        IsHoverL := IsRowHover and (GState.HoverHit.Zone = nhRowLeftArrow);
        IsHoverR := IsRowHover and (GState.HoverHit.Zone = nhRowRightArrow);
        IsHoverBody := IsRowHover and (GState.HoverHit.Zone = nhRowSelectorBody);
        C3UIDrawSelectorBox(CtrlR, GetRowSelectorText(I, S^),
          IsHoverL, IsHoverR, IsHoverBody, 1.0);
      end;
    end;

    { Ornamental bronze rule above action buttons }
    C3UIDrawOrnamentalDivider(
      GState.PanelRect.X + 16.0,
      GState.PanelRect.X + GState.PanelRect.W - 16.0,
      GState.SaveBtnRect.Y - 12.0, 1.0);

    { Bottom Action Buttons: Save (with gold saved flash) & Defaults }
    SavedFlash := HasActiveFlash;
    if SavedFlash and (GState.FlashKind = nfkSaved) then
      SaveCaption := GState.FlashText
    else
      SaveCaption := C3UILocalizeSave;

    C3UIDrawButton(GState.SaveBtnRect, SaveCaption, C3UI_FONT_BODY,
      GState.HoverHit.Zone = nhSaveBtn,
      SavedFlash and (GState.FlashKind = nfkSaved),
      True, 1.0);

    C3UIDrawButton(GState.DefaultsBtnRect, cBtnDefaults[GetPortUILang], C3UI_FONT_BODY,
      GState.HoverHit.Zone = nhDefaultsBtn,
      SavedFlash and (GState.FlashKind = nfkReset),
      False, 1.0);
  finally
    C3UIEnd2D;
  end;
end;

function RunNativeSettingsInjectorSelfTest: Boolean;
var
  SavedSettings: TPortSettings;
  SavedLang, L: TPortUILang;
  S: PPortSettings;
  Bounds: TRect;
  CtrlR: TOverlayRect;
  RowIdx: Integer;
begin
  Result := False;
  SavedLang := GetPortUILang;
  S := GetPortSettings;
  if S = nil then
    Exit;
  SavedSettings := S^;
  try
    { 0. Verify all 11 locales have complete labels and selector texts }
    for L := Low(TPortUILang) to High(TPortUILang) do
    begin
      SetPortUILang(L);
      for RowIdx := 0 to NSI_ROW_COUNT - 1 do
        if GetRowLabel(RowIdx) = '' then Exit;
      if (cBtnDefaults[L] = '') or (cFlashSaved[L] = '') or (cFlashReset[L] = '') then Exit;
      if GetRowSelectorText(NSI_ROW_FPS_MODE, S^) = '' then Exit;
      if GetRowSelectorText(NSI_ROW_FPS_CORNER, S^) = '' then Exit;
      if GetRowSelectorText(NSI_ROW_SNAPSHOT_INTERVAL, S^) = '' then Exit;
      if GetRowSelectorText(NSI_ROW_FPS_LIMIT, S^) = '' then Exit;
    end;
    SetPortUILang(ulEn);
    if GetRowLabel(NSI_ROW_BORDERLESS) <> 'Borderless Fullscreen' then Exit;

    { 1. Verify nil GuiRoot safely reports False }
    if IsNativeSettingsOpen(nil, Bounds) then
      Exit;

    { 2. Simulate docked native 'Settings' panel at 1920x1080 }
    GState.NativeOpen := True;
    GState.ManualOpen := False;
    GState.MainBounds := Types.Rect(458, 250, 1463, 810);
    EnsurePanelLayout(1920, 1080);

    if not IsNativeSettingsVisible then Exit;
    if not IsNativeSettingsDocked then Exit;
    if GState.PanelRect.X < 1463.0 then Exit;
    if GState.PanelRect.X + GState.PanelRect.W > 1920.0 then Exit;

    { 3. Click on native Settings area (left) must pass through False! }
    if HandleNativeSettingsMouseDown(800, 400, OVERLAY_MOUSE_LEFT) then Exit;

    { 4. Click inside Borderless toggle row must consume & flip BorderlessFullscreen }
    S^.BorderlessFullscreen := False;
    CtrlR := GState.CtrlRects[NSI_ROW_BORDERLESS];
    if not HandleNativeSettingsMouseDown(Round(CtrlR.X + 10), Round(CtrlR.Y + 10), OVERLAY_MOUSE_LEFT) then Exit;
    if not S^.BorderlessFullscreen then Exit;

    { 5. Click right arrow on FPS Mode selector: 0 -> 1 -> 2 }
    S^.FpsOverlayMode := 0;
    CtrlR := GState.CtrlRects[NSI_ROW_FPS_MODE];
    if not HandleNativeSettingsMouseDown(Round(CtrlR.X + CtrlR.W - 6), Round(CtrlR.Y + 10), OVERLAY_MOUSE_LEFT) then Exit;
    if S^.FpsOverlayMode <> 1 then Exit;
    if not HandleNativeSettingsMouseDown(Round(CtrlR.X + CtrlR.W - 6), Round(CtrlR.Y + 10), OVERLAY_MOUSE_LEFT) then Exit;
    if S^.FpsOverlayMode <> 2 then Exit;

    { 6. Click left arrow on FPS Mode selector: 2 -> 1 }
    if not HandleNativeSettingsMouseDown(Round(CtrlR.X + 6), Round(CtrlR.Y + 10), OVERLAY_MOUSE_LEFT) then Exit;
    if S^.FpsOverlayMode <> 1 then Exit;

    { 7. Test 1280x768 clamping: panel stays 100% onscreen }
    GState.MainBounds := Types.Rect(137, 110, 1142, 650);
    EnsurePanelLayout(1280, 768);
    if (GState.PanelRect.X < 8.0) or (GState.PanelRect.X + GState.PanelRect.W > 1280.0) then Exit;
    if (GState.PanelRect.Y < 8.0) or (GState.PanelRect.Y + GState.PanelRect.H > 768.0) then Exit;

    { 8. Test RenderNativeSettingsPanel safely no-ops without active GL context }
    RenderNativeSettingsPanel(1920, 1080);

    GState.NativeOpen := False;
    GState.ManualOpen := False;
    Result := True;
  finally
    SetPortUILang(SavedLang);
    S^ := SavedSettings;
    GState.NativeOpen := False;
    GState.ManualOpen := False;
    GState.LayoutValid := False;
  end;
end;

{$ELSE}
{ ============================================================================
  WIN32 / NON-WIN64 CLEAN NO-OP STUB
  ============================================================================ }

function IsNativeSettingsOpen(GuiRoot: TOSWBaseGuiControl; out MainBounds: TRect): Boolean;
begin
  FillChar(MainBounds, SizeOf(MainBounds), 0);
  Result := (GuiRoot <> nil) and False;
end;

procedure UpdateNativeSettingsInjector(GuiRoot: TOSWBaseGuiControl);
begin
  if GuiRoot = nil then Exit;
end;

procedure ToggleNativeSettingsPanel; begin end;
procedure SetNativeSettingsManualOpen(Open: Boolean); begin if Open then Exit; end;
function IsNativeSettingsVisible: Boolean; begin Result := False; end;
function IsNativeSettingsDocked: Boolean; begin Result := False; end;
procedure SetNativeSettingsCallbacks(OnChanged, OnSaved: TNativeSettingsNotifyProc);
begin if Assigned(OnChanged) and Assigned(OnSaved) then Exit; end;
procedure RenderNativeSettingsPanel(ViewportW, ViewportH: Integer);
begin if (ViewportW < 0) and (ViewportH < 0) then Exit; end;
function HandleNativeSettingsMouseMove(X, Y: Integer): Boolean;
begin Result := (X < -99999) and (Y < -99999); end;
function HandleNativeSettingsMouseDown(X, Y: Integer; Button: Integer): Boolean;
begin Result := (X < -99999) and (Y < -99999) and (Button < -999); end;
function HandleNativeSettingsMouseUp(X, Y: Integer; Button: Integer): Boolean;
begin Result := (X < -99999) and (Y < -99999) and (Button < -999); end;
function HandleNativeSettingsKeyDown(Key: Word): Boolean;
begin Result := (Key = $FFFF) and False; end;
function RunNativeSettingsInjectorSelfTest: Boolean; begin Result := True; end;

{$ENDIF}

end.
