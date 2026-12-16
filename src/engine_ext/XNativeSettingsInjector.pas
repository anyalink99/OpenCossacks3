unit XNativeSettingsInjector;

{******************************************************************************
  XNativeSettingsInjector - Native Cossacks 3 Settings Tabs (Engine & Mods)
  =============================================================================
  Integrates directly into Cossacks 3's native Settings window ('Settings') as
  two authentic native-styled tab pages inside the Settings parchment frame:
    1. 'Engine': Win64 port settings (Borderless, VSync, FPS Limit, JIT64,
       Resident Assets, Fast Shadows, FPS Counter/Corner, Frame-Time HUD,
       Fast Unit Response, Replay Bar & Auto Snapshots).
    2. 'Mods': Two structured sections inside the same parchment frame:
       - Built-in Engine Mods (from XBuiltinMods, with MP Safe / SP Only badges)
       - Game & Steam Workshop Mods (scrollable list from XLiveModSwitcher,
         with checkboxes, Workshop / Local badges, and Apply & Reload Mods).

  When Settings is open:
    - Places 'Engine' and 'Mods' buttons directly below 'bhotkeys' inside
      'col1' with the exact width, height, X alignment, and vertical spacing
      of the native tab buttons (shifting 'bsetdefault' cleanly below if
      needed so there is never an overlap).
    - Renders NO side panel outside 'Settings.main'.
    - While a native tab is active (nstNone), native 'col2' and 'col3' remain
      100% visible and untouched.
    - Clicking 'Engine' or 'Mods' hides 'col2' and 'col3' (preserving prior
      visibility), unchecks native tab buttons, and renders the active page
      inside the union rect of 'col2' + 'col3'.
    - Clicking any native tab button or closing Settings restores 'col2' and
      'col3' immediately and cleanly.

  Also supports F10 standalone centered modal anywhere when Settings is closed,
  with Engine | Mods tabs at the top.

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
  Windows, OSWScene, XButton, XPortSettings, XBuiltinMods, XLiveModSwitcher;

const
  MAX_NATIVE_TABS      = 6;
  MAX_BUILTIN_MODS     = 8;
  MAX_VISIBLE_MOD_ROWS = 12;

  MODAL_WIDTH          = 748.0;
  MODAL_HEIGHT         = 516.0;
  HEADER_HEIGHT        = 34.0;
  SUBHEADER_HEIGHT     = 22.0;
  TOGGLE_WIDTH         = 84.0;
  SELECTOR_WIDTH       = 138.0;
  ARROW_HIT_WIDTH      = 20.0;
  CTRL_HEIGHT          = 24.0;
  CHECKBOX_SIZE        = 18.0;
  SCROLLBAR_WIDTH      = 22.0;
  MOD_ROW_HEIGHT       = 28.0;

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

  { Warm sepia & antique gold palette }
  INK_R     = 0.145; INK_G     = 0.086; INK_B     = 0.039;
  MUTED_R   = 0.360; MUTED_G   = 0.255; MUTED_B   = 0.155;
  GOLD_R    = 1.000; GOLD_G    = 0.898; GOLD_B    = 0.588;
  SUBGOLD_R = 0.784; SUBGOLD_G = 0.643; SUBGOLD_B = 0.369;
  BRONZE_R  = 0.494; BRONZE_G  = 0.400; BRONZE_B  = 0.259;
  STEEL_R   = 0.420; STEEL_G   = 0.467; STEEL_B   = 0.510;
  STEEL_D_R = 0.106; STEEL_D_G = 0.125; STEEL_D_B = 0.149;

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
    'Reloading mods...',        { en }
    'Перезагрузка модов...',    { ru }
    'Перезавантаження модів...', { uk }
    'Mods werden neu geladen...', { de }
    'Rechargement des mods...', { fr }
    'Przeładowywanie modów...', { pl }
    'Recargando mods...',       { es }
    'Ricaricamento mod...',     { it }
    'Načítání módů...',         { cs }
    'A recarregar mods...',     { po }
    'Modlar yenileniyor...'     { tu }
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
    HasCol1: Boolean;
    HasCol2: Boolean;
    HasCol3: Boolean;
    HasHotkeys: Boolean;
    HasAccept: Boolean;
    TabSpacingY: Integer;
    NativeTabCount: Integer;
    NativeTabRects: array[0..MAX_NATIVE_TABS - 1] of TOverlayRect;
    { Native col2/col3 visibility preservation }
    ColsHiddenByUs: Boolean;
    SavedCol2Visible: Boolean;
    SavedCol3Visible: Boolean;
    PendingHideCols: Boolean;
    PendingRestoreCols: Boolean;
    { Native bsetdefault vertical shift tracking }
    ShiftedDefCtrl: Pointer;
    ShiftedDefOrigY: Integer;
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

  GState.PendingHideCols := False;
  GState.PendingRestoreCols := False;
end;

procedure RestoreNativeColumnsNow(SettingsCtrl: TOSWBaseGuiControl);
var
  Col2Ctrl, Col3Ctrl: TOSWBaseGuiControl;
begin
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

procedure RestoreShiftedDefaultButton(SettingsCtrl: TOSWBaseGuiControl);
var
  Col1Ctrl, DefCtrl: TOSWBaseGuiControl;
begin
  if GState.ShiftedDefCtrl = nil then
    Exit;
  if SettingsCtrl <> nil then
  begin
    Col1Ctrl := FindChildCtrl(SettingsCtrl, 'col1');
    if Col1Ctrl <> nil then
      DefCtrl := FindChildCtrl(Col1Ctrl, 'bsetdefault')
    else
      DefCtrl := FindChildCtrl(SettingsCtrl, 'bsetdefault');
    if (DefCtrl <> nil) and (Pointer(DefCtrl) = GState.ShiftedDefCtrl) then
    begin
      DefCtrl.FPositionY := GState.ShiftedDefOrigY;
      DefCtrl.InvalidateParentPositions;
    end;
  end;
  GState.ShiftedDefCtrl := nil;
  GState.ShiftedDefOrigY := 0;
end;

procedure AdjustSetDefaultButtonBelowOurTabs(Col1Ctrl: TOSWBaseGuiControl;
  const AnchorRect: TRect; TabGap: Integer);
var
  DefCtrl: TOSWBaseGuiControl;
  DefBounds: TRect;
  BtnH, DesiredTop, DeltaScreenY, MaxPosY, NewPosY: Integer;
  ScaleY: Single;
begin
  if Col1Ctrl = nil then
    Exit;
  DefCtrl := FindChildCtrl(Col1Ctrl, 'bsetdefault');
  if (DefCtrl = nil) or (not DefCtrl.FVisible) then
    Exit;

  BtnH := AnchorRect.Bottom - AnchorRect.Top;
  if BtnH <= 0 then
    Exit;
  DesiredTop := AnchorRect.Bottom + TabGap + BtnH + TabGap + BtnH + TabGap;
  DefBounds := ComputeControlScreenBounds(DefCtrl);
  if not IsValidBounds(DefBounds, 16, 12) then
    Exit;

  if DefBounds.Top < DesiredTop then
  begin
    if Pointer(DefCtrl) <> GState.ShiftedDefCtrl then
    begin
      GState.ShiftedDefCtrl := Pointer(DefCtrl);
      GState.ShiftedDefOrigY := DefCtrl.FPositionY;
    end;
    ScaleY := Col1Ctrl.FScreenScaleY;
    if ScaleY <= 0.01 then ScaleY := 1.0;
    DeltaScreenY := DesiredTop - DefBounds.Top;
    NewPosY := DefCtrl.FPositionY + System.Round(DeltaScreenY / ScaleY);
    if Col1Ctrl.FLogicHeight > 0 then
    begin
      MaxPosY := Col1Ctrl.FLogicHeight - DefCtrl.FLogicHeight - 4;
      if (MaxPosY > GState.ShiftedDefOrigY) and (NewPosY > MaxPosY) then
        NewPosY := MaxPosY;
    end;
    if NewPosY <> DefCtrl.FPositionY then
    begin
      DefCtrl.FPositionY := NewPosY;
      DefCtrl.InvalidateParentPositions;
    end;
  end;
end;

procedure ActivateNativeTab(Tab: TNativeSettingsTab);
var
  SettingsCtrl: TOSWBaseGuiControl;
begin
  if Tab = nstNone then
  begin
    GState.ActiveTab := nstNone;
    GState.LayoutValid := False;
    if GState.ColsHiddenByUs then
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

procedure EnsurePanelLayout(ViewportW, ViewportH: Integer);
var
  PX, PY, PW, PH: Single;
  ColW, ColGap, LeftX, RightX, BodyTop, FooterTop, RowH, RowStride, RowY, CtrlW: Single;
  TabW, TabH, TabGap, TabX, TabY: Single;
  BtnW, BtnY, SaveW, ApplyW: Single;
  ModCellW, ModCellH, ModCellGapX, ModCellGapY, ModGridY: Single;
  BuiltRows, I, RIdx, ColIdx, RowInCol, ListVis: Integer;
  UnionL, UnionT, UnionR, UnionB: Integer;
  HasUnion: Boolean;
begin
  if (ViewportW <= 0) or (ViewportH <= 0) then
    Exit;

  GState.ViewportW := ViewportW;
  GState.ViewportH := ViewportH;

  if IsNativeSettingsDocked then
  begin
    { 1. Position our two native-styled tab buttons ('Engine' & 'Mods') directly
         below 'bhotkeys' inside 'col1' with exact width, height, X, and spacing }
    if GState.HasHotkeys and IsValidBounds(GState.HotkeysBounds, 40, 16) then
    begin
      TabX := GState.HotkeysBounds.Left;
      TabW := GState.HotkeysBounds.Right - GState.HotkeysBounds.Left;
      TabH := GState.HotkeysBounds.Bottom - GState.HotkeysBounds.Top;
      if GState.TabSpacingY > 0 then
        TabGap := GState.TabSpacingY
      else
        TabGap := 10.0;
      TabY := GState.HotkeysBounds.Bottom + TabGap;
    end
    else if GState.HasCol1 and IsValidBounds(GState.Col1Bounds, 80, 120) then
    begin
      TabW := (GState.Col1Bounds.Right - GState.Col1Bounds.Left) - 48.0;
      if TabW < 120.0 then TabW := 120.0;
      TabH := 34.0;
      TabGap := 10.0;
      TabX := GState.Col1Bounds.Left + ((GState.Col1Bounds.Right - GState.Col1Bounds.Left) - TabW) * 0.5;
      TabY := GState.Col1Bounds.Top + (GState.Col1Bounds.Bottom - GState.Col1Bounds.Top) * 0.60;
    end
    else
    begin
      TabW := 160.0;
      TabH := 34.0;
      TabGap := 10.0;
      TabX := GState.MainBounds.Left + 40.0;
      TabY := GState.MainBounds.Top + 280.0;
    end;

    GState.EngineTabRect := MakeOverlayRect(TabX, TabY, TabW, TabH);
    GState.ModsTabRect   := MakeOverlayRect(TabX, TabY + TabH + TabGap, TabW, TabH);

    { 2. Compute content page rectangle strictly INSIDE the union of col2 + col3
         inside native Settings.main (NEVER a side panel outside Settings.main!) }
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
      { Fallback: right 2/3 of MainBounds }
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

    { Clamp strictly inside Settings.main (never stick outside the native dialog!) }
    if IsValidBounds(GState.MainBounds, 320, 240) then
    begin
      if GState.HasCol1 and (PX < GState.Col1Bounds.Right + 4.0) then
      begin
        PW := (PX + PW) - (GState.Col1Bounds.Right + 4.0);
        PX := GState.Col1Bounds.Right + 4.0;
      end;
      if PX < GState.MainBounds.Left + 8.0 then
        PX := GState.MainBounds.Left + 8.0;
      if PY < GState.MainBounds.Top + 8.0 then
        PY := GState.MainBounds.Top + 8.0;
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
  end
  else
  begin
    { Standalone F10 modal: neatly centered with Engine | Mods tabs in top bar }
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

  { 3. Engine Tab Layout (2 clean columns matching Cossacks 3 native Settings) }
  BodyTop := GState.HeaderRect.Y + GState.HeaderRect.H + 8.0;
  FooterTop := PY + PH - 44.0;
  GState.UseTwoCols := (PW >= 520.0);

  if GState.UseTwoCols then
  begin
    ColGap := 16.0;
    ColW := Int((PW - 28.0 - ColGap) * 0.5);
    LeftX := PX + 14.0;
    RightX := LeftX + ColW + ColGap;

    GState.LeftSubHdrRect  := MakeOverlayRect(LeftX, BodyTop, ColW, SUBHEADER_HEIGHT);
    GState.RightSubHdrRect := MakeOverlayRect(RightX, BodyTop, ColW, SUBHEADER_HEIGHT);

    RowStride := Int((FooterTop - 16.0 - (BodyTop + SUBHEADER_HEIGHT + 6.0)) / 7.0);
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
    { Narrow single-column fallback }
    GState.LeftSubHdrRect  := MakeOverlayRect(0, 0, 0, 0);
    GState.RightSubHdrRect := MakeOverlayRect(0, 0, 0, 0);
    RowStride := Int((FooterTop - 12.0 - BodyTop) / NSI_ROW_COUNT);
    if RowStride < 22.0 then RowStride := 22.0;
    RowH := RowStride - 1.0;
    for I := 0 to NSI_ROW_COUNT - 1 do
    begin
      RowY := BodyTop + I * RowStride;
      GState.RowRects[I] := MakeOverlayRect(PX + 10.0, RowY, PW - 20.0, RowH);
      if IsRowToggle(I) then CtrlW := TOGGLE_WIDTH else CtrlW := SELECTOR_WIDTH;
      GState.CtrlRects[I] := MakeOverlayRect(
        PX + PW - 14.0 - CtrlW,
        RowY + (RowH - 20.0) * 0.5,
        CtrlW, 20.0);
    end;
  end;

  { Engine bottom buttons: Save & Defaults }
  BtnW := 172.0;
  if (PW - 44.0) * 0.5 < BtnW then
    BtnW := Int((PW - 44.0) * 0.5);
  BtnY := FooterTop + 4.0;
  GState.SaveBtnRect     := MakeOverlayRect(PX + Int(PW * 0.5) - BtnW - 8.0, BtnY, BtnW, 30.0);
  GState.DefaultsBtnRect := MakeOverlayRect(PX + Int(PW * 0.5) + 8.0, BtnY, BtnW, 30.0);

  { 4. Mods Tab Layout (Section 1: Built-in Engine Mods, Section 2: Game & Workshop Mods) }
  GState.BuiltinHdrRect := MakeOverlayRect(PX + 14.0, BodyTop, PW - 28.0, SUBHEADER_HEIGHT);
  GState.BuiltinCount := BuiltinModCount;
  if GState.BuiltinCount > MAX_BUILTIN_MODS then
    GState.BuiltinCount := MAX_BUILTIN_MODS;
  if GState.BuiltinCount < 0 then
    GState.BuiltinCount := 0;

  ModGridY := BodyTop + SUBHEADER_HEIGHT + 5.0;
  ModCellH := 28.0;
  ModCellGapX := 12.0;
  ModCellGapY := 4.0;
  if PW >= 500.0 then
  begin
    BuiltRows := (GState.BuiltinCount + 1) div 2;
    ModCellW := Int((PW - 28.0 - ModCellGapX) * 0.5);
    for I := 0 to GState.BuiltinCount - 1 do
    begin
      ColIdx := I mod 2;
      RowInCol := I div 2;
      GState.BuiltinRects[I] := MakeOverlayRect(
        PX + 14.0 + ColIdx * (ModCellW + ModCellGapX),
        ModGridY + RowInCol * (ModCellH + ModCellGapY),
        ModCellW, ModCellH);
    end;
  end
  else
  begin
    BuiltRows := GState.BuiltinCount;
    ModCellW := PW - 28.0;
    for I := 0 to GState.BuiltinCount - 1 do
      GState.BuiltinRects[I] := MakeOverlayRect(
        PX + 14.0, ModGridY + I * (ModCellH + 2.0), ModCellW, ModCellH);
  end;

  { Section 2: Game & Steam Workshop Mods }
  GState.WorkshopHdrRect := MakeOverlayRect(
    PX + 14.0,
    ModGridY + BuiltRows * (ModCellH + ModCellGapY) + 10.0,
    PW - 28.0, SUBHEADER_HEIGHT);

  GState.WorkshopListRect := MakeOverlayRect(
    PX + 14.0,
    GState.WorkshopHdrRect.Y + GState.WorkshopHdrRect.H + 5.0,
    PW - 28.0,
    (FooterTop - 12.0) - (GState.WorkshopHdrRect.Y + GState.WorkshopHdrRect.H + 5.0));
  if GState.WorkshopListRect.H < 64.0 then
    GState.WorkshopListRect.H := 64.0;

  { Scrollbar on right side of Workshop list }
  GState.ScrollUpRect := MakeOverlayRect(
    GState.WorkshopListRect.X + GState.WorkshopListRect.W - SCROLLBAR_WIDTH - 2.0,
    GState.WorkshopListRect.Y + 2.0,
    SCROLLBAR_WIDTH, 22.0);
  GState.ScrollDownRect := MakeOverlayRect(
    GState.ScrollUpRect.X,
    GState.WorkshopListRect.Y + GState.WorkshopListRect.H - 24.0,
    SCROLLBAR_WIDTH, 22.0);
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

  { Mods tab footer: live status on left, Save + Apply & Reload Mods on right }
  ApplyW := 214.0;
  SaveW := 104.0;
  if ApplyW + SaveW + 36.0 > PW then
  begin
    ApplyW := Int(PW * 0.48);
    SaveW := Int(PW * 0.24);
  end;
  GState.ApplyReloadBtnRect := MakeOverlayRect(PX + PW - 14.0 - ApplyW, BtnY, ApplyW, 30.0);
  GState.ModsSaveBtnRect    := MakeOverlayRect(GState.ApplyReloadBtnRect.X - 8.0 - SaveW, BtnY, SaveW, 30.0);
  GState.StatusLineRect     := MakeOverlayRect(PX + 14.0, BtnY, GState.ModsSaveBtnRect.X - (PX + 22.0), 30.0);

  GState.LayoutValid := True;
end;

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

  { 2. When docked and a native tab is active (nstNone), do NOT capture any other area! }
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

procedure UpdateNativeSettingsInjector(GuiRoot: TOSWBaseGuiControl);
const
  cTabNames: array[0..5] of AnsiString = (
    'bprofile', 'bvideo', 'bsound', 'bcontrol', 'bhotkeys', 'bbetter'
  );
var
  SettingsCtrl, MainCtrl, Col1Ctrl, Col2Ctrl, Col3Ctrl, AcceptCtrl: TOSWBaseGuiControl;
  HotkeysCtrl, ControlCtrl, SoundCtrl, VideoCtrl, TabCtrl: TOSWBaseGuiControl;
  MainB, Col1B, Col2B, Col3B, HotB, CtrlB, SndB, VidB, AccB, TabB: TRect;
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
      { Settings just closed: cleanly restore native col2/col3 & bsetdefault if still attached }
      SettingsCtrl := FindSettingsRoot(GuiRoot, False);
      RestoreNativeColumnsNow(SettingsCtrl);
      RestoreShiftedDefaultButton(SettingsCtrl);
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
    { Settings just opened: default to native tab (nstNone) }
    GState.NativeOpen := True;
    GState.ManualOpen := False;
    GState.ActiveTab := nstNone;
    GState.ColsHiddenByUs := False;
    GState.PendingHideCols := False;
    GState.PendingRestoreCols := False;
    GState.ShiftedDefCtrl := nil;
  end;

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

  { Capture col2 / col3 bounds while visible (or on first open) so hiding them
    never collapses our page rect }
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

  { Locate bhotkeys (and bcontrol/bsound/bvideo for exact vertical spacing) }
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
        Gap := 10;
      if Gap <> GState.TabSpacingY then
      begin
        GState.TabSpacingY := Gap;
        Changed := True;
      end;

      { Keep native 'bsetdefault' neatly below our two tab buttons with zero overlap }
      AdjustSetDefaultButtonBelowOurTabs(Col1Ctrl, HotB, Gap);
    end;
  end;

  { Sync native col2/col3 visibility with ActiveTab }
  if GState.PendingRestoreCols then
    RestoreNativeColumnsNow(SettingsCtrl)
  else if GState.ActiveTab <> nstNone then
  begin
    { If native script re-checked any native tab button, yield back to native tab }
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
  else if GState.ColsHiddenByUs then
    RestoreNativeColumnsNow(SettingsCtrl);

  if Changed then
    GState.LayoutValid := False;
end;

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
      { Clicking any native tab button while our Engine/Mods page is open immediately
        restores col2/col3 and lets the click pass straight through to the native button! }
      if (GState.ActiveTab <> nstNone) and (Button = OVERLAY_MOUSE_LEFT) and
         HitTestNativeTabButtons(X, Y) then
        ActivateNativeTab(nstNone);
      Exit;
    end
    else
    begin
      { Standalone F10 modal: clicking outside closes it }
      if Button = OVERLAY_MOUSE_LEFT then
        GState.ManualOpen := False;
      Result := True;
      Exit;
    end;
  end;

  { Click landed on our tab buttons or inside our active page -> consume }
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
        LiveModTogglePending(Hit.RowIndex);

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

  { Keyboard navigation only when standalone F10 modal is active (never hijack native Settings keys) }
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
  Authentic Cossacks 3 2D Drawing Helpers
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
    { Step back cleanly over UTF-8 continuation bytes ($80..$BF) }
    Dec(Len);
    while (Len > 1) and ((Ord(Text[Len + 1]) and $C0) = $80) do
      Dec(Len);
  end;
  Result := Copy(Text, 1, Len) + '...';
end;

procedure DrawC3Checkbox(const Rect: TOverlayRect; Checked, IsHover, HighlightPending: Boolean);
var
  BgTopR, BgTopG, BgTopB, BgBotR, BgBotG, BgBotB: Single;
begin
  if Checked then
  begin
    BgTopR := 0.215; BgTopG := 0.355; BgTopB := 0.165;
    BgBotR := 0.125; BgBotG := 0.220; BgBotB := 0.095;
  end
  else if IsHover then
  begin
    BgTopR := 0.235; BgTopG := 0.170; BgTopB := 0.105;
    BgBotR := 0.140; BgBotG := 0.098; BgBotB := 0.060;
  end
  else
  begin
    BgTopR := 0.155; BgTopG := 0.112; BgTopB := 0.070;
    BgBotR := 0.095; BgBotG := 0.066; BgBotB := 0.040;
  end;

  C3UIDrawGradientRectV(Rect.X + 1.0, Rect.Y + 1.0, Rect.W - 2.0, Rect.H - 2.0,
    BgTopR, BgTopG, BgTopB, 0.98, BgBotR, BgBotG, BgBotB, 0.98);
  C3UIDrawRectBorder(Rect.X, Rect.Y, Rect.W, Rect.H, STEEL_D_R, STEEL_D_G, STEEL_D_B, 0.95);
  if HighlightPending then
    C3UIDrawRectBorder(Rect.X + 1.0, Rect.Y + 1.0, Rect.W - 2.0, Rect.H - 2.0,
      GOLD_R, GOLD_G, GOLD_B, 0.95)
  else if IsHover or Checked then
    C3UIDrawRectBorder(Rect.X + 1.0, Rect.Y + 1.0, Rect.W - 2.0, Rect.H - 2.0,
      SUBGOLD_R, SUBGOLD_G, SUBGOLD_B, 0.85)
  else
    C3UIDrawRectBorder(Rect.X + 1.0, Rect.Y + 1.0, Rect.W - 2.0, Rect.H - 2.0,
      BRONZE_R, BRONZE_G, BRONZE_B, 0.72);

  if Checked then
    C3UIDrawTextCentered(C3UI_FONT_SMALL, Rect, '✓', GOLD_R, GOLD_G, GOLD_B, 1.0, True);
end;

procedure DrawBadgePill(const Rect: TOverlayRect; const Caption: AnsiString;
  FillR, FillG, FillB, BorderR, BorderG, BorderB, TxtR, TxtG, TxtB: Single);
begin
  C3UIDrawFilledRect(Rect.X, Rect.Y, Rect.W, Rect.H, FillR, FillG, FillB, 0.92);
  C3UIDrawRectBorder(Rect.X, Rect.Y, Rect.W, Rect.H, BorderR, BorderG, BorderB, 0.85);
  C3UIDrawTextCentered(C3UI_FONT_SMALL, Rect, Caption, TxtR, TxtG, TxtB, 1.0, True);
end;

procedure DrawSectionSubHeader(const Rect: TOverlayRect; const Caption: AnsiString);
begin
  if Rect.W <= 4.0 then
    Exit;
  C3UIDrawGradientRectV(Rect.X, Rect.Y, Rect.W, Rect.H,
    0.205, 0.145, 0.088, 0.96,
    0.125, 0.086, 0.050, 0.96);
  C3UIDrawRectBorder(Rect.X, Rect.Y, Rect.W, Rect.H, BRONZE_R, BRONZE_G, BRONZE_B, 0.88);
  C3UIDrawHLine(Rect.X + 1.0, Rect.X + Rect.W - 1.0, Rect.Y + 1.0,
    SUBGOLD_R, SUBGOLD_G, SUBGOLD_B, 0.45);
  C3UIDrawTextCentered(C3UI_FONT_SMALL, Rect, Caption, GOLD_R, GOLD_G, GOLD_B, 1.0, True);
end;

procedure DrawNativeCol1TabButton(const Rect: TOverlayRect; const Caption: AnsiString;
  IsHover, IsActive: Boolean);
begin
  { Forged-steel & warm wood button matching Cossacks 3's col1 btn.medium tabs }
  C3UIDrawButton(Rect, Caption, C3UI_FONT_BODY, IsHover, IsActive, IsActive, 1.0);
  if IsActive then
  begin
    { Subtle forged-gold active side accent bar }
    C3UIDrawFilledRect(Rect.X + 3.0, Rect.Y + 4.0, 3.0, Rect.H - 8.0,
      GOLD_R, GOLD_G, GOLD_B, 0.95);
    C3UIDrawFilledRect(Rect.X + Rect.W - 6.0, Rect.Y + 4.0, 3.0, Rect.H - 8.0,
      GOLD_R, GOLD_G, GOLD_B, 0.95);
  end;
end;

procedure RenderEnginePage(const S: TPortSettings; Docked: Boolean);
var
  L: TPortUILang;
  I: Integer;
  RowR, CtrlR: TOverlayRect;
  IsRowHover, IsHoverL, IsHoverR, IsHoverBody, SavedFlash: Boolean;
  LabelY, DivX, MaxLblW: Single;
  SaveCaption, LblText: AnsiString;
begin
  L := GetPortUILang;

  if GState.UseTwoCols then
  begin
    DrawSectionSubHeader(GState.LeftSubHdrRect, cSubDisplayPerf[L]);
    DrawSectionSubHeader(GState.RightSubHdrRect, cSubHudReplay[L]);
    DivX := (GState.LeftSubHdrRect.X + GState.LeftSubHdrRect.W + GState.RightSubHdrRect.X) * 0.5;
    C3UIDrawVLine(DivX, GState.LeftSubHdrRect.Y + 4.0, GState.SaveBtnRect.Y - 18.0,
      BRONZE_R, BRONZE_G, BRONZE_B, 0.48);
  end;

  for I := 0 to NSI_ROW_COUNT - 1 do
  begin
    RowR := GState.RowRects[I];
    CtrlR := GState.CtrlRects[I];
    IsRowHover := (GState.HoverHit.RowIndex = I) and
                  (GState.HoverHit.Zone in [nhRowToggle, nhRowLeftArrow, nhRowRightArrow, nhRowSelectorBody]);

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

    LabelY := RowR.Y + (RowR.H - C3UILineHeight(C3UI_FONT_SMALL)) * 0.5 - 0.5;
    MaxLblW := (CtrlR.X - RowR.X) - 10.0;
    LblText := FitTextToWidth(C3UI_FONT_SMALL, GetRowLabel(I), MaxLblW);
    C3UIDrawTextOnParchment(C3UI_FONT_SMALL, RowR.X + 5.0, LabelY,
      LblText, INK_R, INK_G, INK_B, 1.0);

    if IsRowToggle(I) then
      C3UIDrawToggleSwitch(CtrlR, GetRowToggleValue(I, S),
        IsRowHover and (GState.HoverHit.Zone = nhRowToggle), 1.0)
    else
    begin
      IsHoverL := IsRowHover and (GState.HoverHit.Zone = nhRowLeftArrow);
      IsHoverR := IsRowHover and (GState.HoverHit.Zone = nhRowRightArrow);
      IsHoverBody := IsRowHover and (GState.HoverHit.Zone = nhRowSelectorBody);
      C3UIDrawSelectorBox(CtrlR, GetRowSelectorText(I, S),
        IsHoverL, IsHoverR, IsHoverBody, 1.0);
    end;
  end;

  C3UIDrawOrnamentalDivider(
    GState.PanelRect.X + 16.0,
    GState.PanelRect.X + GState.PanelRect.W - 16.0,
    GState.SaveBtnRect.Y - 10.0, 1.0);

  SavedFlash := HasActiveFlash;
  if SavedFlash and (GState.FlashKind = nfkSaved) then
    SaveCaption := GState.FlashText
  else
    SaveCaption := C3UILocalizeSave;

  C3UIDrawButton(GState.SaveBtnRect, SaveCaption, C3UI_FONT_BODY,
    GState.HoverHit.Zone = nhSaveBtn,
    SavedFlash and (GState.FlashKind = nfkSaved),
    True, 1.0);

  C3UIDrawButton(GState.DefaultsBtnRect, cBtnDefaults[L], C3UI_FONT_BODY,
    GState.HoverHit.Zone = nhDefaultsBtn,
    SavedFlash and (GState.FlashKind = nfkReset),
    False, 1.0);
end;

procedure RenderModsPage;
var
  L: TPortUILang;
  I, TotalMods, ActiveCount, ModIdx: Integer;
  Info: TBuiltinModInfo;
  Entry: TLiveModEntry;
  RowR, CbR, BadgeR, ThumbR: TOverlayRect;
  IsHover, HasPending, FlashOn, RowChanged: Boolean;
  BadgeW, TextX, TextY, MaxNameW, ThumbH, ThumbY, Ratio: Single;
  BadgeText, NameText, HdrText, StatusText, SaveCaption, ApplyCaption: AnsiString;
begin
  L := GetPortUILang;

  { Section 1: Built-in Engine Mods }
  DrawSectionSubHeader(GState.BuiltinHdrRect, cSubBuiltinMods[L]);

  for I := 0 to GState.BuiltinCount - 1 do
  begin
    Info := BuiltinModGetInfo(I);
    RowR := GState.BuiltinRects[I];
    IsHover := (GState.HoverHit.Zone = nhBuiltinMod) and (GState.HoverHit.RowIndex = I);

    if IsHover then
    begin
      C3UIDrawFilledRect(RowR.X, RowR.Y, RowR.W, RowR.H, 0.28, 0.18, 0.08, 0.17);
      C3UIDrawRectBorder(RowR.X, RowR.Y, RowR.W, RowR.H, SUBGOLD_R, SUBGOLD_G, SUBGOLD_B, 0.60);
    end
    else
    begin
      C3UIDrawFilledRect(RowR.X, RowR.Y, RowR.W, RowR.H, 0.22, 0.14, 0.06, 0.06);
      C3UIDrawRectBorder(RowR.X, RowR.Y, RowR.W, RowR.H, BRONZE_R, BRONZE_G, BRONZE_B, 0.30);
    end;

    CbR := MakeOverlayRect(RowR.X + 5.0, RowR.Y + (RowR.H - CHECKBOX_SIZE) * 0.5,
      CHECKBOX_SIZE, CHECKBOX_SIZE);
    DrawC3Checkbox(CbR, Info.Enabled, IsHover, False);

    if Info.MpSafe then
      BadgeText := cBadgeMpSafe[L]
    else
      BadgeText := cBadgeSpOnly[L];
    BadgeW := C3UIMeasureText(C3UI_FONT_SMALL, BadgeText) + 12.0;
    if BadgeW < 62.0 then BadgeW := 62.0;
    BadgeR := MakeOverlayRect(RowR.X + RowR.W - BadgeW - 5.0, RowR.Y + 4.0, BadgeW, RowR.H - 8.0);
    if Info.MpSafe then
      DrawBadgePill(BadgeR, BadgeText, 0.13, 0.27, 0.13, 0.35, 0.62, 0.32, 0.78, 0.96, 0.72)
    else
      DrawBadgePill(BadgeR, BadgeText, 0.34, 0.16, 0.09, 0.74, 0.45, 0.22, 1.00, 0.85, 0.60);

    TextX := CbR.X + CbR.W + 7.0;
    MaxNameW := (BadgeR.X - TextX) - 6.0;
    NameText := FitTextToWidth(C3UI_FONT_SMALL, cBuiltinModLabels[Info.Id, L], MaxNameW);
    TextY := RowR.Y + (RowR.H - C3UILineHeight(C3UI_FONT_SMALL)) * 0.5 - 0.5;
    C3UIDrawTextOnParchment(C3UI_FONT_SMALL, TextX, TextY, NameText, INK_R, INK_G, INK_B, 1.0);
  end;

  { Section 2: Game & Steam Workshop Mods }
  TotalMods := LiveModCount;
  HdrText := cSubWorkshopMods[L] + ' (' + AnsiString(IntToStr(TotalMods)) + ')';
  DrawSectionSubHeader(GState.WorkshopHdrRect, HdrText);

  { Recessed parchment-and-bronze list container }
  C3UIDrawFilledRect(
    GState.WorkshopListRect.X, GState.WorkshopListRect.Y,
    GState.WorkshopListRect.W, GState.WorkshopListRect.H,
    0.16, 0.10, 0.05, 0.12);
  C3UIDrawRectBorder(
    GState.WorkshopListRect.X, GState.WorkshopListRect.Y,
    GState.WorkshopListRect.W, GState.WorkshopListRect.H,
    BRONZE_R, BRONZE_G, BRONZE_B, 0.82);

  if TotalMods <= 0 then
  begin
    C3UIDrawTextCentered(C3UI_FONT_SMALL, GState.WorkshopListRect, cNoModsFound[L],
      MUTED_R, MUTED_G, MUTED_B, 1.0, False);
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
        C3UIDrawFilledRect(RowR.X, RowR.Y, RowR.W, RowR.H, 0.28, 0.18, 0.08, 0.18);
        C3UIDrawHLine(RowR.X + 3.0, RowR.X + RowR.W - 3.0, RowR.Y + RowR.H - 1.0,
          SUBGOLD_R, SUBGOLD_G, SUBGOLD_B, 0.65);
      end
      else if RowChanged then
        C3UIDrawFilledRect(RowR.X, RowR.Y, RowR.W, RowR.H, 0.42, 0.30, 0.08, 0.14)
      else if (I and 1) = 1 then
        C3UIDrawFilledRect(RowR.X, RowR.Y, RowR.W, RowR.H, 0.20, 0.13, 0.05, 0.06);

      CbR := MakeOverlayRect(RowR.X + 5.0, RowR.Y + (RowR.H - CHECKBOX_SIZE) * 0.5,
        CHECKBOX_SIZE, CHECKBOX_SIZE);
      DrawC3Checkbox(CbR, Entry.PendingEnabled, IsHover, RowChanged);

      if Entry.IsWorkshop then
        BadgeText := cBadgeWorkshop[L]
      else
        BadgeText := cBadgeLocal[L];
      BadgeW := C3UIMeasureText(C3UI_FONT_SMALL, BadgeText) + 12.0;
      if BadgeW < 64.0 then BadgeW := 64.0;
      BadgeR := MakeOverlayRect(RowR.X + RowR.W - BadgeW - 5.0, RowR.Y + 3.0, BadgeW, RowR.H - 6.0);
      if Entry.IsWorkshop then
        DrawBadgePill(BadgeR, BadgeText, 0.14, 0.22, 0.34, 0.38, 0.54, 0.76, 0.84, 0.93, 1.00)
      else
        DrawBadgePill(BadgeR, BadgeText, 0.28, 0.20, 0.12, 0.62, 0.48, 0.28, 0.96, 0.88, 0.72);

      TextX := CbR.X + CbR.W + 8.0;
      MaxNameW := (BadgeR.X - TextX) - 8.0;
      NameText := Entry.Title;
      if NameText = '' then
        NameText := ExtractFileName(ExcludeTrailingPathDelimiter(Entry.DirPath));
      NameText := FitTextToWidth(C3UI_FONT_SMALL, NameText, MaxNameW);
      TextY := RowR.Y + (RowR.H - C3UILineHeight(C3UI_FONT_SMALL)) * 0.5 - 0.5;
      C3UIDrawTextOnParchment(C3UI_FONT_SMALL, TextX, TextY, NameText, INK_R, INK_G, INK_B, 1.0);
    end;
  end;

  { Right-side Scrollbar }
  C3UIDrawButton(GState.ScrollUpRect, '', C3UI_FONT_SMALL,
    GState.HoverHit.Zone = nhModScrollUp, False, False, 1.0);
  C3UIDrawArrowTriangle(
    GState.ScrollUpRect.X + GState.ScrollUpRect.W * 0.5,
    GState.ScrollUpRect.Y + GState.ScrollUpRect.H * 0.5,
    7.0, C3UI_ARROW_UP, GOLD_R, GOLD_G, GOLD_B, 0.95);

  C3UIDrawButton(GState.ScrollDownRect, '', C3UI_FONT_SMALL,
    GState.HoverHit.Zone = nhModScrollDown, False, False, 1.0);
  C3UIDrawArrowTriangle(
    GState.ScrollDownRect.X + GState.ScrollDownRect.W * 0.5,
    GState.ScrollDownRect.Y + GState.ScrollDownRect.H * 0.5,
    7.0, C3UI_ARROW_DOWN, GOLD_R, GOLD_G, GOLD_B, 0.95);

  if GState.ScrollTrackRect.H > 8.0 then
  begin
    C3UIDrawFilledRect(
      GState.ScrollTrackRect.X + 2.0, GState.ScrollTrackRect.Y,
      GState.ScrollTrackRect.W - 4.0, GState.ScrollTrackRect.H,
      0.11, 0.08, 0.05, 0.85);
    C3UIDrawRectBorder(
      GState.ScrollTrackRect.X + 2.0, GState.ScrollTrackRect.Y,
      GState.ScrollTrackRect.W - 4.0, GState.ScrollTrackRect.H,
      BRONZE_R, BRONZE_G, BRONZE_B, 0.65);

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
        SUBGOLD_R, SUBGOLD_G, SUBGOLD_B, 0.92,
        BRONZE_R, BRONZE_G, BRONZE_B, 0.92);
      C3UIDrawRectBorder(ThumbR.X, ThumbR.Y, ThumbR.W, ThumbR.H,
        GOLD_R, GOLD_G, GOLD_B, 0.70);
    end;
  end;

  { Ornamental divider above Mods footer }
  C3UIDrawOrnamentalDivider(
    GState.PanelRect.X + 16.0,
    GState.PanelRect.X + GState.PanelRect.W - 16.0,
    GState.ApplyReloadBtnRect.Y - 10.0, 1.0);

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
  C3UIDrawTextOnParchment(C3UI_FONT_SMALL, GState.StatusLineRect.X, TextY,
    StatusText, INK_R, INK_G, INK_B, 1.0);

  { Save button (saves Built-in Engine Mod choices) }
  if FlashOn and (GState.FlashKind = nfkSaved) then
    SaveCaption := GState.FlashText
  else
    SaveCaption := C3UILocalizeSave;
  C3UIDrawButton(GState.ModsSaveBtnRect, SaveCaption, C3UI_FONT_SMALL,
    GState.HoverHit.Zone = nhSaveBtn,
    FlashOn and (GState.FlashKind = nfkSaved),
    False, 1.0);

  { Prominent Apply & Reload Mods button }
  if FlashOn and (GState.FlashKind = nfkReload) then
    ApplyCaption := GState.FlashText
  else
    ApplyCaption := cBtnApplyReload[L];
  if HasPending or (FlashOn and (GState.FlashKind = nfkReload)) then
    C3UIDrawButton(GState.ApplyReloadBtnRect, ApplyCaption, C3UI_FONT_SMALL,
      GState.HoverHit.Zone = nhApplyReloadBtn,
      FlashOn and (GState.FlashKind = nfkReload),
      True, 1.0)
  else
    C3UIDrawButton(GState.ApplyReloadBtnRect, ApplyCaption, C3UI_FONT_SMALL,
      False, False, False, 0.55);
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

  if not C3UIBegin2D(ViewportW, ViewportH) then
    Exit;
  try
    if Docked then
    begin
      { Always draw our two native-styled tab buttons ('Engine' & 'Mods') inside col1 }
      DrawNativeCol1TabButton(GState.EngineTabRect, cTabEngine[L],
        GState.HoverHit.Zone = nhTabEngine, GState.ActiveTab = nstEngine);
      DrawNativeCol1TabButton(GState.ModsTabRect, cTabMods[L],
        GState.HoverHit.Zone = nhTabMods, GState.ActiveTab = nstMods);

      { When a native tab is active (nstNone), render NOTHING else! }
      if GState.ActiveTab = nstNone then
        Exit;

      { Render our active tab page strictly INSIDE the col2 + col3 parchment area }
      C3UIDrawParchmentPanel(GState.PanelRect, 1.0);
      C3UIDrawGradientRectV(
        GState.HeaderRect.X, GState.HeaderRect.Y,
        GState.HeaderRect.W, GState.HeaderRect.H,
        0.165, 0.118, 0.075, 0.98,
        0.095, 0.065, 0.038, 0.98);
      C3UIDrawHLine(GState.HeaderRect.X, GState.HeaderRect.X + GState.HeaderRect.W,
        GState.HeaderRect.Y + GState.HeaderRect.H, BRONZE_R, BRONZE_G, BRONZE_B, 0.95);
      C3UIDrawHLine(GState.HeaderRect.X, GState.HeaderRect.X + GState.HeaderRect.W,
        GState.HeaderRect.Y + GState.HeaderRect.H + 1.0, SUBGOLD_R, SUBGOLD_G, SUBGOLD_B, 0.55);

      if GState.ActiveTab = nstMods then
        HeaderTitle := cModsHeader[L]
      else
        HeaderTitle := cEngineHeader[L];
      C3UIDrawTextCentered(C3UI_FONT_TITLE, GState.HeaderRect, HeaderTitle,
        GOLD_R, GOLD_G, GOLD_B, 1.0, True);
    end
    else
    begin
      { Standalone F10 modal: soft vignette + centered parchment panel with Engine | Mods tabs }
      C3UIDrawFilledRect(0.0, 0.0, ViewportW, ViewportH, 0.04, 0.03, 0.02, 0.44);
      C3UIDrawParchmentPanel(GState.PanelRect, 1.0);

      C3UIDrawGradientRectV(
        GState.HeaderRect.X, GState.HeaderRect.Y,
        GState.HeaderRect.W, GState.HeaderRect.H,
        0.165, 0.118, 0.075, 0.98,
        0.095, 0.065, 0.038, 0.98);
      C3UIDrawHLine(GState.HeaderRect.X, GState.HeaderRect.X + GState.HeaderRect.W,
        GState.HeaderRect.Y + GState.HeaderRect.H, BRONZE_R, BRONZE_G, BRONZE_B, 0.95);
      C3UIDrawHLine(GState.HeaderRect.X, GState.HeaderRect.X + GState.HeaderRect.W,
        GState.HeaderRect.Y + GState.HeaderRect.H + 1.0, SUBGOLD_R, SUBGOLD_G, SUBGOLD_B, 0.55);

      C3UIDrawButton(GState.EngineTabRect, cTabEngine[L], C3UI_FONT_BODY,
        GState.HoverHit.Zone = nhTabEngine, GState.ActiveTab <> nstMods, GState.ActiveTab <> nstMods, 1.0);
      C3UIDrawButton(GState.ModsTabRect, cTabMods[L], C3UI_FONT_BODY,
        GState.HoverHit.Zone = nhTabMods, GState.ActiveTab = nstMods, GState.ActiveTab = nstMods, 1.0);
      C3UIDrawButton(GState.CloseRect, '×', C3UI_FONT_BODY,
        GState.HoverHit.Zone = nhCloseBtn, False, False, 1.0);
    end;

    if GState.ActiveTab = nstMods then
      RenderModsPage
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
  RowIdx: Integer;
  BM: TBuiltinModId;
  SavedBuiltin: array[TBuiltinModId] of Boolean;
  PrevVal: Boolean;
  SavedOnChanged, SavedOnSaved: TNativeSettingsNotifyProc;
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
    GState.TabSpacingY := 10;
    GState.NativeTabCount := 1;
    GState.NativeTabRects[0] := MakeOverlayRect(486, 372, 176, 36); { simulated bvideo }
    EnsurePanelLayout(1920, 1080);

    if not IsNativeSettingsVisible then Exit;
    if not IsNativeSettingsDocked then Exit;

    { Verify Engine & Mods tab buttons sit directly below bhotkeys with exact geometry }
    if Abs(GState.EngineTabRect.X - 486.0) > 0.5 then Exit;
    if Abs(GState.EngineTabRect.Y - (546.0 + 10.0)) > 0.5 then Exit;
    if Abs(GState.EngineTabRect.W - 176.0) > 0.5 then Exit;
    if Abs(GState.EngineTabRect.H - 36.0) > 0.5 then Exit;
    if Abs(GState.ModsTabRect.X - 486.0) > 0.5 then Exit;
    if Abs(GState.ModsTabRect.Y - (546.0 + 10.0 + 36.0 + 10.0)) > 0.5 then Exit;

    { Verify PanelRect is strictly INSIDE Settings.main (union of col2 + col3), NOT outside! }
    if GState.PanelRect.X < GState.MainBounds.Left then Exit;
    if GState.PanelRect.X + GState.PanelRect.W > GState.MainBounds.Right then Exit;
    if GState.PanelRect.Y < GState.MainBounds.Top then Exit;
    if GState.PanelRect.Y + GState.PanelRect.H > GState.MainBounds.Bottom then Exit;

    { 3. When ActiveTab = nstNone (native tab active), clicking col2/col3 MUST pass through False! }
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

    { 7. Clicking native bvideo tab button returns to nstNone and passes click through False! }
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
