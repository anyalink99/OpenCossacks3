unit XNativeSettingsInjector;

{******************************************************************************
  XNativeSettingsInjector - Native Cossacks 3 Settings Tabs (Engine & Mods)
  =============================================================================
  Integrates directly into Cossacks 3's native Settings window ('Settings')
  using REAL native Cossacks 3 GUI controls and dark smoked-leather visuals:
    1. Left column ('col1'): Injects TWO REAL native 'btn.medium' TXButton
       widgets ('bwin64engine' and 'bwin64mods') directly into 'col1',
       re-laying out all 8 buttons ('bprofile', 'bvideo', 'bsound', 'bcontrol',
       'bhotkeys', 'bwin64engine', 'bwin64mods', 'bsetdefault') with compact
       non-overlapping vertical spacing safely inside 'col1'.
    2. Right panel ('win64panel'): Builds a REAL native Cossacks 3 dark
       smoked-leather skin window ('skin.background' + 'skin.header' +
       'metalframe.*' forged-steel borders + native serif header text) and
       real native footer TXButtons ('bwin64save', 'bwin64defaults',
       'bwin64modsave', 'bwin64applymods'), keeping native 'col2'/'col3'
       100% untouched whenever a native tab is active.
    3. Page controls (Engine & Mods): Drawn transparently onto the real native
       dark smoked-leather surface using Cossacks 3's exact dark-leather
       color palette (warm gold-cream text, subtle bronze hairlines, dark
       iron-bordered checkboxes, smoked-wood selectors, muted mod tags).
    4. Standalone F10 modal: Uses the exact same dark smoked-leather aesthetic
       anywhere in-match or in menus when Settings is closed.

  Compatibility:
    - Free Pascal 3.2.2 (x86_64-win64, -Mdelphi): Full native GUI + GL 2D UI.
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
  NSI_ROW_RESIDENT_ASSETS    = 10;
  NSI_ROW_FAST_SHADOWS       = 11;
  NSI_ROW_FRAME_TIME_HUD     = 12;
  NSI_ROW_COUNT              = 13;

type
  TNativeSettingsNotifyProc = procedure;
  TNativeSettingsTab = (nstNone, nstEngine, nstMods);

{ Locates native 'Settings' (visible) and its centered dialog 'main' screen rect }
function IsNativeSettingsOpen(GuiRoot: TOSWBaseGuiControl; out MainBounds: TRect): Boolean;

{ Call once per frame from XProject to track native 'Settings' tabs & geometry }
procedure UpdateNativeSettingsInjector(GuiRoot: TOSWBaseGuiControl);

{ Standalone F10 quick-toggle & visibility state }
procedure ToggleNativeSettingsPanel;
procedure SetNativeSettingsManualOpen(Open: Boolean);
function IsNativeSettingsVisible: Boolean;
function IsNativeSettingsDocked: Boolean;

{ Optional hooks for XProject to apply live engine settings }
procedure SetNativeSettingsCallbacks(OnChanged, OnSaved: TNativeSettingsNotifyProc);

{ OpenGL 2D render pass (safe no-op if hidden or no active GL context) }
procedure RenderNativeSettingsPanel(ViewportW, ViewportH: Integer);

{ Mouse & keyboard input handlers (return True when consumed so clicks never leak through) }
function HandleNativeSettingsMouseMove(X, Y: Integer): Boolean;
function HandleNativeSettingsMouseDown(X, Y: Integer; Button: Integer): Boolean;
function HandleNativeSettingsMouseUp(X, Y: Integer; Button: Integer): Boolean;
function HandleNativeSettingsMouseWheel(Delta: Integer): Boolean;
function HandleNativeSettingsKeyDown(Key: Word): Boolean;

{ Built-in deterministic self-test (no OpenGL context required) }
function RunNativeSettingsInjectorSelfTest: Boolean;

implementation

{$IFDEF NATIVE_SETTINGS_WIN64}
uses
  Windows, OSWScene, OSWTexture, OSWVectorTypes, OSWGeometry,
  XButton, XGui, XPortSettings, XBuiltinMods, XLiveModSwitcher;

const
  MAX_NATIVE_TABS      = 6;
  MAX_BUILTIN_MODS     = 8;
  MAX_VISIBLE_MOD_ROWS = 12;

  BTN_NAME_ENGINE      = 'bwin64engine';
  BTN_NAME_MODS        = 'bwin64mods';
  PANEL_NAME_ROOT      = 'win64panel';
  PANEL_NAME_BACK      = 'backwin64';
  PANEL_NAME_HEAD      = 'sh_0_shl';
  PANEL_NAME_HEAD_TXT  = 'thead';
  BTN_NAME_SAVE        = 'bwin64save';
  BTN_NAME_DEFAULTS    = 'bwin64defaults';
  BTN_NAME_MOD_SAVE    = 'bwin64modsave';
  BTN_NAME_APPLY_MODS  = 'bwin64applymods';

  MODAL_WIDTH          = 748.0;
  MODAL_HEIGHT         = 504.0;
  HEADER_HEIGHT        = 34.0;
  SUBHEADER_HEIGHT     = 22.0;
  TOGGLE_WIDTH         = 82.0;
  SELECTOR_WIDTH       = 140.0;
  ARROW_HIT_WIDTH      = 22.0;
  CTRL_HEIGHT          = 24.0;
  CHECKBOX_SIZE        = 16.0;
  SCROLLBAR_WIDTH      = 20.0;
  MOD_ROW_HEIGHT       = 27.0;

  { Left column: Display & Performance (6 rows); Right column: HUD & Gameplay (7 rows) }
  cLeftColRows: array[0..5] of Integer = (
    NSI_ROW_BORDERLESS,
    NSI_ROW_VSYNC,
    NSI_ROW_FPS_LIMIT,
    NSI_ROW_JIT64,
    NSI_ROW_RESIDENT_ASSETS,
    NSI_ROW_FAST_SHADOWS
  );
  cRightColRows: array[0..6] of Integer = (
    NSI_ROW_FPS_MODE,
    NSI_ROW_FPS_CORNER,
    NSI_ROW_FRAME_TIME_HUD,
    NSI_ROW_FAST_UNIT_RESPONSE,
    NSI_ROW_REPLAY_BAR,
    NSI_ROW_AUTO_SNAPSHOTS,
    NSI_ROW_SNAPSHOT_INTERVAL
  );

  { Cossacks 3 Dark Smoked-Leather Settings Palette (matching native Sound Settings) }
  TXT_CREAM_R   = 0.898; TXT_CREAM_G   = 0.808; TXT_CREAM_B   = 0.620; { #E5CE9E }
  TXT_BRIGHT_R  = 0.949; TXT_BRIGHT_G  = 0.878; TXT_BRIGHT_B  = 0.714; { #F2E0B6 }
  TXT_MUTED_R   = 0.678; TXT_MUTED_G   = 0.588; TXT_MUTED_B   = 0.451; { #AD9673 }
  GOLD_R        = 0.902; GOLD_G        = 0.769; GOLD_B        = 0.478; { #E6C47A }
  SUBGOLD_R     = 0.722; SUBGOLD_G     = 0.580; SUBGOLD_B     = 0.365; { #B8945D }
  BRONZE_R      = 0.431; BRONZE_G      = 0.337; BRONZE_B      = 0.231; { #6E563B }
  DIVIDER_R     = 0.588; DIVIDER_G     = 0.463; DIVIDER_B     = 0.298; { #96764C }
  IRON_DARK_R   = 0.078; IRON_DARK_G   = 0.063; IRON_DARK_B   = 0.047; { #14100C }
  WOOD_TOP_R    = 0.145; WOOD_TOP_G    = 0.102; WOOD_TOP_B    = 0.071; { #251A12 }
  WOOD_BOT_R    = 0.090; WOOD_BOT_G    = 0.063; WOOD_BOT_B    = 0.043; { #17100B }

  { 11-Language Localization Tables (en, ru, uk, de, fr, pl, es, it, cs, po, tu) }
  cTabEngine: array[TPortUILang] of AnsiString = (
    'Engine',    { en }
    'Движок',    { ru }
    'Рушій',     { uk }
    'Engine',    { de }
    'Moteur',    { fr }
    'Silnik',    { pl }
    'Motor',     { es }
    'Motore',    { it }
    'Engine',    { cs }
    'Motor',     { po }
    'Motor'      { tu }
  );

  cTabMods: array[TPortUILang] of AnsiString = (
    'Mods',       { en }
    'Моды',       { ru }
    'Моди',       { uk }
    'Mods',       { de }
    'Mods',       { fr }
    'Mody',       { pl }
    'Mods',       { es }
    'Mod',        { it }
    'Módy',       { cs }
    'Mods',       { po }
    'Modlar'      { tu }
  );

  cEngineHeader: array[TPortUILang] of AnsiString = (
    'Engine Settings (Win64)',     { en }
    'Настройки движка (Win64)',    { ru }
    'Налаштування рушія (Win64)',  { uk }
    'Engine-Einstellungen (Win64)',{ de }
    'Paramètres moteur (Win64)',   { fr }
    'Ustawienia silnika (Win64)',  { pl }
    'Ajustes del motor (Win64)',   { es }
    'Impostazioni motore (Win64)', { it }
    'Nastavení enginu (Win64)',    { cs }
    'Definições do motor (Win64)', { po }
    'Motor Ayarları (Win64)'       { tu }
  );

  cModsHeader: array[TPortUILang] of AnsiString = (
    'Mods & Extensions',       { en }
    'Моды и расширения',       { ru }
    'Моди та розширення',      { uk }
    'Mods & Erweiterungen',    { de }
    'Mods et extensions',      { fr }
    'Mody i rozszerzenia',     { pl }
    'Mods y extensiones',      { es }
    'Mod ed estensioni',       { it }
    'Módy a rozšíření',        { cs }
    'Mods e extensões',        { po }
    'Modlar ve Eklentiler'     { tu }
  );

  cSubDisplayPerf: array[TPortUILang] of AnsiString = (
    'Display & Performance',     { en }
    'Экран и быстродействие',    { ru }
    'Екран та швидкодія',        { uk }
    'Anzeige & Leistung',        { de }
    'Affichage et performances', { fr }
    'Ekran i wydajność',         { pl }
    'Pantalla y rendimiento',    { es }
    'Schermo e prestazioni',     { it }
    'Obraz a výkon',             { cs }
    'Ecrã e desempenho',         { po }
    'Ekran ve Performans'        { tu }
  );

  cSubHudReplay: array[TPortUILang] of AnsiString = (
    'HUD & Gameplay',         { en }
    'HUD и геймплей',         { ru }
    'HUD та геймплей',        { uk }
    'HUD & Gameplay',         { de }
    'HUD et jouabilité',      { fr }
    'HUD i rozgrywka',        { pl }
    'HUD y jugabilidad',      { es }
    'HUD e gioco',            { it }
    'HUD a hratelnost',       { cs }
    'HUD e jogabilidade',     { po }
    'HUD ve Oynanış'          { tu }
  );

  cSubBuiltinMods: array[TPortUILang] of AnsiString = (
    'Built-in Engine Mods',        { en }
    'Встроенные моды движка',      { ru }
    'Вбудовані моди рушія',        { uk }
    'Integrierte Engine-Mods',     { de }
    'Mods moteur intégrés',        { fr }
    'Wbudowane mody silnika',      { pl }
    'Mods integrados del motor',   { es }
    'Mod integrate del motore',    { it }
    'Vestavěné módy enginu',       { cs }
    'Mods integrados do motor',    { po }
    'Yerleşik Motor Modları'       { tu }
  );

  cSubWorkshopMods: array[TPortUILang] of AnsiString = (
    'Game & Workshop Mods',       { en }
    'Моды игры и Мастерской',     { ru }
    'Моди гри та Майстерні',      { uk }
    'Spiel- & Workshop-Mods',     { de }
    'Mods du jeu et Workshop',    { fr }
    'Mody gry i Warsztatu',       { pl }
    'Mods del juego y Workshop',  { es }
    'Mod di gioco e Workshop',    { it }
    'Herní a Workshop módy',      { cs }
    'Mods do jogo e Workshop',    { po }
    'Oyun ve Atölye Modları'      { tu }
  );

  cBadgeMpSafe: array[TPortUILang] of AnsiString = (
    'MP Safe',   { en }
    'МП ОК',     { ru }
    'МП ОК',     { uk }
    'MP-Sicher', { de }
    'MP Sûr',    { fr }
    'MP Bezp.',  { pl }
    'MP Seguro', { es }
    'MP Sicuro', { it }
    'MP Bezp.',  { cs }
    'MP Seguro', { po }
    'MP Güvenli' { tu }
  );

  cBadgeSpOnly: array[TPortUILang] of AnsiString = (
    'SP Only',   { en }
    'Только СП', { ru }
    'Лише СП',   { uk }
    'Nur SP',    { de }
    'Solo seul', { fr }
    'Tylko SP',  { pl }
    'Solo SP',   { es }
    'Solo SP',   { it }
    'Jen SP',    { cs }
    'Apenas SP', { po }
    'Sadece SP'  { tu }
  );

  cBadgeWorkshop: array[TPortUILang] of AnsiString = (
    'Workshop',   { en }
    'Мастерская', { ru }
    'Майстерня',  { uk }
    'Workshop',   { de }
    'Workshop',   { fr }
    'Warsztat',   { pl }
    'Workshop',   { es }
    'Workshop',   { it }
    'Workshop',   { cs }
    'Workshop',   { po }
    'Atölye'      { tu }
  );

  cBadgeLocal: array[TPortUILang] of AnsiString = (
    'Local',     { en }
    'Локальный', { ru }
    'Локальний', { uk }
    'Lokal',     { de }
    'Local',     { fr }
    'Lokalny',   { pl }
    'Local',     { es }
    'Locale',    { it }
    'Místní',    { cs }
    'Local',     { po }
    'Yerel'      { tu }
  );

  cBtnApplyReload: array[TPortUILang] of AnsiString = (
    'Apply & Reload Mods',        { en }
    'Применить и перезагрузить',  { ru }
    'Застосувати й оновити моди', { uk }
    'Mods anwenden & neu laden',  { de }
    'Appliquer et recharger',     { fr }
    'Zastosuj i przeładuj mody',  { pl }
    'Aplicar y recargar mods',    { es }
    'Applica e ricarica mod',     { it }
    'Použít a načíst módy',       { cs }
    'Aplicar e recarregar mods',  { po }
    'Modları Uygula ve Yenile'    { tu }
  );

  cNoModsFound: array[TPortUILang] of AnsiString = (
    'No game or Steam Workshop mods found',          { en }
    'Игровые моды и моды Мастерской не найдены',     { ru }
    'Ігрові моди та моди Майстерні не знайдено',     { uk }
    'Keine Spiel- oder Steam-Workshop-Mods gefunden',{ de }
    'Aucun mod de jeu ou Steam Workshop trouvé',     { fr }
    'Nie znaleziono modów gry ani Steam Workshop',   { pl }
    'No se encontraron mods del juego ni Workshop',  { es }
    'Nessuna mod di gioco o Steam Workshop trovata', { it }
    'Nenalezeny žádné herní ani Workshop módy',      { cs }
    'Nenhum mod do jogo ou Steam Workshop achado',   { po }
    'Oyun veya Steam Atölye modu bulunamadı'         { tu }
  );

  cPendingChangesHint: array[TPortUILang] of AnsiString = (
    'Pending mod changes ready to apply',    { en }
    'Есть неприменённые изменения модов',    { ru }
    'Є незастосовані зміни модів',           { uk }
    'Ausstehende Mod-Änderungen bereit',     { de }
    'Changements de mods en attente',        { fr }
    'Zmiany modów czekają na zastosowanie',  { pl }
    'Cambios de mods listos para aplicar',   { es }
    'Modifiche mod pronte da applicare',     { it }
    'Změny módů připraveny k použití',       { cs }
    'Alterações de mods prontas a aplicar',  { po }
    'Uygulanacak mod değişiklikleri hazır'   { tu }
  );

  cModsActiveWord: array[TPortUILang] of AnsiString = (
    'active',    { en }
    'активно',   { ru }
    'активно',   { uk }
    'aktiv',     { de }
    'actifs',    { fr }
    'aktywne',   { pl }
    'activos',   { es }
    'attive',    { it }
    'aktivní',   { cs }
    'ativos',    { po }
    'etkin'      { tu }
  );

  cFlashReloading: array[TPortUILang] of AnsiString = (
    'Reloading mods...',          { en }
    'Перезагрузка модов...',      { ru }
    'Перезавантаження модів...',  { uk }
    'Mods werden neu geladen...', { de }
    'Rechargement des mods...',   { fr }
    'Przeładowywanie modów...',   { pl }
    'Recargando mods...',         { es }
    'Ricaricamento mod...',       { it }
    'Načítání módů...',           { cs }
    'A recarregar mods...',       { po }
    'Modlar yenileniyor...'       { tu }
  );

  cBuiltinModLabels: array[TBuiltinModId, TPortUILang] of AnsiString = (
    { bmReplayScrubber }
    (
      'Replay Scrubber & Bar',    { en }
      'Перемотка и панель реплея',{ ru }
      'Перемотка й панель реплею',{ uk }
      'Replay-Timeline & Leiste', { de }
      'Barre et curseur replay',  { fr }
      'Pasek i przewijanie powt.',{ pl }
      'Barra y control de replay',{ es }
      'Barra e controllo replay', { it }
      'Ovládání a panel záznamu', { cs }
      'Barra e controlo replay',  { po }
      'Tekrar Çubuğu ve Sarma'    { tu }
    ),
    { bmFpsHud }
    (
      'FPS & Frame-Time HUD',     { en }
      'FPS и время кадра HUD',    { ru }
      'FPS та час кадру HUD',     { uk }
      'FPS- & Frame-Time-HUD',    { de }
      'HUD FPS et temps trame',   { fr }
      'HUD FPS i czasu klatki',   { pl }
      'HUD de FPS y tiempos',     { es }
      'HUD FPS e tempo frame',    { it }
      'HUD FPS a času snímku',    { cs }
      'HUD de FPS e tempos',      { po }
      'FPS ve Kare Süresi HUD'    { tu }
    ),
    { bmFastUnitResponse }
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
    { bmExtendedZoom }
    (
      'Extended Camera Zoom',     { en }
      'Расширенный зум камеры',   { ru }
      'Розширений зум камери',    { uk }
      'Erweiterter Kamera-Zoom',  { de }
      'Zoom caméra étendu',       { fr }
      'Rozszerzony zoom kamery',  { pl }
      'Zoom de cámara ampliado',  { es }
      'Zoom telecamera esteso',   { it }
      'Rozšířený zoom kamery',    { cs }
      'Zoom de câmara ampliado',  { po }
      'Genişletilmiş Kamera Zoom' { tu }
    ),
    { bmResidentAssets }
    (
      'Keep Assets in RAM',       { en }
      'Ресурсы в памяти (RAM)',   { ru }
      'Ресурси в пам''яті (RAM)', { uk }
      'Assets im RAM halten',     { de }
      'Garder actifs en RAM',     { fr }
      'Zasoby w pamięci RAM',     { pl }
      'Activos en memoria RAM',   { es }
      'Mantieni asset in RAM',    { it }
      'Držet zdroje v RAM',       { cs }
      'Manter ativos na RAM',     { po }
      'Varlıkları RAM''de Tut'    { tu }
    ),
    { bmFastShadows }
    (
      'Fast Shadows',             { en }
      'Быстрые тени',             { ru }
      'Швидкі тіні',              { uk }
      'Schnelle Schatten',        { de }
      'Ombres rapides',           { fr }
      'Szybkie cienie',           { pl }
      'Sombras rápidas',          { es }
      'Ombre veloci',             { it }
      'Rychlé stíny',             { cs }
      'Sombras rápidas',          { po }
      'Hızlı Gölgeler'            { tu }
    )
  );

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
    ),
    { NSI_ROW_RESIDENT_ASSETS }
    (
      'Keep Assets in RAM',       { en }
      'Ресурсы в памяти (RAM)',   { ru }
      'Ресурси в пам''яті (RAM)', { uk }
      'Assets im RAM halten',     { de }
      'Garder actifs en RAM',     { fr }
      'Zasoby w pamięci RAM',     { pl }
      'Activos en memoria RAM',   { es }
      'Mantieni asset in RAM',    { it }
      'Držet zdroje v RAM',       { cs }
      'Manter ativos na RAM',     { po }
      'Varlıkları RAM''de Tut'    { tu }
    ),
    { NSI_ROW_FAST_SHADOWS }
    (
      'Fast Shadows',             { en }
      'Быстрые тени',             { ru }
      'Швидкі тіні',              { uk }
      'Schnelle Schatten',        { de }
      'Ombres rapides',           { fr }
      'Szybkie cienie',           { pl }
      'Sombras rápidas',          { es }
      'Ombre veloci',             { it }
      'Rychlé stíny',             { cs }
      'Sombras rápidas',          { po }
      'Hızlı Gölgeler'            { tu }
    ),
    { NSI_ROW_FRAME_TIME_HUD }
    (
      'Frame-Time HUD (F11)',     { en }
      'Время кадра HUD (F11)',    { ru }
      'Час кадру HUD (F11)',      { uk }
      'Frame-Time-HUD (F11)',     { de }
      'HUD temps trame (F11)',    { fr }
      'HUD czasu klatki (F11)',   { pl }
      'HUD tiempos (F11)',        { es }
      'HUD tempo frame (F11)',    { it }
      'HUD času snímku (F11)',    { cs }
      'HUD tempos (F11)',         { po }
      'Kare Süresi HUD (F11)'     { tu }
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

type
  TNativeFlashKind = (nfkNone, nfkSaved, nfkReset, nfkReload);

  TNativeHitZone = (
    nhNone,
    nhPanelBody,
    nhTabEngine,
    nhTabMods,
    nhCloseBtn,
    nhSaveBtn,
    nhDefaultsBtn,
    nhRowToggle,
    nhRowLeftArrow,
    nhRowRightArrow,
    nhRowSelectorBody,
    nhBuiltinMod,
    nhWorkshopMod,
    nhModScrollUp,
    nhModScrollDown,
    nhApplyReloadBtn
  );

  TNativeHitResult = record
    Zone: TNativeHitZone;
    RowIndex: Integer;
  end;

  TCol1LayoutPlan = record
    TopY: Integer;
    GapProfile: Integer;
    GapNormal: Integer;
    GapDefault: Integer;
    TotalHeight: Integer;
    YPositions: array[0..7] of Integer;
  end;

  TNativeSettingsState = record
    NativeOpen: Boolean;
    ManualOpen: Boolean;
    ActiveTab: TNativeSettingsTab;
    MainBounds: TRect;
    Col1Bounds: TRect;
    Col2Bounds: TRect;
    Col3Bounds: TRect;
    HotkeysBounds: TRect;
    AcceptBounds: TRect;
    Win64BackBounds: TRect;
    EngineBtnBounds: TRect;
    ModsBtnBounds: TRect;
    HasCol1: Boolean;
    HasCol2: Boolean;
    HasCol3: Boolean;
    HasHotkeys: Boolean;
    HasAccept: Boolean;
    HasWin64Back: Boolean;
    HasEngineBtnBounds: Boolean;
    HasModsBtnBounds: Boolean;
    TabSpacingY: Integer;
    NativeTabCount: Integer;
    NativeTabRects: array[0..MAX_NATIVE_TABS - 1] of TOverlayRect;
    { Real native injected widgets (live only while Settings is open) }
    NativeTabBtnsInjected: Boolean;
    NativePanelBuilt: Boolean;
    NativeFooterBtnsInjected: Boolean;
    EngineBtnCtrl: TXButton;
    ModsBtnCtrl: TXButton;
    Win64PanelCtrl: TOSWBaseGuiControl;
    Win64BackCtrl: TOSWBaseGuiControl;
    Win64HeadTxtCtrl: TOSWBaseGuiTextControl;
    SaveBtnCtrl: TXButton;
    DefaultsBtnCtrl: TXButton;
    ModsSaveBtnCtrl: TXButton;
    ApplyModsBtnCtrl: TXButton;
    LastCaptionLang: TPortUILang;
    LastCaptionValid: Boolean;
    LastHeaderTab: TNativeSettingsTab;
    LastFlashSaveShown: Boolean;
    LastFlashReloadShown: Boolean;
    { Native col2/col3 visibility preservation }
    ColsHiddenByUs: Boolean;
    SavedCol2Visible: Boolean;
    SavedCol3Visible: Boolean;
    PendingHideCols: Boolean;
    PendingRestoreCols: Boolean;
    LastGuiRoot: TOSWBaseGuiControl;
    { Computed UI layout rects }
    ViewportW: Integer;
    ViewportH: Integer;
    LayoutValid: Boolean;
    EngineTabRect: TOverlayRect;
    ModsTabRect: TOverlayRect;
    PanelRect: TOverlayRect;
    HeaderRect: TOverlayRect;
    CloseRect: TOverlayRect;
    LeftSubHdrRect: TOverlayRect;
    RightSubHdrRect: TOverlayRect;
    UseTwoCols: Boolean;
    RowRects: array[0..NSI_ROW_COUNT - 1] of TOverlayRect;
    CtrlRects: array[0..NSI_ROW_COUNT - 1] of TOverlayRect;
    SaveBtnRect: TOverlayRect;
    DefaultsBtnRect: TOverlayRect;
    { Mods tab layout rects }
    BuiltinHdrRect: TOverlayRect;
    BuiltinCount: Integer;
    BuiltinRects: array[0..MAX_BUILTIN_MODS - 1] of TOverlayRect;
    WorkshopHdrRect: TOverlayRect;
    WorkshopListRect: TOverlayRect;
    WorkshopRowCount: Integer;
    WorkshopRowRects: array[0..MAX_VISIBLE_MOD_ROWS - 1] of TOverlayRect;
    ScrollUpRect: TOverlayRect;
    ScrollDownRect: TOverlayRect;
    ScrollTrackRect: TOverlayRect;
    ModScrollOffset: Integer;
    ModsSaveBtnRect: TOverlayRect;
    ApplyReloadBtnRect: TOverlayRect;
    StatusLineRect: TOverlayRect;
    { Interaction & feedback }
    HoverHit: TNativeHitResult;
    FocusRow: Integer;
    FlashKind: TNativeFlashKind;
    FlashText: AnsiString;
    FlashStartMs: Int64;
    FlashDurationMs: Int64;
    OnChanged: TNativeSettingsNotifyProc;
    OnSaved: TNativeSettingsNotifyProc;
  end;

var
  GState: TNativeSettingsState;

{ ============================================================================
  UTF-8 <-> Cossacks 3 Native Single-Byte / Wide GUI Text Helpers
  ============================================================================ }

function GetLangAnsiCodePage(Lang: TPortUILang): Cardinal;
begin
  case Lang of
    ulRu, ulUk: Result := 1251; { Cyrillic }
    ulPl, ulCs: Result := 1250; { Central European }
    ulTu:       Result := 1254; { Turkish }
  else
    Result := 1252;             { Western European }
  end;
end;

function StripCheckmarkPrefix(const Utf8: AnsiString): AnsiString;
begin
  { Native bitmap fonts do not have U+2713 checkmark glyph -> strip cleanly }
  if (Length(Utf8) >= 4) and (Utf8[1] = #$E2) and (Utf8[2] = #$9C) and
     (Utf8[3] = #$93) and (Utf8[4] = ' ') then
    Result := Copy(Utf8, 5, Length(Utf8) - 4)
  else if (Length(Utf8) >= 3) and (Utf8[1] = #$E2) and (Utf8[2] = #$9C) and
          (Utf8[3] = #$93) then
    Result := Copy(Utf8, 4, Length(Utf8) - 3)
  else
    Result := Utf8;
end;

function Utf8ToWideStr(const Utf8: AnsiString): WideString;
var
  SrcLen, DstLen: Integer;
begin
  Result := '';
  SrcLen := Length(Utf8);
  if SrcLen = 0 then
    Exit;
  DstLen := MultiByteToWideChar(CP_UTF8, 0, PAnsiChar(Utf8), SrcLen, nil, 0);
  if DstLen > 0 then
  begin
    SetLength(Result, DstLen);
    MultiByteToWideChar(CP_UTF8, 0, PAnsiChar(Utf8), SrcLen, PWideChar(Result), DstLen);
  end;
end;

function Utf8ToNativeGuiAnsi(const Utf8: AnsiString; Lang: TPortUILang): AnsiString;
var
  Clean: AnsiString;
  WStr: WideString;
  DstLen: Integer;
  CP: Cardinal;
begin
  Result := '';
  Clean := StripCheckmarkPrefix(Utf8);
  if Clean = '' then
    Exit;
  WStr := Utf8ToWideStr(Clean);
  if Length(WStr) = 0 then
  begin
    Result := Clean;
    Exit;
  end;
  CP := GetLangAnsiCodePage(Lang);
  DstLen := WideCharToMultiByte(CP, 0, PWideChar(WStr), Length(WStr), nil, 0, nil, nil);
  if DstLen > 0 then
  begin
    SetLength(Result, DstLen);
    WideCharToMultiByte(CP, 0, PWideChar(WStr), Length(WStr), PAnsiChar(Result), DstLen, nil, nil);
  end
  else
    Result := Clean;
end;

procedure SetNativeTextControlCaptionUtf8(TxtCtrl: TOSWBaseGuiTextControl;
  const Utf8: AnsiString; Lang: TPortUILang);
begin
  if TxtCtrl = nil then
    Exit;
  if TxtCtrl.FWideFont <> nil then
    TxtCtrl.SetWideCaption(Utf8ToWideStr(StripCheckmarkPrefix(Utf8)))
  else
    TxtCtrl.SetCaption(Utf8ToNativeGuiAnsi(Utf8, Lang));
end;

{ ============================================================================
  Utility & GUI Tree Lookup Helpers
  ============================================================================ }

function GetNowMs: Int64;
begin
  Result := Int64(GetTickCount64);
end;

function RectsEqual(const A, B: TRect): Boolean;
begin
  Result := (A.Left = B.Left) and (A.Top = B.Top) and
            (A.Right = B.Right) and (A.Bottom = B.Bottom);
end;

function IsValidBounds(const R: TRect; MinW, MinH: Integer): Boolean;
begin
  Result := (R.Right - R.Left >= MinW) and (R.Bottom - R.Top >= MinH);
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

function FindChildCtrl(Parent: TOSWBaseGuiControl;
  const Name: AnsiString): TOSWBaseGuiControl;
begin
  Result := nil;
  if Parent = nil then
    Exit;
  Result := Parent.ChildElementByName(Name);
  if Result = nil then
    Result := FindGuiControlByNameRecursive(Parent, Name);
end;

function FindGuiBaseControl(StartCtrl: TOSWBaseSceneObject): TXBaseControl;
var
  Cur: TOSWBaseSceneObject;
begin
  Result := nil;
  Cur := StartCtrl;
  while Cur <> nil do
  begin
    if Cur is TXBaseControl then
    begin
      Result := TXBaseControl(Cur);
      Exit;
    end;
    Cur := Cur.FParent;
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
  if (Ctrl.FRenderBounds.Right > Ctrl.FRenderBounds.Left + 16) and
     (Ctrl.FRenderBounds.Bottom > Ctrl.FRenderBounds.Top + 12) then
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

function FindSettingsRoot(GuiRoot: TOSWBaseGuiControl; RequireVisible: Boolean): TOSWBaseGuiControl;
begin
  Result := nil;
  if GuiRoot = nil then
    Exit;
  if RequireVisible and (not GuiRoot.FVisible) then
    Exit;
  Result := FindGuiControlByNameRecursive(GuiRoot, 'Settings');
  if (Result <> nil) and RequireVisible and (not IsControlChainVisible(Result, GuiRoot)) then
    Result := nil;
end;

function IsNativeSettingsOpen(GuiRoot: TOSWBaseGuiControl; out MainBounds: TRect): Boolean;
var
  SettingsCtrl, MainCtrl: TOSWBaseGuiControl;
begin
  Result := False;
  FillChar(MainBounds, SizeOf(MainBounds), 0);
  SettingsCtrl := FindSettingsRoot(GuiRoot, True);
  if SettingsCtrl = nil then
    Exit;

  MainCtrl := FindChildCtrl(SettingsCtrl, 'main');
  if MainCtrl <> nil then
    MainBounds := ComputeControlScreenBounds(MainCtrl)
  else
    MainBounds := ComputeControlScreenBounds(SettingsCtrl);

  Result := True;
end;

{ ============================================================================
  Deterministic Compact 8-Button Layout Planner for 'col1' (ZERO Overlap!)
  ============================================================================ }

function PlanCol1ButtonLayout(Col1Height, BtnHeight: Integer;
  HasProfile, HasDefault: Boolean; CategoryCount: Integer): TCol1LayoutPlan;
var
  TotalBtns, NormalGaps, BottomMargin, MaxBottom, Extra, ShiftY, CurY, I, Idx: Integer;
begin
  FillChar(Result, SizeOf(Result), 0);
  if BtnHeight <= 0 then BtnHeight := 44;
  if Col1Height <= 0 then Col1Height := 499;
  if CategoryCount < 1 then CategoryCount := 1;

  TotalBtns := CategoryCount;
  if HasProfile then Inc(TotalBtns);
  if HasDefault then Inc(TotalBtns);
  NormalGaps := CategoryCount - 1;
  if NormalGaps < 0 then NormalGaps := 0;

  if HasProfile then
    Result.TopY := 24
  else
    Result.TopY := 32;
  Result.GapProfile := 14;
  Result.GapNormal := 7;
  Result.GapDefault := 16;
  BottomMargin := 12;
  MaxBottom := Col1Height - BottomMargin;

  { Compute total height and gently tighten margins/gaps if buttons are taller }
  Result.TotalHeight := Result.TopY + TotalBtns * BtnHeight + NormalGaps * Result.GapNormal;
  if HasProfile then Inc(Result.TotalHeight, Result.GapProfile);
  if HasDefault then Inc(Result.TotalHeight, Result.GapDefault);

  while (Result.TotalHeight > MaxBottom) and (Result.TopY > 8) do
  begin
    Dec(Result.TopY);
    Dec(Result.TotalHeight);
  end;
  while (Result.TotalHeight > MaxBottom) and (Result.GapDefault > 10) do
  begin
    Dec(Result.GapDefault);
    Dec(Result.TotalHeight);
  end;
  while (Result.TotalHeight > MaxBottom) and HasProfile and (Result.GapProfile > 8) do
  begin
    Dec(Result.GapProfile);
    Dec(Result.TotalHeight);
  end;
  while (Result.TotalHeight > MaxBottom) and (NormalGaps > 0) and (Result.GapNormal > 3) do
  begin
    Dec(Result.GapNormal);
    Dec(Result.TotalHeight, NormalGaps);
  end;
  while (Result.TotalHeight > Col1Height - 4) and (Result.TopY > 2) do
  begin
    Dec(Result.TopY);
    Dec(Result.TotalHeight);
  end;

  { Center slightly vertically if there is generous spare space }
  Extra := MaxBottom - Result.TotalHeight;
  if Extra > 24 then
  begin
    ShiftY := Extra div 3;
    if Result.TopY + ShiftY > 36 then
      ShiftY := 36 - Result.TopY;
    if ShiftY > 0 then
    begin
      Inc(Result.TopY, ShiftY);
      Inc(Result.TotalHeight, ShiftY);
    end;
  end;

  { Populate sequential Y positions }
  CurY := Result.TopY;
  Idx := 0;
  if HasProfile then
  begin
    Result.YPositions[Idx] := CurY;
    Inc(Idx);
    Inc(CurY, BtnHeight + Result.GapProfile);
  end;
  for I := 0 to CategoryCount - 1 do
  begin
    if Idx <= High(Result.YPositions) then
      Result.YPositions[Idx] := CurY;
    Inc(Idx);
    if I < CategoryCount - 1 then
      Inc(CurY, BtnHeight + Result.GapNormal)
    else
      Inc(CurY, BtnHeight);
  end;
  if HasDefault then
  begin
    Inc(CurY, Result.GapDefault);
    if Idx <= High(Result.YPositions) then
      Result.YPositions[Idx] := CurY;
  end;
end;

{ ============================================================================
  Real Native Cossacks 3 TXButton & Dark Smoked-Leather Skin Window Injection
  ============================================================================ }

function GetGuiMaterialDims(MatLib: TOSWMaterialLibrary; const MatName: AnsiString;
  out W, H: Integer): Boolean;
var
  LM: TOSWLibMaterial;
  Tex: TOSWTexture;
begin
  Result := False;
  W := 0;
  H := 0;
  if (MatLib = nil) or (MatName = '') then
    Exit;
  LM := MatLib.LibMaterialByName(MatName);
  if (LM = nil) or (LM.Material = nil) then
    Exit;
  Tex := LM.Material.GetTexture;
  if Tex = nil then
    Exit;
  W := OSWGeometry.Round(Tex.FTextureWidth * LM.TextureScale.FCoords[0]);
  H := OSWGeometry.Round(Tex.FTextureHeight * LM.TextureScale.FCoords[1]);
  Result := (W > 0) and (H > 0);
end;

function AddBlankGuiContainer(Parent: TOSWBaseGuiControl; MatLib: TOSWMaterialLibrary;
  const ElemName: AnsiString; HAlign: TOSWHAlign; VAlign: TOSWVAlign;
  PosX, PosY, W, H: Integer): TOSWImageGuiControl;
begin
  Result := TOSWImageGuiControl(Parent.AddNewChild(TOSWImageGuiControl));
  if Result = nil then
    Exit;
  Result.FName := ElemName;
  Result.FInputOptions := [];
  if MatLib <> nil then
  begin
    Result.SetMaterialLibrary(MatLib);
    if MatLib.LibMaterialByName('blank') <> nil then
      Result.SetMaterialName('blank');
  end;
  Result.FHorizontalAlignment := HAlign;
  Result.FVerticalAlignment := VAlign;
  Result.FPositionX := PosX;
  Result.FPositionY := PosY;
  Result.FWidth := W;
  Result.FHeight := H;
  Result.FLogicWidth := W;
  Result.FLogicHeight := H;
  Result.SetVisible(True);
end;

function AddTileScaleImage(Parent: TOSWBaseGuiControl; MatLib: TOSWMaterialLibrary;
  const ElemName, MatName: AnsiString; HAlign: TOSWHAlign; VAlign: TOSWVAlign;
  PosX, PosY, ReqW, ReqH: Integer): TOSWImageGuiControl;
var
  MatW, MatH, FinalW, FinalH: Integer;
  ScaleX, ScaleY: Single;
begin
  Result := nil;
  if (Parent = nil) or (MatLib = nil) or (MatName = '') then
    Exit;
  if not GetGuiMaterialDims(MatLib, MatName, MatW, MatH) then
    Exit;

  FinalW := ReqW;
  FinalH := ReqH;
  ScaleX := 1.0;
  ScaleY := 1.0;

  if FinalW <> 0 then
    ScaleX := FinalW / MatW
  else
    FinalW := MatW;
  if FinalH <> 0 then
    ScaleY := FinalH / MatH
  else
    FinalH := MatH;

  if ScaleX > 1.0 then ScaleX := 1.0;
  if ScaleY > 1.0 then ScaleY := 1.0;
  if FinalW < 0 then ScaleX := -ScaleX;
  if FinalH < 0 then ScaleY := -ScaleY;

  Result := TOSWImageGuiControl(Parent.AddNewChild(TOSWImageGuiControl));
  if Result = nil then
    Exit;
  Result.FName := ElemName;
  Result.FInputOptions := [];
  Result.SetMaterialLibrary(MatLib);
  Result.SetMaterialName(MatName);
  Result.FHorizontalAlignment := HAlign;
  Result.FVerticalAlignment := VAlign;
  Result.FTileScaleX := ScaleX;
  Result.FTileScaleY := ScaleY;
  Result.FPositionX := PosX;
  Result.FPositionY := PosY;
  Result.FWidth := FinalW;
  Result.FHeight := FinalH;
  Result.FLogicWidth := FinalW;
  Result.FLogicHeight := FinalH;
  Result.SetVisible(True);
end;

procedure AddNativeMetalLine(Parent: TOSWBaseGuiControl; MatLib: TOSWMaterialLibrary;
  const Prefix: AnsiString; HAlign: TOSWHAlign; VAlign: TOSWVAlign;
  PosX, PosY, ReqW, ReqH: Integer; LeftTop: Boolean);
var
  TwTop, ThTop, TwLeft, ThLeft, TileCount, I, SegSize: Integer;
begin
  if (Parent = nil) or (MatLib = nil) then
    Exit;
  if not GetGuiMaterialDims(MatLib, 'metalframe.top', TwTop, ThTop) then
    Exit;
  if not GetGuiMaterialDims(MatLib, 'metalframe.left', TwLeft, ThLeft) then
    Exit;

  if ReqW > 0 then
  begin
    TileCount := ReqW div TwTop;
    if (ReqW mod TwTop) > 0 then Inc(TileCount);
    for I := 0 to TileCount - 1 do
    begin
      SegSize := ReqW - I * TwTop;
      if SegSize > TwTop then SegSize := TwTop;
      if LeftTop then
        AddTileScaleImage(Parent, MatLib, Prefix + 't_' + IntToStr(I), 'metalframe.top',
          HAlign, VAlign, PosX + I * TwTop, PosY, SegSize, 0)
      else
        AddTileScaleImage(Parent, MatLib, Prefix + 'b_' + IntToStr(I), 'metalframe.bottom',
          HAlign, VAlign, PosX + I * TwTop, PosY, SegSize, 0);
    end;
  end
  else if ReqH > 0 then
  begin
    TileCount := ReqH div ThLeft;
    if (ReqH mod ThLeft) > 0 then Inc(TileCount);
    for I := 0 to TileCount - 1 do
    begin
      SegSize := ReqH - I * ThLeft;
      if SegSize > ThLeft then SegSize := ThLeft;
      if LeftTop then
        AddTileScaleImage(Parent, MatLib, Prefix + 'l_' + IntToStr(I), 'metalframe.left',
          HAlign, VAlign, PosX, PosY + I * ThLeft, 0, SegSize)
      else
        AddTileScaleImage(Parent, MatLib, Prefix + 'r_' + IntToStr(I), 'metalframe.right',
          HAlign, VAlign, PosX, PosY + I * ThLeft, 0, SegSize);
    end;
  end;
end;

procedure ConfigureNativeButtonFromRef(Btn, RefBtn: TXButton;
  const ElemName, FallbackMatBase: AnsiString; WidthOverride, HeightOverride: Integer);
var
  MatLib: TOSWMaterialLibrary;
begin
  if Btn = nil then
    Exit;

  MatLib := Btn.GetMaterialLibrary;
  if (MatLib = nil) and (RefBtn <> nil) then
    MatLib := RefBtn.GetMaterialLibrary;
  if MatLib <> nil then
    Btn.SetMaterialLibrary(MatLib);

  if RefBtn <> nil then
    Btn.Assign(RefBtn);

  { Fallback material setup if template button had no textures assigned }
  if (Btn.FUp <> nil) and (Btn.FUp.FTextureName = '') and (FallbackMatBase <> '') and
     (MatLib <> nil) and (MatLib.LibMaterialByName(FallbackMatBase + '.normal') <> nil) then
  begin
    Btn.FUp.SetTextureName(FallbackMatBase + '.normal');
    if Btn.FHover <> nil then Btn.FHover.SetTextureName(FallbackMatBase + '.hover');
    if Btn.FDown <> nil then Btn.FDown.SetTextureName(FallbackMatBase + '.pressed');
    if Btn.FDisabled <> nil then Btn.FDisabled.SetTextureName(FallbackMatBase + '.disabled');
    if Btn.FCheckOn <> nil then Btn.FCheckOn.SetTextureName(FallbackMatBase + '.checked');
    Btn.FHoverEnabled := True;
  end;

  { Strip script hooks & tags so Cossacks 3's script engine never chokes on our widgets }
  Btn.FName := ElemName;
  Btn.Tag := 0;
  Btn.FScriptStateIndex := -1;
  Btn.FStringTag := '';
  Btn.FHint := '';
  Btn.FOnPress := nil;
  Btn.FOnRelease := nil;
  Btn.FOnClick := nil;
  Btn.FOnMouseDown := nil;
  Btn.FOnMouseUp := nil;
  Btn.FOnMouseEnter := nil;
  Btn.FOnMouseLeave := nil;
  Btn.FOnFadeIn := nil;
  Btn.FOnFadeOut := nil;
  Btn.FOnFreeze := nil;
  Btn.FInputOptions := [ceMouse];
  Btn.FChecked := False;
  Btn.SetEnable(True);
  Btn.SetVisible(True);

  if WidthOverride > 0 then
  begin
    Btn.FWidth := WidthOverride;
    Btn.FLogicWidth := WidthOverride;
    Btn.FHitMask := nil;
  end;
  if HeightOverride > 0 then
  begin
    Btn.FHeight := HeightOverride;
    Btn.FLogicHeight := HeightOverride;
    Btn.FHitMask := nil;
  end;

  if Btn.FUp <> nil then
    Btn.SetCurrentProperty(Btn.FUp);
end;

procedure EnsureNativeButtonCaption(Btn: TXButton; RefTxt: TOSWBaseGuiTextControl;
  const CaptionUtf8: AnsiString; Lang: TPortUILang);
var
  ChildCtrl: TOSWBaseGuiControl;
  TxtCtrl: TOSWBaseGuiTextControl;
  Locked: Boolean;
  TxtW: Integer;
begin
  if Btn = nil then
    Exit;
  ChildCtrl := Btn.ChildElementByName('txtbtn');
  if (ChildCtrl <> nil) and (ChildCtrl is TOSWBaseGuiTextControl) then
    TxtCtrl := TOSWBaseGuiTextControl(ChildCtrl)
  else
  begin
    Locked := (Btn.Scene <> nil);
    if Locked then Btn.Scene.BeginLock;
    try
      TxtCtrl := TOSWBaseGuiTextControl(Btn.AddNewChild(TOSWBaseGuiTextControl));
      if TxtCtrl <> nil then
      begin
        if RefTxt <> nil then
          TxtCtrl.Assign(RefTxt)
        else
        begin
          TxtCtrl.FColor[0] := 1.0 * 0.9;
          TxtCtrl.FColor[1] := (220.0 / 255.0) * 0.9;
          TxtCtrl.FColor[2] := (170.0 / 255.0) * 0.9;
          TxtCtrl.FColor[3] := 1.0;
        end;
        TxtCtrl.FName := 'txtbtn';
        TxtCtrl.FInputOptions := [];
        TxtCtrl.FHorizontalAlignment := halParentMiddle;
        TxtCtrl.FVerticalAlignment := valParentMiddle;
        TxtCtrl.FPositionX := 0;
        TxtCtrl.FPositionY := 0;
        TxtCtrl.FTextHAlign := halMiddle;
        TxtCtrl.FTextVAlign := valMiddle;
        TxtCtrl.FTextFormatted := False;
        TxtCtrl.SetVisible(True);
      end;
    finally
      if Locked then Btn.Scene.EndLock;
    end;
  end;

  if TxtCtrl <> nil then
  begin
    TxtW := Btn.FWidth - 14;
    if TxtW < 32 then TxtW := Btn.FWidth;
    TxtCtrl.FWidth := TxtW;
    TxtCtrl.FLogicWidth := TxtW;
    TxtCtrl.FHeight := Btn.FHeight;
    TxtCtrl.FLogicHeight := Btn.FHeight;
    SetNativeTextControlCaptionUtf8(TxtCtrl, CaptionUtf8, Lang);
  end;
end;

function CreateOrGetInjectedButton(BaseCtrl: TXBaseControl; Parent: TOSWBaseGuiControl;
  RefBtn: TXButton; RefTxt: TOSWBaseGuiTextControl;
  const ElemName, FallbackMatBase, CaptionUtf8: AnsiString; Lang: TPortUILang;
  WidthOverride, HeightOverride: Integer): TXButton;
var
  Existing: TOSWBaseGuiControl;
  Locked: Boolean;
begin
  Result := nil;
  if (Parent = nil) or (RefBtn = nil) then
    Exit;

  Existing := Parent.ChildElementByName(ElemName);
  if (Existing <> nil) and (Existing is TXButton) then
  begin
    Result := TXButton(Existing);
    if (not GState.LastCaptionValid) or (GState.LastCaptionLang <> Lang) then
      EnsureNativeButtonCaption(Result, RefTxt, CaptionUtf8, Lang);
    Exit;
  end;

  Locked := (Parent.Scene <> nil);
  if Locked then Parent.Scene.BeginLock;
  try
    if (BaseCtrl <> nil) and (BaseCtrl.FButtons <> nil) then
      Result := BaseCtrl.AddNewElementParent('btn.dummy', ElemName, 0, Parent)
    else
      Result := TXButton(Parent.AddNewChild(TXButton));

    if Result <> nil then
      ConfigureNativeButtonFromRef(Result, RefBtn, ElemName, FallbackMatBase,
        WidthOverride, HeightOverride);
  finally
    if Locked then Parent.Scene.EndLock;
  end;

  if Result <> nil then
    EnsureNativeButtonCaption(Result, RefTxt, CaptionUtf8, Lang);
end;

procedure EnsureAndLayoutCol1Buttons(SettingsCtrl, Col1Ctrl: TOSWBaseGuiControl;
  BaseCtrl: TXBaseControl);
var
  RefCtrl, RefTxtCtrl: TOSWBaseGuiControl;
  RefBtn, EngineBtn, ModsBtn: TXButton;
  RefTxt: TOSWBaseGuiTextControl;
  ProfileCtrl, VideoCtrl, SoundCtrl, ControlCtrl, HotkeysCtrl, DefCtrl: TOSWBaseGuiControl;
  Ordered: array[0..7] of TOSWBaseGuiControl;
  HasProfile, HasDefault: Boolean;
  CatCount, TotalCount, I, BtnH, Col1H, TargetY: Integer;
  Plan: TCol1LayoutPlan;
  Lang: TPortUILang;
  MovedAny: Boolean;
begin
  GState.EngineBtnCtrl := nil;
  GState.ModsBtnCtrl := nil;
  GState.NativeTabBtnsInjected := False;
  if (SettingsCtrl = nil) or (Col1Ctrl = nil) then
    Exit;

  ProfileCtrl := FindChildCtrl(Col1Ctrl, 'bprofile');
  VideoCtrl   := FindChildCtrl(Col1Ctrl, 'bvideo');
  SoundCtrl   := FindChildCtrl(Col1Ctrl, 'bsound');
  ControlCtrl := FindChildCtrl(Col1Ctrl, 'bcontrol');
  HotkeysCtrl := FindChildCtrl(Col1Ctrl, 'bhotkeys');
  DefCtrl     := FindChildCtrl(Col1Ctrl, 'bsetdefault');

  RefCtrl := HotkeysCtrl;
  if RefCtrl = nil then RefCtrl := ControlCtrl;
  if RefCtrl = nil then RefCtrl := SoundCtrl;
  if RefCtrl = nil then RefCtrl := VideoCtrl;
  if (RefCtrl = nil) or (not (RefCtrl is TXButton)) then
    Exit;
  RefBtn := TXButton(RefCtrl);

  RefTxtCtrl := FindChildCtrl(RefBtn, 'txtbtn');
  if (RefTxtCtrl <> nil) and (RefTxtCtrl is TOSWBaseGuiTextControl) then
    RefTxt := TOSWBaseGuiTextControl(RefTxtCtrl)
  else
    RefTxt := nil;

  Lang := GetPortUILang;
  EngineBtn := CreateOrGetInjectedButton(BaseCtrl, Col1Ctrl, RefBtn, RefTxt,
    BTN_NAME_ENGINE, 'btn.medium', cTabEngine[Lang], Lang, 0, 0);
  ModsBtn := CreateOrGetInjectedButton(BaseCtrl, Col1Ctrl, RefBtn, RefTxt,
    BTN_NAME_MODS, 'btn.medium', cTabMods[Lang], Lang, 0, 0);

  if (EngineBtn = nil) or (ModsBtn = nil) then
    Exit;

  GState.EngineBtnCtrl := EngineBtn;
  GState.ModsBtnCtrl := ModsBtn;
  GState.NativeTabBtnsInjected := True;

  { Sync checked visual state on our two real native col1 TXButtons }
  EngineBtn.FChecked := (GState.ActiveTab = nstEngine);
  ModsBtn.FChecked   := (GState.ActiveTab = nstMods);
  if (GState.ActiveTab <> nstEngine) and (EngineBtn.FUp <> nil) then
    EngineBtn.SetCurrentProperty(EngineBtn.FUp);
  if (GState.ActiveTab <> nstMods) and (ModsBtn.FUp <> nil) then
    ModsBtn.SetCurrentProperty(ModsBtn.FUp);

  { Build ordered list of visible col1 buttons for clean zero-overlap vertical layout }
  TotalCount := 0;
  HasProfile := (ProfileCtrl <> nil) and ProfileCtrl.FVisible;
  if HasProfile then
  begin
    Ordered[TotalCount] := ProfileCtrl;
    Inc(TotalCount);
  end;

  CatCount := 0;
  if (VideoCtrl <> nil) and VideoCtrl.FVisible then
  begin
    Ordered[TotalCount] := VideoCtrl; Inc(TotalCount); Inc(CatCount);
  end;
  if (SoundCtrl <> nil) and SoundCtrl.FVisible then
  begin
    Ordered[TotalCount] := SoundCtrl; Inc(TotalCount); Inc(CatCount);
  end;
  if (ControlCtrl <> nil) and ControlCtrl.FVisible then
  begin
    Ordered[TotalCount] := ControlCtrl; Inc(TotalCount); Inc(CatCount);
  end;
  if (HotkeysCtrl <> nil) and HotkeysCtrl.FVisible then
  begin
    Ordered[TotalCount] := HotkeysCtrl; Inc(TotalCount); Inc(CatCount);
  end;
  Ordered[TotalCount] := EngineBtn; Inc(TotalCount); Inc(CatCount);
  Ordered[TotalCount] := ModsBtn;   Inc(TotalCount); Inc(CatCount);

  HasDefault := (DefCtrl <> nil) and DefCtrl.FVisible;
  if HasDefault then
  begin
    Ordered[TotalCount] := DefCtrl;
    Inc(TotalCount);
  end;

  BtnH := RefBtn.FHeight;
  if BtnH <= 0 then BtnH := RefBtn.FLogicHeight;
  if BtnH <= 0 then BtnH := 44;

  Col1H := Col1Ctrl.FHeight;
  if Col1H <= 0 then Col1H := Col1Ctrl.FLogicHeight;
  if Col1H <= 0 then Col1H := 499;

  Plan := PlanCol1ButtonLayout(Col1H, BtnH, HasProfile, HasDefault, CatCount);

  MovedAny := False;
  for I := 0 to TotalCount - 1 do
  begin
    TargetY := Plan.YPositions[I];
    if (Ordered[I].FHorizontalAlignment <> RefBtn.FHorizontalAlignment) or
       (Ordered[I].FVerticalAlignment <> valParentTop) or
       (Ordered[I].FPositionX <> RefBtn.FPositionX) or
       (Ordered[I].FPositionY <> TargetY) then
    begin
      Ordered[I].FHorizontalAlignment := RefBtn.FHorizontalAlignment;
      Ordered[I].FVerticalAlignment := valParentTop;
      Ordered[I].FPositionX := RefBtn.FPositionX;
      Ordered[I].FPositionY := TargetY;
      Ordered[I].InvalidateParentPositions;
      MovedAny := True;
    end;
  end;
  if MovedAny then
    Col1Ctrl.InvalidateChildrenPositions;
end;

procedure EnsureNativeWin64Panel(SettingsCtrl, Col2Ctrl, Col3Ctrl: TOSWBaseGuiControl;
  BaseCtrl: TXBaseControl);
var
  Existing: TOSWBaseGuiControl;
  PanelCtrl, BackCtrl, BgCont, LCont, RCont, TCont, BCont, CornersCont, HeadShl: TOSWImageGuiControl;
  HeadTxtCtrl: TOSWBaseGuiTextControl;
  RefMediumCtrl, RefSmallCtrl, RefBtnTxtCtrl, RefHeadTxtCtrl: TOSWBaseGuiControl;
  RefMediumBtn, RefSmallBtn: TXButton;
  RefBtnTxt, RefHeadTxt: TOSWBaseGuiTextControl;
  MatLib: TOSWMaterialLibrary;
  TwBg, ThBg, TwL, ThL, TwR, ThR, TwT, ThT, TwB, ThB: Integer;
  TwCLT, ThCLT, TwCRT, ThCRT, TwCLB, ThCLB, TwCRB, ThCRB: Integer;
  TwHeadL, ThHeadL, TwHeadR, ThHeadR, SkinHeadOffset: Integer;
  PanelCenterX, PanelY, PanelW, PanelH, BackW, BackH, PadTop: Integer;
  SpanLeft, SpanRight, Back2W, BackSetW: Integer;
  TileW, TileH, TmpW, TmpH, I, J, SegW, SegH: Integer;
  TileImg: TOSWImageGuiControl;
  ScaleX, ScaleY: Single;
  Locked: Boolean;
  Lang: TPortUILang;
begin
  GState.Win64PanelCtrl := nil;
  GState.Win64BackCtrl := nil;
  GState.Win64HeadTxtCtrl := nil;
  GState.SaveBtnCtrl := nil;
  GState.DefaultsBtnCtrl := nil;
  GState.ModsSaveBtnCtrl := nil;
  GState.ApplyModsBtnCtrl := nil;
  GState.NativePanelBuilt := False;
  GState.NativeFooterBtnsInjected := False;

  if (SettingsCtrl = nil) or (Col2Ctrl = nil) then
    Exit;

  Lang := GetPortUILang;

  { Locate reference native buttons & text controls for exact style/font cloning }
  RefMediumCtrl := FindChildCtrl(SettingsCtrl, 'bhotkeys');
  if RefMediumCtrl = nil then RefMediumCtrl := FindChildCtrl(SettingsCtrl, 'bvideo');
  if (RefMediumCtrl <> nil) and (RefMediumCtrl is TXButton) then
    RefMediumBtn := TXButton(RefMediumCtrl)
  else
    RefMediumBtn := nil;

  RefSmallCtrl := FindChildCtrl(SettingsCtrl, 'baccept');
  if (RefSmallCtrl <> nil) and (RefSmallCtrl is TXButton) then
    RefSmallBtn := TXButton(RefSmallCtrl)
  else
    RefSmallBtn := RefMediumBtn;

  if RefMediumBtn = nil then
    Exit;

  MatLib := RefMediumBtn.GetMaterialLibrary;
  if MatLib = nil then
    Exit;

  RefBtnTxtCtrl := FindChildCtrl(RefMediumBtn, 'txtbtn');
  if (RefBtnTxtCtrl <> nil) and (RefBtnTxtCtrl is TOSWBaseGuiTextControl) then
    RefBtnTxt := TOSWBaseGuiTextControl(RefBtnTxtCtrl)
  else
    RefBtnTxt := nil;

  RefHeadTxtCtrl := FindChildCtrl(Col2Ctrl, 'thead');
  if (RefHeadTxtCtrl <> nil) and (RefHeadTxtCtrl is TOSWBaseGuiTextControl) then
    RefHeadTxt := TOSWBaseGuiTextControl(RefHeadTxtCtrl)
  else
    RefHeadTxt := RefBtnTxt;

  { Reuse already-injected native dark smoked-leather panel if still attached }
  Existing := SettingsCtrl.ChildElementByName(PANEL_NAME_ROOT);
  if Existing <> nil then
  begin
    GState.Win64PanelCtrl := Existing;
    GState.Win64BackCtrl := FindChildCtrl(Existing, PANEL_NAME_BACK);
    if GState.Win64BackCtrl <> nil then
    begin
      RefHeadTxtCtrl := FindChildCtrl(GState.Win64BackCtrl, PANEL_NAME_HEAD_TXT);
      if (RefHeadTxtCtrl <> nil) and (RefHeadTxtCtrl is TOSWBaseGuiTextControl) then
        GState.Win64HeadTxtCtrl := TOSWBaseGuiTextControl(RefHeadTxtCtrl);
      GState.SaveBtnCtrl := TXButton(FindChildCtrl(GState.Win64BackCtrl, BTN_NAME_SAVE));
      GState.DefaultsBtnCtrl := TXButton(FindChildCtrl(GState.Win64BackCtrl, BTN_NAME_DEFAULTS));
      GState.ModsSaveBtnCtrl := TXButton(FindChildCtrl(GState.Win64BackCtrl, BTN_NAME_MOD_SAVE));
      GState.ApplyModsBtnCtrl := TXButton(FindChildCtrl(GState.Win64BackCtrl, BTN_NAME_APPLY_MODS));
      GState.NativePanelBuilt := True;
      GState.NativeFooterBtnsInjected :=
        (GState.SaveBtnCtrl <> nil) and (GState.DefaultsBtnCtrl <> nil) and
        (GState.ModsSaveBtnCtrl <> nil) and (GState.ApplyModsBtnCtrl <> nil);
    end;
    Exit;
  end;

  { Verify native skin & header materials exist before building native skin window }
  if (not GetGuiMaterialDims(MatLib, 'skin.background', TwBg, ThBg)) or
     (not GetGuiMaterialDims(MatLib, 'skin.left', TwL, ThL)) or
     (not GetGuiMaterialDims(MatLib, 'skin.right', TwR, ThR)) or
     (not GetGuiMaterialDims(MatLib, 'skin.top', TwT, ThT)) or
     (not GetGuiMaterialDims(MatLib, 'skin.bottom', TwB, ThB)) or
     (not GetGuiMaterialDims(MatLib, 'skin.corner_lt', TwCLT, ThCLT)) or
     (not GetGuiMaterialDims(MatLib, 'skin.corner_rt', TwCRT, ThCRT)) or
     (not GetGuiMaterialDims(MatLib, 'skin.corner_lb', TwCLB, ThCLB)) or
     (not GetGuiMaterialDims(MatLib, 'skin.corner_rb', TwCRB, ThCRB)) or
     (not GetGuiMaterialDims(MatLib, 'skin.header.l', TwHeadL, ThHeadL)) or
     (not GetGuiMaterialDims(MatLib, 'skin.header.r', TwHeadR, ThHeadR)) then
    Exit;

  { Compute exact wide span matching col2.backsettings .. col3.back2 (713px centered at +102) }
  PanelW := 713;
  PanelCenterX := 102;
  if (Col3Ctrl <> nil) and Col3Ctrl.FVisible and (Col2Ctrl.FWidth > 200) and (Col3Ctrl.FWidth > 200) then
  begin
    BackSetW := Col2Ctrl.FWidth - 22;
    Back2W := BackSetW;
    SpanLeft := Col2Ctrl.FPositionX - (BackSetW div 2);
    SpanRight := Col3Ctrl.FPositionX + (Back2W div 2);
    if (SpanRight - SpanLeft >= 500) and (SpanRight - SpanLeft <= 820) then
    begin
      PanelW := SpanRight - SpanLeft;
      PanelCenterX := (SpanLeft + SpanRight) div 2;
    end;
  end
  else if (Col2Ctrl.FWidth >= 560) and (Col2Ctrl.FWidth <= 820) then
  begin
    { Hotkeys tab wide col2 already spans both columns }
    PanelW := 713;
    PanelCenterX := 102;
  end;

  PanelY := Col2Ctrl.FPositionY;
  PanelH := Col2Ctrl.FHeight;
  if PanelH < 360 then PanelH := 499;

  SkinHeadOffset := ThHeadL + 5;
  PadTop := 27;
  BackW := PanelW;
  BackH := PanelH - SkinHeadOffset - (PadTop * 2);
  if BackH < 280 then BackH := 280;

  Locked := (SettingsCtrl.Scene <> nil);
  if Locked then SettingsCtrl.Scene.BeginLock;
  try
    { 1. Outer invisible alignment container matching col2/col3 }
    PanelCtrl := AddBlankGuiContainer(SettingsCtrl, MatLib, PANEL_NAME_ROOT,
      halParentMiddle, valParentMiddle, PanelCenterX, PanelY, PanelW, PanelH);
    if PanelCtrl = nil then
      Exit;
    { Start hidden until Engine/Mods tab is actually activated }
    PanelCtrl.SetVisible(GState.ActiveTab <> nstNone);

    { 2. Real native 'skin' dark smoked-leather window container }
    BackCtrl := AddBlankGuiContainer(PanelCtrl, MatLib, PANEL_NAME_BACK,
      halParentMiddle, valParentTop, 0, SkinHeadOffset + PadTop, BackW, BackH);
    if BackCtrl = nil then
      Exit;

    BgCont      := AddBlankGuiContainer(BackCtrl, MatLib, 'bg', halParentLeft, valParentTop, 0, 0, BackW, BackH);
    LCont       := AddBlankGuiContainer(BackCtrl, MatLib, 'l', halParentLeft, valParentTop, 0, 0, BackW, BackH);
    RCont       := AddBlankGuiContainer(BackCtrl, MatLib, 'r', halParentLeft, valParentTop, 0, 0, BackW, BackH);
    TCont       := AddBlankGuiContainer(BackCtrl, MatLib, 't', halParentLeft, valParentTop, 0, 0, BackW, BackH);
    BCont       := AddBlankGuiContainer(BackCtrl, MatLib, 'b', halParentLeft, valParentTop, 0, 0, BackW, BackH);
    CornersCont := AddBlankGuiContainer(BackCtrl, MatLib, 'background', halParentLeft, valParentTop, 0, 0, BackW, BackH);

    { Tile native dark brown smoked-leather 'skin.background' across BackW x BackH }
    TileW := BackW div TwBg;
    if (BackW mod TwBg) > 0 then Inc(TileW);
    TileH := BackH div ThBg;
    if (BackH mod ThBg) > 0 then Inc(TileH);
    for I := 0 to TileW - 1 do
    begin
      SegW := BackW - I * TwBg;
      if SegW > TwBg then SegW := TwBg;
      ScaleX := SegW / TwBg;
      if ScaleX > 1.0 then ScaleX := 1.0;
      for J := 0 to TileH - 1 do
      begin
        SegH := BackH - J * ThBg;
        if SegH > ThBg then SegH := ThBg;
        ScaleY := SegH / ThBg;
        if ScaleY > 1.0 then ScaleY := 1.0;
        TileImg := AddTileScaleImage(BgCont, MatLib, 'bg_' + IntToStr(I) + '_' + IntToStr(J),
          'skin.background', halParentLeft, valParentTop, I * TwBg, J * ThBg, SegW, SegH);
        if TileImg <> nil then
        begin
          TileImg.FTileScaleX := ScaleX;
          TileImg.FTileScaleY := ScaleY;
        end;
      end;
    end;

    { Tile native skin border edges & corners }
    TmpW := BackW - TwCLT - TwCRT;
    TmpH := BackH - ThCLT - ThCRB;
    if TmpH > 0 then
    begin
      TileH := TmpH div ThL;
      if (TmpH mod ThL) > 0 then Inc(TileH);
      for I := 0 to TileH - 1 do
      begin
        SegH := TmpH - I * ThL;
        if SegH > ThL then SegH := ThL;
        AddTileScaleImage(LCont, MatLib, 'l_' + IntToStr(I), 'skin.left',
          halParentLeft, valParentTop, 0, ThCLT + I * ThL, 0, SegH);
        AddTileScaleImage(RCont, MatLib, 'r_' + IntToStr(I), 'skin.right',
          halParentRightWidth, valParentTop, 0, ThCRT + I * ThR, 0, SegH);
      end;
    end;
    if TmpW > 0 then
    begin
      TileW := TmpW div TwT;
      if (TmpW mod TwT) > 0 then Inc(TileW);
      for I := 0 to TileW - 1 do
      begin
        SegW := TmpW - I * TwT;
        if SegW > TwT then SegW := TwT;
        AddTileScaleImage(TCont, MatLib, 't_' + IntToStr(I), 'skin.top',
          halParentLeft, valParentTop, TwCLT + I * TwT, 0, SegW, 0);
        AddTileScaleImage(BCont, MatLib, 'b_' + IntToStr(I), 'skin.bottom',
          halParentLeft, valParentBottomHeight, TwCLB + I * TwT, 0, SegW, 0);
      end;
    end;

    AddTileScaleImage(CornersCont, MatLib, 'clt', 'skin.corner_lt',
      halParentLeft, valParentTop, 0, 0, TwCLT, 0);
    AddTileScaleImage(CornersCont, MatLib, 'clb', 'skin.corner_lb',
      halParentLeft, valParentBottomHeight, 0, 0, TwCLB, 0);
    AddTileScaleImage(CornersCont, MatLib, 'crt', 'skin.corner_rt',
      halParentRightWidth, valParentTop, 0, 0, TwCRT, 0);
    AddTileScaleImage(CornersCont, MatLib, 'crb', 'skin.corner_rb',
      halParentRightWidth, valParentBottomHeight, 0, 0, TwCRB, 0);

    { 3. Real native dark framed header bar ('skin.header.l' + 'skin.header.r' + 'thead') }
    HeadShl := AddTileScaleImage(BackCtrl, MatLib, PANEL_NAME_HEAD, 'skin.header.l',
      halParentLeft, valParentTop, 0, -SkinHeadOffset, BackW, 0);
    if HeadShl <> nil then
    begin
      AddTileScaleImage(HeadShl, MatLib, 'sh_0_shr', 'skin.header.r',
        halParentRight, valParentTop, -TwHeadR, 0, 0, 0);

      HeadTxtCtrl := TOSWBaseGuiTextControl(HeadShl.AddNewChild(TOSWBaseGuiTextControl));
      if HeadTxtCtrl <> nil then
      begin
        if RefHeadTxt <> nil then
          HeadTxtCtrl.Assign(RefHeadTxt)
        else
        begin
          HeadTxtCtrl.FColor[0] := 1.0 * 0.92;
          HeadTxtCtrl.FColor[1] := (220.0 / 255.0) * 0.92;
          HeadTxtCtrl.FColor[2] := (170.0 / 255.0) * 0.92;
          HeadTxtCtrl.FColor[3] := 1.0;
        end;
        HeadTxtCtrl.FName := PANEL_NAME_HEAD_TXT;
        HeadTxtCtrl.FInputOptions := [];
        HeadTxtCtrl.FHorizontalAlignment := halParentLeft;
        HeadTxtCtrl.FVerticalAlignment := valParentMiddle;
        HeadTxtCtrl.FPositionX := 0;
        HeadTxtCtrl.FPositionY := 1;
        HeadTxtCtrl.FWidth := BackW;
        HeadTxtCtrl.FLogicWidth := BackW;
        HeadTxtCtrl.FHeight := ThHeadL;
        HeadTxtCtrl.FLogicHeight := ThHeadL;
        HeadTxtCtrl.FTextHAlign := halMiddle;
        HeadTxtCtrl.FTextVAlign := valMiddle;
        HeadTxtCtrl.FTextFormatted := False;
        HeadTxtCtrl.SetVisible(True);
        SetNativeTextControlCaptionUtf8(HeadTxtCtrl, cEngineHeader[Lang], Lang);
        GState.Win64HeadTxtCtrl := HeadTxtCtrl;
      end;
    end;

    { 4. Real native forged-steel metal frame lines (matching showsettings.inc lines 725-730) }
    AddNativeMetalLine(BackCtrl, MatLib, 'mft_0', halParentLeft, valParentTop, -4, -4, BackW + 8, 0, True);
    AddNativeMetalLine(BackCtrl, MatLib, 'mft_1', halParentLeft, valParentTop, -4, -SkinHeadOffset - 3, BackW + 8, 0, True);
    AddNativeMetalLine(BackCtrl, MatLib, 'mfb_0', halParentLeft, valParentBottom, -4, 1, BackW + 8, 0, True);
    AddNativeMetalLine(BackCtrl, MatLib, 'mfl_0', halParentLeft, valParentTop, -4, -SkinHeadOffset - 2, 0, BackH + SkinHeadOffset + 3, True);
    AddNativeMetalLine(BackCtrl, MatLib, 'mfr_1', halParentRight, valParentTop, 0, -3, 0, BackH + 4, False);
    AddNativeMetalLine(BackCtrl, MatLib, 'mfr_2', halParentRight, valParentTop, 3, -SkinHeadOffset - 3, 0, BackH + SkinHeadOffset + 4, True);

    GState.Win64PanelCtrl := PanelCtrl;
    GState.Win64BackCtrl := BackCtrl;
    GState.NativePanelBuilt := True;
  finally
    if Locked then SettingsCtrl.Scene.EndLock;
  end;

  { 5. Inject REAL native forged-steel footer TXButtons inside BackCtrl }
  if GState.Win64BackCtrl <> nil then
  begin
    { Engine tab: Save & Defaults (generous native btn.medium) }
    GState.SaveBtnCtrl := CreateOrGetInjectedButton(BaseCtrl, GState.Win64BackCtrl,
      RefMediumBtn, RefBtnTxt, BTN_NAME_SAVE, 'btn.medium', C3UILocalizeSave, Lang, 208, 36);
    if GState.SaveBtnCtrl <> nil then
    begin
      GState.SaveBtnCtrl.FHorizontalAlignment := halParentMiddle;
      GState.SaveBtnCtrl.FVerticalAlignment := valParentBottomHeight;
      GState.SaveBtnCtrl.FPositionX := -116;
      GState.SaveBtnCtrl.FPositionY := -10;
      GState.SaveBtnCtrl.InvalidateParentPositions;
    end;

    GState.DefaultsBtnCtrl := CreateOrGetInjectedButton(BaseCtrl, GState.Win64BackCtrl,
      RefMediumBtn, RefBtnTxt, BTN_NAME_DEFAULTS, 'btn.medium', cBtnDefaults[Lang], Lang, 208, 36);
    if GState.DefaultsBtnCtrl <> nil then
    begin
      GState.DefaultsBtnCtrl.FHorizontalAlignment := halParentMiddle;
      GState.DefaultsBtnCtrl.FVerticalAlignment := valParentBottomHeight;
      GState.DefaultsBtnCtrl.FPositionX := 116;
      GState.DefaultsBtnCtrl.FPositionY := -10;
      GState.DefaultsBtnCtrl.InvalidateParentPositions;
    end;

    { Mods tab: Save (btn.small) + wide Apply & Reload Mods (btn.medium, 276px so Russian never cramps!) }
    GState.ApplyModsBtnCtrl := CreateOrGetInjectedButton(BaseCtrl, GState.Win64BackCtrl,
      RefMediumBtn, RefBtnTxt, BTN_NAME_APPLY_MODS, 'btn.medium', cBtnApplyReload[Lang], Lang, 276, 36);
    if GState.ApplyModsBtnCtrl <> nil then
    begin
      GState.ApplyModsBtnCtrl.FHorizontalAlignment := halParentRightWidth;
      GState.ApplyModsBtnCtrl.FVerticalAlignment := valParentBottomHeight;
      GState.ApplyModsBtnCtrl.FPositionX := -14;
      GState.ApplyModsBtnCtrl.FPositionY := -10;
      GState.ApplyModsBtnCtrl.InvalidateParentPositions;
    end;

    GState.ModsSaveBtnCtrl := CreateOrGetInjectedButton(BaseCtrl, GState.Win64BackCtrl,
      RefSmallBtn, RefBtnTxt, BTN_NAME_MOD_SAVE, 'btn.small', C3UILocalizeSave, Lang, 138, 36);
    if GState.ModsSaveBtnCtrl <> nil then
    begin
      GState.ModsSaveBtnCtrl.FHorizontalAlignment := halParentRightWidth;
      GState.ModsSaveBtnCtrl.FVerticalAlignment := valParentBottomHeight;
      GState.ModsSaveBtnCtrl.FPositionX := -300;
      GState.ModsSaveBtnCtrl.FPositionY := -10;
      GState.ModsSaveBtnCtrl.InvalidateParentPositions;
    end;

    GState.NativeFooterBtnsInjected :=
      (GState.SaveBtnCtrl <> nil) and (GState.DefaultsBtnCtrl <> nil) and
      (GState.ModsSaveBtnCtrl <> nil) and (GState.ApplyModsBtnCtrl <> nil);
  end;
end;

function HasActiveFlash: Boolean; forward;

procedure SyncNativePanelStateAndCaptions;
var
  Lang: TPortUILang;
  FlashOn, ShowSaveFlash, ShowReloadFlash, HasPending, LangChanged: Boolean;
  SaveTxt, ApplyTxt: AnsiString;
begin
  Lang := GetPortUILang;
  LangChanged := (not GState.LastCaptionValid) or (GState.LastCaptionLang <> Lang);
  FlashOn := HasActiveFlash;
  ShowSaveFlash := FlashOn and (GState.FlashKind = nfkSaved);
  ShowReloadFlash := FlashOn and (GState.FlashKind = nfkReload);

  if GState.NativePanelBuilt and (GState.Win64PanelCtrl <> nil) then
  begin
    if GState.ActiveTab = nstNone then
    begin
      if GState.Win64PanelCtrl.FVisible then
        GState.Win64PanelCtrl.SetVisible(False);
    end
    else
    begin
      if not GState.Win64PanelCtrl.FVisible then
        GState.Win64PanelCtrl.SetVisible(True);

      { Update native header bar title text }
      if (GState.Win64HeadTxtCtrl <> nil) and (LangChanged or (GState.LastHeaderTab <> GState.ActiveTab)) then
      begin
        if GState.ActiveTab = nstMods then
          SetNativeTextControlCaptionUtf8(GState.Win64HeadTxtCtrl, cModsHeader[Lang], Lang)
        else
          SetNativeTextControlCaptionUtf8(GState.Win64HeadTxtCtrl, cEngineHeader[Lang], Lang);
        GState.LastHeaderTab := GState.ActiveTab;
      end;

      { Toggle Engine vs Mods native footer buttons & update captions/enabled states }
      if GState.NativeFooterBtnsInjected then
      begin
        if GState.SaveBtnCtrl.FVisible <> (GState.ActiveTab = nstEngine) then
          GState.SaveBtnCtrl.SetVisible(GState.ActiveTab = nstEngine);
        if GState.DefaultsBtnCtrl.FVisible <> (GState.ActiveTab = nstEngine) then
          GState.DefaultsBtnCtrl.SetVisible(GState.ActiveTab = nstEngine);
        if GState.ModsSaveBtnCtrl.FVisible <> (GState.ActiveTab = nstMods) then
          GState.ModsSaveBtnCtrl.SetVisible(GState.ActiveTab = nstMods);
        if GState.ApplyModsBtnCtrl.FVisible <> (GState.ActiveTab = nstMods) then
          GState.ApplyModsBtnCtrl.SetVisible(GState.ActiveTab = nstMods);

        if LangChanged or (GState.LastFlashSaveShown <> ShowSaveFlash) then
        begin
          if ShowSaveFlash then SaveTxt := GState.FlashText else SaveTxt := C3UILocalizeSave;
          EnsureNativeButtonCaption(GState.SaveBtnCtrl, nil, SaveTxt, Lang);
          EnsureNativeButtonCaption(GState.ModsSaveBtnCtrl, nil, SaveTxt, Lang);
          GState.LastFlashSaveShown := ShowSaveFlash;
        end;
        if LangChanged then
          EnsureNativeButtonCaption(GState.DefaultsBtnCtrl, nil, cBtnDefaults[Lang], Lang);

        if GState.ActiveTab = nstMods then
        begin
          HasPending := LiveModHasPendingChanges;
          GState.ApplyModsBtnCtrl.SetEnable(HasPending or ShowReloadFlash);
          if GState.ApplyModsBtnCtrl.ChildElementByName('txtbtn') <> nil then
          begin
            if HasPending or ShowReloadFlash then
              GState.ApplyModsBtnCtrl.ChildElementByName('txtbtn').SetUserBlend(1.0)
            else
              GState.ApplyModsBtnCtrl.ChildElementByName('txtbtn').SetUserBlend(0.48);
          end;
          if LangChanged or (GState.LastFlashReloadShown <> ShowReloadFlash) then
          begin
            if ShowReloadFlash then ApplyTxt := GState.FlashText else ApplyTxt := cBtnApplyReload[Lang];
            EnsureNativeButtonCaption(GState.ApplyModsBtnCtrl, nil, ApplyTxt, Lang);
            GState.LastFlashReloadShown := ShowReloadFlash;
          end;
        end;
      end;
    end;
  end;

  if LangChanged then
  begin
    GState.LastCaptionLang := Lang;
    GState.LastCaptionValid := True;
  end;
end;

{ ============================================================================
  Native Tab Switching & Column Visibility Management
  ============================================================================ }

procedure UncheckNativeTabButtons(Col1OrSettings: TOSWBaseGuiControl);
const
  cNames: array[0..5] of AnsiString = (
    'bprofile', 'bvideo', 'bsound', 'bcontrol', 'bhotkeys', 'bbetter'
  );
var
  I: Integer;
  Ctrl: TOSWBaseGuiControl;
  Btn: TXButton;
begin
  if Col1OrSettings = nil then
    Exit;
  for I := 0 to High(cNames) do
  begin
    Ctrl := FindChildCtrl(Col1OrSettings, cNames[I]);
    if (Ctrl <> nil) and (Ctrl is TXButton) then
    begin
      Btn := TXButton(Ctrl);
      if Btn.FChecked then
      begin
        Btn.FChecked := False;
        if Btn.FUp <> nil then
          Btn.SetCurrentProperty(Btn.FUp);
      end;
    end;
  end;
end;

function AnyNativeTabButtonChecked(Col1OrSettings: TOSWBaseGuiControl): Boolean;
const
  cNames: array[0..4] of AnsiString = (
    'bvideo', 'bsound', 'bcontrol', 'bhotkeys', 'bbetter'
  );
var
  I: Integer;
  Ctrl: TOSWBaseGuiControl;
begin
  Result := False;
  if Col1OrSettings = nil then
    Exit;
  for I := 0 to High(cNames) do
  begin
    Ctrl := FindChildCtrl(Col1OrSettings, cNames[I]);
    if (Ctrl <> nil) and (Ctrl is TXButton) and TXButton(Ctrl).FChecked then
    begin
      Result := True;
      Exit;
    end;
  end;
end;

procedure HideNativeColumnsNow(SettingsCtrl: TOSWBaseGuiControl);
var
  Col1Ctrl, Col2Ctrl, Col3Ctrl: TOSWBaseGuiControl;
begin
  if SettingsCtrl = nil then
    Exit;
  Col1Ctrl := FindChildCtrl(SettingsCtrl, 'col1');
  Col2Ctrl := FindChildCtrl(SettingsCtrl, 'col2');
  Col3Ctrl := FindChildCtrl(SettingsCtrl, 'col3');

  if not GState.ColsHiddenByUs then
  begin
    GState.SavedCol2Visible := (Col2Ctrl = nil) or Col2Ctrl.FVisible;
    GState.SavedCol3Visible := (Col3Ctrl <> nil) and Col3Ctrl.FVisible;
    GState.ColsHiddenByUs := True;
  end;

  if (Col2Ctrl <> nil) and Col2Ctrl.FVisible then
    Col2Ctrl.SetVisible(False);
  if (Col3Ctrl <> nil) and Col3Ctrl.FVisible then
    Col3Ctrl.SetVisible(False);

  if Col1Ctrl <> nil then
    UncheckNativeTabButtons(Col1Ctrl)
  else
    UncheckNativeTabButtons(SettingsCtrl);

  if GState.EngineBtnCtrl <> nil then
    GState.EngineBtnCtrl.FChecked := (GState.ActiveTab = nstEngine);
  if GState.ModsBtnCtrl <> nil then
    GState.ModsBtnCtrl.FChecked := (GState.ActiveTab = nstMods);

  SyncNativePanelStateAndCaptions;

  GState.PendingHideCols := False;
  GState.PendingRestoreCols := False;
end;

procedure RestoreNativeColumnsNow(SettingsCtrl: TOSWBaseGuiControl);
var
  Col2Ctrl, Col3Ctrl: TOSWBaseGuiControl;
begin
  if GState.EngineBtnCtrl <> nil then
  begin
    GState.EngineBtnCtrl.FChecked := False;
    if GState.EngineBtnCtrl.FUp <> nil then
      GState.EngineBtnCtrl.SetCurrentProperty(GState.EngineBtnCtrl.FUp);
  end;
  if GState.ModsBtnCtrl <> nil then
  begin
    GState.ModsBtnCtrl.FChecked := False;
    if GState.ModsBtnCtrl.FUp <> nil then
      GState.ModsBtnCtrl.SetCurrentProperty(GState.ModsBtnCtrl.FUp);
  end;
  if (GState.Win64PanelCtrl <> nil) and GState.Win64PanelCtrl.FVisible then
    GState.Win64PanelCtrl.SetVisible(False);

  if (SettingsCtrl <> nil) and GState.ColsHiddenByUs then
  begin
    Col2Ctrl := FindChildCtrl(SettingsCtrl, 'col2');
    Col3Ctrl := FindChildCtrl(SettingsCtrl, 'col3');
    if Col2Ctrl <> nil then
      Col2Ctrl.SetVisible(GState.SavedCol2Visible);
    if Col3Ctrl <> nil then
      Col3Ctrl.SetVisible(GState.SavedCol3Visible);
  end;
  GState.ColsHiddenByUs := False;
  GState.PendingHideCols := False;
  GState.PendingRestoreCols := False;
end;

procedure ActivateNativeTab(Tab: TNativeSettingsTab);
var
  SettingsCtrl: TOSWBaseGuiControl;
begin
  if Tab = nstNone then
  begin
    GState.ActiveTab := nstNone;
    GState.LayoutValid := False;
    if GState.ColsHiddenByUs or (GState.Win64PanelCtrl <> nil) then
    begin
      SettingsCtrl := FindSettingsRoot(GState.LastGuiRoot, False);
      if SettingsCtrl <> nil then
        RestoreNativeColumnsNow(SettingsCtrl)
      else
        GState.PendingRestoreCols := True;
    end;
    Exit;
  end;

  GState.ActiveTab := Tab;
  GState.LayoutValid := False;
  if Tab = nstMods then
  begin
    BuiltinModsSyncFromSettings;
    LiveModRefreshList;
  end;

  if IsNativeSettingsDocked then
  begin
    SettingsCtrl := FindSettingsRoot(GState.LastGuiRoot, True);
    if SettingsCtrl <> nil then
      HideNativeColumnsNow(SettingsCtrl)
    else
      GState.PendingHideCols := True;
  end;
end;

{ ============================================================================
  Settings Row Logic & Actions
  ============================================================================ }

function IsRowToggle(RowIdx: Integer): Boolean;
begin
  case RowIdx of
    NSI_ROW_BORDERLESS,
    NSI_ROW_FAST_UNIT_RESPONSE,
    NSI_ROW_AUTO_SNAPSHOTS,
    NSI_ROW_REPLAY_BAR,
    NSI_ROW_JIT64,
    NSI_ROW_VSYNC,
    NSI_ROW_RESIDENT_ASSETS,
    NSI_ROW_FAST_SHADOWS,
    NSI_ROW_FRAME_TIME_HUD:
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
    NSI_ROW_RESIDENT_ASSETS:    Result := S.KeepAssetsResidentWin64;
    NSI_ROW_FAST_SHADOWS:       Result := (S.ShadowUpdateInterval >= 2);
    NSI_ROW_FRAME_TIME_HUD:     Result := S.ShowFrameTimeBreakdown;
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

    NSI_ROW_RESIDENT_ASSETS:
      S^.KeepAssetsResidentWin64 := not S^.KeepAssetsResidentWin64;

    NSI_ROW_FAST_SHADOWS:
      begin
        if S^.ShadowUpdateInterval >= 2 then
          S^.ShadowUpdateInterval := 1
        else
          S^.ShadowUpdateInterval := 2;
      end;

    NSI_ROW_FRAME_TIME_HUD:
      S^.ShowFrameTimeBreakdown := not S^.ShowFrameTimeBreakdown;
  else
    Exit;
  end;

  BuiltinModsSyncFromSettings;
  SyncOverlayFromPortSettings;
  if Assigned(GState.OnChanged) then
    GState.OnChanged();
end;

procedure TriggerSaveSettings;
begin
  BuiltinModsSyncToSettings;
  SavePortSettings;
  SyncOverlayFromPortSettings;
  if Assigned(GState.OnSaved) then
    GState.OnSaved()
  else if Assigned(GState.OnChanged) then
    GState.OnChanged();
  TriggerFlash(nfkSaved, cFlashSaved[GetPortUILang], 2200);
  SyncNativePanelStateAndCaptions;
end;

procedure TriggerResetDefaults;
var
  S: PPortSettings;
begin
  S := GetPortSettings;
  if S = nil then
    Exit;
  S^ := DefaultPortSettings;
  BuiltinModsSyncFromSettings;
  SyncOverlayFromPortSettings;
  if Assigned(GState.OnChanged) then
    GState.OnChanged();
  TriggerFlash(nfkReset, cFlashReset[GetPortUILang], 1800);
end;

procedure TriggerApplyAndReloadMods;
begin
  if not LiveModHasPendingChanges then
    Exit;
  BuiltinModsSyncToSettings;
  SavePortSettings;
  LiveModRequestReload;
  if Assigned(GState.OnSaved) then
    GState.OnSaved()
  else if Assigned(GState.OnChanged) then
    GState.OnChanged();
  TriggerFlash(nfkReload, cFlashReloading[GetPortUILang], 2600);
  SyncNativePanelStateAndCaptions;
end;

procedure ClampModScrollOffset;
var
  TotalMods, MaxOff: Integer;
begin
  TotalMods := LiveModCount;
  if GState.WorkshopRowCount <= 0 then
    MaxOff := 0
  else
    MaxOff := TotalMods - GState.WorkshopRowCount;
  if MaxOff < 0 then
    MaxOff := 0;
  if GState.ModScrollOffset > MaxOff then
    GState.ModScrollOffset := MaxOff;
  if GState.ModScrollOffset < 0 then
    GState.ModScrollOffset := 0;
end;

{ ============================================================================
  Screen-Space Layout Computation (Aligned to Real Native Widgets)
  ============================================================================ }

procedure EnsurePanelLayout(ViewportW, ViewportH: Integer);
var
  PX, PY, PW, PH: Single;
  ColW, ColGap, LeftX, RightX, BodyTop, FooterTop, RowH, RowStride, RowY, CtrlW: Single;
  TabW, TabH, TabGap, TabX, TabY: Single;
  BtnW, BtnY, SaveW, ApplyW: Single;
  ModCellW, ModCellH, ModCellGapX, ModCellGapY, ModGridY: Single;
  BuiltRows, I, RIdx, ColIdx, RowInCol, ListVis: Integer;
  UnionL, UnionT, UnionR, UnionB: Integer;
  HasUnion, UsingNativeBack: Boolean;
  BtnB: TRect;
begin
  if (ViewportW <= 0) or (ViewportH <= 0) then
    Exit;

  GState.ViewportW := ViewportW;
  GState.ViewportH := ViewportH;
  UsingNativeBack := False;

  if IsNativeSettingsDocked then
  begin
    { Refresh live engine FRenderBounds immediately so even frame 1 has zero flash }
    if GState.NativeTabBtnsInjected then
    begin
      if GState.EngineBtnCtrl <> nil then
      begin
        BtnB := ComputeControlScreenBounds(GState.EngineBtnCtrl);
        if IsValidBounds(BtnB, 40, 16) then
        begin
          GState.EngineBtnBounds := BtnB;
          GState.HasEngineBtnBounds := True;
        end;
      end;
      if GState.ModsBtnCtrl <> nil then
      begin
        BtnB := ComputeControlScreenBounds(GState.ModsBtnCtrl);
        if IsValidBounds(BtnB, 40, 16) then
        begin
          GState.ModsBtnBounds := BtnB;
          GState.HasModsBtnBounds := True;
        end;
      end;
    end;
    if GState.NativePanelBuilt and (GState.Win64BackCtrl <> nil) and
       (GState.Win64PanelCtrl <> nil) and GState.Win64PanelCtrl.FVisible then
    begin
      BtnB := ComputeControlScreenBounds(GState.Win64BackCtrl);
      if IsValidBounds(BtnB, 240, 180) then
      begin
        GState.Win64BackBounds := BtnB;
        GState.HasWin64Back := True;
      end;
    end;

    { 1. Exact screen hit rects for our real native col1 TXButtons ('bwin64engine' & 'bwin64mods') }
    if GState.NativeTabBtnsInjected and GState.HasEngineBtnBounds and GState.HasModsBtnBounds and
       IsValidBounds(GState.EngineBtnBounds, 40, 16) and
       IsValidBounds(GState.ModsBtnBounds, 40, 16) then
    begin
      GState.EngineTabRect := MakeOverlayRect(
        GState.EngineBtnBounds.Left,
        GState.EngineBtnBounds.Top,
        GState.EngineBtnBounds.Right - GState.EngineBtnBounds.Left,
        GState.EngineBtnBounds.Bottom - GState.EngineBtnBounds.Top);
      GState.ModsTabRect := MakeOverlayRect(
        GState.ModsBtnBounds.Left,
        GState.ModsBtnBounds.Top,
        GState.ModsBtnBounds.Right - GState.ModsBtnBounds.Left,
        GState.ModsBtnBounds.Bottom - GState.ModsBtnBounds.Top);
    end
    else if GState.HasHotkeys and IsValidBounds(GState.HotkeysBounds, 40, 16) then
    begin
      TabX := GState.HotkeysBounds.Left;
      TabW := GState.HotkeysBounds.Right - GState.HotkeysBounds.Left;
      TabH := GState.HotkeysBounds.Bottom - GState.HotkeysBounds.Top;
      if GState.TabSpacingY > 0 then
        TabGap := GState.TabSpacingY
      else
        TabGap := 7.0;
      TabY := GState.HotkeysBounds.Bottom + TabGap;
      GState.EngineTabRect := MakeOverlayRect(TabX, TabY, TabW, TabH);
      GState.ModsTabRect   := MakeOverlayRect(TabX, TabY + TabH + TabGap, TabW, TabH);
    end
    else if GState.HasCol1 and IsValidBounds(GState.Col1Bounds, 80, 120) then
    begin
      TabW := (GState.Col1Bounds.Right - GState.Col1Bounds.Left) - 48.0;
      if TabW < 120.0 then TabW := 120.0;
      TabH := 38.0;
      TabGap := 7.0;
      TabX := GState.Col1Bounds.Left + ((GState.Col1Bounds.Right - GState.Col1Bounds.Left) - TabW) * 0.5;
      TabY := GState.Col1Bounds.Top + (GState.Col1Bounds.Bottom - GState.Col1Bounds.Top) * 0.56;
      GState.EngineTabRect := MakeOverlayRect(TabX, TabY, TabW, TabH);
      GState.ModsTabRect   := MakeOverlayRect(TabX, TabY + TabH + TabGap, TabW, TabH);
    end
    else
    begin
      TabW := 180.0;
      TabH := 38.0;
      TabGap := 7.0;
      TabX := GState.MainBounds.Left + 40.0;
      TabY := GState.MainBounds.Top + 280.0;
      GState.EngineTabRect := MakeOverlayRect(TabX, TabY, TabW, TabH);
      GState.ModsTabRect   := MakeOverlayRect(TabX, TabY + TabH + TabGap, TabW, TabH);
    end;

    { 2. Content page rect: align directly onto our real native dark smoked-leather 'backwin64'! }
    if GState.NativePanelBuilt and GState.HasWin64Back and
       IsValidBounds(GState.Win64BackBounds, 240, 180) then
    begin
      PX := GState.Win64BackBounds.Left;
      PY := GState.Win64BackBounds.Top;
      PW := GState.Win64BackBounds.Right - GState.Win64BackBounds.Left;
      PH := GState.Win64BackBounds.Bottom - GState.Win64BackBounds.Top;
      UsingNativeBack := True;
      GState.PanelRect  := MakeOverlayRect(PX, PY, PW, PH);
      { Real native 'sh_0' header sits above backwin64 -> no duplicate GL header bar! }
      GState.HeaderRect := MakeOverlayRect(PX, PY, PW, 0.0);
      GState.CloseRect  := MakeOverlayRect(0, 0, 0, 0);
    end
    else
    begin
      { Fallback when native panel bounds are not yet computed (e.g. headless self-test) }
      HasUnion := False;
      UnionL := 0; UnionT := 0; UnionR := 0; UnionB := 0;
      if GState.HasCol2 and IsValidBounds(GState.Col2Bounds, 80, 120) then
      begin
        UnionL := GState.Col2Bounds.Left;
        UnionT := GState.Col2Bounds.Top;
        UnionR := GState.Col2Bounds.Right;
        UnionB := GState.Col2Bounds.Bottom;
        HasUnion := True;
      end;
      if GState.HasCol3 and IsValidBounds(GState.Col3Bounds, 80, 120) then
      begin
        if not HasUnion then
        begin
          UnionL := GState.Col3Bounds.Left;
          UnionT := GState.Col3Bounds.Top;
          UnionR := GState.Col3Bounds.Right;
          UnionB := GState.Col3Bounds.Bottom;
          HasUnion := True;
        end
        else
        begin
          if GState.Col3Bounds.Left < UnionL then UnionL := GState.Col3Bounds.Left;
          if GState.Col3Bounds.Top < UnionT then UnionT := GState.Col3Bounds.Top;
          if GState.Col3Bounds.Right > UnionR then UnionR := GState.Col3Bounds.Right;
          if GState.Col3Bounds.Bottom > UnionB then UnionB := GState.Col3Bounds.Bottom;
        end;
      end;

      if HasUnion then
      begin
        PX := UnionL + 6.0;
        PY := UnionT + 8.0;
        PW := (UnionR - UnionL) - 12.0;
        PH := (UnionB - UnionT) - 14.0;
      end
      else if IsValidBounds(GState.MainBounds, 320, 240) then
      begin
        if GState.HasCol1 and (GState.Col1Bounds.Right > GState.MainBounds.Left) then
          PX := GState.Col1Bounds.Right + 10.0
        else
          PX := GState.MainBounds.Left + (GState.MainBounds.Right - GState.MainBounds.Left) * 0.34;
        PY := GState.MainBounds.Top + 18.0;
        PW := GState.MainBounds.Right - PX - 16.0;
        PH := (GState.MainBounds.Bottom - GState.MainBounds.Top) - 78.0;
      end
      else
      begin
        PW := MODAL_WIDTH;
        PH := MODAL_HEIGHT;
        PX := Int((ViewportW - PW) * 0.5);
        PY := Int((ViewportH - PH) * 0.5);
      end;

      if IsValidBounds(GState.MainBounds, 320, 240) then
      begin
        if GState.HasCol1 and (PX < GState.Col1Bounds.Right + 4.0) then
        begin
          PW := (PX + PW) - (GState.Col1Bounds.Right + 4.0);
          PX := GState.Col1Bounds.Right + 4.0;
        end;
        if PX < GState.MainBounds.Left + 8.0 then PX := GState.MainBounds.Left + 8.0;
        if PY < GState.MainBounds.Top + 8.0 then PY := GState.MainBounds.Top + 8.0;
        if PX + PW > GState.MainBounds.Right - 8.0 then
          PW := (GState.MainBounds.Right - 8.0) - PX;
        if GState.HasAccept and (GState.AcceptBounds.Top > PY + 180.0) and
           (PY + PH > GState.AcceptBounds.Top - 8.0) then
          PH := (GState.AcceptBounds.Top - 8.0) - PY
        else if PY + PH > GState.MainBounds.Bottom - 8.0 then
          PH := (GState.MainBounds.Bottom - 8.0) - PY;
      end;

      if PW < 280.0 then PW := 280.0;
      if PH < 260.0 then PH := 260.0;
      GState.PanelRect  := MakeOverlayRect(PX, PY, PW, PH);
      GState.HeaderRect := MakeOverlayRect(PX + 4.0, PY + 4.0, PW - 8.0, HEADER_HEIGHT);
      GState.CloseRect  := MakeOverlayRect(0, 0, 0, 0);
    end;
  end
  else
  begin
    { Standalone F10 modal: centered dark smoked-leather window with Engine | Mods tabs }
    PW := MODAL_WIDTH;
    if ViewportW - 24.0 < PW then PW := ViewportW - 24.0;
    PH := MODAL_HEIGHT;
    if ViewportH - 24.0 < PH then PH := ViewportH - 24.0;
    PX := Int((ViewportW - PW) * 0.5);
    PY := Int((ViewportH - PH) * 0.5);
    if PX < 10.0 then PX := 10.0;
    if PY < 10.0 then PY := 10.0;

    GState.PanelRect  := MakeOverlayRect(PX, PY, PW, PH);
    GState.HeaderRect := MakeOverlayRect(PX + 4.0, PY + 4.0, PW - 8.0, HEADER_HEIGHT + 4.0);
    GState.CloseRect  := MakeOverlayRect(PX + PW - 34.0, PY + 10.0, 26.0, 26.0);

    TabW := 136.0;
    TabH := 26.0;
    GState.EngineTabRect := MakeOverlayRect(PX + 14.0, PY + 10.0, TabW, TabH);
    GState.ModsTabRect   := MakeOverlayRect(PX + 14.0 + TabW + 8.0, PY + 10.0, TabW, TabH);
  end;

  { 3. Engine Tab Layout (2 clean columns directly on dark smoked-leather surface) }
  if UsingNativeBack then
  begin
    BodyTop := PY + 14.0;
    FooterTop := PY + PH - 56.0;
  end
  else
  begin
    BodyTop := GState.HeaderRect.Y + GState.HeaderRect.H + 10.0;
    FooterTop := PY + PH - 50.0;
  end;
  GState.UseTwoCols := (PW >= 500.0);

  if GState.UseTwoCols then
  begin
    ColGap := 20.0;
    ColW := Int((PW - 32.0 - ColGap) * 0.5);
    LeftX := PX + 16.0;
    RightX := LeftX + ColW + ColGap;

    GState.LeftSubHdrRect  := MakeOverlayRect(LeftX, BodyTop, ColW, SUBHEADER_HEIGHT);
    GState.RightSubHdrRect := MakeOverlayRect(RightX, BodyTop, ColW, SUBHEADER_HEIGHT);

    RowStride := Int((FooterTop - 12.0 - (BodyTop + SUBHEADER_HEIGHT + 6.0)) / 7.0);
    if RowStride > 40.0 then RowStride := 40.0;
    if RowStride < 26.0 then RowStride := 26.0;
    RowH := RowStride - 2.0;

    for I := 0 to High(cLeftColRows) do
    begin
      RIdx := cLeftColRows[I];
      RowY := BodyTop + SUBHEADER_HEIGHT + 6.0 + I * RowStride;
      GState.RowRects[RIdx] := MakeOverlayRect(LeftX, RowY, ColW, RowH);
      if IsRowToggle(RIdx) then CtrlW := TOGGLE_WIDTH else CtrlW := SELECTOR_WIDTH;
      if CtrlW > ColW * 0.48 then CtrlW := Int(ColW * 0.48);
      GState.CtrlRects[RIdx] := MakeOverlayRect(
        LeftX + ColW - CtrlW - 4.0,
        RowY + (RowH - CTRL_HEIGHT) * 0.5,
        CtrlW, CTRL_HEIGHT);
    end;

    for I := 0 to High(cRightColRows) do
    begin
      RIdx := cRightColRows[I];
      RowY := BodyTop + SUBHEADER_HEIGHT + 6.0 + I * RowStride;
      GState.RowRects[RIdx] := MakeOverlayRect(RightX, RowY, ColW, RowH);
      if IsRowToggle(RIdx) then CtrlW := TOGGLE_WIDTH else CtrlW := SELECTOR_WIDTH;
      if CtrlW > ColW * 0.48 then CtrlW := Int(ColW * 0.48);
      GState.CtrlRects[RIdx] := MakeOverlayRect(
        RightX + ColW - CtrlW - 4.0,
        RowY + (RowH - CTRL_HEIGHT) * 0.5,
        CtrlW, CTRL_HEIGHT);
    end;
  end
  else
  begin
    GState.LeftSubHdrRect  := MakeOverlayRect(0, 0, 0, 0);
    GState.RightSubHdrRect := MakeOverlayRect(0, 0, 0, 0);
    RowStride := Int((FooterTop - 10.0 - BodyTop) / NSI_ROW_COUNT);
    if RowStride < 22.0 then RowStride := 22.0;
    RowH := RowStride - 1.0;
    for I := 0 to NSI_ROW_COUNT - 1 do
    begin
      RowY := BodyTop + I * RowStride;
      GState.RowRects[I] := MakeOverlayRect(PX + 12.0, RowY, PW - 24.0, RowH);
      if IsRowToggle(I) then CtrlW := TOGGLE_WIDTH else CtrlW := SELECTOR_WIDTH;
      GState.CtrlRects[I] := MakeOverlayRect(
        PX + PW - 16.0 - CtrlW,
        RowY + (RowH - 20.0) * 0.5,
        CtrlW, 20.0);
    end;
  end;

  { Engine bottom buttons: use exact real native TXButton bounds when docked, else centered fallback }
  BtnW := 196.0;
  if (PW - 48.0) * 0.5 < BtnW then
    BtnW := Int((PW - 48.0) * 0.5);
  BtnY := FooterTop + 6.0;
  GState.SaveBtnRect     := MakeOverlayRect(PX + Int(PW * 0.5) - BtnW - 10.0, BtnY, BtnW, 34.0);
  GState.DefaultsBtnRect := MakeOverlayRect(PX + Int(PW * 0.5) + 10.0, BtnY, BtnW, 34.0);

  if IsNativeSettingsDocked and GState.NativeFooterBtnsInjected then
  begin
    if GState.SaveBtnCtrl <> nil then
    begin
      BtnB := ComputeControlScreenBounds(GState.SaveBtnCtrl);
      if IsValidBounds(BtnB, 40, 16) then
        GState.SaveBtnRect := MakeOverlayRect(BtnB.Left, BtnB.Top, BtnB.Right - BtnB.Left, BtnB.Bottom - BtnB.Top);
    end;
    if GState.DefaultsBtnCtrl <> nil then
    begin
      BtnB := ComputeControlScreenBounds(GState.DefaultsBtnCtrl);
      if IsValidBounds(BtnB, 40, 16) then
        GState.DefaultsBtnRect := MakeOverlayRect(BtnB.Left, BtnB.Top, BtnB.Right - BtnB.Left, BtnB.Bottom - BtnB.Top);
    end;
  end;

  { 4. Mods Tab Layout (Section 1: Built-in Engine Mods, Section 2: Game & Workshop Mods) }
  GState.BuiltinHdrRect := MakeOverlayRect(PX + 16.0, BodyTop, PW - 32.0, SUBHEADER_HEIGHT);
  GState.BuiltinCount := BuiltinModCount;
  if GState.BuiltinCount > MAX_BUILTIN_MODS then
    GState.BuiltinCount := MAX_BUILTIN_MODS;
  if GState.BuiltinCount < 0 then
    GState.BuiltinCount := 0;

  ModGridY := BodyTop + SUBHEADER_HEIGHT + 5.0;
  ModCellH := 27.0;
  ModCellGapX := 16.0;
  ModCellGapY := 3.0;
  if PW >= 500.0 then
  begin
    BuiltRows := (GState.BuiltinCount + 1) div 2;
    ModCellW := Int((PW - 32.0 - ModCellGapX) * 0.5);
    for I := 0 to GState.BuiltinCount - 1 do
    begin
      ColIdx := I mod 2;
      RowInCol := I div 2;
      GState.BuiltinRects[I] := MakeOverlayRect(
        PX + 16.0 + ColIdx * (ModCellW + ModCellGapX),
        ModGridY + RowInCol * (ModCellH + ModCellGapY),
        ModCellW, ModCellH);
    end;
  end
  else
  begin
    BuiltRows := GState.BuiltinCount;
    ModCellW := PW - 32.0;
    for I := 0 to GState.BuiltinCount - 1 do
      GState.BuiltinRects[I] := MakeOverlayRect(
        PX + 16.0, ModGridY + I * (ModCellH + 2.0), ModCellW, ModCellH);
  end;

  { Section 2: Game & Steam Workshop Mods }
  GState.WorkshopHdrRect := MakeOverlayRect(
    PX + 16.0,
    ModGridY + BuiltRows * (ModCellH + ModCellGapY) + 10.0,
    PW - 32.0, SUBHEADER_HEIGHT);

  GState.WorkshopListRect := MakeOverlayRect(
    PX + 16.0,
    GState.WorkshopHdrRect.Y + GState.WorkshopHdrRect.H + 5.0,
    PW - 32.0,
    (FooterTop - 10.0) - (GState.WorkshopHdrRect.Y + GState.WorkshopHdrRect.H + 5.0));
  if GState.WorkshopListRect.H < 64.0 then
    GState.WorkshopListRect.H := 64.0;

  { Scrollbar on right side of Workshop list }
  GState.ScrollUpRect := MakeOverlayRect(
    GState.WorkshopListRect.X + GState.WorkshopListRect.W - SCROLLBAR_WIDTH - 2.0,
    GState.WorkshopListRect.Y + 2.0,
    SCROLLBAR_WIDTH, 20.0);
  GState.ScrollDownRect := MakeOverlayRect(
    GState.ScrollUpRect.X,
    GState.WorkshopListRect.Y + GState.WorkshopListRect.H - 22.0,
    SCROLLBAR_WIDTH, 20.0);
  GState.ScrollTrackRect := MakeOverlayRect(
    GState.ScrollUpRect.X,
    GState.ScrollUpRect.Y + GState.ScrollUpRect.H + 2.0,
    SCROLLBAR_WIDTH,
    (GState.ScrollDownRect.Y - 2.0) - (GState.ScrollUpRect.Y + GState.ScrollUpRect.H + 2.0));

  ListVis := Trunc((GState.WorkshopListRect.H - 6.0) / MOD_ROW_HEIGHT);
  if ListVis < 1 then ListVis := 1;
  if ListVis > MAX_VISIBLE_MOD_ROWS then ListVis := MAX_VISIBLE_MOD_ROWS;
  GState.WorkshopRowCount := ListVis;
  for I := 0 to ListVis - 1 do
    GState.WorkshopRowRects[I] := MakeOverlayRect(
      GState.WorkshopListRect.X + 4.0,
      GState.WorkshopListRect.Y + 3.0 + I * MOD_ROW_HEIGHT,
      GState.WorkshopListRect.W - SCROLLBAR_WIDTH - 10.0,
      MOD_ROW_HEIGHT - 2.0);

  ClampModScrollOffset;

  { Mods tab footer: live status on left, Save + generous Apply & Reload Mods on right }
  ApplyW := 268.0;
  SaveW := 130.0;
  if ApplyW + SaveW + 40.0 > PW then
  begin
    ApplyW := Int(PW * 0.52);
    SaveW := Int(PW * 0.24);
  end;
  GState.ApplyReloadBtnRect := MakeOverlayRect(PX + PW - 16.0 - ApplyW, BtnY, ApplyW, 34.0);
  GState.ModsSaveBtnRect    := MakeOverlayRect(GState.ApplyReloadBtnRect.X - 10.0 - SaveW, BtnY, SaveW, 34.0);

  if IsNativeSettingsDocked and GState.NativeFooterBtnsInjected then
  begin
    if GState.ApplyModsBtnCtrl <> nil then
    begin
      BtnB := ComputeControlScreenBounds(GState.ApplyModsBtnCtrl);
      if IsValidBounds(BtnB, 40, 16) then
        GState.ApplyReloadBtnRect := MakeOverlayRect(BtnB.Left, BtnB.Top, BtnB.Right - BtnB.Left, BtnB.Bottom - BtnB.Top);
    end;
    if GState.ModsSaveBtnCtrl <> nil then
    begin
      BtnB := ComputeControlScreenBounds(GState.ModsSaveBtnCtrl);
      if IsValidBounds(BtnB, 40, 16) then
        GState.ModsSaveBtnRect := MakeOverlayRect(BtnB.Left, BtnB.Top, BtnB.Right - BtnB.Left, BtnB.Bottom - BtnB.Top);
    end;
  end;

  GState.StatusLineRect := MakeOverlayRect(
    PX + 16.0, GState.ModsSaveBtnRect.Y,
    GState.ModsSaveBtnRect.X - (PX + 24.0), GState.ModsSaveBtnRect.H);
  if GState.StatusLineRect.W < 40.0 then
    GState.StatusLineRect.W := 40.0;

  GState.LayoutValid := True;
end;

{ ============================================================================
  Hit Testing
  ============================================================================ }

function HitTestNativeTabButtons(X, Y: Integer): Boolean;
var
  I: Integer;
begin
  Result := False;
  for I := 0 to GState.NativeTabCount - 1 do
  begin
    if PtInOverlayRect(GState.NativeTabRects[I], X, Y) then
    begin
      Result := True;
      Exit;
    end;
  end;
end;

function HitTestPanel(X, Y: Integer): TNativeHitResult;
var
  I, ModIdx, TotalMods: Integer;
  CR: TOverlayRect;
begin
  Result.Zone := nhNone;
  Result.RowIndex := -1;

  if (not IsNativeSettingsVisible) or (not GState.LayoutValid) then
    Exit;

  { 1. Always hit-test our two tab buttons ('Engine' & 'Mods') }
  if PtInOverlayRect(GState.EngineTabRect, X, Y) then
  begin
    Result.Zone := nhTabEngine;
    Exit;
  end;
  if PtInOverlayRect(GState.ModsTabRect, X, Y) then
  begin
    Result.Zone := nhTabMods;
    Exit;
  end;

  { 2. When docked and a native tab is active (nstNone), do NOT capture any other area }
  if IsNativeSettingsDocked and (GState.ActiveTab = nstNone) then
    Exit;

  { 3. Inside our active page rect }
  if not PtInOverlayRect(GState.PanelRect, X, Y) then
    Exit;

  if (not IsNativeSettingsDocked) and PtInOverlayRect(GState.CloseRect, X, Y) then
  begin
    Result.Zone := nhCloseBtn;
    Exit;
  end;

  if GState.ActiveTab = nstMods then
  begin
    if PtInOverlayRect(GState.ApplyReloadBtnRect, X, Y) then
    begin
      Result.Zone := nhApplyReloadBtn;
      Exit;
    end;
    if PtInOverlayRect(GState.ModsSaveBtnRect, X, Y) then
    begin
      Result.Zone := nhSaveBtn;
      Exit;
    end;
    if PtInOverlayRect(GState.ScrollUpRect, X, Y) then
    begin
      Result.Zone := nhModScrollUp;
      Exit;
    end;
    if PtInOverlayRect(GState.ScrollDownRect, X, Y) then
    begin
      Result.Zone := nhModScrollDown;
      Exit;
    end;

    for I := 0 to GState.BuiltinCount - 1 do
    begin
      if PtInOverlayRect(GState.BuiltinRects[I], X, Y) then
      begin
        Result.Zone := nhBuiltinMod;
        Result.RowIndex := I;
        Exit;
      end;
    end;

    TotalMods := LiveModCount;
    for I := 0 to GState.WorkshopRowCount - 1 do
    begin
      ModIdx := GState.ModScrollOffset + I;
      if (ModIdx >= 0) and (ModIdx < TotalMods) and
         PtInOverlayRect(GState.WorkshopRowRects[I], X, Y) then
      begin
        Result.Zone := nhWorkshopMod;
        Result.RowIndex := ModIdx;
        Exit;
      end;
    end;

    Result.Zone := nhPanelBody;
    Exit;
  end;

  { Engine tab hit-testing }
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

{ ============================================================================
  Per-Frame Native Settings Tracking & Widget Synchronization
  ============================================================================ }

procedure ClearInjectedControlRefs;
begin
  GState.NativeTabBtnsInjected := False;
  GState.NativePanelBuilt := False;
  GState.NativeFooterBtnsInjected := False;
  GState.EngineBtnCtrl := nil;
  GState.ModsBtnCtrl := nil;
  GState.Win64PanelCtrl := nil;
  GState.Win64BackCtrl := nil;
  GState.Win64HeadTxtCtrl := nil;
  GState.SaveBtnCtrl := nil;
  GState.DefaultsBtnCtrl := nil;
  GState.ModsSaveBtnCtrl := nil;
  GState.ApplyModsBtnCtrl := nil;
  GState.HasWin64Back := False;
  GState.HasEngineBtnBounds := False;
  GState.HasModsBtnBounds := False;
  GState.LastCaptionValid := False;
  GState.LastHeaderTab := nstNone;
  GState.LastFlashSaveShown := False;
  GState.LastFlashReloadShown := False;
end;

procedure UpdateNativeSettingsInjector(GuiRoot: TOSWBaseGuiControl);
const
  cTabNames: array[0..5] of AnsiString = (
    'bprofile', 'bvideo', 'bsound', 'bcontrol', 'bhotkeys', 'bbetter'
  );
var
  SettingsCtrl, MainCtrl, Col1Ctrl, Col2Ctrl, Col3Ctrl, AcceptCtrl: TOSWBaseGuiControl;
  HotkeysCtrl, ControlCtrl, SoundCtrl, VideoCtrl, TabCtrl: TOSWBaseGuiControl;
  BaseCtrl: TXBaseControl;
  MainB, Col1B, Col2B, Col3B, HotB, CtrlB, SndB, VidB, AccB, TabB, BackB, EngB, ModB: TRect;
  NowOpen, Changed: Boolean;
  I, Gap: Integer;
begin
  GState.LastGuiRoot := GuiRoot;
  SettingsCtrl := FindSettingsRoot(GuiRoot, True);
  NowOpen := (SettingsCtrl <> nil);

  if not NowOpen then
  begin
    if GState.NativeOpen then
    begin
      SettingsCtrl := FindSettingsRoot(GuiRoot, False);
      RestoreNativeColumnsNow(SettingsCtrl);
      ClearInjectedControlRefs;
      GState.NativeOpen := False;
      GState.NativeTabCount := 0;
      if not GState.ManualOpen then
        GState.ActiveTab := nstNone;
      GState.LayoutValid := False;
    end;
    Exit;
  end;

  Changed := not GState.NativeOpen;
  if not GState.NativeOpen then
  begin
    GState.NativeOpen := True;
    GState.ManualOpen := False;
    GState.ActiveTab := nstNone;
    GState.ColsHiddenByUs := False;
    GState.PendingHideCols := False;
    GState.PendingRestoreCols := False;
    ClearInjectedControlRefs;
  end;

  BaseCtrl := FindGuiBaseControl(SettingsCtrl);
  if (BaseCtrl = nil) and (GuiRoot is TXBaseControl) then
    BaseCtrl := TXBaseControl(GuiRoot);

  MainCtrl := FindChildCtrl(SettingsCtrl, 'main');
  if MainCtrl <> nil then
    MainB := ComputeControlScreenBounds(MainCtrl)
  else
    MainB := ComputeControlScreenBounds(SettingsCtrl);
  if not RectsEqual(MainB, GState.MainBounds) then
  begin
    GState.MainBounds := MainB;
    Changed := True;
  end;

  Col1Ctrl := FindChildCtrl(SettingsCtrl, 'col1');
  Col2Ctrl := FindChildCtrl(SettingsCtrl, 'col2');
  Col3Ctrl := FindChildCtrl(SettingsCtrl, 'col3');
  AcceptCtrl := FindChildCtrl(SettingsCtrl, 'baccept');

  { 1. Inject real native 'bwin64engine' & 'bwin64mods' TXButtons into col1 and lay out all 8 buttons }
  EnsureAndLayoutCol1Buttons(SettingsCtrl, Col1Ctrl, BaseCtrl);

  { 2. Inject real native dark smoked-leather 'win64panel' + footer TXButtons into Settings }
  EnsureNativeWin64Panel(SettingsCtrl, Col2Ctrl, Col3Ctrl, BaseCtrl);

  if Col1Ctrl <> nil then
  begin
    Col1B := ComputeControlScreenBounds(Col1Ctrl);
    if IsValidBounds(Col1B, 60, 100) then
    begin
      if (not GState.HasCol1) or (not RectsEqual(Col1B, GState.Col1Bounds)) then
      begin
        GState.Col1Bounds := Col1B;
        GState.HasCol1 := True;
        Changed := True;
      end;
    end;
  end;

  if (Col2Ctrl <> nil) and (Col2Ctrl.FVisible or (not GState.HasCol2)) then
  begin
    Col2B := ComputeControlScreenBounds(Col2Ctrl);
    if IsValidBounds(Col2B, 80, 120) then
    begin
      if (not GState.HasCol2) or (not RectsEqual(Col2B, GState.Col2Bounds)) then
      begin
        GState.Col2Bounds := Col2B;
        GState.HasCol2 := True;
        Changed := True;
      end;
    end;
  end;

  if (Col3Ctrl <> nil) and (Col3Ctrl.FVisible or (not GState.HasCol3)) then
  begin
    Col3B := ComputeControlScreenBounds(Col3Ctrl);
    if IsValidBounds(Col3B, 80, 120) then
    begin
      if (not GState.HasCol3) or (not RectsEqual(Col3B, GState.Col3Bounds)) then
      begin
        GState.Col3Bounds := Col3B;
        GState.HasCol3 := True;
        Changed := True;
      end;
    end;
  end;

  if AcceptCtrl <> nil then
  begin
    AccB := ComputeControlScreenBounds(AcceptCtrl);
    if IsValidBounds(AccB, 40, 16) then
    begin
      if (not GState.HasAccept) or (not RectsEqual(AccB, GState.AcceptBounds)) then
      begin
        GState.AcceptBounds := AccB;
        GState.HasAccept := True;
        Changed := True;
      end;
    end;
  end;

  { Track exact render bounds of our injected native col1 TXButtons & smoked-leather backwin64 }
  if GState.EngineBtnCtrl <> nil then
  begin
    EngB := ComputeControlScreenBounds(GState.EngineBtnCtrl);
    if IsValidBounds(EngB, 40, 16) then
    begin
      if (not GState.HasEngineBtnBounds) or (not RectsEqual(EngB, GState.EngineBtnBounds)) then
      begin
        GState.EngineBtnBounds := EngB;
        GState.HasEngineBtnBounds := True;
        Changed := True;
      end;
    end;
  end;

  if GState.ModsBtnCtrl <> nil then
  begin
    ModB := ComputeControlScreenBounds(GState.ModsBtnCtrl);
    if IsValidBounds(ModB, 40, 16) then
    begin
      if (not GState.HasModsBtnBounds) or (not RectsEqual(ModB, GState.ModsBtnBounds)) then
      begin
        GState.ModsBtnBounds := ModB;
        GState.HasModsBtnBounds := True;
        Changed := True;
      end;
    end;
  end;

  if (GState.Win64BackCtrl <> nil) and (GState.Win64PanelCtrl <> nil) and GState.Win64PanelCtrl.FVisible then
  begin
    BackB := ComputeControlScreenBounds(GState.Win64BackCtrl);
    if IsValidBounds(BackB, 240, 180) then
    begin
      if (not GState.HasWin64Back) or (not RectsEqual(BackB, GState.Win64BackBounds)) then
      begin
        GState.Win64BackBounds := BackB;
        GState.HasWin64Back := True;
        Changed := True;
      end;
    end;
  end;

  { Collect native tab button screen rects inside col1 (for instant click-back switching) }
  GState.NativeTabCount := 0;
  for I := 0 to High(cTabNames) do
  begin
    if Col1Ctrl <> nil then
      TabCtrl := FindChildCtrl(Col1Ctrl, cTabNames[I])
    else
      TabCtrl := FindChildCtrl(SettingsCtrl, cTabNames[I]);
    if (TabCtrl <> nil) and TabCtrl.FVisible then
    begin
      TabB := ComputeControlScreenBounds(TabCtrl);
      if IsValidBounds(TabB, 32, 14) and (GState.NativeTabCount < MAX_NATIVE_TABS) then
      begin
        GState.NativeTabRects[GState.NativeTabCount] :=
          MakeOverlayRect(TabB.Left, TabB.Top, TabB.Right - TabB.Left, TabB.Bottom - TabB.Top);
        Inc(GState.NativeTabCount);
      end;
    end;
  end;

  { Track bhotkeys bounds as fallback anchor }
  if Col1Ctrl <> nil then
  begin
    HotkeysCtrl := FindChildCtrl(Col1Ctrl, 'bhotkeys');
    ControlCtrl := FindChildCtrl(Col1Ctrl, 'bcontrol');
    SoundCtrl   := FindChildCtrl(Col1Ctrl, 'bsound');
    VideoCtrl   := FindChildCtrl(Col1Ctrl, 'bvideo');
  end
  else
  begin
    HotkeysCtrl := FindChildCtrl(SettingsCtrl, 'bhotkeys');
    ControlCtrl := FindChildCtrl(SettingsCtrl, 'bcontrol');
    SoundCtrl   := FindChildCtrl(SettingsCtrl, 'bsound');
    VideoCtrl   := FindChildCtrl(SettingsCtrl, 'bvideo');
  end;
  if HotkeysCtrl = nil then HotkeysCtrl := ControlCtrl;
  if HotkeysCtrl = nil then HotkeysCtrl := SoundCtrl;
  if HotkeysCtrl = nil then HotkeysCtrl := VideoCtrl;

  if HotkeysCtrl <> nil then
  begin
    HotB := ComputeControlScreenBounds(HotkeysCtrl);
    if IsValidBounds(HotB, 40, 16) then
    begin
      if (not GState.HasHotkeys) or (not RectsEqual(HotB, GState.HotkeysBounds)) then
      begin
        GState.HotkeysBounds := HotB;
        GState.HasHotkeys := True;
        Changed := True;
      end;

      Gap := 0;
      if (ControlCtrl <> nil) and (ControlCtrl <> HotkeysCtrl) then
      begin
        CtrlB := ComputeControlScreenBounds(ControlCtrl);
        if (HotB.Top > CtrlB.Bottom) and (HotB.Top - CtrlB.Bottom <= 48) then
          Gap := HotB.Top - CtrlB.Bottom;
      end;
      if (Gap <= 0) and (SoundCtrl <> nil) and (ControlCtrl <> nil) then
      begin
        SndB := ComputeControlScreenBounds(SoundCtrl);
        CtrlB := ComputeControlScreenBounds(ControlCtrl);
        if (CtrlB.Top > SndB.Bottom) and (CtrlB.Top - SndB.Bottom <= 48) then
          Gap := CtrlB.Top - SndB.Bottom;
      end;
      if (Gap <= 0) and (VideoCtrl <> nil) and (SoundCtrl <> nil) then
      begin
        VidB := ComputeControlScreenBounds(VideoCtrl);
        SndB := ComputeControlScreenBounds(SoundCtrl);
        if (SndB.Top > VidB.Bottom) and (SndB.Top - VidB.Bottom <= 48) then
          Gap := SndB.Top - VidB.Bottom;
      end;
      if Gap <= 0 then
        Gap := 7;
      if Gap <> GState.TabSpacingY then
      begin
        GState.TabSpacingY := Gap;
        Changed := True;
      end;
    end;
  end;

  { Sync native col2/col3 & win64panel visibility with ActiveTab }
  if GState.PendingRestoreCols then
    RestoreNativeColumnsNow(SettingsCtrl)
  else if GState.ActiveTab <> nstNone then
  begin
    if (not GState.PendingHideCols) and
       (((Col1Ctrl <> nil) and AnyNativeTabButtonChecked(Col1Ctrl)) or
        ((Col1Ctrl = nil) and AnyNativeTabButtonChecked(SettingsCtrl))) then
    begin
      GState.ActiveTab := nstNone;
      RestoreNativeColumnsNow(SettingsCtrl);
      Changed := True;
    end
    else
      HideNativeColumnsNow(SettingsCtrl);
  end
  else
  begin
    if GState.ColsHiddenByUs then
      RestoreNativeColumnsNow(SettingsCtrl)
    else
      SyncNativePanelStateAndCaptions;
  end;

  if Changed then
    GState.LayoutValid := False;
end;

{ ============================================================================
  Public Visibility & Input Handlers
  ============================================================================ }

procedure ToggleNativeSettingsPanel;
begin
  if GState.NativeOpen then
  begin
    if GState.ActiveTab = nstNone then
      ActivateNativeTab(nstEngine)
    else
      ActivateNativeTab(nstNone);
    Exit;
  end;
  GState.ManualOpen := not GState.ManualOpen;
  if GState.ManualOpen and (GState.ActiveTab = nstNone) then
    GState.ActiveTab := nstEngine;
  if GState.ManualOpen and (GState.ActiveTab = nstMods) then
  begin
    BuiltinModsSyncFromSettings;
    LiveModRefreshList;
  end;
  GState.LayoutValid := False;
end;

procedure SetNativeSettingsManualOpen(Open: Boolean);
begin
  if GState.ManualOpen <> Open then
  begin
    GState.ManualOpen := Open;
    if Open and (GState.ActiveTab = nstNone) then
      GState.ActiveTab := nstEngine;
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
  if (GState.ActiveTab = nstEngine) and (GState.HoverHit.RowIndex >= 0) and
     (GState.HoverHit.RowIndex < NSI_ROW_COUNT) then
    GState.FocusRow := GState.HoverHit.RowIndex;

  { Let Cossacks 3's native TXBaseControl.MouseMove drive hover highlight & cursor
    on our real native col1 TXButtons ('bwin64engine' & 'bwin64mods')! }
  if IsNativeSettingsDocked and GState.NativeTabBtnsInjected and
     (GState.HoverHit.Zone in [nhTabEngine, nhTabMods]) then
  begin
    Result := False;
    Exit;
  end;

  { Drive native hover glow on our real native footer TXButtons inside backwin64 }
  if IsNativeSettingsDocked and GState.NativeFooterBtnsInjected and (GState.ActiveTab <> nstNone) then
  begin
    case GState.HoverHit.Zone of
      nhSaveBtn:
        if GState.ActiveTab = nstMods then
          SetControlUnderMouse(GState.ModsSaveBtnCtrl)
        else
          SetControlUnderMouse(GState.SaveBtnCtrl);
      nhDefaultsBtn:
        SetControlUnderMouse(GState.DefaultsBtnCtrl);
      nhApplyReloadBtn:
        SetControlUnderMouse(GState.ApplyModsBtnCtrl);
    else
      if (GState.HoverHit.Zone <> nhNone) and
         ((GetControlUnderMouse = GState.SaveBtnCtrl) or
          (GetControlUnderMouse = GState.DefaultsBtnCtrl) or
          (GetControlUnderMouse = GState.ModsSaveBtnCtrl) or
          (GetControlUnderMouse = GState.ApplyModsBtnCtrl)) then
        SetControlUnderMouse(nil);
    end;
  end;

  if GState.HoverHit.Zone <> nhNone then
    Result := True;
end;

function HandleNativeSettingsMouseDown(X, Y: Integer; Button: Integer): Boolean;
var
  Hit: TNativeHitResult;
  Info: TBuiltinModInfo;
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
    if IsNativeSettingsDocked then
    begin
      if (GState.ActiveTab <> nstNone) and (Button = OVERLAY_MOUSE_LEFT) and
         HitTestNativeTabButtons(X, Y) then
        ActivateNativeTab(nstNone);
      Exit;
    end
    else
    begin
      if Button = OVERLAY_MOUSE_LEFT then
        GState.ManualOpen := False;
      Result := True;
      Exit;
    end;
  end;

  Result := True;
  if Button <> OVERLAY_MOUSE_LEFT then
    Exit;

  case Hit.Zone of
    nhTabEngine:
      ActivateNativeTab(nstEngine);

    nhTabMods:
      ActivateNativeTab(nstMods);

    nhCloseBtn:
      GState.ManualOpen := False;

    nhSaveBtn:
      TriggerSaveSettings;

    nhDefaultsBtn:
      TriggerResetDefaults;

    nhApplyReloadBtn:
      TriggerApplyAndReloadMods;

    nhModScrollUp:
      begin
        Dec(GState.ModScrollOffset);
        ClampModScrollOffset;
      end;

    nhModScrollDown:
      begin
        Inc(GState.ModScrollOffset);
        ClampModScrollOffset;
      end;

    nhBuiltinMod:
      if (Hit.RowIndex >= 0) and (Hit.RowIndex < BuiltinModCount) then
      begin
        Info := BuiltinModGetInfo(Hit.RowIndex);
        BuiltinModSetEnabled(Info.Id, not Info.Enabled);
        BuiltinModsSyncToSettings;
        SyncOverlayFromPortSettings;
        if Assigned(GState.OnChanged) then
          GState.OnChanged();
      end;

    nhWorkshopMod:
      if (Hit.RowIndex >= 0) and (Hit.RowIndex < LiveModCount) then
      begin
        LiveModTogglePending(Hit.RowIndex);
        SyncNativePanelStateAndCaptions;
      end;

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
  if not GState.LayoutValid then
    Exit;

  if PtInOverlayRect(GState.EngineTabRect, X, Y) or
     PtInOverlayRect(GState.ModsTabRect, X, Y) then
  begin
    Result := True;
    Exit;
  end;

  if ((not IsNativeSettingsDocked) or (GState.ActiveTab <> nstNone)) and
     PtInOverlayRect(GState.PanelRect, X, Y) then
    Result := True;
end;

function HandleNativeSettingsMouseWheel(Delta: Integer): Boolean;
var
  Step: Integer;
begin
  Result := False;
  if (not IsNativeSettingsVisible) or (GState.ActiveTab <> nstMods) then
    Exit;
  if Delta = 0 then
    Exit;

  Step := Delta div 120;
  if Step = 0 then
  begin
    if Delta > 0 then Step := 1 else Step := -1;
  end;
  GState.ModScrollOffset := GState.ModScrollOffset - Step;
  ClampModScrollOffset;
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

  if not GState.ManualOpen then
    Exit;

  case Key of
    OVERLAY_VK_ESCAPE:
      GState.ManualOpen := False;
    OVERLAY_VK_UP:
      if GState.ActiveTab = nstMods then
      begin
        Dec(GState.ModScrollOffset);
        ClampModScrollOffset;
      end
      else
        GState.FocusRow := (GState.FocusRow - 1 + NSI_ROW_COUNT) mod NSI_ROW_COUNT;
    OVERLAY_VK_DOWN:
      if GState.ActiveTab = nstMods then
      begin
        Inc(GState.ModScrollOffset);
        ClampModScrollOffset;
      end
      else
        GState.FocusRow := (GState.FocusRow + 1) mod NSI_ROW_COUNT;
    OVERLAY_VK_LEFT:
      if GState.ActiveTab = nstEngine then
        ApplyRowStep(GState.FocusRow, -1);
    OVERLAY_VK_RIGHT, OVERLAY_VK_SPACE:
      if GState.ActiveTab = nstEngine then
        ApplyRowStep(GState.FocusRow, 1);
    OVERLAY_VK_RETURN:
      TriggerSaveSettings;
  else
    Exit;
  end;
  Result := True;
end;

{ ============================================================================
  Dark Smoked-Leather Cossacks 3 2D Drawing Helpers
  (Drawn transparently over real native 'backwin64', or standalone F10 modal)
  ============================================================================ }

function FitTextToWidth(FontId: Integer; const Text: AnsiString; MaxWidth: Single): AnsiString;
var
  EllipW: Single;
  Len: Integer;
begin
  if (Text = '') or (MaxWidth <= 8.0) or (C3UIMeasureText(FontId, Text) <= MaxWidth) then
  begin
    Result := Text;
    Exit;
  end;
  EllipW := C3UIMeasureText(FontId, '...');
  Len := Length(Text);
  while (Len > 1) and (C3UIMeasureText(FontId, Copy(Text, 1, Len)) + EllipW > MaxWidth) do
  begin
    Dec(Len);
    while (Len > 1) and ((Ord(Text[Len + 1]) and $C0) = $80) do
      Dec(Len);
  end;
  Result := Copy(Text, 1, Len) + '...';
end;

procedure DrawDarkLeatherPanel(const Rect: TOverlayRect; Alpha: Single);
var
  X, Y, W, H: Single;
begin
  { Authentic dark smoked-leather panel matching Cossacks 3's 'skin.background' + metal frame }
  X := Rect.X; Y := Rect.Y; W := Rect.W; H := Rect.H;
  C3UIDrawFilledRect(X + 3.0, Y + 4.0, W, H, 0.0, 0.0, 0.0, 0.45 * Alpha);
  C3UIDrawGradientRectV(X, Y, W, H,
    0.145, 0.102, 0.071, 0.96 * Alpha,
    0.082, 0.055, 0.037, 0.97 * Alpha);
  { Subtle inner dark leather vignette edges }
  C3UIDrawGradientRectV(X + 2.0, Y + 2.0, W - 4.0, 18.0,
    0.02, 0.015, 0.01, 0.30 * Alpha,
    0.02, 0.015, 0.01, 0.0);
  C3UIDrawGradientRectV(X + 2.0, Y + H - 20.0, W - 4.0, 18.0,
    0.02, 0.015, 0.01, 0.0,
    0.02, 0.015, 0.01, 0.34 * Alpha);
  { Forged-iron outer border + warm antique bronze hairline }
  C3UIDrawRectBorder(X, Y, W, H, 0.05, 0.04, 0.03, 0.98 * Alpha);
  C3UIDrawRectBorder(X + 1.0, Y + 1.0, W - 2.0, H - 2.0, 0.28, 0.24, 0.20, 0.85 * Alpha);
  C3UIDrawRectBorder(X + 2.0, Y + 2.0, W - 4.0, H - 4.0, BRONZE_R, BRONZE_G, BRONZE_B, 0.72 * Alpha);
  C3UIDrawHLine(X + 3.0, X + W - 3.0, Y + 3.0, SUBGOLD_R, SUBGOLD_G, SUBGOLD_B, 0.30 * Alpha);
end;

procedure DrawDarkLeatherButton(const Rect: TOverlayRect; const Caption: AnsiString;
  FontId: Integer; IsHover, IsActive, IsEnabled: Boolean);
var
  TopR, TopG, TopB, BotR, BotG, BotB, BrdR, BrdG, BrdB, TxtR, TxtG, TxtB, A: Single;
  FitCap: AnsiString;
begin
  if not IsEnabled then
  begin
    TopR := 0.115; TopG := 0.088; TopB := 0.066;
    BotR := 0.075; BotG := 0.056; BotB := 0.042;
    BrdR := 0.280; BrdG := 0.230; BrdB := 0.175;
    TxtR := 0.500; TxtG := 0.440; TxtB := 0.350;
    A := 0.88;
  end
  else if IsActive then
  begin
    TopR := 0.245; TopG := 0.168; TopB := 0.102;
    BotR := 0.145; BotG := 0.096; BotB := 0.058;
    BrdR := GOLD_R; BrdG := GOLD_G; BrdB := GOLD_B;
    TxtR := TXT_BRIGHT_R; TxtG := TXT_BRIGHT_G; TxtB := TXT_BRIGHT_B;
    A := 0.98;
  end
  else if IsHover then
  begin
    TopR := 0.225; TopG := 0.156; TopB := 0.098;
    BotR := 0.130; BotG := 0.088; BotB := 0.055;
    BrdR := SUBGOLD_R; BrdG := SUBGOLD_G; BrdB := SUBGOLD_B;
    TxtR := TXT_BRIGHT_R; TxtG := TXT_BRIGHT_G; TxtB := TXT_BRIGHT_B;
    A := 0.98;
  end
  else
  begin
    TopR := 0.175; TopG := 0.122; TopB := 0.078;
    BotR := 0.102; BotG := 0.070; BotB := 0.044;
    BrdR := BRONZE_R; BrdG := BRONZE_G; BrdB := BRONZE_B;
    TxtR := TXT_CREAM_R; TxtG := TXT_CREAM_G; TxtB := TXT_CREAM_B;
    A := 0.96;
  end;

  C3UIDrawGradientRectV(Rect.X + 1.0, Rect.Y + 1.0, Rect.W - 2.0, Rect.H - 2.0,
    TopR, TopG, TopB, A, BotR, BotG, BotB, A);
  C3UIDrawRectBorder(Rect.X, Rect.Y, Rect.W, Rect.H, 0.04, 0.03, 0.02, 0.96);
  C3UIDrawRectBorder(Rect.X + 1.0, Rect.Y + 1.0, Rect.W - 2.0, Rect.H - 2.0, BrdR, BrdG, BrdB, 0.86);
  C3UIDrawHLine(Rect.X + 2.0, Rect.X + Rect.W - 2.0, Rect.Y + 2.0, SUBGOLD_R, SUBGOLD_G, SUBGOLD_B, 0.28);

  { Subtle forged-steel corner rivets matching Cossacks 3 btn.medium }
  C3UIDrawFilledRect(Rect.X + 3.0, Rect.Y + 3.0, 2.0, 2.0, BrdR, BrdG, BrdB, 0.72);
  C3UIDrawFilledRect(Rect.X + Rect.W - 5.0, Rect.Y + 3.0, 2.0, 2.0, BrdR, BrdG, BrdB, 0.72);
  C3UIDrawFilledRect(Rect.X + 3.0, Rect.Y + Rect.H - 5.0, 2.0, 2.0, BrdR, BrdG, BrdB, 0.72);
  C3UIDrawFilledRect(Rect.X + Rect.W - 5.0, Rect.Y + Rect.H - 5.0, 2.0, 2.0, BrdR, BrdG, BrdB, 0.72);

  if Caption <> '' then
  begin
    FitCap := FitTextToWidth(FontId, Caption, Rect.W - 14.0);
    C3UIDrawTextCentered(FontId, Rect, FitCap, TxtR, TxtG, TxtB, 1.0, True);
  end;
end;

procedure DrawDarkSectionHeader(const Rect: TOverlayRect; const Caption: AnsiString);
var
  TextY: Single;
begin
  if Rect.W <= 4.0 then
    Exit;
  TextY := Rect.Y + (Rect.H - C3UILineHeight(C3UI_FONT_SMALL)) * 0.5 - 2.0;
  C3UIDrawText(C3UI_FONT_SMALL, Rect.X + 2.0, TextY, Caption,
    TXT_BRIGHT_R, TXT_BRIGHT_G, TXT_BRIGHT_B, 0.96, True);
  { Subtle bronze/iron hairline underneath (never a heavy black bar) }
  C3UIDrawHLine(Rect.X, Rect.X + Rect.W, Rect.Y + Rect.H - 1.0,
    DIVIDER_R, DIVIDER_G, DIVIDER_B, 0.36);
  C3UIDrawHLine(Rect.X, Rect.X + 24.0, Rect.Y + Rect.H - 1.0,
    GOLD_R, GOLD_G, GOLD_B, 0.42);
end;

procedure DrawDarkLeatherCheckbox(const Rect: TOverlayRect; Checked, IsHover, HighlightPending: Boolean);
var
  FillR, FillG, FillB, BrdR, BrdG, BrdB: Single;
begin
  { Matches Cossacks 3's native Sound Settings checkbox: dark charcoal square + bronze rim + gold check }
  if IsHover then
  begin
    FillR := 0.135; FillG := 0.098; FillB := 0.068;
  end
  else
  begin
    FillR := IRON_DARK_R; FillG := IRON_DARK_G; FillB := IRON_DARK_B;
  end;

  C3UIDrawFilledRect(Rect.X + 1.0, Rect.Y + 1.0, Rect.W - 2.0, Rect.H - 2.0,
    FillR, FillG, FillB, 0.94);
  C3UIDrawRectBorder(Rect.X, Rect.Y, Rect.W, Rect.H, 0.03, 0.02, 0.015, 0.95);

  if HighlightPending then
  begin
    BrdR := GOLD_R; BrdG := GOLD_G; BrdB := GOLD_B;
  end
  else if IsHover then
  begin
    BrdR := SUBGOLD_R; BrdG := SUBGOLD_G; BrdB := SUBGOLD_B;
  end
  else
  begin
    BrdR := BRONZE_R; BrdG := BRONZE_G; BrdB := BRONZE_B;
  end;
  C3UIDrawRectBorder(Rect.X + 1.0, Rect.Y + 1.0, Rect.W - 2.0, Rect.H - 2.0, BrdR, BrdG, BrdB, 0.90);

  if Checked then
    C3UIDrawTextCentered(C3UI_FONT_SMALL, Rect, '✓', GOLD_R, GOLD_G, GOLD_B, 1.0, True);
end;

procedure DrawDarkLeatherToggle(const Rect: TOverlayRect; Checked, IsHover: Boolean);
var
  CbR: TOverlayRect;
  StateTxt: AnsiString;
  TxtY: Single;
begin
  { Clean native-style dark checkbox + muted On/Off label on right (zero loud neon pills) }
  CbR := MakeOverlayRect(Rect.X + 2.0, Rect.Y + (Rect.H - CHECKBOX_SIZE) * 0.5,
    CHECKBOX_SIZE, CHECKBOX_SIZE);
  DrawDarkLeatherCheckbox(CbR, Checked, IsHover, False);

  StateTxt := C3UILocalizeOnOff(Checked);
  TxtY := Rect.Y + (Rect.H - C3UILineHeight(C3UI_FONT_SMALL)) * 0.5 - 0.5;
  if Checked then
    C3UIDrawText(C3UI_FONT_SMALL, CbR.X + CbR.W + 7.0, TxtY, StateTxt,
      TXT_BRIGHT_R, TXT_BRIGHT_G, TXT_BRIGHT_B, 0.96, True)
  else
    C3UIDrawText(C3UI_FONT_SMALL, CbR.X + CbR.W + 7.0, TxtY, StateTxt,
      TXT_MUTED_R, TXT_MUTED_G, TXT_MUTED_B, 0.86, True);
end;

procedure DrawDarkLeatherSelector(const Rect: TOverlayRect; const ValueText: AnsiString;
  IsHoverL, IsHoverR, IsHoverBody: Boolean);
var
  BrdR, BrdG, BrdB, ArrLR, ArrLG, ArrLB, ArrRR, ArrRG, ArrRB: Single;
  InnerR: TOverlayRect;
  FitVal: AnsiString;
begin
  { Dark smoked-wood inset selector matching native Cossacks 3 dropdowns }
  C3UIDrawGradientRectV(Rect.X + 1.0, Rect.Y + 1.0, Rect.W - 2.0, Rect.H - 2.0,
    WOOD_TOP_R, WOOD_TOP_G, WOOD_TOP_B, 0.92,
    WOOD_BOT_R, WOOD_BOT_G, WOOD_BOT_B, 0.95);
  C3UIDrawRectBorder(Rect.X, Rect.Y, Rect.W, Rect.H, 0.04, 0.03, 0.02, 0.92);

  if IsHoverL or IsHoverR or IsHoverBody then
  begin
    BrdR := SUBGOLD_R; BrdG := SUBGOLD_G; BrdB := SUBGOLD_B;
  end
  else
  begin
    BrdR := BRONZE_R; BrdG := BRONZE_G; BrdB := BRONZE_B;
  end;
  C3UIDrawRectBorder(Rect.X + 1.0, Rect.Y + 1.0, Rect.W - 2.0, Rect.H - 2.0, BrdR, BrdG, BrdB, 0.85);

  if IsHoverL then
  begin
    C3UIDrawFilledRect(Rect.X + 2.0, Rect.Y + 2.0, ARROW_HIT_WIDTH - 2.0, Rect.H - 4.0,
      SUBGOLD_R, SUBGOLD_G, SUBGOLD_B, 0.18);
    ArrLR := TXT_BRIGHT_R; ArrLG := TXT_BRIGHT_G; ArrLB := TXT_BRIGHT_B;
  end
  else
  begin
    ArrLR := SUBGOLD_R; ArrLG := SUBGOLD_G; ArrLB := SUBGOLD_B;
  end;

  if IsHoverR then
  begin
    C3UIDrawFilledRect(Rect.X + Rect.W - ARROW_HIT_WIDTH, Rect.Y + 2.0,
      ARROW_HIT_WIDTH - 2.0, Rect.H - 4.0, SUBGOLD_R, SUBGOLD_G, SUBGOLD_B, 0.18);
    ArrRR := TXT_BRIGHT_R; ArrRG := TXT_BRIGHT_G; ArrRB := TXT_BRIGHT_B;
  end
  else
  begin
    ArrRR := SUBGOLD_R; ArrRG := SUBGOLD_G; ArrRB := SUBGOLD_B;
  end;

  C3UIDrawArrowTriangle(Rect.X + ARROW_HIT_WIDTH * 0.5, Rect.Y + Rect.H * 0.5,
    5.5, C3UI_ARROW_LEFT, ArrLR, ArrLG, ArrLB, 0.92);
  C3UIDrawArrowTriangle(Rect.X + Rect.W - ARROW_HIT_WIDTH * 0.5, Rect.Y + Rect.H * 0.5,
    5.5, C3UI_ARROW_RIGHT, ArrRR, ArrRG, ArrRB, 0.92);

  InnerR := MakeOverlayRect(Rect.X + ARROW_HIT_WIDTH, Rect.Y, Rect.W - ARROW_HIT_WIDTH * 2.0, Rect.H);
  FitVal := FitTextToWidth(C3UI_FONT_SMALL, ValueText, InnerR.W - 4.0);
  C3UIDrawTextCentered(C3UI_FONT_SMALL, InnerR, FitVal,
    TXT_BRIGHT_R, TXT_BRIGHT_G, TXT_BRIGHT_B, 0.98, True);
end;

procedure DrawMutedModTag(const Rect: TOverlayRect; const Caption: AnsiString;
  TxtR, TxtG, TxtB, BrdR, BrdG, BrdB: Single);
begin
  { Subtle low-contrast muted tag on dark smoked-leather backing (NO bright neon boxes) }
  C3UIDrawFilledRect(Rect.X, Rect.Y, Rect.W, Rect.H, 0.063, 0.047, 0.035, 0.54);
  C3UIDrawRectBorder(Rect.X, Rect.Y, Rect.W, Rect.H, BrdR, BrdG, BrdB, 0.42);
  C3UIDrawTextCentered(C3UI_FONT_SMALL, Rect, Caption, TxtR, TxtG, TxtB, 0.92, True);
end;

{ ============================================================================
  Engine & Mods Page Renderers (Transparent on Real Dark Smoked-Leather)
  ============================================================================ }

procedure RenderEnginePage(const S: TPortSettings; Docked: Boolean);
var
  L: TPortUILang;
  I: Integer;
  RowR, CtrlR: TOverlayRect;
  IsRowHover, IsHoverL, IsHoverR, IsHoverBody, SavedFlash, UseNativeBtns: Boolean;
  LabelY, DivX, MaxLblW, DivY: Single;
  SaveCaption, LblText: AnsiString;
begin
  L := GetPortUILang;

  if GState.UseTwoCols then
  begin
    DrawDarkSectionHeader(GState.LeftSubHdrRect, cSubDisplayPerf[L]);
    DrawDarkSectionHeader(GState.RightSubHdrRect, cSubHudReplay[L]);
    DivX := (GState.LeftSubHdrRect.X + GState.LeftSubHdrRect.W + GState.RightSubHdrRect.X) * 0.5;
    C3UIDrawVLine(DivX, GState.LeftSubHdrRect.Y + 4.0, GState.SaveBtnRect.Y - 14.0,
      DIVIDER_R, DIVIDER_G, DIVIDER_B, 0.28);
  end;

  for I := 0 to NSI_ROW_COUNT - 1 do
  begin
    RowR := GState.RowRects[I];
    CtrlR := GState.CtrlRects[I];
    IsRowHover := (GState.HoverHit.RowIndex = I) and
                  (GState.HoverHit.Zone in [nhRowToggle, nhRowLeftArrow, nhRowRightArrow, nhRowSelectorBody]);

    if IsRowHover then
    begin
      C3UIDrawFilledRect(RowR.X, RowR.Y, RowR.W, RowR.H, 0.72, 0.56, 0.34, 0.11);
      C3UIDrawHLine(RowR.X + 2.0, RowR.X + RowR.W - 2.0, RowR.Y + RowR.H - 1.0,
        DIVIDER_R, DIVIDER_G, DIVIDER_B, 0.36);
    end
    else if (not Docked) and (GState.FocusRow = I) then
      C3UIDrawFilledRect(RowR.X, RowR.Y, RowR.W, RowR.H, 0.70, 0.55, 0.34, 0.08);

    LabelY := RowR.Y + (RowR.H - C3UILineHeight(C3UI_FONT_SMALL)) * 0.5 - 0.5;
    MaxLblW := (CtrlR.X - RowR.X) - 10.0;
    LblText := FitTextToWidth(C3UI_FONT_SMALL, GetRowLabel(I), MaxLblW);
    if IsRowHover then
      C3UIDrawText(C3UI_FONT_SMALL, RowR.X + 4.0, LabelY, LblText,
        TXT_BRIGHT_R, TXT_BRIGHT_G, TXT_BRIGHT_B, 1.0, True)
    else
      C3UIDrawText(C3UI_FONT_SMALL, RowR.X + 4.0, LabelY, LblText,
        TXT_CREAM_R, TXT_CREAM_G, TXT_CREAM_B, 0.96, True);

    if IsRowToggle(I) then
      DrawDarkLeatherToggle(CtrlR, GetRowToggleValue(I, S),
        IsRowHover and (GState.HoverHit.Zone = nhRowToggle))
    else
    begin
      IsHoverL := IsRowHover and (GState.HoverHit.Zone = nhRowLeftArrow);
      IsHoverR := IsRowHover and (GState.HoverHit.Zone = nhRowRightArrow);
      IsHoverBody := IsRowHover and (GState.HoverHit.Zone = nhRowSelectorBody);
      DrawDarkLeatherSelector(CtrlR, GetRowSelectorText(I, S),
        IsHoverL, IsHoverR, IsHoverBody);
    end;
  end;

  DivY := GState.SaveBtnRect.Y - 9.0;
  C3UIDrawHLine(GState.PanelRect.X + 16.0, GState.PanelRect.X + GState.PanelRect.W - 16.0,
    DivY, DIVIDER_R, DIVIDER_G, DIVIDER_B, 0.35);

  { Draw fallback dark-wood buttons ONLY when not rendered by real native TXButtons }
  UseNativeBtns := Docked and GState.NativeFooterBtnsInjected;
  if not UseNativeBtns then
  begin
    SavedFlash := HasActiveFlash;
    if SavedFlash and (GState.FlashKind = nfkSaved) then
      SaveCaption := GState.FlashText
    else
      SaveCaption := C3UILocalizeSave;

    DrawDarkLeatherButton(GState.SaveBtnRect, SaveCaption, C3UI_FONT_BODY,
      GState.HoverHit.Zone = nhSaveBtn,
      SavedFlash and (GState.FlashKind = nfkSaved), True);

    DrawDarkLeatherButton(GState.DefaultsBtnRect, cBtnDefaults[L], C3UI_FONT_BODY,
      GState.HoverHit.Zone = nhDefaultsBtn,
      SavedFlash and (GState.FlashKind = nfkReset), True);
  end;
end;

procedure RenderModsPage(Docked: Boolean);
var
  L: TPortUILang;
  I, TotalMods, ActiveCount, ModIdx: Integer;
  Info: TBuiltinModInfo;
  Entry: TLiveModEntry;
  RowR, CbR, BadgeR, ThumbR: TOverlayRect;
  IsHover, HasPending, FlashOn, RowChanged, UseNativeBtns: Boolean;
  BadgeW, TextX, TextY, MaxNameW, ThumbH, ThumbY, Ratio, DivY: Single;
  BadgeText, NameText, HdrText, StatusText, SaveCaption, ApplyCaption: AnsiString;
begin
  L := GetPortUILang;

  { Section 1: Built-in Engine Mods }
  DrawDarkSectionHeader(GState.BuiltinHdrRect, cSubBuiltinMods[L]);

  for I := 0 to GState.BuiltinCount - 1 do
  begin
    Info := BuiltinModGetInfo(I);
    RowR := GState.BuiltinRects[I];
    IsHover := (GState.HoverHit.Zone = nhBuiltinMod) and (GState.HoverHit.RowIndex = I);

    if IsHover then
    begin
      C3UIDrawFilledRect(RowR.X, RowR.Y, RowR.W, RowR.H, 0.72, 0.56, 0.34, 0.12);
      C3UIDrawRectBorder(RowR.X, RowR.Y, RowR.W, RowR.H, DIVIDER_R, DIVIDER_G, DIVIDER_B, 0.42);
    end
    else
    begin
      C3UIDrawFilledRect(RowR.X, RowR.Y, RowR.W, RowR.H, 0.04, 0.03, 0.02, 0.16);
      C3UIDrawRectBorder(RowR.X, RowR.Y, RowR.W, RowR.H, DIVIDER_R, DIVIDER_G, DIVIDER_B, 0.18);
    end;

    CbR := MakeOverlayRect(RowR.X + 6.0, RowR.Y + (RowR.H - CHECKBOX_SIZE) * 0.5,
      CHECKBOX_SIZE, CHECKBOX_SIZE);
    DrawDarkLeatherCheckbox(CbR, Info.Enabled, IsHover, False);

    if Info.MpSafe then
      BadgeText := cBadgeMpSafe[L]
    else
      BadgeText := cBadgeSpOnly[L];
    BadgeW := C3UIMeasureText(C3UI_FONT_SMALL, BadgeText) + 12.0;
    if BadgeW < 62.0 then BadgeW := 62.0;
    BadgeR := MakeOverlayRect(RowR.X + RowR.W - BadgeW - 5.0, RowR.Y + 4.0, BadgeW, RowR.H - 8.0);
    if Info.MpSafe then
      { Soft sage #9CC08A }
      DrawMutedModTag(BadgeR, BadgeText, 0.612, 0.753, 0.541, 0.486, 0.620, 0.424)
    else
      { Muted amber #D4A16A }
      DrawMutedModTag(BadgeR, BadgeText, 0.831, 0.631, 0.416, 0.690, 0.518, 0.322);

    TextX := CbR.X + CbR.W + 8.0;
    MaxNameW := (BadgeR.X - TextX) - 6.0;
    NameText := FitTextToWidth(C3UI_FONT_SMALL, cBuiltinModLabels[Info.Id, L], MaxNameW);
    TextY := RowR.Y + (RowR.H - C3UILineHeight(C3UI_FONT_SMALL)) * 0.5 - 0.5;
    if IsHover then
      C3UIDrawText(C3UI_FONT_SMALL, TextX, TextY, NameText,
        TXT_BRIGHT_R, TXT_BRIGHT_G, TXT_BRIGHT_B, 1.0, True)
    else
      C3UIDrawText(C3UI_FONT_SMALL, TextX, TextY, NameText,
        TXT_CREAM_R, TXT_CREAM_G, TXT_CREAM_B, 0.96, True);
  end;

  { Section 2: Game & Steam Workshop Mods }
  TotalMods := LiveModCount;
  HdrText := cSubWorkshopMods[L] + ' (' + AnsiString(IntToStr(TotalMods)) + ')';
  DrawDarkSectionHeader(GState.WorkshopHdrRect, HdrText);

  { Subtle recessed dark-leather list well }
  C3UIDrawFilledRect(
    GState.WorkshopListRect.X, GState.WorkshopListRect.Y,
    GState.WorkshopListRect.W, GState.WorkshopListRect.H,
    0.040, 0.028, 0.020, 0.38);
  C3UIDrawRectBorder(
    GState.WorkshopListRect.X, GState.WorkshopListRect.Y,
    GState.WorkshopListRect.W, GState.WorkshopListRect.H,
    DIVIDER_R, DIVIDER_G, DIVIDER_B, 0.42);

  if TotalMods <= 0 then
  begin
    C3UIDrawTextCentered(C3UI_FONT_SMALL, GState.WorkshopListRect, cNoModsFound[L],
      TXT_MUTED_R, TXT_MUTED_G, TXT_MUTED_B, 0.92, True);
  end
  else
  begin
    ClampModScrollOffset;
    for I := 0 to GState.WorkshopRowCount - 1 do
    begin
      ModIdx := GState.ModScrollOffset + I;
      if (ModIdx < 0) or (ModIdx >= TotalMods) then
        Break;

      Entry := LiveModGetEntry(ModIdx);
      RowR := GState.WorkshopRowRects[I];
      IsHover := (GState.HoverHit.Zone = nhWorkshopMod) and (GState.HoverHit.RowIndex = ModIdx);
      RowChanged := (Entry.PendingEnabled <> Entry.ActiveEnabled);

      if IsHover then
      begin
        C3UIDrawFilledRect(RowR.X, RowR.Y, RowR.W, RowR.H, 0.72, 0.56, 0.34, 0.14);
        C3UIDrawHLine(RowR.X + 2.0, RowR.X + RowR.W - 2.0, RowR.Y + RowR.H - 1.0,
          DIVIDER_R, DIVIDER_G, DIVIDER_B, 0.40);
      end
      else if RowChanged then
        C3UIDrawFilledRect(RowR.X, RowR.Y, RowR.W, RowR.H, 0.76, 0.58, 0.28, 0.12)
      else if (I and 1) = 1 then
        C3UIDrawFilledRect(RowR.X, RowR.Y, RowR.W, RowR.H, 0.0, 0.0, 0.0, 0.10);

      CbR := MakeOverlayRect(RowR.X + 6.0, RowR.Y + (RowR.H - CHECKBOX_SIZE) * 0.5,
        CHECKBOX_SIZE, CHECKBOX_SIZE);
      DrawDarkLeatherCheckbox(CbR, Entry.PendingEnabled, IsHover, RowChanged);

      if Entry.IsWorkshop then
        BadgeText := cBadgeWorkshop[L]
      else
        BadgeText := cBadgeLocal[L];
      BadgeW := C3UIMeasureText(C3UI_FONT_SMALL, BadgeText) + 12.0;
      if BadgeW < 64.0 then BadgeW := 64.0;
      BadgeR := MakeOverlayRect(RowR.X + RowR.W - BadgeW - 5.0, RowR.Y + 3.0, BadgeW, RowR.H - 6.0);
      if Entry.IsWorkshop then
        { Muted steel-blue #8FAFD4 }
        DrawMutedModTag(BadgeR, BadgeText, 0.561, 0.686, 0.831, 0.455, 0.573, 0.714)
      else
        { Muted bronze #B89F7D }
        DrawMutedModTag(BadgeR, BadgeText, 0.722, 0.624, 0.490, 0.612, 0.510, 0.376);

      TextX := CbR.X + CbR.W + 8.0;
      MaxNameW := (BadgeR.X - TextX) - 8.0;
      NameText := Entry.Title;
      if NameText = '' then
        NameText := ExtractFileName(ExcludeTrailingPathDelimiter(Entry.DirPath));
      NameText := FitTextToWidth(C3UI_FONT_SMALL, NameText, MaxNameW);
      TextY := RowR.Y + (RowR.H - C3UILineHeight(C3UI_FONT_SMALL)) * 0.5 - 0.5;
      if IsHover then
        C3UIDrawText(C3UI_FONT_SMALL, TextX, TextY, NameText,
          TXT_BRIGHT_R, TXT_BRIGHT_G, TXT_BRIGHT_B, 1.0, True)
      else
        C3UIDrawText(C3UI_FONT_SMALL, TextX, TextY, NameText,
          TXT_CREAM_R, TXT_CREAM_G, TXT_CREAM_B, 0.96, True);
    end;
  end;

  { Right-side dark smoked-wood scrollbar }
  DrawDarkLeatherButton(GState.ScrollUpRect, '', C3UI_FONT_SMALL,
    GState.HoverHit.Zone = nhModScrollUp, False, True);
  C3UIDrawArrowTriangle(
    GState.ScrollUpRect.X + GState.ScrollUpRect.W * 0.5,
    GState.ScrollUpRect.Y + GState.ScrollUpRect.H * 0.5,
    6.0, C3UI_ARROW_UP, SUBGOLD_R, SUBGOLD_G, SUBGOLD_B, 0.92);

  DrawDarkLeatherButton(GState.ScrollDownRect, '', C3UI_FONT_SMALL,
    GState.HoverHit.Zone = nhModScrollDown, False, True);
  C3UIDrawArrowTriangle(
    GState.ScrollDownRect.X + GState.ScrollDownRect.W * 0.5,
    GState.ScrollDownRect.Y + GState.ScrollDownRect.H * 0.5,
    6.0, C3UI_ARROW_DOWN, SUBGOLD_R, SUBGOLD_G, SUBGOLD_B, 0.92);

  if GState.ScrollTrackRect.H > 8.0 then
  begin
    C3UIDrawFilledRect(
      GState.ScrollTrackRect.X + 2.0, GState.ScrollTrackRect.Y,
      GState.ScrollTrackRect.W - 4.0, GState.ScrollTrackRect.H,
      0.055, 0.039, 0.027, 0.78);
    C3UIDrawRectBorder(
      GState.ScrollTrackRect.X + 2.0, GState.ScrollTrackRect.Y,
      GState.ScrollTrackRect.W - 4.0, GState.ScrollTrackRect.H,
      BRONZE_R, BRONZE_G, BRONZE_B, 0.52);

    if (TotalMods > GState.WorkshopRowCount) and (GState.WorkshopRowCount > 0) then
    begin
      ThumbH := GState.ScrollTrackRect.H * (GState.WorkshopRowCount / TotalMods);
      if ThumbH < 18.0 then ThumbH := 18.0;
      if ThumbH > GState.ScrollTrackRect.H - 4.0 then ThumbH := GState.ScrollTrackRect.H - 4.0;
      Ratio := GState.ModScrollOffset / (TotalMods - GState.WorkshopRowCount);
      if Ratio < 0.0 then Ratio := 0.0;
      if Ratio > 1.0 then Ratio := 1.0;
      ThumbY := GState.ScrollTrackRect.Y + 2.0 + (GState.ScrollTrackRect.H - 4.0 - ThumbH) * Ratio;
      ThumbR := MakeOverlayRect(GState.ScrollTrackRect.X + 4.0, ThumbY,
        GState.ScrollTrackRect.W - 8.0, ThumbH);
      C3UIDrawGradientRectV(ThumbR.X, ThumbR.Y, ThumbR.W, ThumbR.H,
        SUBGOLD_R, SUBGOLD_G, SUBGOLD_B, 0.78,
        BRONZE_R, BRONZE_G, BRONZE_B, 0.85);
      C3UIDrawRectBorder(ThumbR.X, ThumbR.Y, ThumbR.W, ThumbR.H,
        GOLD_R, GOLD_G, GOLD_B, 0.55);
    end;
  end;

  { Subtle bronze hairline above Mods footer }
  DivY := GState.ApplyReloadBtnRect.Y - 9.0;
  C3UIDrawHLine(GState.PanelRect.X + 16.0, GState.PanelRect.X + GState.PanelRect.W - 16.0,
    DivY, DIVIDER_R, DIVIDER_G, DIVIDER_B, 0.35);

  { Live status text on left }
  HasPending := LiveModHasPendingChanges;
  FlashOn := HasActiveFlash;
  StatusText := LiveModLastStatus;
  if StatusText = '' then
  begin
    if HasPending then
      StatusText := cPendingChangesHint[L]
    else
    begin
      ActiveCount := 0;
      for I := 0 to TotalMods - 1 do
        if LiveModGetEntry(I).ActiveEnabled then
          Inc(ActiveCount);
      StatusText := AnsiString(IntToStr(ActiveCount)) + ' / ' +
                    AnsiString(IntToStr(TotalMods)) + ' ' + cModsActiveWord[L];
    end;
  end;
  StatusText := FitTextToWidth(C3UI_FONT_SMALL, StatusText, GState.StatusLineRect.W);
  TextY := GState.StatusLineRect.Y + (GState.StatusLineRect.H - C3UILineHeight(C3UI_FONT_SMALL)) * 0.5 - 0.5;
  if HasPending then
    C3UIDrawText(C3UI_FONT_SMALL, GState.StatusLineRect.X, TextY, StatusText,
      GOLD_R, GOLD_G, GOLD_B, 0.96, True)
  else
    C3UIDrawText(C3UI_FONT_SMALL, GState.StatusLineRect.X, TextY, StatusText,
      TXT_MUTED_R, TXT_MUTED_G, TXT_MUTED_B, 0.92, True);

  { Draw fallback dark-wood buttons ONLY when not rendered by real native TXButtons }
  UseNativeBtns := Docked and GState.NativeFooterBtnsInjected;
  if not UseNativeBtns then
  begin
    if FlashOn and (GState.FlashKind = nfkSaved) then
      SaveCaption := GState.FlashText
    else
      SaveCaption := C3UILocalizeSave;
    DrawDarkLeatherButton(GState.ModsSaveBtnRect, SaveCaption, C3UI_FONT_SMALL,
      GState.HoverHit.Zone = nhSaveBtn,
      FlashOn and (GState.FlashKind = nfkSaved), True);

    if FlashOn and (GState.FlashKind = nfkReload) then
      ApplyCaption := GState.FlashText
    else
      ApplyCaption := cBtnApplyReload[L];
    DrawDarkLeatherButton(GState.ApplyReloadBtnRect, ApplyCaption, C3UI_FONT_SMALL,
      GState.HoverHit.Zone = nhApplyReloadBtn,
      FlashOn and (GState.FlashKind = nfkReload),
      HasPending or (FlashOn and (GState.FlashKind = nfkReload)));
  end;
end;

procedure RenderNativeSettingsPanel(ViewportW, ViewportH: Integer);
var
  S: PPortSettings;
  L: TPortUILang;
  Docked: Boolean;
  HeaderTitle: AnsiString;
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
  L := GetPortUILang;

  { When docked and a native tab is active (nstNone), real native TXButtons in col1
    are already rendered by Cossacks 3 itself -> ZERO OpenGL overlay work needed! }
  if Docked and GState.NativeTabBtnsInjected and (GState.ActiveTab = nstNone) then
    Exit;

  if not C3UIBegin2D(ViewportW, ViewportH) then
    Exit;
  try
    if Docked then
    begin
      { Fallback col1 tab buttons ONLY if real native TXButton injection failed }
      if not GState.NativeTabBtnsInjected then
      begin
        DrawDarkLeatherButton(GState.EngineTabRect, cTabEngine[L], C3UI_FONT_BODY,
          GState.HoverHit.Zone = nhTabEngine, GState.ActiveTab = nstEngine, True);
        DrawDarkLeatherButton(GState.ModsTabRect, cTabMods[L], C3UI_FONT_BODY,
          GState.HoverHit.Zone = nhTabMods, GState.ActiveTab = nstMods, True);
      end;

      if GState.ActiveTab = nstNone then
        Exit;

      { If real native dark smoked-leather 'backwin64' + 'sh_0' is visible underneath,
        draw ZERO opaque background so the real Cossacks 3 leather texture shows through!
        Otherwise draw our pixel-matched dark smoked-leather fallback (NEVER bright beige!). }
      if not (GState.NativePanelBuilt and GState.HasWin64Back) then
      begin
        DrawDarkLeatherPanel(GState.PanelRect, 1.0);
        if GState.HeaderRect.H > 4.0 then
        begin
          C3UIDrawGradientRectV(
            GState.HeaderRect.X, GState.HeaderRect.Y,
            GState.HeaderRect.W, GState.HeaderRect.H,
            0.130, 0.092, 0.062, 0.98,
            0.078, 0.054, 0.036, 0.98);
          C3UIDrawHLine(GState.HeaderRect.X, GState.HeaderRect.X + GState.HeaderRect.W,
            GState.HeaderRect.Y + GState.HeaderRect.H, BRONZE_R, BRONZE_G, BRONZE_B, 0.85);
          if GState.ActiveTab = nstMods then
            HeaderTitle := cModsHeader[L]
          else
            HeaderTitle := cEngineHeader[L];
          C3UIDrawTextCentered(C3UI_FONT_TITLE, GState.HeaderRect, HeaderTitle,
            TXT_BRIGHT_R, TXT_BRIGHT_G, TXT_BRIGHT_B, 1.0, True);
        end;
      end;
    end
    else
    begin
      { Standalone F10 modal: dark smoked-leather theme matching native Settings }
      C3UIDrawFilledRect(0.0, 0.0, ViewportW, ViewportH, 0.03, 0.02, 0.015, 0.50);
      DrawDarkLeatherPanel(GState.PanelRect, 1.0);

      C3UIDrawGradientRectV(
        GState.HeaderRect.X, GState.HeaderRect.Y,
        GState.HeaderRect.W, GState.HeaderRect.H,
        0.130, 0.092, 0.062, 0.98,
        0.078, 0.054, 0.036, 0.98);
      C3UIDrawHLine(GState.HeaderRect.X, GState.HeaderRect.X + GState.HeaderRect.W,
        GState.HeaderRect.Y + GState.HeaderRect.H, BRONZE_R, BRONZE_G, BRONZE_B, 0.85);

      DrawDarkLeatherButton(GState.EngineTabRect, cTabEngine[L], C3UI_FONT_BODY,
        GState.HoverHit.Zone = nhTabEngine, GState.ActiveTab <> nstMods, True);
      DrawDarkLeatherButton(GState.ModsTabRect, cTabMods[L], C3UI_FONT_BODY,
        GState.HoverHit.Zone = nhTabMods, GState.ActiveTab = nstMods, True);
      DrawDarkLeatherButton(GState.CloseRect, '×', C3UI_FONT_BODY,
        GState.HoverHit.Zone = nhCloseBtn, False, True);
    end;

    if GState.ActiveTab = nstMods then
      RenderModsPage(Docked)
    else
      RenderEnginePage(S^, Docked);
  finally
    C3UIEnd2D;
  end;
end;

{ ============================================================================
  Built-in Deterministic Self-Test (No OpenGL Context Required)
  ============================================================================ }

function ContainsEmDash(const S: AnsiString): Boolean;
begin
  Result := Pos(#$E2#$80#$94, S) > 0;
end;

function RunNativeSettingsInjectorSelfTest: Boolean;
var
  SavedSettings: TPortSettings;
  SavedLang, L: TPortUILang;
  S: PPortSettings;
  Bounds: TRect;
  CtrlR, TabR, ModR: TOverlayRect;
  RowIdx, BtnH, K: Integer;
  Plan: TCol1LayoutPlan;
  BM: TBuiltinModId;
  SavedBuiltin: array[TBuiltinModId] of Boolean;
  PrevVal: Boolean;
  SavedOnChanged, SavedOnSaved: TNativeSettingsNotifyProc;
  RuAnsi: AnsiString;
begin
  Result := False;
  SavedLang := GetPortUILang;
  SavedOnChanged := GState.OnChanged;
  SavedOnSaved := GState.OnSaved;
  S := GetPortSettings;
  if S = nil then
    Exit;
  SavedSettings := S^;
  for BM := Low(TBuiltinModId) to High(TBuiltinModId) do
    SavedBuiltin[BM] := BuiltinModIsEnabled(BM);
  try
    { 0. Verify all 11 locales have complete non-empty strings & ZERO em-dashes }
    for L := Low(TPortUILang) to High(TPortUILang) do
    begin
      SetPortUILang(L);
      if (cTabEngine[L] = '') or (cTabMods[L] = '') or
         (cEngineHeader[L] = '') or (cModsHeader[L] = '') or
         (cSubDisplayPerf[L] = '') or (cSubHudReplay[L] = '') or
         (cSubBuiltinMods[L] = '') or (cSubWorkshopMods[L] = '') or
         (cBadgeMpSafe[L] = '') or (cBadgeSpOnly[L] = '') or
         (cBadgeWorkshop[L] = '') or (cBadgeLocal[L] = '') or
         (cBtnApplyReload[L] = '') or (cNoModsFound[L] = '') or
         (cPendingChangesHint[L] = '') or (cModsActiveWord[L] = '') or
         (cFlashReloading[L] = '') or (cBtnDefaults[L] = '') or
         (cFlashSaved[L] = '') or (cFlashReset[L] = '') then
        Exit;
      if ContainsEmDash(cTabEngine[L]) or ContainsEmDash(cTabMods[L]) or
         ContainsEmDash(cEngineHeader[L]) or ContainsEmDash(cModsHeader[L]) or
         ContainsEmDash(cBtnApplyReload[L]) or ContainsEmDash(cNoModsFound[L]) then
        Exit;
      for RowIdx := 0 to NSI_ROW_COUNT - 1 do
      begin
        if (GetRowLabel(RowIdx) = '') or ContainsEmDash(GetRowLabel(RowIdx)) then
          Exit;
      end;
      for BM := Low(TBuiltinModId) to High(TBuiltinModId) do
      begin
        if (cBuiltinModLabels[BM, L] = '') or ContainsEmDash(cBuiltinModLabels[BM, L]) then
          Exit;
      end;
      if GetRowSelectorText(NSI_ROW_FPS_MODE, S^) = '' then Exit;
      if GetRowSelectorText(NSI_ROW_FPS_CORNER, S^) = '' then Exit;
      if GetRowSelectorText(NSI_ROW_SNAPSHOT_INTERVAL, S^) = '' then Exit;
      if GetRowSelectorText(NSI_ROW_FPS_LIMIT, S^) = '' then Exit;
    end;

    { 0b. Verify UTF-8 -> Native GUI CP1251 conversion & checkmark stripping }
    RuAnsi := Utf8ToNativeGuiAnsi(cTabEngine[ulRu], ulRu);
    if RuAnsi <> #$C4#$E2#$E8#$E6#$EE#$EA then Exit; { 'Движок' in CP1251 }
    RuAnsi := Utf8ToNativeGuiAnsi(cTabMods[ulRu], ulRu);
    if RuAnsi <> #$CC#$EE#$E4#$FB then Exit;         { 'Моды' in CP1251 }
    RuAnsi := Utf8ToNativeGuiAnsi(cFlashSaved[ulRu], ulRu);
    if (RuAnsi = '') or (Pos('?', RuAnsi) > 0) then Exit;

    { 0c. Verify 8-button col1 layout has ZERO overlap & stays inside col1 for H=44, 48, 52 }
    for K := 0 to 2 do
    begin
      case K of
        0: BtnH := 44;
        1: BtnH := 48;
      else
        BtnH := 52;
      end;
      Plan := PlanCol1ButtonLayout(499, BtnH, True, True, 6);
      if Plan.YPositions[0] < 2 then Exit;
      for RowIdx := 0 to 6 do
        if Plan.YPositions[RowIdx + 1] < Plan.YPositions[RowIdx] + BtnH + 3 then
          Exit;
      if Plan.YPositions[7] + BtnH > 499 then
        Exit;
    end;

    SetPortUILang(ulEn);
    if GetRowLabel(NSI_ROW_BORDERLESS) <> 'Borderless Fullscreen' then Exit;
    if GetRowLabel(NSI_ROW_RESIDENT_ASSETS) <> 'Keep Assets in RAM' then Exit;
    if GetRowLabel(NSI_ROW_FAST_SHADOWS) <> 'Fast Shadows' then Exit;
    if GetRowLabel(NSI_ROW_FRAME_TIME_HUD) <> 'Frame-Time HUD (F11)' then Exit;

    { 1. Verify nil GuiRoot safely reports False }
    if IsNativeSettingsOpen(nil, Bounds) then
      Exit;

    { 2. Simulate native Cossacks 3 Settings window at 1920x1080 with col1/col2/col3 }
    GState.FlashText := '';
    FillChar(GState, SizeOf(GState), 0);
    GState.NativeOpen := True;
    GState.ManualOpen := False;
    GState.ActiveTab := nstNone;
    GState.MainBounds    := Types.Rect(387, 250, 1533, 810);
    GState.Col1Bounds    := Types.Rect(408, 270, 740, 748);
    GState.Col2Bounds    := Types.Rect(750, 270, 1130, 748);
    GState.Col3Bounds    := Types.Rect(1144, 270, 1512, 748);
    GState.HotkeysBounds := Types.Rect(486, 510, 662, 546);
    GState.AcceptBounds  := Types.Rect(790, 760, 910, 792);
    GState.HasCol1 := True;
    GState.HasCol2 := True;
    GState.HasCol3 := True;
    GState.HasHotkeys := True;
    GState.HasAccept := True;
    GState.TabSpacingY := 7;
    GState.NativeTabCount := 1;
    GState.NativeTabRects[0] := MakeOverlayRect(486, 372, 176, 36);
    EnsurePanelLayout(1920, 1080);

    if not IsNativeSettingsVisible then Exit;
    if not IsNativeSettingsDocked then Exit;

    { Verify Engine & Mods tab buttons sit cleanly below bhotkeys }
    if Abs(GState.EngineTabRect.X - 486.0) > 0.5 then Exit;
    if Abs(GState.EngineTabRect.Y - (546.0 + 7.0)) > 0.5 then Exit;
    if Abs(GState.EngineTabRect.W - 176.0) > 0.5 then Exit;
    if Abs(GState.EngineTabRect.H - 36.0) > 0.5 then Exit;
    if Abs(GState.ModsTabRect.X - 486.0) > 0.5 then Exit;
    if Abs(GState.ModsTabRect.Y - (546.0 + 7.0 + 36.0 + 7.0)) > 0.5 then Exit;

    { Verify PanelRect is strictly INSIDE Settings.main }
    if GState.PanelRect.X < GState.MainBounds.Left then Exit;
    if GState.PanelRect.X + GState.PanelRect.W > GState.MainBounds.Right then Exit;
    if GState.PanelRect.Y < GState.MainBounds.Top then Exit;
    if GState.PanelRect.Y + GState.PanelRect.H > GState.MainBounds.Bottom then Exit;

    { 3. When ActiveTab = nstNone (native tab active), clicking col2/col3 MUST pass through False }
    if HandleNativeSettingsMouseDown(900, 400, OVERLAY_MOUSE_LEFT) then Exit;

    { 4. Click 'Engine' tab button -> activates nstEngine and consumes click }
    TabR := GState.EngineTabRect;
    if not HandleNativeSettingsMouseDown(Round(TabR.X + 20), Round(TabR.Y + 12), OVERLAY_MOUSE_LEFT) then Exit;
    if GState.ActiveTab <> nstEngine then Exit;

    { 5. Test toggling Borderless, Keep Assets in RAM, Fast Shadows, Frame-Time HUD & FPS selector }
    S^.BorderlessFullscreen := False;
    CtrlR := GState.CtrlRects[NSI_ROW_BORDERLESS];
    if not HandleNativeSettingsMouseDown(Round(CtrlR.X + 10), Round(CtrlR.Y + 10), OVERLAY_MOUSE_LEFT) then Exit;
    if not S^.BorderlessFullscreen then Exit;

    S^.KeepAssetsResidentWin64 := False;
    CtrlR := GState.CtrlRects[NSI_ROW_RESIDENT_ASSETS];
    if not HandleNativeSettingsMouseDown(Round(CtrlR.X + 10), Round(CtrlR.Y + 10), OVERLAY_MOUSE_LEFT) then Exit;
    if not S^.KeepAssetsResidentWin64 then Exit;

    S^.ShadowUpdateInterval := 1;
    CtrlR := GState.CtrlRects[NSI_ROW_FAST_SHADOWS];
    if not HandleNativeSettingsMouseDown(Round(CtrlR.X + 10), Round(CtrlR.Y + 10), OVERLAY_MOUSE_LEFT) then Exit;
    if S^.ShadowUpdateInterval <> 2 then Exit;

    S^.ShowFrameTimeBreakdown := False;
    CtrlR := GState.CtrlRects[NSI_ROW_FRAME_TIME_HUD];
    if not HandleNativeSettingsMouseDown(Round(CtrlR.X + 10), Round(CtrlR.Y + 10), OVERLAY_MOUSE_LEFT) then Exit;
    if not S^.ShowFrameTimeBreakdown then Exit;

    S^.FpsOverlayMode := 0;
    CtrlR := GState.CtrlRects[NSI_ROW_FPS_MODE];
    if not HandleNativeSettingsMouseDown(Round(CtrlR.X + CtrlR.W - 6), Round(CtrlR.Y + 10), OVERLAY_MOUSE_LEFT) then Exit;
    if S^.FpsOverlayMode <> 1 then Exit;
    if not HandleNativeSettingsMouseDown(Round(CtrlR.X + CtrlR.W - 6), Round(CtrlR.Y + 10), OVERLAY_MOUSE_LEFT) then Exit;
    if S^.FpsOverlayMode <> 2 then Exit;
    if not HandleNativeSettingsMouseDown(Round(CtrlR.X + 6), Round(CtrlR.Y + 10), OVERLAY_MOUSE_LEFT) then Exit;
    if S^.FpsOverlayMode <> 1 then Exit;

    { 6. Click 'Mods' tab button -> activates nstMods & toggles Built-in Mod checkbox }
    TabR := GState.ModsTabRect;
    if not HandleNativeSettingsMouseDown(Round(TabR.X + 20), Round(TabR.Y + 12), OVERLAY_MOUSE_LEFT) then Exit;
    if GState.ActiveTab <> nstMods then Exit;

    EnsurePanelLayout(1920, 1080);
    if GState.BuiltinCount > 0 then
    begin
      PrevVal := BuiltinModGetInfo(0).Enabled;
      ModR := GState.BuiltinRects[0];
      if not HandleNativeSettingsMouseDown(Round(ModR.X + 12), Round(ModR.Y + 12), OVERLAY_MOUSE_LEFT) then Exit;
      if BuiltinModGetInfo(0).Enabled = PrevVal then Exit;
    end;

    { Mouse wheel consumed on Mods tab }
    if not HandleNativeSettingsMouseWheel(-120) then Exit;

    { 7. Clicking native bvideo tab button returns to nstNone and passes click through False }
    if HandleNativeSettingsMouseDown(520, 385, OVERLAY_MOUSE_LEFT) then Exit;
    if GState.ActiveTab <> nstNone then Exit;

    { 8. Test standalone F10 modal at 1280x768: centered & stays 100% onscreen }
    GState.NativeOpen := False;
    GState.ManualOpen := False;
    if not HandleNativeSettingsKeyDown(OVERLAY_VK_F10) then Exit;
    if not GState.ManualOpen then Exit;
    EnsurePanelLayout(1280, 768);
    if (GState.PanelRect.X < 8.0) or (GState.PanelRect.X + GState.PanelRect.W > 1280.0) then Exit;
    if (GState.PanelRect.Y < 8.0) or (GState.PanelRect.Y + GState.PanelRect.H > 768.0) then Exit;

    { 9. RenderNativeSettingsPanel safely no-ops without active GL context }
    RenderNativeSettingsPanel(1280, 768);

    Result := True;
  finally
    SetPortUILang(SavedLang);
    S^ := SavedSettings;
    for BM := Low(TBuiltinModId) to High(TBuiltinModId) do
      BuiltinModSetEnabled(BM, SavedBuiltin[BM]);
    GState.FlashText := '';
    FillChar(GState, SizeOf(GState), 0);
    GState.OnChanged := SavedOnChanged;
    GState.OnSaved := SavedOnSaved;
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
function HandleNativeSettingsMouseWheel(Delta: Integer): Boolean;
begin Result := (Delta < -999999) and False; end;
function HandleNativeSettingsKeyDown(Key: Word): Boolean;
begin Result := (Key = $FFFF) and False; end;
function RunNativeSettingsInjectorSelfTest: Boolean; begin Result := True; end;

{$ENDIF}

end.
