unit XDScriptOC3;

{===============================================================================
  OpenCossacks3 Engine Script Bridge (OC3_* Native DWS Functions)
  File: src/game/XDScriptOC3.pas

  Compatibility:
    - Free Pascal Compiler 3.2.2 (x86_64-win64, -Mdelphi): Full native bridge
      to XPortSettings, XBuiltinMods, XLiveModSwitcher, XReplayLiveOverlay,
      XScriptJIT64, and XProject telemetry/localization.
    - Borland Delphi 7.1 (i386-win32) & Linux: Clean ABI-identical safe stubs
      so scripts referencing OC3_* compile cleanly across all targets.
===============================================================================}

{$IFDEF FPC}
  {$MODE DELPHI}
  {$IFNDEF LINUX}
    {$DEFINE OC3_SCRIPT_NATIVE}
  {$ENDIF}
{$ENDIF}
{$H+}
{$R-}
{$Q-}

interface

uses
  dsUnit;

function RegisterUnit(ScriptUnit: TDSUnit): Boolean;

{ Engine Settings (XPortSettings) }
function DScriptOC3_GetPortBool(const key: AnsiString): Boolean; stdcall;
procedure DScriptOC3_SetPortBool(const key: AnsiString; const val: Boolean); stdcall;
function DScriptOC3_GetPortInt(const key: AnsiString): Integer; stdcall;
procedure DScriptOC3_SetPortInt(const key: AnsiString; const val: Integer); stdcall;
function DScriptOC3_SavePortSettings: Boolean; stdcall;
procedure DScriptOC3_ResetPortSettings; stdcall;
function DScriptOC3_GetPerfPreset: Integer; stdcall;
procedure DScriptOC3_ApplyPerfPreset(const preset: Integer); stdcall;

{ 11-Language Native Codepage Localization }
function DScriptOC3_GetLocText(const key: AnsiString): AnsiString; stdcall;

{ Built-in Engine Mods (XBuiltinMods) }
function DScriptOC3_BuiltinModCount: Integer; stdcall;
function DScriptOC3_BuiltinModGetName(const idx: Integer): AnsiString; stdcall;
function DScriptOC3_BuiltinModIsMpSafe(const idx: Integer): Boolean; stdcall;
function DScriptOC3_BuiltinModIsEnabled(const idx: Integer): Boolean; stdcall;
procedure DScriptOC3_BuiltinModSetEnabled(const idx: Integer; const val: Boolean); stdcall;

{ Game & Workshop Mods (XLiveModSwitcher) }
procedure DScriptOC3_ModRefresh; stdcall;
function DScriptOC3_ModCount: Integer; stdcall;
function DScriptOC3_ModGetTitle(const idx: Integer): AnsiString; stdcall;
function DScriptOC3_ModIsWorkshop(const idx: Integer): Boolean; stdcall;
function DScriptOC3_ModIsEnabled(const idx: Integer): Boolean; stdcall;
function DScriptOC3_ModIsPending(const idx: Integer): Boolean; stdcall;
function DScriptOC3_ModToggle(const idx: Integer): Boolean; stdcall;
function DScriptOC3_ModHasPending: Boolean; stdcall;
function DScriptOC3_ModCanReload: Boolean; stdcall;
function DScriptOC3_ModApplyReload: Boolean; stdcall;
function DScriptOC3_ModGetStatus: AnsiString; stdcall;
function DScriptOC3_ModGetConflict(const idx: Integer): AnsiString; stdcall;

{ Telemetry (XPortSettings.gFrameStageTimings) }
function DScriptOC3_GetFps: Single; stdcall;
function DScriptOC3_GetStageTimings: AnsiString; stdcall;

{ Performance & Simulation Runtime Helpers }
function DScriptOC3_GetSimUnitLoad: Integer; stdcall;
function DScriptOC3_IsSimDecoupleBlocked: Boolean; stdcall;
function DScriptOC3_GetWallTimeMs: Integer; stdcall;
function DScriptOC3_GetPickedCount: Integer; stdcall;
function DScriptOC3_GetPickedHash: Integer; stdcall;
procedure DScriptOC3_SetObjectStateTickScale(const hnd, scale: Integer); stdcall;
function DScriptOC3_UnitControlAllowTeardown(const hasPanel, inDrag: Boolean): Boolean; stdcall;
function DScriptOC3_UnitControlCheckRebuild(const panelEmpty, inDrag, sameTick, deferredTeardown: Boolean): Integer; stdcall;
procedure DScriptOC3_UnitControlInvalidate; stdcall;

implementation

uses
  SysUtils
  {$IFDEF OC3_SCRIPT_NATIVE}
  , Windows, XPortSettings, XBuiltinMods, XLiveModSwitcher,
    XReplayLiveOverlay, XScriptJIT64, XProject, OSWContext,
    XGameObject, XStateMachine, XScriptHandleTable{$IFDEF CPUX86_64}, XEnemySearchAccel{$ENDIF}
  {$ENDIF}
  ;

{$IFDEF OC3_SCRIPT_NATIVE}

const
  cMbErrInvalidChars = $00000008;

type
  TOC3LocEntry = record
    Key: AnsiString;
    Text: array[TPortUILang] of AnsiString;
  end;

const
  { 11-Language Localization Tables (en, ru, uk, de, fr, pl, es, it, cs, po, tu)
    Stored as raw UTF-8 bytes and converted at runtime to the exact Windows ANSI
    code page expected by Cossacks 3 bitmap fonts (CP1251/1250/1254/1252). }
  cOC3LocTable: array[0..92] of TOC3LocEntry = (
    (Key: 'tab.engine'; Text: (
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
    )),
    (Key: 'tab.mods'; Text: (
      'Mods',      { en }
      'Моды',      { ru }
      'Моди',      { uk }
      'Mods',      { de }
      'Mods',      { fr }
      'Mody',      { pl }
      'Mods',      { es }
      'Mod',       { it }
      'Módy',      { cs }
      'Mods',      { po }
      'Modlar'     { tu }
    )),
    (Key: 'hdr.engine'; Text: (
      'Engine Settings (Win64)',      { en }
      'Настройки движка (Win64)',     { ru }
      'Налаштування рушія (Win64)',   { uk }
      'Engine-Einstellungen (Win64)', { de }
      'Paramètres moteur (Win64)',    { fr }
      'Ustawienia silnika (Win64)',   { pl }
      'Ajustes del motor (Win64)',    { es }
      'Impostazioni motore (Win64)',  { it }
      'Nastavení enginu (Win64)',     { cs }
      'Definições do motor (Win64)',  { po }
      'Motor Ayarları (Win64)'        { tu }
    )),
    (Key: 'hdr.engine.display'; Text: (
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
    )),
    (Key: 'hdr.engine.hud'; Text: (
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
    )),
    (Key: 'hdr.mods'; Text: (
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
    )),
    (Key: 'hdr.mods.builtin'; Text: (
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
    )),
    (Key: 'hdr.mods.game'; Text: (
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
    )),
    (Key: 'opt.borderless'; Text: (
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
    )),
    (Key: 'opt.vsync'; Text: (
      'VSync',                    { en }
      'VSync',                    { ru }
      'VSync',                    { uk }
      'VSync',                    { de }
      'VSync',                    { fr }
      'VSync',                    { pl }
      'VSync',                    { es }
      'VSync',                    { it }
      'VSync',                    { cs }
      'VSync',                    { po }
      'VSync'                     { tu }
    )),
    (Key: 'opt.fpslimit'; Text: (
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
    )),
    (Key: 'opt.jit64'; Text: (
      'Script Accelerator (JIT64)', { en }
      'Скриптовый JIT64',           { ru }
      'Скриптовий JIT64',           { uk }
      'Skript-Turbo (JIT64)',       { de }
      'Accélérateur (JIT64)',       { fr }
      'Akcelerator (JIT64)',        { pl }
      'Acelerador (JIT64)',         { es }
      'Acceleratore (JIT64)',       { it }
      'Akcelerátor (JIT64)',        { cs }
      'Acelerador (JIT64)',         { po }
      'Hızlandırıcı (JIT64)'        { tu }
    )),
    (Key: 'opt.resident'; Text: (
      'Resident Assets (RAM)',    { en }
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
    )),
    (Key: 'opt.fastshadows'; Text: (
      'Fast Shadows (2x)',        { en }
      'Быстрые тени (1/2)',       { ru }
      'Швидкі тіні (1/2)',        { uk }
      'Schnelle Schatten (2x)',   { de }
      'Ombres rapides (2x)',      { fr }
      'Szybkie cienie (2x)',      { pl }
      'Sombras rápidas (2x)',     { es }
      'Ombre veloci (2x)',        { it }
      'Rychlé stíny (2x)',        { cs }
      'Sombras rápidas (2x)',     { po }
      'Hızlı Gölgeler (2x)'       { tu }
    )),
    (Key: 'opt.fpsmode'; Text: (
      'FPS Counter',              { en }
      'Счетчик FPS',              { ru }
      'Лічильник FPS',            { uk }
      'FPS-Zähler',               { de }
      'Compteur FPS',             { fr }
      'Licznik FPS',              { pl }
      'Contador de FPS',          { es }
      'Contatore FPS',            { it }
      'Počitadlo FPS',            { cs }
      'Contador de FPS',          { po }
      'FPS Sayacı'                { tu }
    )),
    (Key: 'opt.fpscorner'; Text: (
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
    )),
    (Key: 'opt.frametime'; Text: (
      'Frame Breakdown HUD (F11)',{ en }
      'Детализация кадра (F11)',  { ru }
      'Деталізація кадру (F11)',  { uk }
      'Frame-Breakdown (F11)',    { de }
      'Détails trame (F11)',      { fr }
      'Szczegóły klatki (F11)',   { pl }
      'Detalle de cuadro (F11)',  { es }
      'Dettagli frame (F11)',     { it }
      'Detail snímku (F11)',      { cs }
      'Detalhe quadro (F11)',     { po }
      'Kare Detayı HUD (F11)'     { tu }
    )),
    (Key: 'opt.fastunit'; Text: (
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
    )),
    (Key: 'opt.replaybar'; Text: (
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
    )),
    (Key: 'opt.autosnap'; Text: (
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
    )),
    (Key: 'opt.snapint'; Text: (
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
    )),
    (Key: 'val.off'; Text: (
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
    )),
    (Key: 'val.on'; Text: (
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
    )),
    (Key: 'val.adaptive'; Text: (
      'Adaptive', { en }
      'Адапт.',   { ru }
      'Адапт.',   { uk }
      'Adaptiv',  { de }
      'Adapt.',   { fr }
      'Adapt.',   { pl }
      'Adapt.',   { es }
      'Adatt.',   { it }
      'Adapt.',   { cs }
      'Adapt.',   { po }
      'Uyarl.'    { tu }
    )),
    (Key: 'val.unlimited'; Text: (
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
    )),
    (Key: 'val.fps'; Text: (
      'FPS', 'FPS', 'FPS', 'FPS', 'FPS', 'FPS', 'FPS', 'FPS', 'FPS', 'FPS', 'FPS'
    )),
    (Key: 'val.fpsfull'; Text: (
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
    )),
    (Key: 'val.tl'; Text: (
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
    )),
    (Key: 'val.tr'; Text: (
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
    )),
    (Key: 'val.bl'; Text: (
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
    )),
    (Key: 'val.br'; Text: (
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
    )),
    (Key: 'btn.save'; Text: (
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
    )),
    (Key: 'btn.defaults'; Text: (
      'Reset Defaults', { en }
      'По умолчанию',   { ru }
      'За замовч.',     { uk }
      'Standard',       { de }
      'Par défaut',     { fr }
      'Domyślne',       { pl }
      'Por defecto',    { es }
      'Predefiniti',    { it }
      'Výchozí',        { cs }
      'Padrão',         { po }
      'Varsayılan'      { tu }
    )),
    (Key: 'btn.applyreload'; Text: (
      'Apply & Reload',             { en }
      'Применить и перезагрузить',  { ru }
      'Застосувати й оновити',      { uk }
      'Anwenden & neu laden',       { de }
      'Appliquer et recharger',     { fr }
      'Zastosuj i przeładuj',       { pl }
      'Aplicar y recargar',         { es }
      'Applica e ricarica',         { it }
      'Použít a načíst',            { cs }
      'Aplicar e recarregar',       { po }
      'Uygula ve Yenile'            { tu }
    )),
    (Key: 'tag.mpsafe'; Text: (
      'MP Safe',    { en }
      'МП ОК',      { ru }
      'МП ОК',      { uk }
      'MP-Sicher',  { de }
      'MP Sûr',     { fr }
      'MP Bezp.',   { pl }
      'MP Seguro',  { es }
      'MP Sicuro',  { it }
      'MP Bezp.',   { cs }
      'MP Seguro',  { po }
      'MP Güvenli'  { tu }
    )),
    (Key: 'tag.sponly'; Text: (
      'SP Only',    { en }
      'Только СП',  { ru }
      'Лише СП',    { uk }
      'Nur SP',     { de }
      'Solo seul',  { fr }
      'Tylko SP',   { pl }
      'Solo SP',    { es }
      'Solo SP',    { it }
      'Jen SP',     { cs }
      'Apenas SP',  { po }
      'Sadece SP'   { tu }
    )),
    (Key: 'tag.workshop'; Text: (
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
    )),
    (Key: 'tag.local'; Text: (
      'Local',      { en }
      'Локальный',  { ru }
      'Локальний',  { uk }
      'Lokal',      { de }
      'Local',      { fr }
      'Lokalny',    { pl }
      'Local',      { es }
      'Locale',     { it }
      'Místní',     { cs }
      'Local',      { po }
      'Yerel'       { tu }
    )),
    (Key: 'msg.saved'; Text: (
      'Saved!',       { en }
      'Сохранено!',   { ru }
      'Збережено!',   { uk }
      'Gespeichert!', { de }
      'Enregistré!',  { fr }
      'Zapisano!',    { pl }
      '¡Guardado!',   { es }
      'Salvato!',     { it }
      'Uloženo!',     { cs }
      'Guardado!',    { po }
      'Kaydedildi!'   { tu }
    )),
    (Key: 'msg.reset'; Text: (
      'Reset to defaults',      { en }
      'Сброшено по умолчанию',  { ru }
      'Скинуто за замовч.',     { uk }
      'Zurückgesetzt',          { de }
      'Réinitialisé',           { fr }
      'Przywrócono domyślne',   { pl }
      'Restablecido',           { es }
      'Ripristinato',           { it }
      'Obnoveno výchozí',       { cs }
      'Reposto padrão',         { po }
      'Varsayılana sıfırlandı'  { tu }
    )),
    (Key: 'msg.nomods'; Text: (
      'No game or Steam Workshop mods found',           { en }
      'Игровые моды и моды Мастерской не найдены',      { ru }
      'Ігрові моди та моди Майстерні не знайдено',      { uk }
      'Keine Spiel- oder Steam-Workshop-Mods gefunden', { de }
      'Aucun mod de jeu ou Steam Workshop trouvé',      { fr }
      'Nie znaleziono modów gry ani Steam Workshop',    { pl }
      'No se encontraron mods del juego ni Workshop',   { es }
      'Nessuna mod di gioco o Steam Workshop trovata',  { it }
      'Nenalezeny žádné herní ani Workshop módy',       { cs }
      'Nenhum mod do jogo ou Steam Workshop achado',    { po }
      'Oyun veya Steam Atölye modu bulunamadı'          { tu }
    )),
    (Key: 'msg.menuonly'; Text: (
      'Return to Main Menu to switch mods',             { en }
      'Вернитесь в главное меню для смены модов',       { ru }
      'Поверніться в головне меню для зміни модів',     { uk }
      'Für Mod-Wechsel ins Hauptmenü zurück',           { de }
      'Revenez au menu principal pour changer de mods', { fr }
      'Wróć do menu głównego, aby zmienić mody',        { pl }
      'Vuelve al menú principal para cambiar mods',     { es }
      'Torna al menu principale per cambiare mod',      { it }
      'Pro změnu módů se vraťte do hlavního menu',      { cs }
      'Volte ao menu principal para mudar mods',        { po }
      'Modları değiştirmek için ana menüye dönün'       { tu }
    )),
    (Key: 'msg.pending'; Text: (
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
    )),
    (Key: 'tag.conflict'; Text: (
      'Conflict',   { en }
      'Конфликт',   { ru }
      'Конфлікт',   { uk }
      'Konflikt',   { de }
      'Conflit',    { fr }
      'Konflikt',   { pl }
      'Conflicto',  { es }
      'Conflitto',  { it }
      'Konflikt',   { cs }
      'Conflito',   { po }
      'Çakışma'     { tu }
    )),
    (Key: 'msg.conflict'; Text: (
      'Mod conflict detected! Disable one of the marked mods',       { en }
      'Обнаружен конфликт модов! Отключите один из отмеченных',      { ru }
      'Виявлено конфлікт модів! Вимкніть один із позначених',        { uk }
      'Mod-Konflikt erkannt! Deaktiviere eine markierte Mod',        { de }
      'Conflit de mods détecté ! Désactivez un mod marqué',          { fr }
      'Wykryto konflikt modów! Wyłącz jeden z oznaczonych',          { pl }
      '¡Conflicto de mods! Desactiva uno de los marcados',           { es }
      'Conflitto mod rilevato! Disattiva una delle mod segnate',     { it }
      'Zjištěn konflikt módů! Vypněte jeden z označených',           { cs }
      'Conflito de mods! Desative um dos mods marcados',             { po }
      'Mod çakışması! İşaretli modlardan birini kapatın'             { tu }
    )),
    (Key: 'mod.gpu_skinned_instancing'; Text: (
      'GPU Skinned Instancing',     { en }
      'GPU-инстансинг юнитов',      { ru }
      'GPU-інстансинг юнітів',      { uk }
      'GPU-Skinned-Instancing',     { de }
      'Instancing GPU animé',       { fr }
      'GPU instancing jednostek',   { pl }
      'Instanciado GPU animado',    { es }
      'Instancing GPU animato',     { it }
      'GPU instancing jednotek',    { cs }
      'Instancing GPU animado',     { po }
      'GPU Birim Örnekleme'         { tu }
    )),
    (Key: 'mod.auto_skinned_lod'; Text: (
      'Auto Skinned LOD',           { en }
      'Авто-LOD юнитов',            { ru }
      'Авто-LOD юнітів',            { uk }
      'Auto-LOD für Einheiten',     { de }
      'LOD auto des unités',        { fr }
      'Auto-LOD jednostek',         { pl }
      'Auto-LOD de unidades',       { es }
      'Auto-LOD unità',             { it }
      'Auto-LOD jednotek',          { cs }
      'Auto-LOD de unidades',       { po }
      'Oto. Birim LOD'              { tu }
    )),
    (Key: 'mod.mt_instance_prep'; Text: (
      'MT Render Prep',             { en }
      'Многопоточный рендер',       { ru }
      'Багатопотоковий рендер',     { uk }
      'Multithread-Render-Prep',    { de }
      'Prép. rendu multithread',    { fr }
      'Wielowątkowy render',        { pl }
      'Prep. render multihilo',     { es }
      'Prep. render multithread',   { it }
      'Vícevláknový render',        { cs }
      'Prep. render multithread',   { po }
      'Çok İş Parçacıklı Render'    { tu }
    )),
    (Key: 'mod.render_sim_decoupling'; Text: (
      'Render/Sim Decoupling',      { en }
      'Независимый рендер/сим',     { ru }
      'Незалежний рендер/сим',      { uk }
      'Render/Sim-Entkopplung',     { de }
      'Découplage rendu / sim',     { fr }
      'Rozdzielenie render/sym.',   { pl }
      'Desacople render / sim',     { es }
      'Disaccopp. render / sim',    { it }
      'Oddělení renderu a sim.',    { cs }
      'Desacopl. render / sim',     { po }
      'Render/Sim Ayrımı'           { tu }
    )),
    (Key: 'mod.idle_movement_fastpath'; Text: (
      'Idle Movement Fast Path',    { en }
      'Оптимизация стоящих',        { ru }
      'Оптимізація стоячих',        { uk }
      'Leerlauf-Bewegung Fast-Path',{ de }
      'Voie rapide unités au repos',{ fr }
      'Optymalizacja bezruchu',     { pl }
      'Ruta rápida de reposo',      { es }
      'Percorso rapido inattività', { it }
      'Optimalizace stojících',     { cs }
      'Via rápida de inatividade',  { po }
      'Boşta Hızlı Hareket Yolu'    { tu }
    )),
    (Key: 'mod.perf_scripts'; Text: (
      'Combat Script Optimizations',{ en }
      'Скрипт-оптимизации боя',     { ru }
      'Скрипт-оптимізації бою',     { uk }
      'Kampf-Skript-Optimierung',   { de }
      'Optim. scripts de combat',   { fr }
      'Optym. skryptów walki',      { pl }
      'Optim. scripts de combate',  { es }
      'Ottim. script di combatt.',  { it }
      'Optim. bojových skriptů',    { cs }
      'Otim. scripts de combate',   { po }
      'Savaş Betik İyileştirme'     { tu }
    )),
    (Key: 'mod.mt_sim_pool'; Text: (
      'MT Sim Pool',                 { en }
      'Многопоточная симуляция',     { ru }
      'Багатопотокова симуляція',    { uk }
      'Multithread-Simulation',      { de }
      'Simulation multithread',      { fr }
      'Wielowątkowa symulacja',      { pl }
      'Simulación multihilo',        { es }
      'Simulazione multithread',     { it }
      'Vícevláknová simulace',       { cs }
      'Simulação multithread',       { po }
      'Çok İş Parçacıklı Sim.'       { tu }
    )),
    (Key: 'mod.fast_parser_io'; Text: (
      'Fast Parser & I/O',           { en }
      'Быстрый парсер и IO',         { ru }
      'Швидкий парсер та IO',        { uk }
      'Schneller Parser & E/A',      { de }
      'Parseur et E/S rapides',      { fr }
      'Szybki parser i IO',          { pl }
      'Analizador y E/S rápidos',    { es }
      'Parser e I/O veloci',         { it }
      'Rychlý parser a I/O',         { cs }
      'Parser e E/S rápidos',        { po }
      'Hızlı Ayrıştırıcı ve G/Ç'     { tu }
    )),
    (Key: 'mod.fast_minimap'; Text: (
      'Fast Minimap',                { en }
      'Быстрая миникарта',           { ru }
      'Швидка мінікарта',            { uk }
      'Schnelle Minimap',            { de }
      'Minicarte rapide',            { fr }
      'Szybka minimapa',             { pl }
      'Minimapa rápido',             { es }
      'Minimappa veloce',            { it }
      'Rychlá minimapa',             { cs }
      'Minimapa rápido',             { po }
      'Hızlı Mini Harita'            { tu }
    )),
    (Key: 'mod.fast_path_spatial'; Text: (
      'Fast Path & Spatial',         { en }
      'Быстрый путь и сетка',        { ru }
      'Швидкий шлях та сітка',       { uk }
      'Schnelle Wegfindung & Grid',  { de }
      'Pathfinding et grille rapide',{ fr }
      'Szybkie ścieżki i siatka',    { pl }
      'Rutas y malla rápida',        { es }
      'Pathfinding e griglia veloce',{ it }
      'Rychlé cesty a mřížka',       { cs }
      'Rotas e grelha rápida',       { po }
      'Hızlı Yol Bulma ve Izgara'    { tu }
    )),
    (Key: 'sec.display'; Text: (
      'Display & HUD',               { en }
      'Экран и HUD',                 { ru }
      'Екран та HUD',                { uk }
      'Anzeige & HUD',               { de }
      'Affichage et HUD',            { fr }
      'Ekran i HUD',                 { pl }
      'Pantalla y HUD',              { es }
      'Schermo e HUD',               { it }
      'Obraz a HUD',                 { cs }
      'Ecrã e HUD',                  { po }
      'Ekran ve HUD'                 { tu }
    )),
    (Key: 'sec.perf'; Text: (
      'Performance & Graphics - MP OK',          { en }
      'Производительность и графика - МП ОК',    { ru }
      'Продуктивність і графіка - МП ОК',        { uk }
      'Leistung & Grafik - MP OK',               { de }
      'Performances et graphismes - MP OK',      { fr }
      'Wydajność i grafika - MP OK',             { pl }
      'Rendimiento y gráficos - MP OK',          { es }
      'Prestazioni e grafica - MP OK',           { it }
      'Výkon a grafika - MP OK',                 { cs }
      'Desempenho e gráficos - MP OK',           { po }
      'Performans ve Grafik - MP OK'             { tu }
    )),
    (Key: 'sec.gameplay'; Text: (
      'Gameplay - Single-Player Only (auto-off in MP)',        { en }
      'Геймплей - только одиночная игра, авто-выкл в МП',      { ru }
      'Геймплей - лише одиночна гра, авто-вимк у МП',          { uk }
      'Gameplay - Nur Einzelspieler (in MP aus)',              { de }
      'Gameplay - Solo uniquement (off en MP)',                { fr }
      'Rozgrywka - Tylko dla 1 gracza (wył. w MP)',            { pl }
      'Jugabilidad - Solo 1 jugador (off en MP)',              { es }
      'Gioco - Solo giocatore singolo (off in MP)',            { it }
      'Hratelnost - Pouze pro 1 hráče (vyp. v MP)',            { cs }
      'Jogabilidade - Apenas 1 jogador (off em MP)',           { po }
      'Oynanış - Sadece Tek Oyuncu (MP kapalı)'                { tu }
    )),
    (Key: 'sec.experimental'; Text: (
      'Experimental',                { en }
      'Экспериментальное',           { ru }
      'Експериментальне',            { uk }
      'Experimentell',               { de }
      'Expérimental',                { fr }
      'Eksperymentalne',             { pl }
      'Experimental',                { es }
      'Sperimentale',                { it }
      'Experimentální',              { cs }
      'Experimental',                { po }
      'Deneysel'                     { tu }
    )),
    (Key: 'opt.extzoom'; Text: (
      'Extended Camera Zoom',        { en }
      'Расширенный зум камеры',      { ru }
      'Розширений зум камери',       { uk }
      'Erweiterter Kamera-Zoom',     { de }
      'Zoom caméra étendu',          { fr }
      'Rozszerzony zoom kamery',     { pl }
      'Zoom de cámara ampliado',     { es }
      'Zoom telecamera esteso',      { it }
      'Rozšířený zoom kamery',       { cs }
      'Zoom de câmara ampliado',     { po }
      'Genişletilmiş Kamera Zoom'    { tu }
    )),
    (Key: 'opt.autocheckupd'; Text: (
      'Auto-check GitHub Updates',   { en }
      'Проверка обновлений GitHub',  { ru }
      'Перевірка оновлень GitHub',   { uk }
      'GitHub-Updates prüfen',       { de }
      'Vérifier mises à jour GitHub',{ fr }
      'Sprawdź aktualizacje GitHub', { pl }
      'Buscar actualizaciones GitHub',{ es }
      'Controlla aggiorn. GitHub',   { it }
      'Kontrola aktualizací GitHub', { cs }
      'Verificar atualiz. GitHub',   { po }
      'GitHub Güncellemelerini Den.' { tu }
    )),
    (Key: 'opt.autoapplyupd'; Text: (
      'Auto-apply Updates on Launch',{ en }
      'Авто-обновление при запуске', { ru }
      'Авто-оновлення при запуску',  { uk }
      'Updates beim Start anwenden', { de }
      'Mises à jour auto au lancem.',{ fr }
      'Auto-aktualizacja przy star.',{ pl }
      'Auto-actualizar al iniciar',  { es }
      'Auto-aggiorna all''avvio',    { it }
      'Auto-aktualizace při startu', { cs }
      'Auto-atualizar ao iniciar',   { po }
      'Başlangıçta Oto. Güncelle'    { tu }
    )),
    (Key: 'opt.preset'; Text: (
      'Performance Profile',         { en }
      'Профиль',                     { ru }
      'Профіль',                     { uk }
      'Leistungsprofil',             { de }
      'Profil de performance',       { fr }
      'Profil wydajności',           { pl }
      'Perfil de rendimiento',       { es }
      'Profilo prestazioni',         { it }
      'Profil výkonu',               { cs }
      'Perfil de desempenho',        { po }
      'Performans Profili'           { tu }
    )),
    (Key: 'opt.animdetail'; Text: (
      'Animation Quality',           { en }
      'Качество анимаций',           { ru }
      'Якість анімацій',             { uk }
      'Animationsqualität',          { de }
      'Qualité des animations',      { fr }
      'Jakość animacji',             { pl }
      'Calidad de animaciones',      { es }
      'Qualità animazioni',          { it }
      'Kvalita animací',             { cs }
      'Qualidade das animações',     { po }
      'Animasyon Kalitesi'           { tu }
    )),
    (Key: 'opt.unitlod'; Text: (
      'Unit Detail',                 { en }
      'Детализация юнитов',          { ru }
      'Деталізація юнітів',          { uk }
      'Einheitendetails',            { de }
      'Détail des unités',           { fr }
      'Szczegółowość jednostek',     { pl }
      'Detalle de unidades',         { es }
      'Dettaglio unità',             { it }
      'Detail jednotek',             { cs }
      'Detalhe das unidades',        { po }
      'Birim Detayı'                 { tu }
    )),
    (Key: 'opt.fastgfx'; Text: (
      'Effects & Rendering',         { en }
      'Эффекты и рендер',            { ru }
      'Ефекти та рендер',            { uk }
      'Effekte & Rendering',         { de }
      'Effets et rendu',             { fr }
      'Efekty i renderowanie',       { pl }
      'Efectos y renderizado',       { es }
      'Effetti e rendering',         { it }
      'Efekty a vykreslování',       { cs }
      'Efeitos e renderização',      { po }
      'Efektler ve İşleme'           { tu }
    )),
    (Key: 'opt.replayscrubber'; Text: (
      'Replay Scrubber & Panel (Unstable)',       { en }
      'Перемотка и панель реплея (Unstable)',     { ru }
      'Перемотка й панель реплею (Unstable)',     { uk }
      'Replay-Timeline & Panel (Unstable)',       { de }
      'Barre et curseur replay (Unstable)',       { fr }
      'Przewijanie i panel powtórki (Unstable)',  { pl }
      'Barra y control de replay (Unstable)',     { es }
      'Barra e controllo replay (Unstable)',      { it }
      'Ovládání a panel záznamu (Unstable)',      { cs }
      'Barra e controlo replay (Unstable)',       { po }
      'Tekrar Paneli ve Sarma (Unstable)'         { tu }
    )),
    (Key: 'val.preset.maxfps'; Text: (
      'Standard',                    { en }
      'Стандартный',                 { ru }
      'Стандартний',                 { uk }
      'Standard',                    { de }
      'Standard',                    { fr }
      'Standardowy',                 { pl }
      'Estándar',                    { es }
      'Standard',                    { it }
      'Standardní',                  { cs }
      'Padrão',                      { po }
      'Standart'                     { tu }
    )),
    (Key: 'val.preset.mega'; Text: (
      'Performance',                 { en }
      'Производительность',          { ru }
      'Продуктивність',              { uk }
      'Leistung',                    { de }
      'Performance',                 { fr }
      'Wydajność',                   { pl }
      'Rendimiento',                 { es }
      'Prestazioni',                 { it }
      'Výkon',                       { cs }
      'Desempenho',                  { po }
      'Performans'                   { tu }
    )),
    (Key: 'val.preset.ultra'; Text: (
      'Max Performance',             { en }
      'Макс. производительность',    { ru }
      'Макс. продуктивність',        { uk }
      'Max. Leistung',               { de }
      'Perf. maximale',              { fr }
      'Maks. wydajność',             { pl }
      'Máx. rendimiento',            { es }
      'Prestazioni max',             { it }
      'Max. výkon',                  { cs }
      'Máx. desempenho',             { po }
      'Maks. Performans'             { tu }
    )),
    (Key: 'val.preset.vanilla'; Text: (
      'No Optimizations',            { en }
      'Без оптимизаций',             { ru }
      'Без оптимізацій',             { uk }
      'Ohne Optimierungen',          { de }
      'Sans optimisations',          { fr }
      'Bez optymalizacji',           { pl }
      'Sin optimizaciones',          { es }
      'Senza ottimizzazioni',        { it }
      'Bez optimalizací',            { cs }
      'Sem otimizações',             { po }
      'Optimizasyonsuz'              { tu }
    )),
    (Key: 'val.preset.custom'; Text: (
      'Custom',                      { en }
      'Свой',                        { ru }
      'Власний',                     { uk }
      'Benutzerdef.',                { de }
      'Personnalisé',                { fr }
      'Własny',                      { pl }
      'Personalizado',               { es }
      'Personalizzato',              { it }
      'Vlastní',                     { cs }
      'Personalizado',               { po }
      'Özel'                         { tu }
    )),
    (Key: 'val.anim.full'; Text: (
      'Full',                        { en }
      'Полные',                      { ru }
      'Повні',                       { uk }
      'Voll',                        { de }
      'Complètes',                   { fr }
      'Pełne',                       { pl }
      'Completas',                   { es }
      'Complete',                    { it }
      'Plné',                        { cs }
      'Completas',                   { po }
      'Tam'                          { tu }
    )),
    (Key: 'val.anim.balanced'; Text: (
      'Balanced',                    { en }
      'Экономные',                   { ru }
      'Економні',                    { uk }
      'Ausgewogen',                  { de }
      'Équilibrées',                 { fr }
      'Oszczędne',                   { pl }
      'Equilibradas',                { es }
      'Bilanciate',                  { it }
      'Úsporné',                     { cs }
      'Equilibradas',                { po }
      'Dengeli'                      { tu }
    )),
    (Key: 'val.anim.minimal'; Text: (
      'Minimal',                     { en }
      'Минимальные',                 { ru }
      'Мінімальні',                  { uk }
      'Minimal',                     { de }
      'Minimales',                   { fr }
      'Minimalne',                   { pl }
      'Mínimas',                     { es }
      'Minime',                      { it }
      'Minimální',                   { cs }
      'Mínimas',                     { po }
      'Minimal'                      { tu }
    )),
    (Key: 'val.lod.vanilla'; Text: (
      'Vanilla',                     { en }
      'Ванилла',                     { ru }
      'Ваніла',                      { uk }
      'Vanilla',                     { de }
      'Vanilla',                     { fr }
      'Vanilla',                     { pl }
      'Vanilla',                     { es }
      'Vanilla',                     { it }
      'Vanilla',                     { cs }
      'Vanilla',                     { po }
      'Vanilla'                      { tu }
    )),
    (Key: 'val.lod.aggressive'; Text: (
      'Aggressive LOD',              { en }
      'Агрессивный LOD',             { ru }
      'Агресивний LOD',              { uk }
      'Aggressives LOD',             { de }
      'LOD agressif',                { fr }
      'Agresywny LOD',               { pl }
      'LOD agresivo',                { es }
      'LOD aggressivo',              { it }
      'Agresivní LOD',               { cs }
      'LOD agressivo',               { po }
      'Agresif LOD'                  { tu }
    )),
    (Key: 'val.lod.billboards'; Text: (
      '2D Billboards (Far)',         { en }
      '2D-спрайты вдали',            { ru }
      '2D-спрайти вдалині',          { uk }
      '2D-Sprites (Fern)',           { de }
      'Sprites 2D (Loin)',           { fr }
      'Sprite 2D (Daleko)',          { pl }
      'Sprites 2D (Lejos)',          { es }
      'Sprite 2D (Lontano)',         { it }
      '2D sprity v dálce',           { cs }
      'Sprites 2D (Longe)',          { po }
      '2D Sprite (Uzak)'             { tu }
    )),
    (Key: 'val.gfx.normal'; Text: (
      'Normal',                      { en }
      'Обычная',                     { ru }
      'Звичайна',                    { uk }
      'Normal',                      { de }
      'Normale',                     { fr }
      'Normalna',                    { pl }
      'Normal',                      { es }
      'Normale',                     { it }
      'Normální',                    { cs }
      'Normal',                      { po }
      'Normal'                       { tu }
    )),
    (Key: 'val.gfx.fast'; Text: (
      'Fast',                        { en }
      'Быстрая',                     { ru }
      'Швидка',                      { uk }
      'Schnell',                     { de }
      'Rapide',                      { fr }
      'Szybka',                      { pl }
      'Rápida',                      { es }
      'Veloce',                      { it }
      'Rychlá',                      { cs }
      'Rápida',                      { po }
      'Hızlı'                        { tu }
    )),
    (Key: 'val.gfx.ultra'; Text: (
      'Ultra Compressed',            { en }
      'Ультра-сжатая',               { ru }
      'Ультра-стиснута',             { uk }
      'Ultra-Komprimiert',           { de }
      'Ultra compressée',            { fr }
      'Ultra skompresowana',         { pl }
      'Ultra comprimida',            { es }
      'Ultra compressa',             { it }
      'Ultra komprimovaná',          { cs }
      'Ultra comprimida',            { po }
      'Ultra Sıkıştırılmış'          { tu }
    )),
    (Key: 'lbl.mods.active'; Text: (
      'Active',                      { en }
      'Активно',                     { ru }
      'Активно',                     { uk }
      'Aktiv',                       { de }
      'Actifs',                      { fr }
      'Aktywne',                     { pl }
      'Activos',                     { es }
      'Attive',                      { it }
      'Aktivní',                     { cs }
      'Ativos',                      { po }
      'Aktif'                        { tu }
    )),
    (Key: 'val.qual.veryhigh'; Text: (
      'Very High',                   { en }
      'Очень высокое',               { ru }
      'Дуже високе',                 { uk }
      'Sehr hoch',                   { de }
      'Très élevé',                  { fr }
      'Bardzo wysokie',              { pl }
      'Muy alto',                    { es }
      'Molto alto',                  { it }
      'Velmi vysoké',                { cs }
      'Muito alto',                  { po }
      'Çok Yüksek'                   { tu }
    )),
    (Key: 'val.qual.high'; Text: (
      'High',                        { en }
      'Высокое',                     { ru }
      'Високе',                      { uk }
      'Hoch',                        { de }
      'Élevé',                       { fr }
      'Wysokie',                     { pl }
      'Alto',                        { es }
      'Alto',                        { it }
      'Vysoké',                      { cs }
      'Alto',                        { po }
      'Yüksek'                       { tu }
    )),
    (Key: 'val.qual.medium'; Text: (
      'Medium',                      { en }
      'Среднее',                     { ru }
      'Середнє',                     { uk }
      'Mittel',                      { de }
      'Moyen',                       { fr }
      'Średnie',                     { pl }
      'Medio',                       { es }
      'Medio',                       { it }
      'Střední',                     { cs }
      'Médio',                       { po }
      'Orta'                         { tu }
    )),
    (Key: 'val.qual.low'; Text: (
      'Low',                         { en }
      'Низкое',                      { ru }
      'Низьке',                      { uk }
      'Niedrig',                     { de }
      'Bas',                         { fr }
      'Niskie',                      { pl }
      'Bajo',                        { es }
      'Basso',                       { it }
      'Nízké',                       { cs }
      'Baixo',                       { po }
      'Düşük'                        { tu }
    )),
    (Key: 'val.qual.low2d'; Text: (
      'Low (2D Far)',                { en }
      'Низкое (2D вдали)',           { ru }
      'Низьке (2D вдалині)',         { uk }
      'Niedrig (2D fern)',           { de }
      'Bas (2D loin)',               { fr }
      'Niskie (2D daleko)',          { pl }
      'Bajo (2D lejos)',             { es }
      'Basso (2D lontano)',          { it }
      'Nízké (2D v dálce)',          { cs }
      'Baixo (2D longe)',            { po }
      'Düşük (2D Uzak)'              { tu }
    )),
    (Key: 'btn.advanced'; Text: (
      'Advanced...',                 { en }
      'Расширенные...',              { ru }
      'Розширені...',                { uk }
      'Erweitert...',                { de }
      'Avancé...',                   { fr }
      'Zaawansowane...',             { pl }
      'Avanzado...',                 { es }
      'Avanzate...',                 { it }
      'Pokročilé...',                { cs }
      'Avançado...',                 { po }
      'Gelişmiş...'                  { tu }
    )),
    (Key: 'btn.back'; Text: (
      'Back',                        { en }
      'Назад',                       { ru }
      'Назад',                       { uk }
      'Zurück',                      { de }
      'Retour',                      { fr }
      'Wstecz',                      { pl }
      'Atrás',                       { es }
      'Indietro',                    { it }
      'Zpět',                        { cs }
      'Voltar',                      { po }
      'Geri'                         { tu }
    )),
    (Key: 'hdr.engine.advanced'; Text: (
      'Advanced Engine Settings',    { en }
      'Расширенные настройки движка',{ ru }
      'Розширені налаштування рушія',{ uk }
      'Erweiterte Engine-Optionen',  { de }
      'Paramètres avancés du moteur',{ fr }
      'Zaawansowane ustawienia silnika',{ pl }
      'Ajustes avanzados del motor', { es }
      'Impostazioni avanzate motore',{ it }
      'Pokročilá nastavení enginu',  { cs }
      'Opções avançadas do motor',   { po }
      'Gelişmiş Motor Ayarları'      { tu }
    )),
    (Key: 'sec.hud'; Text: (
      'HUD & Updates',               { en }
      'HUD и обновления',            { ru }
      'HUD та оновлення',            { uk }
      'HUD & Updates',               { de }
      'HUD et mises à jour',         { fr }
      'HUD i aktualizacje',          { pl }
      'HUD y actualizaciones',       { es }
      'HUD e aggiornamenti',         { it }
      'HUD a aktualizace',           { cs }
      'HUD e atualizações',          { po }
      'HUD ve Güncellemeler'         { tu }
    )),
    (Key: 'val.qual.standard'; Text: (
      'Standard',                    { en }
      'Стандартное',                 { ru }
      'Стандартне',                  { uk }
      'Standard',                    { de }
      'Standard',                    { fr }
      'Standardowe',                 { pl }
      'Estándar',                    { es }
      'Standard',                    { it }
      'Standardní',                  { cs }
      'Padrão',                      { po }
      'Standart'                     { tu }
    )),
    (Key: 'sec.advanced'; Text: (
      'Advanced',                    { en }
      'Расширенные',                 { ru }
      'Розширені',                   { uk }
      'Erweitert',                   { de }
      'Avancé',                      { fr }
      'Zaawansowane',                { pl }
      'Avanzado',                    { es }
      'Avanzate',                    { it }
      'Pokročilé',                   { cs }
      'Avançado',                    { po }
      'Gelişmiş'                     { tu }
    ))
  );

  cBuiltinModNames: array[bmReplayScrubber..bmFastShadows, TPortUILang] of AnsiString = (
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

var
  gOC3WallTimeQpcFreq: Int64 = 0;
  gUnitControlValid: Boolean = False;
  gUnitControlDidTeardown: Boolean = False;
  gUnitControlInvalidated: Boolean = False;
  gUnitControlLastCnt: Integer = 0;
  gUnitControlLastHash: Integer = 0;
  gUnitControlLastMs: Int64 = 0;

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

function GetCurrentPortLang: TPortUILang;
var
  LocalePath: AnsiString;
begin
  if (gProject <> nil) and (gProject.Resources <> nil) then
  begin
    LocalePath := gProject.Resources.GetLocaleTableFileName;
    if LocalePath = '' then
      LocalePath := gProject.Resources.GetLocaleTableListFileName;
    if LocalePath <> '' then
      SyncPortUILangFromLocalePath(LocalePath);
  end;
  Result := GetPortUILang;
end;

function Utf8ToNativeGuiAnsi(const Utf8: AnsiString; Lang: TPortUILang): AnsiString;
var
  I, SrcLen, WideLen, DstLen: Integer;
  HasHighByte: Boolean;
  WStr: WideString;
  CP: Cardinal;
begin
  Result := Utf8;
  SrcLen := Length(Utf8);
  if SrcLen = 0 then
    Exit;

  HasHighByte := False;
  for I := 1 to SrcLen do
  begin
    if Ord(Utf8[I]) >= 128 then
    begin
      HasHighByte := True;
      Break;
    end;
  end;
  if not HasHighByte then
    Exit;

  WideLen := MultiByteToWideChar(CP_UTF8, 0, PAnsiChar(Utf8), SrcLen, nil, 0);
  if WideLen <= 0 then
    Exit;

  WStr := '';
  SetLength(WStr, WideLen);
  if MultiByteToWideChar(CP_UTF8, 0, PAnsiChar(Utf8), SrcLen, PWideChar(WStr), WideLen) <= 0 then
    Exit;

  CP := GetLangAnsiCodePage(Lang);
  DstLen := WideCharToMultiByte(CP, 0, PWideChar(WStr), WideLen, nil, 0, nil, nil);
  if DstLen > 0 then
  begin
    SetLength(Result, DstLen);
    WideCharToMultiByte(CP, 0, PWideChar(WStr), WideLen, PAnsiChar(Result), DstLen, nil, nil);
  end;
end;

function EnsureNativeGuiAnsi(const Raw: AnsiString; Lang: TPortUILang): AnsiString;
var
  I, SrcLen, WideLen, DstLen: Integer;
  HasHighByte: Boolean;
  WStr: WideString;
  CP: Cardinal;
begin
  Result := Raw;
  SrcLen := Length(Raw);
  if SrcLen = 0 then
    Exit;

  HasHighByte := False;
  for I := 1 to SrcLen do
  begin
    if Ord(Raw[I]) >= 128 then
    begin
      HasHighByte := True;
      Break;
    end;
  end;
  if not HasHighByte then
    Exit;

  { Only transcode if Raw is strictly valid UTF-8; preserve legacy ANSI titles }
  WideLen := MultiByteToWideChar(CP_UTF8, cMbErrInvalidChars, PAnsiChar(Raw), SrcLen, nil, 0);
  if WideLen <= 0 then
    Exit;

  WStr := '';
  SetLength(WStr, WideLen);
  if MultiByteToWideChar(CP_UTF8, cMbErrInvalidChars, PAnsiChar(Raw), SrcLen, PWideChar(WStr), WideLen) <= 0 then
    Exit;

  CP := GetLangAnsiCodePage(Lang);
  DstLen := WideCharToMultiByte(CP, 0, PWideChar(WStr), WideLen, nil, 0, nil, nil);
  if DstLen > 0 then
  begin
    SetLength(Result, DstLen);
    WideCharToMultiByte(CP, 0, PWideChar(WStr), WideLen, PAnsiChar(Result), DstLen, nil, nil);
  end;
end;

function FormatFloat1Invariant(Value: Single): AnsiString;
var
  S: ShortString;
begin
  if Value < 0.0 then
    Value := 0.0;
  System.Str(Value:0:1, S);
  Result := Trim(AnsiString(S));
end;

procedure ApplyLiveSettingsNow;
var
  S: PPortSettings;
  Ov: TReplayLiveOverlay;
begin
  S := GetPortSettings;
  if S = nil then
    Exit;

  BuiltinModsSyncFromSettings;

  if GlobalScriptJIT64 <> nil then
    GlobalScriptJIT64.Enabled := S^.ScriptJIT64;

  if (gProject <> nil) and (gProject.FViewer <> nil) then
  begin
    if S^.VSyncMode = cVSyncOff then
      gProject.FViewer.SetVSyncMode(vsmNoSync)
    else
      gProject.FViewer.SetVSyncMode(vsmSync);
  end;

  Ov := GetReplayLiveOverlay;
  if Ov <> nil then
  begin
    Ov.SetShowFpsOverlay(S^.ShowFpsOverlay);
    Ov.SetFpsOverlayMode(S^.FpsOverlayMode);
    Ov.SetFpsOverlayCorner(S^.FpsOverlayCorner);
    Ov.SetShowReplayBar(S^.ShowReplayHud and S^.ModReplayScrubber);
  end;
end;

{------------------------------------------------------------------------------
  1. Engine Settings (XPortSettings)
------------------------------------------------------------------------------}

function DScriptOC3_GetPortBool(const key: AnsiString): Boolean; stdcall;
var
  S: PPortSettings;
  K: AnsiString;
begin
  Result := False;
  S := GetPortSettings;
  if S = nil then
    Exit;
  K := LowerCase(Trim(key));
  if K = 'borderless' then
    Result := S^.BorderlessFullscreen
  else if K = 'jit64' then
    Result := S^.ScriptJIT64
  else if K = 'residentassets' then
    Result := S^.KeepAssetsResidentWin64
  else if K = 'fastshadows' then
    Result := S^.ShadowUpdateInterval >= 2
  else if K = 'frametimehud' then
    Result := S^.ShowFrameTimeBreakdown
  else if K = 'fastunit' then
    Result := S^.FastUnitResponse
  else if (K = 'replayscrubber') or (K = 'replay_scrubber') or (K = 'modreplayscrubber') then
    Result := S^.ModReplayScrubber
  else if K = 'replaybar' then
    Result := S^.ShowReplayHud
  else if K = 'autosnapshots' then
    Result := S^.ReplayAutoSnapshots
  else if (K = 'extendedzoom') or (K = 'extended_zoom') or (K = 'extendedcamerazoom') then
    Result := S^.ExtendedCameraZoom and S^.ModExtendedZoom
  else if (K = 'autocheckupdates') or (K = 'auto_check_updates') then
    Result := S^.AutoCheckUpdates
  else if (K = 'autoapplyupdates') or (K = 'auto_apply_updates') then
    Result := S^.AutoApplyUpdates
  else if K = 'vsync' then
    Result := S^.VSyncMode <> cVSyncOff
  else if K = 'fpsmode' then
    Result := S^.FpsOverlayMode > cFpsOverlayOff
  else if (K = 'gpu_skinned_instancing') or (K = 'gpuskinnedinstancing') then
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
  else
    Result := PortSettingGetBoolByKey(K, False);
end;

procedure DScriptOC3_SetPortBool(const key: AnsiString; const val: Boolean); stdcall;
var
  S: PPortSettings;
  K: AnsiString;
  Changed: Boolean;
begin
  S := GetPortSettings;
  if S = nil then
    Exit;
  K := LowerCase(Trim(key));
  Changed := True;
  if K = 'borderless' then
    S^.BorderlessFullscreen := val
  else if K = 'jit64' then
    S^.ScriptJIT64 := val
  else if K = 'residentassets' then
    S^.KeepAssetsResidentWin64 := val
  else if K = 'fastshadows' then
  begin
    if val then
      S^.ShadowUpdateInterval := 2
    else
      S^.ShadowUpdateInterval := 1;
  end
  else if K = 'frametimehud' then
    S^.ShowFrameTimeBreakdown := val
  else if K = 'fastunit' then
    S^.FastUnitResponse := val
  else if (K = 'replayscrubber') or (K = 'replay_scrubber') or (K = 'modreplayscrubber') then
    SetReplayScrubberEnabled(S^, val)
  else if K = 'replaybar' then
    S^.ShowReplayHud := val
  else if K = 'autosnapshots' then
    S^.ReplayAutoSnapshots := val
  else if (K = 'extendedzoom') or (K = 'extended_zoom') or (K = 'extendedcamerazoom') then
  begin
    S^.ExtendedCameraZoom := val;
    S^.ModExtendedZoom := val;
  end
  else if (K = 'autocheckupdates') or (K = 'auto_check_updates') then
    S^.AutoCheckUpdates := val
  else if (K = 'autoapplyupdates') or (K = 'auto_apply_updates') then
    S^.AutoApplyUpdates := val
  else if K = 'vsync' then
  begin
    if val then
      S^.VSyncMode := cVSyncOn
    else
      S^.VSyncMode := cVSyncOff;
  end
  else if K = 'fpsmode' then
    SetShowFpsOverlay(S^, val)
  else if (K = 'gpu_skinned_instancing') or (K = 'gpuskinnedinstancing') then
    S^.GpuSkinnedInstancing := val
  else if (K = 'auto_skinned_lod') or (K = 'autoskinnedlod') then
    S^.AutoSkinnedLod := val
  else if (K = 'mt_instance_prep') or (K = 'mtinstanceprep') then
    S^.MtInstancePrep := val
  else if (K = 'render_sim_decoupling') or (K = 'rendersimdecoupling') then
    S^.RenderSimDecoupling := val
  else if (K = 'idle_movement_fastpath') or (K = 'idlemovementfastpath') then
    S^.IdleMovementFastPath := val
  else if (K = 'perf_scripts') or (K = 'perfscripts') or (K = 'modperfscripts') then
    S^.ModPerfScripts := val
  else if (K = 'mt_sim_pool') or (K = 'mtsimpool') then
    S^.MtSimPool := val
  else if (K = 'fast_parser_io') or (K = 'fastparserio') then
    S^.FastParserAndIO := val
  else if (K = 'fast_minimap') or (K = 'fastminimap') then
    S^.FastMinimap := val
  else if (K = 'fast_path_spatial') or (K = 'fastpathspatial') then
    S^.FastPathAndSpatial := val
  else
    Changed := False;

  if Changed then
  begin
    SavePortSettings;
    ApplyLiveSettingsNow;
  end;
end;

function DScriptOC3_GetPortInt(const key: AnsiString): Integer; stdcall;
var
  S: PPortSettings;
  K: AnsiString;
begin
  Result := 0;
  S := GetPortSettings;
  if S = nil then
    Exit;
  K := LowerCase(Trim(key));
  if K = 'vsync' then
    Result := S^.VSyncMode
  else if K = 'fpslimit' then
    Result := S^.FpsLimit
  else if K = 'fpsmode' then
    Result := S^.FpsOverlayMode
  else if K = 'fpscorner' then
    Result := S^.FpsOverlayCorner
  else if K = 'snapinterval' then
    Result := S^.ReplaySnapshotMinRealSec
  else if (K = 'animdetail') or (K = 'anim_detail') or (K = 'animdetailmode') then
    Result := S^.AnimDetailMode
  else if (K = 'unitlod') or (K = 'unit_lod') or (K = 'unitlodmode') then
    Result := S^.UnitLodMode
  else if (K = 'fastgraphics') or (K = 'fast_graphics') or (K = 'fastgraphicsmode') then
    Result := S^.FastGraphicsMode
  else if (K = 'perfpreset') or (K = 'perf_preset') then
    Result := PortSettingsDetectPreset
  else if (K = 'replayscrubber') or (K = 'replay_scrubber') or (K = 'modreplayscrubber') then
    Result := Ord(S^.ModReplayScrubber)
  else if (K = 'extendedzoom') or (K = 'extended_zoom') or (K = 'extendedcamerazoom') then
    Result := Ord(S^.ExtendedCameraZoom and S^.ModExtendedZoom)
  else if (K = 'autocheckupdates') or (K = 'auto_check_updates') then
    Result := Ord(S^.AutoCheckUpdates)
  else if (K = 'autoapplyupdates') or (K = 'auto_apply_updates') then
    Result := Ord(S^.AutoApplyUpdates)
  else if K = 'borderless' then
    Result := Ord(S^.BorderlessFullscreen)
  else if K = 'jit64' then
    Result := Ord(S^.ScriptJIT64)
  else if K = 'residentassets' then
    Result := Ord(S^.KeepAssetsResidentWin64)
  else if K = 'fastshadows' then
    Result := Ord(S^.ShadowUpdateInterval >= 2)
  else if K = 'frametimehud' then
    Result := Ord(S^.ShowFrameTimeBreakdown)
  else if K = 'fastunit' then
    Result := Ord(S^.FastUnitResponse)
  else if K = 'replaybar' then
    Result := Ord(S^.ShowReplayHud)
  else if K = 'autosnapshots' then
    Result := Ord(S^.ReplayAutoSnapshots)
  else if (K = 'gpu_skinned_instancing') or (K = 'gpuskinnedinstancing') then
    Result := Ord(S^.GpuSkinnedInstancing)
  else if (K = 'auto_skinned_lod') or (K = 'autoskinnedlod') then
    Result := Ord(S^.AutoSkinnedLod)
  else if (K = 'mt_instance_prep') or (K = 'mtinstanceprep') then
    Result := Ord(S^.MtInstancePrep)
  else if (K = 'render_sim_decoupling') or (K = 'rendersimdecoupling') then
    Result := Ord(S^.RenderSimDecoupling)
  else if (K = 'idle_movement_fastpath') or (K = 'idlemovementfastpath') then
    Result := Ord(S^.IdleMovementFastPath)
  else if (K = 'perf_scripts') or (K = 'perfscripts') or (K = 'modperfscripts') then
    Result := Ord(S^.ModPerfScripts)
  else if (K = 'mt_sim_pool') or (K = 'mtsimpool') then
    Result := Ord(S^.MtSimPool)
  else if (K = 'fast_parser_io') or (K = 'fastparserio') then
    Result := Ord(S^.FastParserAndIO)
  else if (K = 'fast_minimap') or (K = 'fastminimap') then
    Result := Ord(S^.FastMinimap)
  else if (K = 'fast_path_spatial') or (K = 'fastpathspatial') then
    Result := Ord(S^.FastPathAndSpatial);
end;

procedure DScriptOC3_SetPortInt(const key: AnsiString; const val: Integer); stdcall;
var
  S: PPortSettings;
  K: AnsiString;
  V: Integer;
  Changed: Boolean;
begin
  S := GetPortSettings;
  if S = nil then
    Exit;
  K := LowerCase(Trim(key));
  Changed := True;
  if K = 'vsync' then
  begin
    V := val;
    if V < cVSyncOff then V := cVSyncOff
    else if V > cVSyncAdaptive then V := cVSyncAdaptive;
    S^.VSyncMode := V;
  end
  else if K = 'fpslimit' then
  begin
    V := val;
    if V < 0 then V := 0;
    S^.FpsLimit := V;
  end
  else if K = 'fpsmode' then
    SetFpsOverlayMode(S^, val)
  else if K = 'fpscorner' then
  begin
    V := val;
    if V < cCornerTopLeft then V := cCornerTopLeft
    else if V > cCornerBottomRight then V := cCornerBottomRight;
    S^.FpsOverlayCorner := V;
  end
  else if K = 'snapinterval' then
  begin
    V := val;
    if V < 5 then V := 5
    else if V > 300 then V := 300;
    S^.ReplaySnapshotMinRealSec := V;
  end
  else if (K = 'animdetail') or (K = 'anim_detail') or (K = 'animdetailmode') then
  begin
    V := val;
    if V < cAnimDetailFull then V := cAnimDetailFull
    else if V > cAnimDetailMinimal then V := cAnimDetailMinimal;
    S^.AnimDetailMode := V;
  end
  else if (K = 'unitlod') or (K = 'unit_lod') or (K = 'unitlodmode') then
  begin
    V := val;
    if V < cUnitLodVanilla then V := cUnitLodVanilla
    else if V > cUnitLodBillboards then V := cUnitLodBillboards;
    S^.UnitLodMode := V;
  end
  else if (K = 'fastgraphics') or (K = 'fast_graphics') or (K = 'fastgraphicsmode') then
  begin
    V := val;
    if V < cFastGraphicsNormal then V := cFastGraphicsNormal
    else if V > cFastGraphicsUltra then V := cFastGraphicsUltra;
    S^.FastGraphicsMode := V;
  end
  else if (K = 'perfpreset') or (K = 'perf_preset') then
    PortSettingsApplyPreset(val)
  else if (K = 'replayscrubber') or (K = 'replay_scrubber') or (K = 'modreplayscrubber') then
    SetReplayScrubberEnabled(S^, val <> 0)
  else if (K = 'extendedzoom') or (K = 'extended_zoom') or (K = 'extendedcamerazoom') then
  begin
    S^.ExtendedCameraZoom := val <> 0;
    S^.ModExtendedZoom := val <> 0;
  end
  else if (K = 'autocheckupdates') or (K = 'auto_check_updates') then
    S^.AutoCheckUpdates := val <> 0
  else if (K = 'autoapplyupdates') or (K = 'auto_apply_updates') then
    S^.AutoApplyUpdates := val <> 0
  else if K = 'borderless' then
    S^.BorderlessFullscreen := val <> 0
  else if K = 'jit64' then
    S^.ScriptJIT64 := val <> 0
  else if K = 'residentassets' then
    S^.KeepAssetsResidentWin64 := val <> 0
  else if K = 'fastshadows' then
  begin
    if val <> 0 then
      S^.ShadowUpdateInterval := 2
    else
      S^.ShadowUpdateInterval := 1;
  end
  else if K = 'frametimehud' then
    S^.ShowFrameTimeBreakdown := val <> 0
  else if K = 'fastunit' then
    S^.FastUnitResponse := val <> 0
  else if K = 'replaybar' then
    S^.ShowReplayHud := val <> 0
  else if K = 'autosnapshots' then
    S^.ReplayAutoSnapshots := val <> 0
  else if (K = 'gpu_skinned_instancing') or (K = 'gpuskinnedinstancing') then
    S^.GpuSkinnedInstancing := val <> 0
  else if (K = 'auto_skinned_lod') or (K = 'autoskinnedlod') then
    S^.AutoSkinnedLod := val <> 0
  else if (K = 'mt_instance_prep') or (K = 'mtinstanceprep') then
    S^.MtInstancePrep := val <> 0
  else if (K = 'render_sim_decoupling') or (K = 'rendersimdecoupling') then
    S^.RenderSimDecoupling := val <> 0
  else if (K = 'idle_movement_fastpath') or (K = 'idlemovementfastpath') then
    S^.IdleMovementFastPath := val <> 0
  else if (K = 'perf_scripts') or (K = 'perfscripts') or (K = 'modperfscripts') then
    S^.ModPerfScripts := val <> 0
  else if (K = 'mt_sim_pool') or (K = 'mtsimpool') then
    S^.MtSimPool := val <> 0
  else if (K = 'fast_parser_io') or (K = 'fastparserio') then
    S^.FastParserAndIO := val <> 0
  else if (K = 'fast_minimap') or (K = 'fastminimap') then
    S^.FastMinimap := val <> 0
  else if (K = 'fast_path_spatial') or (K = 'fastpathspatial') then
    S^.FastPathAndSpatial := val <> 0
  else
    Changed := False;

  if Changed then
  begin
    SavePortSettings;
    ApplyLiveSettingsNow;
  end;
end;

function DScriptOC3_SavePortSettings: Boolean; stdcall;
begin
  BuiltinModsSyncFromSettings;
  Result := SavePortSettings;
  ApplyLiveSettingsNow;
end;

procedure DScriptOC3_ResetPortSettings; stdcall;
var
  S: PPortSettings;
begin
  S := GetPortSettings;
  if S <> nil then
  begin
    S^ := DefaultPortSettings;
    NormalizePortSettings(S^);
  end;
  SavePortSettings;
  ApplyLiveSettingsNow;
end;

function DScriptOC3_GetPerfPreset: Integer; stdcall;
begin
  Result := PortSettingsDetectPreset;
end;

procedure DScriptOC3_ApplyPerfPreset(const preset: Integer); stdcall;
begin
  PortSettingsApplyPreset(preset);
  SavePortSettings;
  ApplyLiveSettingsNow;
end;

{------------------------------------------------------------------------------
  2. 11-Language Native Codepage Localization
------------------------------------------------------------------------------}

function DScriptOC3_GetLocText(const key: AnsiString): AnsiString; stdcall;
var
  K: AnsiString;
  Lang: TPortUILang;
  I: Integer;
begin
  K := LowerCase(Trim(key));
  if K = '' then
  begin
    Result := '';
    Exit;
  end;
  Lang := GetCurrentPortLang;
  for I := Low(cOC3LocTable) to High(cOC3LocTable) do
  begin
    if cOC3LocTable[I].Key = K then
    begin
      Result := Utf8ToNativeGuiAnsi(cOC3LocTable[I].Text[Lang], Lang);
      Exit;
    end;
  end;
  Result := key;
end;

{------------------------------------------------------------------------------
  3. Built-in Engine Mods (XBuiltinMods)
------------------------------------------------------------------------------}

function DScriptOC3_BuiltinModCount: Integer; stdcall;
begin
  Result := BuiltinModCount;
end;

function DScriptOC3_BuiltinModGetName(const idx: Integer): AnsiString; stdcall;
var
  Lang: TPortUILang;
  ModId: TBuiltinModId;
begin
  if (idx < 0) or (idx >= BuiltinModCount) then
  begin
    Result := '';
    Exit;
  end;
  ModId := TBuiltinModId(idx);
  case ModId of
    bmGpuSkinnedInstancing:
      Result := DScriptOC3_GetLocText('mod.gpu_skinned_instancing');
    bmAutoSkinnedLod:
      Result := DScriptOC3_GetLocText('mod.auto_skinned_lod');
    bmMtInstancePrep:
      Result := DScriptOC3_GetLocText('mod.mt_instance_prep');
    bmRenderSimDecoupling:
      Result := DScriptOC3_GetLocText('mod.render_sim_decoupling');
    bmIdleMovementFastPath:
      Result := DScriptOC3_GetLocText('mod.idle_movement_fastpath');
    bmPerfScripts:
      Result := DScriptOC3_GetLocText('mod.perf_scripts');
    bmMtSimPool:
      Result := DScriptOC3_GetLocText('mod.mt_sim_pool');
    bmFastParserAndIO:
      Result := DScriptOC3_GetLocText('mod.fast_parser_io');
    bmFastMinimap:
      Result := DScriptOC3_GetLocText('mod.fast_minimap');
    bmFastPathAndSpatial:
      Result := DScriptOC3_GetLocText('mod.fast_path_spatial');
  else
    Lang := GetCurrentPortLang;
    Result := Utf8ToNativeGuiAnsi(cBuiltinModNames[ModId, Lang], Lang);
  end;
end;

function DScriptOC3_BuiltinModIsMpSafe(const idx: Integer): Boolean; stdcall;
begin
  if (idx < 0) or (idx >= BuiltinModCount) then
  begin
    Result := False;
    Exit;
  end;
  Result := BuiltinModGetInfo(idx).MpSafe;
end;

function DScriptOC3_BuiltinModIsEnabled(const idx: Integer): Boolean; stdcall;
begin
  if (idx < 0) or (idx >= BuiltinModCount) then
  begin
    Result := False;
    Exit;
  end;
  Result := BuiltinModIsEnabled(TBuiltinModId(idx));
end;

procedure DScriptOC3_BuiltinModSetEnabled(const idx: Integer; const val: Boolean); stdcall;
begin
  if (idx < 0) or (idx >= BuiltinModCount) then
    Exit;
  BuiltinModSetEnabled(TBuiltinModId(idx), val);
  BuiltinModsSyncToSettings;
  SavePortSettings;
  ApplyLiveSettingsNow;
end;

{------------------------------------------------------------------------------
  4. Game & Workshop Mods (XLiveModSwitcher)
------------------------------------------------------------------------------}

procedure DScriptOC3_ModRefresh; stdcall;
begin
  LiveModRefreshList;
end;

function DScriptOC3_ModCount: Integer; stdcall;
begin
  Result := LiveModCount;
end;

function DScriptOC3_ModGetTitle(const idx: Integer): AnsiString; stdcall;
var
  Entry: TLiveModEntry;
begin
  if (idx < 0) or (idx >= LiveModCount) then
  begin
    Result := '';
    Exit;
  end;
  Entry := LiveModGetEntry(idx);
  Result := EnsureNativeGuiAnsi(Entry.Title, GetCurrentPortLang);
end;

function DScriptOC3_ModIsWorkshop(const idx: Integer): Boolean; stdcall;
begin
  if (idx < 0) or (idx >= LiveModCount) then
  begin
    Result := False;
    Exit;
  end;
  Result := LiveModGetEntry(idx).IsWorkshop;
end;

function DScriptOC3_ModIsEnabled(const idx: Integer): Boolean; stdcall;
begin
  if (idx < 0) or (idx >= LiveModCount) then
  begin
    Result := False;
    Exit;
  end;
  Result := LiveModGetEntry(idx).ActiveEnabled;
end;

function DScriptOC3_ModIsPending(const idx: Integer): Boolean; stdcall;
begin
  if (idx < 0) or (idx >= LiveModCount) then
  begin
    Result := False;
    Exit;
  end;
  Result := LiveModGetEntry(idx).PendingEnabled;
end;

function DScriptOC3_ModToggle(const idx: Integer): Boolean; stdcall;
begin
  if (idx < 0) or (idx >= LiveModCount) then
  begin
    Result := False;
    Exit;
  end;
  LiveModTogglePending(idx);
  Result := LiveModGetEntry(idx).PendingEnabled;
end;

function DScriptOC3_ModHasPending: Boolean; stdcall;
begin
  Result := LiveModHasPendingChanges;
end;

function DScriptOC3_ModCanReload: Boolean; stdcall;
begin
  Result := LiveModCanReloadNow;
end;

function DScriptOC3_ModApplyReload: Boolean; stdcall;
begin
  if not LiveModCanReloadNow then
  begin
    Result := False;
    Exit;
  end;
  LiveModRequestReload;
  Result := True;
end;

function DScriptOC3_ModGetStatus: AnsiString; stdcall;
begin
  Result := EnsureNativeGuiAnsi(LiveModLastStatus, GetCurrentPortLang);
end;

function DScriptOC3_ModGetConflict(const idx: Integer): AnsiString; stdcall;
begin
  if (idx < 0) or (idx >= LiveModCount) then
  begin
    Result := '';
    Exit;
  end;
  Result := EnsureNativeGuiAnsi(LiveModGetConflict(idx), GetCurrentPortLang);
end;

{------------------------------------------------------------------------------
  5. Telemetry (XPortSettings.gFrameStageTimings)
------------------------------------------------------------------------------}

function DScriptOC3_GetFps: Single; stdcall;
var
  Ov: TReplayLiveOverlay;
begin
  Ov := GetReplayLiveOverlay;
  if (Ov <> nil) and (Ov.State.Fps > 0.01) then
  begin
    Result := Ov.State.Fps;
    Exit;
  end;
  if gFrameStageTimings.TotalMs > 0.01 then
  begin
    Result := 1000.0 / gFrameStageTimings.TotalMs;
    Exit;
  end;
  if (gProject <> nil) and (gProject.FDeltaTime > 0.0001) then
  begin
    Result := 1.0 / gProject.FDeltaTime;
    Exit;
  end;
  Result := 0.0;
end;

function DScriptOC3_GetStageTimings: AnsiString; stdcall;
begin
  Result :=
    'Total ' + FormatFloat1Invariant(gFrameStageTimings.TotalMs) + 'ms | ' +
    'Cull ' + FormatFloat1Invariant(gFrameStageTimings.CullMs) + ' | ' +
    'Shadow ' + FormatFloat1Invariant(gFrameStageTimings.ShadowMs) + ' | ' +
    'Main ' + FormatFloat1Invariant(gFrameStageTimings.MainMs) + ' | ' +
    'Terrain ' + FormatFloat1Invariant(gFrameStageTimings.TerrainMs) + ' | ' +
    'Post ' + FormatFloat1Invariant(gFrameStageTimings.PostMs) + ' | ' +
    'GUI ' + FormatFloat1Invariant(gFrameStageTimings.GuiMs);
end;

{------------------------------------------------------------------------------
  6. Performance & Simulation Runtime Helpers
------------------------------------------------------------------------------}

function DScriptOC3_TryIdleTickScale(const hnd: Integer): Boolean; stdcall;
begin
  {$IFDEF CPUX86_64}
  Result := TryUpdateIdleTickScale(hnd);
  {$ELSE}
  Result := False;
  {$ENDIF}
end;

function DScriptOC3_GetSimUnitLoad: Integer; stdcall;
begin
  Result := gActiveSimUnitLoad;
end;

function DScriptOC3_IsSimDecoupleBlocked: Boolean; stdcall;
begin
  Result := gSimDecoupleBlocked;
end;

function DScriptOC3_GetWallTimeMs: Integer; stdcall;
var
  Ticks, Freq: Int64;
begin
  Freq := gOC3WallTimeQpcFreq;
  if Freq <= 0 then
  begin
    if QueryPerformanceFrequency(Freq) and (Freq > 0) then
      gOC3WallTimeQpcFreq := Freq
    else
      Freq := 0;
  end;
  if (Freq > 0) and QueryPerformanceCounter(Ticks) then
    Result := Integer(((Ticks div Freq) * 1000 + ((Ticks mod Freq) * 1000) div Freq) and $7FFFFFFF)
  else
    Result := Integer(GetTickCount and $7FFFFFFF);
end;

function DScriptOC3_GetPickedCount: Integer; stdcall;
var
  Cnt: Integer;
  H: PtrUInt;
begin
  XStateMachine.GetPickedObjectsSnapshot(Cnt, H);
  Result := Cnt;
end;

function DScriptOC3_GetPickedHash: Integer; stdcall;
var
  Cnt: Integer;
  H: PtrUInt;
begin
  XStateMachine.GetPickedObjectsSnapshot(Cnt, H);
  Result := Integer(H and $7FFFFFFF);
end;

procedure DScriptOC3_SetObjectStateTickScale(const hnd, scale: Integer); stdcall;
var
  Obj: TXGameObject;
  EffScale: Integer;
begin
  if hnd <= 0 then
    Exit;
  {$IFDEF CPUX86_64}
  Obj := TXGameObject(ScriptHandleToObj(hnd, TXGameObject));
  {$ELSE}
  Obj := nil;
  {$ENDIF}
  if Obj <> nil then
  begin
    if (not gPortSettings.ModPerfScripts) or gSimDecoupleBlocked then
      EffScale := 1
    else
      EffScale := scale;
    Obj.SetStateTickScale(EffScale);
  end;
end;

function GetWallTimeMs64: Int64;
var
  Ticks, Freq: Int64;
begin
  Freq := gOC3WallTimeQpcFreq;
  if Freq <= 0 then
  begin
    if QueryPerformanceFrequency(Freq) and (Freq > 0) then
      gOC3WallTimeQpcFreq := Freq
    else
      Freq := 0;
  end;
  if (Freq > 0) and QueryPerformanceCounter(Ticks) then
    Result := (Ticks div Freq) * 1000 + ((Ticks mod Freq) * 1000) div Freq
  else
    Result := Int64(GetTickCount);
end;

function DScriptOC3_UnitControlAllowTeardown(const hasPanel, inDrag: Boolean): Boolean; stdcall;
var
  CurCnt, CurHash: Integer;
  H: PtrUInt;
  NowMs, MinMs: Int64;
  Same: Boolean;
begin
  if not gPortSettings.ModPerfScripts then
  begin
    gUnitControlDidTeardown := False;
    Result := True;
    Exit;
  end;
  if gUnitControlInvalidated then
  begin
    gUnitControlDidTeardown := True;
    Result := True;
    Exit;
  end;
  XStateMachine.GetPickedObjectsSnapshot(CurCnt, H);
  CurHash := Integer(H and $7FFFFFFF);
  if (CurCnt > 0) and gUnitControlValid and (gUnitControlLastCnt > 0) and hasPanel then
  begin
    Same := (CurCnt = gUnitControlLastCnt) and (CurHash = gUnitControlLastHash);
    if inDrag or (Same and (CurCnt >= 32)) then
    begin
      NowMs := GetWallTimeMs64;
      MinMs := 33;
      if Same and (CurCnt >= 256) then
        MinMs := 400
      else if Same and (CurCnt >= 32) then
        MinMs := 200;
      if (NowMs - gUnitControlLastMs) < MinMs then
      begin
        gUnitControlDidTeardown := False;
        Result := False;
        Exit;
      end;
    end;
  end;
  gUnitControlDidTeardown := True;
  Result := True;
end;

function DScriptOC3_UnitControlCheckRebuild(const panelEmpty, inDrag, sameTick, deferredTeardown: Boolean): Integer; stdcall;
var
  CurCnt, CurHash, Action: Integer;
  H: PtrUInt;
  NowMs, MinMs: Int64;
  MustRebuild, ZeroTrans, Changed: Boolean;
begin
  if not gPortSettings.ModPerfScripts then
  begin
    gUnitControlDidTeardown := False;
    Result := 4;
    Exit;
  end;

  XStateMachine.GetPickedObjectsSnapshot(CurCnt, H);
  CurHash := Integer(H and $7FFFFFFF);
  NowMs := GetWallTimeMs64;
  MustRebuild := gUnitControlDidTeardown;
  ZeroTrans := gUnitControlValid and
    (((gUnitControlLastCnt = 0) and (CurCnt > 0)) or
     ((gUnitControlLastCnt > 0) and (CurCnt = 0)));
  Changed := (not gUnitControlValid) or
    (CurCnt <> gUnitControlLastCnt) or
    (CurHash <> gUnitControlLastHash);

  if (not MustRebuild) and (not ZeroTrans) and (not panelEmpty) and sameTick and (not gUnitControlInvalidated) then
  begin
    Result := 0;
    Exit;
  end;

  if (not MustRebuild) and (not ZeroTrans) and (CurCnt > 0) and (not panelEmpty) and (not gUnitControlInvalidated) then
  begin
    MinMs := 0;
    if inDrag then
    begin
      if Changed then
        MinMs := 33
      else if CurCnt >= 256 then
        MinMs := 400
      else if CurCnt >= 32 then
        MinMs := 200
      else
        MinMs := 33;
    end
    else if not Changed then
    begin
      if CurCnt >= 256 then
        MinMs := 400
      else if CurCnt >= 32 then
        MinMs := 200
      else if not deferredTeardown then
        MinMs := 50;
    end;

    if (MinMs > 0) and ((NowMs - gUnitControlLastMs) < MinMs) then
    begin
      Result := 0;
      Exit;
    end;
  end;

  Action := 4;
  if deferredTeardown and (not MustRebuild) and (not panelEmpty) then
    Action := Action or 2;
  if MustRebuild or ZeroTrans or panelEmpty then
    Action := Action or 1;

  gUnitControlDidTeardown := False;
  gUnitControlInvalidated := False;
  gUnitControlValid := True;
  gUnitControlLastCnt := CurCnt;
  gUnitControlLastHash := CurHash;
  gUnitControlLastMs := NowMs;
  Result := Action;
end;

procedure DScriptOC3_UnitControlInvalidate; stdcall;
begin
  gUnitControlInvalidated := True;
end;

{$ELSE}

{==============================================================================
  Win32 Delphi 7 / Non-Win64 Safe Stubs
  Preserves identical DWS signatures so scripts compile cleanly on all targets.
==============================================================================}

function DScriptOC3_GetPortBool(const key: AnsiString): Boolean; stdcall;
begin
  Result := False;
end;

procedure DScriptOC3_SetPortBool(const key: AnsiString; const val: Boolean); stdcall;
begin
end;

function DScriptOC3_GetPortInt(const key: AnsiString): Integer; stdcall;
begin
  Result := 0;
end;

procedure DScriptOC3_SetPortInt(const key: AnsiString; const val: Integer); stdcall;
begin
end;

function DScriptOC3_SavePortSettings: Boolean; stdcall;
begin
  Result := False;
end;

procedure DScriptOC3_ResetPortSettings; stdcall;
begin
end;

function DScriptOC3_GetPerfPreset: Integer; stdcall;
begin
  Result := 0;
end;

procedure DScriptOC3_ApplyPerfPreset(const preset: Integer); stdcall;
begin
end;

function DScriptOC3_GetLocText(const key: AnsiString): AnsiString; stdcall;
begin
  Result := key;
end;

function DScriptOC3_BuiltinModCount: Integer; stdcall;
begin
  Result := 0;
end;

function DScriptOC3_BuiltinModGetName(const idx: Integer): AnsiString; stdcall;
begin
  Result := '';
end;

function DScriptOC3_BuiltinModIsMpSafe(const idx: Integer): Boolean; stdcall;
begin
  Result := True;
end;

function DScriptOC3_BuiltinModIsEnabled(const idx: Integer): Boolean; stdcall;
begin
  Result := False;
end;

procedure DScriptOC3_BuiltinModSetEnabled(const idx: Integer; const val: Boolean); stdcall;
begin
end;

procedure DScriptOC3_ModRefresh; stdcall;
begin
end;

function DScriptOC3_ModCount: Integer; stdcall;
begin
  Result := 0;
end;

function DScriptOC3_ModGetTitle(const idx: Integer): AnsiString; stdcall;
begin
  Result := '';
end;

function DScriptOC3_ModIsWorkshop(const idx: Integer): Boolean; stdcall;
begin
  Result := False;
end;

function DScriptOC3_ModIsEnabled(const idx: Integer): Boolean; stdcall;
begin
  Result := False;
end;

function DScriptOC3_ModIsPending(const idx: Integer): Boolean; stdcall;
begin
  Result := False;
end;

function DScriptOC3_ModToggle(const idx: Integer): Boolean; stdcall;
begin
  Result := False;
end;

function DScriptOC3_ModHasPending: Boolean; stdcall;
begin
  Result := False;
end;

function DScriptOC3_ModCanReload: Boolean; stdcall;
begin
  Result := False;
end;

function DScriptOC3_ModApplyReload: Boolean; stdcall;
begin
  Result := False;
end;

function DScriptOC3_ModGetStatus: AnsiString; stdcall;
begin
  Result := '';
end;

function DScriptOC3_ModGetConflict(const idx: Integer): AnsiString; stdcall;
begin
  Result := '';
end;

function DScriptOC3_GetFps: Single; stdcall;
begin
  Result := 0.0;
end;

function DScriptOC3_GetStageTimings: AnsiString; stdcall;
begin
  Result := '';
end;

function DScriptOC3_TryIdleTickScale(const hnd: Integer): Boolean; stdcall;
begin
  Result := False;
end;

function DScriptOC3_GetSimUnitLoad: Integer; stdcall;
begin
  Result := 0;
end;

function DScriptOC3_IsSimDecoupleBlocked: Boolean; stdcall;
begin
  Result := False;
end;

function DScriptOC3_GetWallTimeMs: Integer; stdcall;
begin
  Result := 0;
end;

function DScriptOC3_GetPickedCount: Integer; stdcall;
begin
  Result := 0;
end;

function DScriptOC3_GetPickedHash: Integer; stdcall;
begin
  Result := 0;
end;

procedure DScriptOC3_SetObjectStateTickScale(const hnd, scale: Integer); stdcall;
begin
end;

function DScriptOC3_UnitControlAllowTeardown(const hasPanel, inDrag: Boolean): Boolean; stdcall;
begin
  Result := True;
end;

function DScriptOC3_UnitControlCheckRebuild(const panelEmpty, inDrag, sameTick, deferredTeardown: Boolean): Integer; stdcall;
begin
  Result := 4;
end;

procedure DScriptOC3_UnitControlInvalidate; stdcall;
begin
end;

{$ENDIF}

{------------------------------------------------------------------------------
  DWS Script Registration
------------------------------------------------------------------------------}

function RegisterUnit(ScriptUnit: TDSUnit): Boolean;
begin
  Result := False;
  if ScriptUnit = nil then
    Exit;

  { 1. Engine Settings (XPortSettings) }
  ScriptUnit.CreateFunction(' function OC3_GetPortBool(const key: String): Boolean', @DScriptOC3_GetPortBool);
  ScriptUnit.CreateFunction('procedure OC3_SetPortBool(const key: String; const val: Boolean)', @DScriptOC3_SetPortBool);
  ScriptUnit.CreateFunction(' function OC3_GetPortInt(const key: String): Integer', @DScriptOC3_GetPortInt);
  ScriptUnit.CreateFunction('procedure OC3_SetPortInt(const key: String; const val: Integer)', @DScriptOC3_SetPortInt);
  ScriptUnit.CreateFunction(' function OC3_SavePortSettings: Boolean', @DScriptOC3_SavePortSettings);
  ScriptUnit.CreateFunction('procedure OC3_ResetPortSettings', @DScriptOC3_ResetPortSettings);
  ScriptUnit.CreateFunction(' function OC3_GetPerfPreset: Integer', @DScriptOC3_GetPerfPreset);
  ScriptUnit.CreateFunction('procedure OC3_ApplyPerfPreset(const preset: Integer)', @DScriptOC3_ApplyPerfPreset);

  { 2. 11-Language Native Codepage Localization }
  ScriptUnit.CreateFunction(' function OC3_GetLocText(const key: String): String', @DScriptOC3_GetLocText);

  { 3. Built-in Engine Mods (XBuiltinMods) }
  ScriptUnit.CreateFunction(' function OC3_BuiltinModCount: Integer', @DScriptOC3_BuiltinModCount);
  ScriptUnit.CreateFunction(' function OC3_BuiltinModGetName(const idx: Integer): String', @DScriptOC3_BuiltinModGetName);
  ScriptUnit.CreateFunction(' function OC3_BuiltinModIsMpSafe(const idx: Integer): Boolean', @DScriptOC3_BuiltinModIsMpSafe);
  ScriptUnit.CreateFunction(' function OC3_BuiltinModIsEnabled(const idx: Integer): Boolean', @DScriptOC3_BuiltinModIsEnabled);
  ScriptUnit.CreateFunction('procedure OC3_BuiltinModSetEnabled(const idx: Integer; const val: Boolean)', @DScriptOC3_BuiltinModSetEnabled);

  { 4. Game & Workshop Mods (XLiveModSwitcher) }
  ScriptUnit.CreateFunction('procedure OC3_ModRefresh', @DScriptOC3_ModRefresh);
  ScriptUnit.CreateFunction(' function OC3_ModCount: Integer', @DScriptOC3_ModCount);
  ScriptUnit.CreateFunction(' function OC3_ModGetTitle(const idx: Integer): String', @DScriptOC3_ModGetTitle);
  ScriptUnit.CreateFunction(' function OC3_ModIsWorkshop(const idx: Integer): Boolean', @DScriptOC3_ModIsWorkshop);
  ScriptUnit.CreateFunction(' function OC3_ModIsEnabled(const idx: Integer): Boolean', @DScriptOC3_ModIsEnabled);
  ScriptUnit.CreateFunction(' function OC3_ModIsPending(const idx: Integer): Boolean', @DScriptOC3_ModIsPending);
  ScriptUnit.CreateFunction(' function OC3_ModToggle(const idx: Integer): Boolean', @DScriptOC3_ModToggle);
  ScriptUnit.CreateFunction(' function OC3_ModHasPending: Boolean', @DScriptOC3_ModHasPending);
  ScriptUnit.CreateFunction(' function OC3_ModCanReload: Boolean', @DScriptOC3_ModCanReload);
  ScriptUnit.CreateFunction(' function OC3_ModApplyReload: Boolean', @DScriptOC3_ModApplyReload);
  ScriptUnit.CreateFunction(' function OC3_ModGetStatus: String', @DScriptOC3_ModGetStatus);
  ScriptUnit.CreateFunction(' function OC3_ModGetConflict(const idx: Integer): String', @DScriptOC3_ModGetConflict);

  { 5. Telemetry (XPortSettings.gFrameStageTimings) }
  ScriptUnit.CreateFunction(' function OC3_GetFps: Float', @DScriptOC3_GetFps);
  ScriptUnit.CreateFunction(' function OC3_GetStageTimings: String', @DScriptOC3_GetStageTimings);

  { 6. Performance & Simulation Runtime Helpers }
  ScriptUnit.CreateFunction(' function OC3_TryIdleTickScale(const hnd: Integer): Boolean', @DScriptOC3_TryIdleTickScale);
  ScriptUnit.CreateFunction(' function OC3_GetSimUnitLoad: Integer', @DScriptOC3_GetSimUnitLoad);
  ScriptUnit.CreateFunction(' function OC3_IsSimDecoupleBlocked: Boolean', @DScriptOC3_IsSimDecoupleBlocked);
  ScriptUnit.CreateFunction(' function OC3_GetWallTimeMs: Integer', @DScriptOC3_GetWallTimeMs);
  ScriptUnit.CreateFunction(' function OC3_GetPickedCount: Integer', @DScriptOC3_GetPickedCount);
  ScriptUnit.CreateFunction(' function OC3_GetPickedHash: Integer', @DScriptOC3_GetPickedHash);
  ScriptUnit.CreateFunction('procedure OC3_SetObjectStateTickScale(const hnd, scale: Integer)', @DScriptOC3_SetObjectStateTickScale);
  ScriptUnit.CreateFunction(' function OC3_UnitControlAllowTeardown(const hasPanel, inDrag: Boolean): Boolean', @DScriptOC3_UnitControlAllowTeardown);
  ScriptUnit.CreateFunction(' function OC3_UnitControlCheckRebuild(const panelEmpty, inDrag, sameTick, deferredTeardown: Boolean): Integer', @DScriptOC3_UnitControlCheckRebuild);
  ScriptUnit.CreateFunction('procedure OC3_UnitControlInvalidate', @DScriptOC3_UnitControlInvalidate);

  Result := True;
end;

end.
