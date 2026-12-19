{ OpenCossacks3 Updater

  Small native Win64 GUI (WinAPI + GDI+, both part of Windows) that installs
  the OpenCossacks3 engine from the extracted release ZIP into an existing
  Cossacks 3 installation:

    - finds the game: Steam first (uninstall entry, Steam libraries), then GOG
      (GOG.com registry keys), then any "Cossacks 3" entry in the Windows list
      of installed programs; the folder can also be chosen by hand;
    - backs up the original 32-bit cossacks.exe as cossacks.exe.steam_backup
      (same name as INSTALL_TO_STEAM.bat, so both tools understand each other);
    - copies win64\ (audio DLLs, alsoft.ini, oc3_mods) and installs
      cossacks64.exe as cossacks.exe;
    - for Steam copies Valve's steam_api64.dll of the Steamworks SDK 1.65 (by
      SHA-256) from another local Steam game, else from NuGet; only without
      both another 64-bit steam_api64.dll from a local Steam game,
      like the batch installer does;
    - can restore the original executable.

  Built by tools/build_installer.py (FPC 3.2.2, x86_64-win64). Command line:
    --dir "<game folder>"   preselect the folder
    --install / --restore   start right away (used after elevation)
    --lang en|ru|uk|pl|fr   UI language (default: the Windows display language)
    --no-detect             testing: act as if the game is not installed
    --update                started by the game: download the newest release, wait for the
                            game to close, install it and start the game again
    --no-launch             testing: never start the game }

program OC3Installer;

{$mode objfpc}{$H+}
{$codepage utf8}
{$R installer.rc}

uses
  Windows, ShellApi, ShlObj, ActiveX, SysUtils, Classes, Zipper;

{$I version.inc}

const
  BW = 620;            { window size in 96-DPI units }
  BH = 600;
  HEADER_H = 150;
  FOOTER_Y = 530;

  STEAM_APP_ID = '333420';
  PORT_EXE = 'OpenCossacks3.exe';   { installed next to the untouched original cossacks.exe }
  PORT_INI = 'OpenCossacks3.ini';   { the engine reads <exe name>.ini }
  ORIGINAL_EXE = 'cossacks_original.exe';   { the original while cossacks.exe is OpenCossacks3 }
  ORIGINAL_INI = 'cossacks_original.ini';
  URL_STEAM = 'https://store.steampowered.com/app/333420/Cossacks_3/';
  URL_GOG = 'https://www.gog.com/en/game/cossacks_3';
  URL_PROJECT = 'https://github.com/anyalink99/OpenCossacks3';

  RUNTIME_FILES: array[0..4] of UnicodeString =
    ('OpenAL32.dll', 'ogg.dll', 'vorbis.dll', 'vorbisfile.dll', 'alsoft.ini');

  WM_APP_PROGRESS = WM_APP + 1;
  WM_APP_DONE = WM_APP + 2;
  WM_APP_AUTOSTART = WM_APP + 3;
  WM_APP_UPD_FOUND = WM_APP + 4;
  WM_APP_UPD_PROGRESS = WM_APP + 5;   { wParam: per mille }
  WM_APP_UPD_DONE = WM_APP + 6;
  WM_APP_DL_PROGRESS = WM_APP + 7;   { release download of a web install; wParam: per mille }

  INSTALLER_NAME = 'OpenCossacks3Updater.exe';

  { result codes of the install worker }
  RC_OK = 0;
  RC_ERROR = 1;
  RC_DENIED = 2;
  RC_RUNNING = 3;

  { clickable things }
  ID_NONE = 0;
  ID_CLOSE = 1;
  ID_MIN = 2;
  ID_CHANGE = 3;
  ID_RESTORE = 4;
  ID_STEAM = 5;
  ID_GOG = 6;
  ID_CHOOSE = 7;
  ID_RESCAN = 8;
  ID_CHECK = 9;
  ID_INSTALL = 10;
  ID_PLAY = 11;
  ID_DONECLOSE = 12;
  ID_PROJECT = 13;
  ID_LANG = 14;
  ID_UPDATE = 15;
  ID_OPENDIR = 16;
  ID_LNK = 17;
  ID_DEFPORT = 18;
  ID_DEFORIG = 19;
  ID_RUNPORT = 30;
  ID_RUNORIG = 31;
  ID_PLAYORIG = 32;
  ID_LANG_ITEM = 20;   { 20..24: entries of the language menu }

  { palette (ARGB) }
  C_BODY = $FFF7F4FF;
  C_INK = $FF2B2250;
  C_MUTED = $FF8A82A8;
  C_LABEL = $FF7A6FA8;
  C_ACCENT = $FF6A3DE8;
  C_LINE = $FFE2DAFA;
  C_FOOTER = $FF1F1A33;
  C_RED = $FFE03131;
  C_WHITE = $FFFFFFFF;

type
  TSource = (srcNone, srcSteam, srcGog, srcOther, srcCustom);
  TUiState = (uiMain, uiNotFound, uiBadPackage, uiInstalling, uiDone);
  TUpdState = (usNone, usAvailable, usDownloading);

  TGpPointF = record
    X, Y: Single;
  end;
  PGpPointF = ^TGpPointF;

  TGpRectF = record
    X, Y, Width, Height: Single;
  end;
  PGpRectF = ^TGpRectF;

  TGdiplusStartupInput = record
    GdiplusVersion: UINT32;
    DebugEventCallback: Pointer;
    SuppressBackgroundThread: BOOL;
    SuppressExternalCodecs: BOOL;
  end;

  TFace = record
    Fam: Pointer;
    Style: Integer;
  end;

  THot = record
    Id: Integer;
    R: TGpRectF;
  end;

  TBubble = record
    X, Y, R, Amp, Spd, Ph: Single;
    Col: DWORD;
  end;

{ ---------------------------------------------------------------- GDI+ API }

const
  GDIP = 'gdiplus.dll';

function GdiplusStartup(out token: ULONG_PTR; input: Pointer; output: Pointer): Integer; stdcall; external GDIP;
procedure GdiplusShutdown(token: ULONG_PTR); stdcall; external GDIP;
function GdipCreateFromHDC(dc: HDC; out g: Pointer): Integer; stdcall; external GDIP;
function GdipDeleteGraphics(g: Pointer): Integer; stdcall; external GDIP;
function GdipSetSmoothingMode(g: Pointer; mode: Integer): Integer; stdcall; external GDIP;
function GdipSetPixelOffsetMode(g: Pointer; mode: Integer): Integer; stdcall; external GDIP;
function GdipSetTextRenderingHint(g: Pointer; mode: Integer): Integer; stdcall; external GDIP;
function GdipScaleWorldTransform(g: Pointer; sx, sy: Single; order: Integer): Integer; stdcall; external GDIP;
function GdipSetClipRect(g: Pointer; x, y, w, h: Single; mode: Integer): Integer; stdcall; external GDIP;
function GdipResetClip(g: Pointer): Integer; stdcall; external GDIP;
function GdipCreateSolidFill(color: DWORD; out brush: Pointer): Integer; stdcall; external GDIP;
function GdipCreateLineBrush(p1, p2: PGpPointF; c1, c2: DWORD; wrap: Integer; out brush: Pointer): Integer; stdcall; external GDIP;
function GdipSetLinePresetBlend(brush: Pointer; colors: PDWORD; positions: PSingle; count: Integer): Integer; stdcall; external GDIP;
function GdipDeleteBrush(brush: Pointer): Integer; stdcall; external GDIP;
function GdipCreatePath(fillMode: Integer; out path: Pointer): Integer; stdcall; external GDIP;
function GdipAddPathArc(path: Pointer; x, y, w, h, startAngle, sweepAngle: Single): Integer; stdcall; external GDIP;
function GdipAddPathLine(path: Pointer; x1, y1, x2, y2: Single): Integer; stdcall; external GDIP;
function GdipAddPathBezier(path: Pointer; x1, y1, x2, y2, x3, y3, x4, y4: Single): Integer; stdcall; external GDIP;
function GdipClosePathFigure(path: Pointer): Integer; stdcall; external GDIP;
function GdipDeletePath(path: Pointer): Integer; stdcall; external GDIP;
function GdipFillPath(g, brush, path: Pointer): Integer; stdcall; external GDIP;
function GdipFillPolygon(g, brush: Pointer; pts: Pointer; count, fillMode: Integer): Integer; stdcall; external GDIP;
function GdipDrawPath(g, pen, path: Pointer): Integer; stdcall; external GDIP;
function GdipDrawEllipse(g, pen: Pointer; x, y, w, h: Single): Integer; stdcall; external GDIP;
function GdipFillEllipse(g, brush: Pointer; x, y, w, h: Single): Integer; stdcall; external GDIP;
function GdipFillRectangle(g, brush: Pointer; x, y, w, h: Single): Integer; stdcall; external GDIP;
function GdipCreatePen1(color: DWORD; width: Single; unit_: Integer; out pen: Pointer): Integer; stdcall; external GDIP;
function GdipDeletePen(pen: Pointer): Integer; stdcall; external GDIP;
function GdipSetPenStartCap(pen: Pointer; cap: Integer): Integer; stdcall; external GDIP;
function GdipSetPenEndCap(pen: Pointer; cap: Integer): Integer; stdcall; external GDIP;
function GdipSetPenLineJoin(pen: Pointer; join: Integer): Integer; stdcall; external GDIP;
function GdipDrawLines(g, pen: Pointer; pts: PGpPointF; count: Integer): Integer; stdcall; external GDIP;
function GdipCreateFontFamilyFromName(name: PWideChar; coll: Pointer; out fam: Pointer): Integer; stdcall; external GDIP;
function GdipDeleteFontFamily(fam: Pointer): Integer; stdcall; external GDIP;
function GdipCreateFont(fam: Pointer; emSize: Single; style, unit_: Integer; out font: Pointer): Integer; stdcall; external GDIP;
function GdipDeleteFont(font: Pointer): Integer; stdcall; external GDIP;
function GdipCreateStringFormat(attrs: Integer; lang: Word; out fmt: Pointer): Integer; stdcall; external GDIP;
function GdipDeleteStringFormat(fmt: Pointer): Integer; stdcall; external GDIP;
function GdipSetStringFormatAlign(fmt: Pointer; align: Integer): Integer; stdcall; external GDIP;
function GdipSetStringFormatLineAlign(fmt: Pointer; align: Integer): Integer; stdcall; external GDIP;
function GdipSetStringFormatTrimming(fmt: Pointer; trimming: Integer): Integer; stdcall; external GDIP;
function GdipSetStringFormatFlags(fmt: Pointer; flags: Integer): Integer; stdcall; external GDIP;
function GdipDrawString(g: Pointer; str: PWideChar; len: Integer; font: Pointer; layout: PGpRectF; fmt, brush: Pointer): Integer; stdcall; external GDIP;
function GdipMeasureString(g: Pointer; str: PWideChar; len: Integer; font: Pointer; layout: PGpRectF; fmt: Pointer; bbox: PGpRectF; cpFitted, linesFilled: PInteger): Integer; stdcall; external GDIP;

{ ------------------------------------------------------------ other WinAPI }

function RegOpenKeyExW_(key: HKEY; subKey: PWideChar; options, sam: DWORD; out res: HKEY): LONG; stdcall; external 'advapi32.dll' name 'RegOpenKeyExW';
function RegQueryValueExW_(key: HKEY; name: PWideChar; reserved: Pointer; typ: PDWORD; data: Pointer; size: PDWORD): LONG; stdcall; external 'advapi32.dll' name 'RegQueryValueExW';
function RegCreateKeyExW_(key: HKEY; subKey: PWideChar; reserved: DWORD; cls: PWideChar; options, sam: DWORD; sec: Pointer; out res: HKEY; disp: PDWORD): LONG; stdcall; external 'advapi32.dll' name 'RegCreateKeyExW';
function RegSetValueExW_(key: HKEY; name: PWideChar; reserved, typ: DWORD; data: Pointer; size: DWORD): LONG; stdcall; external 'advapi32.dll' name 'RegSetValueExW';
function RegDeleteValueW_(key: HKEY; name: PWideChar): LONG; stdcall; external 'advapi32.dll' name 'RegDeleteValueW';
function RegEnumKeyExW_(key: HKEY; index: DWORD; name: PWideChar; nameLen: PDWORD; reserved: Pointer; cls: PWideChar; clsLen: PDWORD; lastWrite: Pointer): LONG; stdcall; external 'advapi32.dll' name 'RegEnumKeyExW';
function GetTokenInformation_(token: THandle; cls: DWORD; info: Pointer; len: DWORD; out retLen: DWORD): BOOL; stdcall; external 'advapi32.dll' name 'GetTokenInformation';
function SetProcessDPIAware: BOOL; stdcall; external 'user32.dll';
function GetUserDefaultUILanguage: Word; stdcall; external 'kernel32.dll';
function SHCreateItemFromParsingName(path: PWideChar; bc: Pointer; riid: PGUID; out item): HRESULT; stdcall; external 'shell32.dll';

{ UI text in English, Russian, Ukrainian and Polish }
{$I strings.inc}

const
  IID_ShellItem: TGUID = '{43826D1E-E718-42EE-BC55-A1E261C37BFE}';

{ ------------------------------------------------------------------ state }

var
  GdipToken: ULONG_PTR;
  G: Pointer;                        { graphics of the frame being painted }
  FaceReg, FaceSemi, FaceBold, FaceBlack: TFace;
  Scale: Single = 1.0;
  MainWnd: HWND;
  AppIcon, AppIconSm: HICON;

  Hots: array[0..63] of THot;
  HotCount: Integer;
  HoverId: Integer = ID_NONE;
  PressId: Integer = ID_NONE;
  MouseTracking: Boolean;

  Ui: TUiState = uiMain;
  SrcDir: UnicodeString;             { folder of the extracted release }
  SelfPath: UnicodeString;           { this exe }
  WebMode: Boolean;                  { no release files next to the exe: download them }
  LatestVer: UnicodeString;          { newest release on GitHub, X.Y.Z, once known }
  InstalledVer: UnicodeString;       { version the last install put in place }
  PctBase, PctSpan: Integer;         { part of the progress bar the install steps use }
  MissingFile: UnicodeString;
  HasMods: Boolean;

  GameDir: UnicodeString;
  GameSource: TSource = srcNone;
  GameChosen: Boolean;               { picked by hand, not found by detection }
  GameValid, AlreadyInstalled: Boolean;
  WantLnk: Boolean;                  { create the desktop shortcut }
  WantPortDefault: Boolean;          { Play in Steam and GOG starts OpenCossacks3 }
  LnkFor: UnicodeString;             { the game directory WantLnk was set for }
  SteamLibs: array of UnicodeString;
  Owned: Boolean;

  TargetPct, ShownPct: Single;
  StepText: UnicodeString;           { guarded by StepLock: the install thread writes it }
  StepLock: TRTLCriticalSection;
  InstallErr: UnicodeString;
  InstallNote: UnicodeString;
  LastErrCode: DWORD;

  ArgDir: UnicodeString;
  ArgInstall, ArgRestore, ArgNoDetect: Boolean;
  ArgUpdate: Boolean;                { --update: started by the game, install and restart it }
  ArgNoLaunch: Boolean;              { --no-launch: testing, never start the game }
  ArgNoSteamSearch: Boolean;         { --no-steam-search: testing, take steam_api64.dll from NuGet }
  ArgShortcutDir: UnicodeString;     { --shortcut-dir: testing, shortcuts go there, not to the desktop }
  ArgRegKey: UnicodeString;          { --reg-key: testing, the install is remembered there }
  ArgLnk, ArgPlay: UnicodeString;    { --shortcut yes|no, --play port|original: the choices, kept across the elevated relaunch }
  ArgLang: UnicodeString;

  Lang: TLang = lnEn;
  LangOpen: Boolean;                 { language menu is shown }

  UpdState: TUpdState = usNone;      { newer release on GitHub }
  UpdTag: UnicodeString;             { its tag, vX.Y.Z }
  UpdPct: Single;

const
  Bubbles: array[0..10] of TBubble = (
    (X: 70;  Y: 120; R: 38; Amp: 6;  Spd: 0.8; Ph: 0.0; Col: $22FFFFFF),
    (X: 190; Y: -8;  R: 52; Amp: 8;  Spd: 0.6; Ph: 1.0; Col: $1AFFFFFF),
    (X: 340; Y: 28;  R: 22; Amp: 10; Spd: 1.1; Ph: 2.0; Col: $2AFFFFFF),
    (X: 455; Y: 112; R: 58; Amp: 7;  Spd: 0.5; Ph: 3.0; Col: $1EFFFFFF),
    (X: 570; Y: 70;  R: 30; Amp: 9;  Spd: 0.9; Ph: 4.0; Col: $24FFFFFF),
    (X: 405; Y: 72;  R: 7;  Amp: 12; Spd: 1.4; Ph: 5.0; Col: $D9FFD43B),
    (X: 525; Y: 100; R: 6;  Amp: 10; Spd: 1.7; Ph: 6.0; Col: $D963E6BE),
    (X: 300; Y: 112; R: 5;  Amp: 9;  Spd: 1.9; Ph: 1.0; Col: $CCFFFFFF),
    (X: 600; Y: 128; R: 9;  Amp: 8;  Spd: 1.2; Ph: 2.0; Col: $B366D9FF),
    (X: 250; Y: 36;  R: 6;  Amp: 11; Spd: 1.5; Ph: 3.0; Col: $BFFF8FA3),
    (X: 385; Y: 122; R: 4;  Amp: 9;  Spd: 2.1; Ph: 4.5; Col: $CCFFFFFF));

  HeaderGrad: array[0..2] of DWORD = ($FFFF4D6D, $FFB03CE8, $FF3D7BFF);

{ ============================================================ small helpers }

function UpW(const s: UnicodeString): UnicodeString;
begin
  Result := s;
  UniqueString(Result);
  if Result <> '' then
    CharUpperBuffW(PWideChar(Result), Length(Result));
end;

function L(id: TStr): UnicodeString;
begin
  Result := Strs[Lang, id];
end;

function L2(id: TStr; const a1, a2: UnicodeString): UnicodeString;
begin
  Result := L(id);
  Result := Copy(Result, 1, Pos('%1', Result) - 1) + a1 + Copy(Result, Pos('%1', Result) + 2, MaxInt);
  Result := Copy(Result, 1, Pos('%2', Result) - 1) + a2 + Copy(Result, Pos('%2', Result) + 2, MaxInt);
end;

function L1(id: TStr; const arg: UnicodeString): UnicodeString;
begin
  Result := L(id);
  Result := Copy(Result, 1, Pos('%1', Result) - 1) + arg + Copy(Result, Pos('%1', Result) + 2, MaxInt);
end;

{ Windows display language -> installer language }
function DetectLang: TLang;
begin
  case GetUserDefaultUILanguage and $3FF of
    $19, $23: Result := lnRu;   { Russian, Belarusian }
    $22: Result := lnUk;
    $15: Result := lnPl;
    $0C: Result := lnFr;
  else
    Result := lnEn;
  end;
end;

function SamePath(const a, b: UnicodeString): Boolean;
begin
  Result := UpW(a) = UpW(b);
end;

function NormPath(const p: UnicodeString): UnicodeString;
var
  i: Integer;
begin
  Result := Trim(p);
  for i := 1 to Length(Result) do
    if Result[i] = '/' then
      Result[i] := '\';
  while (Length(Result) > 3) and (Result[Length(Result)] = '\') do
    SetLength(Result, Length(Result) - 1);
end;

function FileExistsW(const p: UnicodeString): Boolean;
var
  a: DWORD;
begin
  a := GetFileAttributesW(PWideChar(p));
  Result := (a <> INVALID_FILE_ATTRIBUTES) and (a and FILE_ATTRIBUTE_DIRECTORY = 0);
end;

function DirExistsW(const p: UnicodeString): Boolean;
var
  a: DWORD;
begin
  a := GetFileAttributesW(PWideChar(p));
  Result := (a <> INVALID_FILE_ATTRIBUTES) and (a and FILE_ATTRIBUTE_DIRECTORY <> 0);
end;

function ReadFileBytes(const p: UnicodeString; maxLen: DWORD): RawByteString;
var
  h: THandle;
  size, got: DWORD;
begin
  Result := '';
  h := CreateFileW(PWideChar(p), GENERIC_READ, FILE_SHARE_READ or FILE_SHARE_WRITE, nil, OPEN_EXISTING, 0, 0);
  if h = INVALID_HANDLE_VALUE then
    Exit;
  size := GetFileSize(h, nil);
  if size > maxLen then
    size := maxLen;
  SetLength(Result, size);
  got := 0;
  if (size > 0) and not ReadFile(h, Result[1], size, got, nil) then
    got := 0;
  SetLength(Result, got);
  CloseHandle(h);
end;

{ PE machine of an executable: $014C = 32-bit, $8664 = 64-bit, 0 = none }
function PeMachine(const p: UnicodeString): Word;
var
  d: RawByteString;
  off: DWORD;
begin
  Result := 0;
  d := ReadFileBytes(p, 4096);
  if (Length(d) < 64) or (d[1] <> 'M') or (d[2] <> 'Z') then
    Exit;
  off := PDWORD(@d[$3D])^;
  if (off < 64) or (off + 6 > DWORD(Length(d))) then
    Exit;
  if (d[off + 1] <> 'P') or (d[off + 2] <> 'E') or (d[off + 3] <> #0) or (d[off + 4] <> #0) then
    Exit;
  Result := PWord(@d[off + 5])^;
end;

function SysErr(code: DWORD): UnicodeString;
begin
  Result := UnicodeString(SysErrorMessage(code));
end;

function RegStr(root: HKEY; const path, name: UnicodeString; view: DWORD): UnicodeString;
var
  k: HKEY;
  typ, size: DWORD;
  buf: UnicodeString;
begin
  Result := '';
  if RegOpenKeyExW_(root, PWideChar(path), 0, KEY_READ or view, k) <> ERROR_SUCCESS then
    Exit;
  size := 0;
  if (RegQueryValueExW_(k, PWideChar(name), nil, @typ, nil, @size) = ERROR_SUCCESS) and
     ((typ = REG_SZ) or (typ = REG_EXPAND_SZ)) and (size > 0) then
  begin
    SetLength(buf, size div 2 + 1);
    if RegQueryValueExW_(k, PWideChar(name), nil, @typ, PWideChar(buf), @size) = ERROR_SUCCESS then
      Result := PWideChar(buf);
  end;
  RegCloseKey(k);
end;

{ the install is remembered in HKCU\Software\OpenCossacks3: InstallDir and
  Version of the last install, Language picked in the window. Started from
  anywhere, the updater opens that directory. }
function OurKey: UnicodeString;
begin
  if ArgRegKey <> '' then
    Result := 'Software\' + ArgRegKey
  else
    Result := 'Software\OpenCossacks3';
end;

function OurReg(const name: UnicodeString): UnicodeString;
begin
  Result := RegStr(HKEY_CURRENT_USER, OurKey, name, 0);
end;

procedure SetOurReg(const name, value: UnicodeString);
var
  k: HKEY;
begin
  if RegCreateKeyExW_(HKEY_CURRENT_USER, PWideChar(OurKey), 0, nil, 0, KEY_SET_VALUE, nil, k, nil) <> ERROR_SUCCESS then
    Exit;
  if value = '' then
    RegDeleteValueW_(k, PWideChar(name))
  else
    RegSetValueExW_(k, PWideChar(name), 0, REG_SZ, PWideChar(value), (Length(value) + 1) * 2);
  RegCloseKey(k);
end;

function RegSubKeys(root: HKEY; const path: UnicodeString; view: DWORD): TStringArray;
var
  k: HKEY;
  i, n: DWORD;
  name: array[0..511] of WideChar;
  len: DWORD;
begin
  Result := nil;
  if RegOpenKeyExW_(root, PWideChar(path), 0, KEY_READ or view, k) <> ERROR_SUCCESS then
    Exit;
  i := 0;
  n := 0;
  while i < 5000 do
  begin
    len := Length(name);
    if RegEnumKeyExW_(k, i, @name[0], @len, nil, nil, nil, nil) <> ERROR_SUCCESS then
      Break;
    SetLength(Result, n + 1);
    Result[n] := UTF8Encode(UnicodeString(PWideChar(@name[0])));
    Inc(n);
    Inc(i);
  end;
  RegCloseKey(k);
end;

{ value after "key" in Valve's KeyValues text (libraryfolders.vdf, *.acf) }
function VdfValue(const txt, key: UnicodeString; var from: Integer): UnicodeString;
var
  p, q: Integer;
begin
  Result := '';
  p := Pos('"' + key + '"', txt, from);
  if p = 0 then
  begin
    from := Length(txt) + 1;
    Exit;
  end;
  p := p + Length(key) + 2;
  while (p <= Length(txt)) and (txt[p] <> '"') and (txt[p] <> #10) do
    Inc(p);
  if (p > Length(txt)) or (txt[p] <> '"') then
  begin
    from := p;
    Exit;
  end;
  q := p + 1;
  while (q <= Length(txt)) and (txt[q] <> '"') do
  begin
    if txt[q] = '\' then
      Inc(q);
    Inc(q);
  end;
  Result := '';
  Inc(p);
  while p < q do
  begin
    if (txt[p] = '\') and (p + 1 < q) then
      Inc(p);
    Result := Result + txt[p];
    Inc(p);
  end;
  from := q + 1;
end;

function IsElevated: Boolean;
var
  tok: THandle;
  elev, len: DWORD;
begin
  Result := False;
  if not OpenProcessToken(GetCurrentProcess, TOKEN_QUERY, tok) then
    Exit;
  elev := 0;
  if GetTokenInformation_(tok, 20 { TokenElevation }, @elev, SizeOf(elev), len) then
    Result := elev <> 0;
  CloseHandle(tok);
end;

procedure OpenUrl(const url: UnicodeString);
begin
  ShellExecuteW(MainWnd, 'open', PWideChar(url), nil, nil, SW_SHOWNORMAL);
end;

function Ask(const text: UnicodeString; flags: UINT): Integer;
begin
  Result := MessageBoxW(MainWnd, PWideChar(text), 'OpenCossacks3 Updater', flags);
end;

{ ========================================================= game detection }

function IsGameDir(const d: UnicodeString): Boolean;
begin
  Result := (d <> '') and DirExistsW(d + '\data') and
    (FileExistsW(d + '\cossacks.exe') or FileExistsW(d + '\cossacks.exe.steam_backup') or
     FileExistsW(d + '\cossacks_original.exe'));
end;

function IsSteamPath(const d: UnicodeString): Boolean;
begin
  Result := Pos('\STEAMAPPS\', UpW(d) + '\') > 0;
end;

procedure AddLib(const p: UnicodeString);
var
  i: Integer;
  n: UnicodeString;
begin
  n := NormPath(p);
  if (n = '') or not DirExistsW(n) then
    Exit;
  for i := 0 to High(SteamLibs) do
    if SamePath(SteamLibs[i], n) then
      Exit;
  SetLength(SteamLibs, Length(SteamLibs) + 1);
  SteamLibs[High(SteamLibs)] := n;
end;

procedure CollectSteamLibs;
var
  roots: array of UnicodeString;
  i, from: Integer;
  drives: DWORD;
  c: WideChar;
  txt, v: UnicodeString;

  procedure AddRoot(const p: UnicodeString);
  begin
    if p <> '' then
    begin
      SetLength(roots, Length(roots) + 1);
      roots[High(roots)] := p;
    end;
  end;

begin
  SteamLibs := nil;
  roots := nil;
  { HKLM first: HKCU SteamPath is stored in lower case }
  AddRoot(RegStr(HKEY_LOCAL_MACHINE, 'SOFTWARE\WOW6432Node\Valve\Steam', 'InstallPath', 0));
  AddRoot(RegStr(HKEY_LOCAL_MACHINE, 'SOFTWARE\Valve\Steam', 'InstallPath', 0));
  AddRoot(RegStr(HKEY_CURRENT_USER, 'Software\Valve\Steam', 'SteamPath', 0));
  drives := GetLogicalDrives;
  for c := 'C' to 'Z' do
    if drives and (1 shl (Ord(c) - Ord('A'))) <> 0 then
      if GetDriveTypeW(PWideChar(UnicodeString(c) + ':\')) = DRIVE_FIXED then
      begin
        AddRoot(c + ':\Program Files (x86)\Steam');
        AddRoot(c + ':\Program Files\Steam');
        AddRoot(c + ':\Steam');
        AddRoot(c + ':\SteamLibrary');
        AddRoot(c + ':\Games\Steam');
        AddRoot(c + ':\Games\SteamLibrary');
      end;
  for i := 0 to High(roots) do
  begin
    AddLib(roots[i]);
    txt := UTF8Decode(ReadFileBytes(NormPath(roots[i]) + '\steamapps\libraryfolders.vdf', 1 shl 20));
    from := 1;
    while from <= Length(txt) do
    begin
      v := VdfValue(txt, 'path', from);
      if v <> '' then
        AddLib(v);
    end;
  end;
end;

function SteamGameDirIn(const lib: UnicodeString): UnicodeString;
var
  txt, dirName: UnicodeString;
  from: Integer;
begin
  dirName := 'Cossacks 3';
  txt := UTF8Decode(ReadFileBytes(lib + '\steamapps\appmanifest_' + STEAM_APP_ID + '.acf', 1 shl 20));
  if txt <> '' then
  begin
    from := 1;
    txt := VdfValue(txt, 'installdir', from);
    if txt <> '' then
      dirName := txt;
  end;
  Result := lib + '\steamapps\common\' + dirName;
end;

function FindSteamGame: UnicodeString;
const
  UNINST = 'SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\Steam App ' + STEAM_APP_ID;
var
  d: UnicodeString;
  i: Integer;
begin
  d := NormPath(RegStr(HKEY_LOCAL_MACHINE, UNINST, 'InstallLocation', KEY_WOW64_64KEY));
  if not IsGameDir(d) then
    d := NormPath(RegStr(HKEY_LOCAL_MACHINE, UNINST, 'InstallLocation', KEY_WOW64_32KEY));
  if IsGameDir(d) then
    Exit(d);
  for i := 0 to High(SteamLibs) do
  begin
    d := SteamGameDirIn(SteamLibs[i]);
    if IsGameDir(d) then
      Exit(d);
  end;
  Result := '';
end;

function FindGogGame: UnicodeString;
const
  KEYS: array[0..1] of UnicodeString = ('SOFTWARE\WOW6432Node\GOG.com\Games', 'SOFTWARE\GOG.com\Games');
var
  i, j: Integer;
  subs: TStringArray;
  base, name, d: UnicodeString;
begin
  for i := 0 to High(KEYS) do
  begin
    subs := RegSubKeys(HKEY_LOCAL_MACHINE, KEYS[i], 0);
    for j := 0 to High(subs) do
    begin
      base := KEYS[i] + '\' + UTF8Decode(subs[j]);
      name := RegStr(HKEY_LOCAL_MACHINE, base, 'gameName', 0);
      if Pos('COSSACKS 3', UpW(name)) = 0 then
        Continue;
      d := NormPath(RegStr(HKEY_LOCAL_MACHINE, base, 'path', 0));
      if IsGameDir(d) then
        Exit(d);
    end;
  end;
  Result := '';
end;

{ any "Cossacks 3" in Programs and Features; GOG offline installers land here }
function FindUninstallGame(out isGog: Boolean): UnicodeString;
const
  UNINST = 'SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall';
var
  pass, j: Integer;
  root: HKEY;
  view: DWORD;
  subs: TStringArray;
  base, d: UnicodeString;
begin
  isGog := False;
  for pass := 0 to 2 do
  begin
    case pass of
      0: begin root := HKEY_LOCAL_MACHINE; view := KEY_WOW64_32KEY; end;
      1: begin root := HKEY_LOCAL_MACHINE; view := KEY_WOW64_64KEY; end;
    else
      begin root := HKEY_CURRENT_USER; view := 0; end;
    end;
    subs := RegSubKeys(root, UNINST, view);
    for j := 0 to High(subs) do
    begin
      base := UNINST + '\' + UTF8Decode(subs[j]);
      if Pos('COSSACKS 3', UpW(RegStr(root, base, 'DisplayName', view))) = 0 then
        Continue;
      d := NormPath(RegStr(root, base, 'InstallLocation', view));
      if IsGameDir(d) then
      begin
        isGog := Pos('GOG', UpW(RegStr(root, base, 'Publisher', view))) > 0;
        Exit(d);
      end;
    end;
  end;
  Result := '';
end;

function DesktopLnk: UnicodeString; forward;

procedure CheckGameDir;
begin
  GameValid := IsGameDir(GameDir);
  { v0.5.0 had only cossacks.exe; later versions always have OpenCossacks3.exe }
  AlreadyInstalled := GameValid and ((PeMachine(GameDir + '\' + PORT_EXE) = $8664) or
    (PeMachine(GameDir + '\cossacks.exe') = $8664));
  if not SamePath(LnkFor, GameDir) then
  begin
    { a fresh install offers the shortcut and Play starting OpenCossacks3, an
      update keeps what the player has }
    LnkFor := GameDir;
    WantLnk := not AlreadyInstalled or FileExistsW(DesktopLnk);
    WantPortDefault := not AlreadyInstalled or (PeMachine(GameDir + '\cossacks.exe') = $8664);
  end;
end;

procedure DetectGame;
var
  d: UnicodeString;
  gog: Boolean;
begin
  CollectSteamLibs;
  GameSource := srcNone;
  d := FindSteamGame;
  if d <> '' then
    GameSource := srcSteam
  else
  begin
    d := FindGogGame;
    if d <> '' then
      GameSource := srcGog
    else
    begin
      d := FindUninstallGame(gog);
      if d <> '' then
        if gog then
          GameSource := srcGog
        else
          GameSource := srcOther;
    end;
  end;
  GameDir := d;
  GameChosen := False;
  CheckGameDir;
end;

procedure CheckPackage;
var
  i: Integer;
begin
  MissingFile := '';
  if PeMachine(SrcDir + '\cossacks64.exe') <> $8664 then
    MissingFile := 'cossacks64.exe'
  else
    for i := 0 to High(RUNTIME_FILES) do
      if not FileExistsW(SrcDir + '\win64\' + RUNTIME_FILES[i]) then
      begin
        MissingFile := 'win64\' + RUNTIME_FILES[i];
        Break;
      end;
  HasMods := DirExistsW(SrcDir + '\win64\oc3_mods');
end;

{ a folder picked by hand: accept the Steam root or a library folder too }
function HasGogMarker(const d: UnicodeString): Boolean;
var
  h: THandle;
  fd: TWin32FindDataW;
begin
  h := FindFirstFileW(PWideChar(d + '\goggame-*.info'), fd);
  Result := h <> INVALID_HANDLE_VALUE;
  if Result then
    Windows.FindClose(h);
end;

{ source of a directory that did not come from detection }
function ClassifyDir(const d: UnicodeString): TSource;
begin
  if IsSteamPath(d) then
    Result := srcSteam
  else if HasGogMarker(d) or SamePath(d, FindGogGame) then
    Result := srcGog
  else
    Result := srcCustom;
end;

procedure UseChosenDir(const picked: UnicodeString);
var
  d: UnicodeString;
begin
  d := NormPath(picked);
  if not IsGameDir(d) then
  begin
    if IsGameDir(d + '\Cossacks 3') then
      d := d + '\Cossacks 3'
    else if IsGameDir(d + '\steamapps\common\Cossacks 3') then
      d := d + '\steamapps\common\Cossacks 3'
    else if IsGameDir(d + '\common\Cossacks 3') then
      d := d + '\common\Cossacks 3';
  end;
  GameDir := d;
  GameSource := ClassifyDir(d);
  GameChosen := True;
  CheckGameDir;
  Ui := uiMain;
end;

function PickFolder(out picked: UnicodeString): Boolean;
var
  dlg: IFileOpenDialog;
  item: IShellItem;
  start: IShellItem = nil;
  opts: DWORD;
  pw: PWideChar;
  title, okText: UnicodeString;
begin
  Result := False;
  picked := '';
  if Failed(CoCreateInstance(CLSID_FileOpenDialog, nil, CLSCTX_INPROC_SERVER, IFileOpenDialog, dlg)) then
    Exit;
  opts := 0;
  dlg.GetOptions(@opts);
  dlg.SetOptions(opts or FOS_PICKFOLDERS or FOS_FORCEFILESYSTEM or FOS_PATHMUSTEXIST);
  title := L(sPickTitle);
  okText := L(sPickOk);
  dlg.SetTitle(PWideChar(title));
  dlg.SetOkButtonLabel(PWideChar(okText));
  if (GameDir <> '') and DirExistsW(GameDir) and
     Succeeded(SHCreateItemFromParsingName(PWideChar(GameDir), nil, @IID_ShellItem, start)) then
    dlg.SetFolder(start);
  if dlg.Show(MainWnd) <> S_OK then
    Exit;
  if Failed(dlg.GetResult(@item)) or (item = nil) then
    Exit;
  pw := nil;
  if Succeeded(item.GetDisplayName(SIGDN(LongInt(SIGDN_FILESYSPATH)), LPWSTR(@pw))) and (pw <> nil) then
  begin
    picked := pw;
    CoTaskMemFree(pw);
    Result := picked <> '';
  end;
end;

{ ============================================================== installing }

function Fail(const msg: UnicodeString; code: DWORD): Integer;
begin
  InstallErr := msg;
  LastErrCode := code;
  if code = ERROR_ACCESS_DENIED then
    Result := RC_DENIED
  else
    Result := RC_ERROR;
end;

procedure Progress(pct: Integer; const text: UnicodeString);
begin
  EnterCriticalSection(StepLock);
  StepText := text;
  LeaveCriticalSection(StepLock);
  PostMessageW(MainWnd, WM_APP_PROGRESS, PctBase + pct * PctSpan div 100, 0);
  Sleep(140);   { lets each step show up for a moment }
end;

function CopyOne(const src, dst: UnicodeString): Boolean;
begin
  if SamePath(src, dst) then
    Exit(True);
  SetFileAttributesW(PWideChar(dst), FILE_ATTRIBUTE_NORMAL);
  Result := CopyFileW(PWideChar(src), PWideChar(dst), False);
  if not Result then
  begin
    LastErrCode := GetLastError;
    InstallErr := L(sCopyFail) + #13#10 + src + #13#10 + L(sTo) + #13#10 + dst + #13#10#13#10 + SysErr(LastErrCode);
  end;
end;

function DeleteTree(const dir: UnicodeString): Boolean;
var
  h: THandle;
  fd: TWin32FindDataW;
  name, full: UnicodeString;
begin
  h := FindFirstFileW(PWideChar(dir + '\*'), fd);
  if h <> INVALID_HANDLE_VALUE then
  begin
    repeat
      name := PWideChar(@fd.cFileName[0]);
      if (name = '.') or (name = '..') then
        Continue;
      full := dir + '\' + name;
      if fd.dwFileAttributes and FILE_ATTRIBUTE_REPARSE_POINT <> 0 then
      begin
        if fd.dwFileAttributes and FILE_ATTRIBUTE_DIRECTORY <> 0 then
          RemoveDirectoryW(PWideChar(full))
        else
          DeleteFileW(PWideChar(full));
      end
      else if fd.dwFileAttributes and FILE_ATTRIBUTE_DIRECTORY <> 0 then
        DeleteTree(full)
      else
      begin
        SetFileAttributesW(PWideChar(full), FILE_ATTRIBUTE_NORMAL);
        DeleteFileW(PWideChar(full));
      end;
    until not FindNextFileW(h, fd);
    Windows.FindClose(h);
  end;
  Result := RemoveDirectoryW(PWideChar(dir));
end;

function CopyTree(const src, dst: UnicodeString): Boolean;
var
  h: THandle;
  fd: TWin32FindDataW;
  name: UnicodeString;
begin
  Result := True;
  if not DirExistsW(dst) and not CreateDirectoryW(PWideChar(dst), nil) then
  begin
    LastErrCode := GetLastError;
    InstallErr := L(sCreateFail) + #13#10 + dst + #13#10#13#10 + SysErr(LastErrCode);
    Exit(False);
  end;
  h := FindFirstFileW(PWideChar(src + '\*'), fd);
  if h = INVALID_HANDLE_VALUE then
    Exit;
  repeat
    name := PWideChar(@fd.cFileName[0]);
    if (name = '.') or (name = '..') or (fd.dwFileAttributes and FILE_ATTRIBUTE_REPARSE_POINT <> 0) then
      Continue;
    if fd.dwFileAttributes and FILE_ATTRIBUTE_DIRECTORY <> 0 then
      Result := CopyTree(src + '\' + name, dst + '\' + name)
    else
      Result := CopyOne(src + '\' + name, dst + '\' + name);
  until (not Result) or not FindNextFileW(h, fd);
  Windows.FindClose(h);
end;

function IsKnownSteamApi(const p: UnicodeString): Boolean; forward;
function FetchSteamApiFromNuGet(const dst: UnicodeString): Boolean; forward;

{ 64-bit steam_api64.dll in local Steam games (as INSTALL_TO_STEAM.bat): stops
  at Valve's known build (exact), remembers the first other 64-bit one (any) }
procedure FindSteamApi(const dir: UnicodeString; depth: Integer; var budget: Integer;
  var exact, any: UnicodeString);
var
  h: THandle;
  fd: TWin32FindDataW;
  name, p: UnicodeString;
begin
  p := dir + '\steam_api64.dll';
  if PeMachine(p) = $8664 then
  begin
    if IsKnownSteamApi(p) then
      exact := p
    else if any = '' then
      any := p;
    Exit;
  end;
  if (depth <= 0) or (budget <= 0) then
    Exit;
  h := FindFirstFileW(PWideChar(dir + '\*'), fd);
  if h = INVALID_HANDLE_VALUE then
    Exit;
  repeat
    Dec(budget);
    name := PWideChar(@fd.cFileName[0]);
    if (name = '.') or (name = '..') or (fd.dwFileAttributes and FILE_ATTRIBUTE_DIRECTORY = 0) or
       (fd.dwFileAttributes and FILE_ATTRIBUTE_REPARSE_POINT <> 0) then
      Continue;
    FindSteamApi(dir + '\' + name, depth - 1, budget, exact, any);
  until (exact <> '') or (budget <= 0) or not FindNextFileW(h, fd);
  Windows.FindClose(h);
end;

{ Valve's known build first: from a local Steam game, else from NuGet; only
  without both keep the game's own 64-bit dll or take another local one }
procedure StageSteamApi;
var
  dst, exact, any, lib: UnicodeString;
  i, p, budget: Integer;
begin
  dst := GameDir + '\win64\steam_api64.dll';
  if IsKnownSteamApi(dst) then
    Exit;
  lib := '';
  p := Pos('\STEAMAPPS\', UpW(GameDir) + '\');
  if p > 0 then
    lib := Copy(GameDir, 1, p - 1);
  if lib <> '' then
    AddLib(lib);
  exact := '';
  any := '';
  budget := 20000;
  if not ArgNoSteamSearch then
    for i := 0 to High(SteamLibs) do
    begin
      FindSteamApi(SteamLibs[i] + '\steamapps\common', 3, budget, exact, any);
      if exact <> '' then
        Break;
    end;
  if (exact <> '') and CopyOne(exact, dst) then
    Exit;
  if FetchSteamApiFromNuGet(dst) then
    Exit;
  if PeMachine(dst) = $8664 then
    Exit;
  if (any <> '') and CopyOne(any, dst) then
    Exit;
  InstallNote := L(sSteamApiNote);
end;

{ ======================================================= release download }

const
  UPDATE_API = 'https://api.github.com/repos/anyalink99/OpenCossacks3/releases/latest';
  INTERNET_FLAG_RELOAD = $80000000;
  INTERNET_FLAG_NO_CACHE_WRITE = $04000000;
  INTERNET_FLAG_NO_UI = $00000200;
  INTERNET_FLAG_NO_COOKIES = $00080000;
  HTTP_QUERY_CONTENT_LENGTH = 5;
  HTTP_QUERY_STATUS_CODE = 19;
  HTTP_QUERY_FLAG_NUMBER = $20000000;

function InternetOpenW(agent: PWideChar; access: DWORD; proxy, bypass: PWideChar; flags: DWORD): Pointer; stdcall; external 'wininet.dll';
function InternetOpenUrlW(h: Pointer; url, headers: PWideChar; headersLen, flags: DWORD; ctx: PtrUInt): Pointer; stdcall; external 'wininet.dll';
function InternetReadFile(h: Pointer; buf: Pointer; toRead: DWORD; out got: DWORD): BOOL; stdcall; external 'wininet.dll';
function InternetCloseHandle(h: Pointer): BOOL; stdcall; external 'wininet.dll';
function InternetSetOptionW(h: Pointer; opt: DWORD; buf: Pointer; len: DWORD): BOOL; stdcall; external 'wininet.dll';
function HttpQueryInfoW(h: Pointer; level: DWORD; buf: Pointer; var len: DWORD; idx: PDWORD): BOOL; stdcall; external 'wininet.dll';

function BCryptOpenAlgorithmProvider(out alg: Pointer; id, impl: PWideChar; flags: ULONG): LONG; stdcall; external 'bcrypt.dll';
function BCryptCloseAlgorithmProvider(alg: Pointer; flags: ULONG): LONG; stdcall; external 'bcrypt.dll';
function BCryptCreateHash(alg: Pointer; out hash: Pointer; obj: Pointer; objLen: ULONG; secret: Pointer; secretLen, flags: ULONG): LONG; stdcall; external 'bcrypt.dll';
function BCryptHashData(hash: Pointer; data: Pointer; len, flags: ULONG): LONG; stdcall; external 'bcrypt.dll';
function BCryptFinishHash(hash: Pointer; outBuf: Pointer; len, flags: ULONG): LONG; stdcall; external 'bcrypt.dll';
function BCryptDestroyHash(hash: Pointer): LONG; stdcall; external 'bcrypt.dll';

type
  { THandleStream that closes its handle }
  TOwnHandleStream = class(THandleStream)
  public
    destructor Destroy; override;
  end;

  { unpacks a ZIP with Unicode paths (TUnZipper itself takes ANSI file names) }
  TExtractor = class
    ZipPath, Dest: UnicodeString;
    procedure OpenIn(Sender: TObject; var AStream: TStream);
    procedure CloseIn(Sender: TObject; var AStream: TStream);
    procedure CreateOut(Sender: TObject; var AStream: TStream; AItem: TFullZipFileEntry);
    procedure DoneOut(Sender: TObject; var AStream: TStream; AItem: TFullZipFileEntry);
  end;

  TRelease = record
    Tag, ZipUrl, ShaUrl: UnicodeString;
  end;

var
  UpdErr: UnicodeString;               { why a download failed }

destructor TOwnHandleStream.Destroy;
begin
  if Handle <> INVALID_HANDLE_VALUE then
    CloseHandle(Handle);
  inherited Destroy;
end;

function ForceDirsW(const d: UnicodeString): Boolean;
var
  i: Integer;
begin
  if (d = '') or DirExistsW(d) then
    Exit(True);
  i := Length(d);
  while (i > 0) and (d[i] <> '\') do
    Dec(i);
  if i > 3 then
    ForceDirsW(Copy(d, 1, i - 1));
  Result := CreateDirectoryW(PWideChar(d), nil) or DirExistsW(d);
end;

procedure TExtractor.OpenIn(Sender: TObject; var AStream: TStream);
var
  h: THandle;
begin
  h := CreateFileW(PWideChar(ZipPath), GENERIC_READ, FILE_SHARE_READ, nil, OPEN_EXISTING, 0, 0);
  if h = INVALID_HANDLE_VALUE then
    raise Exception.Create('cannot open ' + UTF8Encode(ZipPath));
  AStream := TOwnHandleStream.Create(h);
end;

procedure TExtractor.CloseIn(Sender: TObject; var AStream: TStream);
begin
  FreeAndNil(AStream);
end;

procedure TExtractor.CreateOut(Sender: TObject; var AStream: TStream; AItem: TFullZipFileEntry);
var
  rel, full: UnicodeString;
  i: Integer;
  h: THandle;
begin
  AStream := nil;
  rel := UTF8Decode(AItem.ArchiveFileName);
  for i := 1 to Length(rel) do
    if rel[i] = '/' then
      rel[i] := '\';
  if (rel = '') or (rel[1] = '\') or (Pos(':', rel) > 0) or (Pos('..', rel) > 0) then
    raise Exception.Create('unsafe path in the archive: ' + AItem.ArchiveFileName);
  while (rel <> '') and (rel[Length(rel)] = '\') do
    SetLength(rel, Length(rel) - 1);
  full := Dest + '\' + rel;
  if AItem.IsDirectory then
  begin
    ForceDirsW(full);
    Exit;
  end;
  i := Length(full);
  while (i > 0) and (full[i] <> '\') do
    Dec(i);
  ForceDirsW(Copy(full, 1, i - 1));
  h := CreateFileW(PWideChar(full), GENERIC_WRITE, 0, nil, CREATE_ALWAYS, FILE_ATTRIBUTE_NORMAL, 0);
  if h = INVALID_HANDLE_VALUE then
    raise Exception.Create('cannot create ' + UTF8Encode(full));
  AStream := TOwnHandleStream.Create(h);
end;

procedure TExtractor.DoneOut(Sender: TObject; var AStream: TStream; AItem: TFullZipFileEntry);
begin
  FreeAndNil(AStream);
end;

function Unzip(const zip, dest: UnicodeString): Boolean;
var
  ex: TExtractor;
  z: TUnZipper;
begin
  Result := False;
  ex := TExtractor.Create;
  z := TUnZipper.Create;
  try
    ex.ZipPath := zip;
    ex.Dest := dest;
    z.OnOpenInputStream := @ex.OpenIn;
    z.OnCloseInputStream := @ex.CloseIn;
    z.OnCreateStream := @ex.CreateOut;
    z.OnDoneStream := @ex.DoneOut;
    try
      z.UnZipAllFiles;
      Result := True;
    except
      on e: Exception do
        UpdErr := UnicodeString(e.Message);
    end;
  finally
    z.Free;
    ex.Free;
  end;
end;

{ numbers of vX.Y.Z }
function VerPart(const v: UnicodeString; n: Integer): Integer;
var
  i, part: Integer;
begin
  Result := 0;
  part := 0;
  for i := 1 to Length(v) do
    if (v[i] >= '0') and (v[i] <= '9') then
    begin
      if part = n then
        Result := Result * 10 + Ord(v[i]) - Ord('0');
    end
    else if v[i] = '.' then
      Inc(part);
end;

function IsNewer(const a, b: UnicodeString): Boolean;
var
  i: Integer;
begin
  for i := 0 to 2 do
    if VerPart(a, i) <> VerPart(b, i) then
      Exit(VerPart(a, i) > VerPart(b, i));
  Result := False;
end;

function NetErr(code: DWORD): UnicodeString;
begin
  Result := Trim(SysErr(code));
  if (Result = '') or (code >= 12000) and (code < 13000) then
    Result := 'network error ' + UnicodeString(IntToStr(code));
end;

{ GET url into memory or, when file <> 0, into that file; hash optional;
  progressMsg <> 0 is posted to the window with the progress in per mille }
function HttpGet(const url, accept: UnicodeString; var mem: RawByteString; fileH: THandle;
  hash: Pointer; progressMsg: UINT): Boolean;
var
  inet, req: Pointer;
  headers, agent: UnicodeString;
  code, len, got, written, timeout: DWORD;
  total, done: Int64;
  buf: array[0..65535] of Byte;
begin
  Result := False;
  mem := '';
  agent := 'OpenCossacks3-Updater/' + cVersion;
  inet := InternetOpenW(PWideChar(agent), 0, nil, nil, 0);
  if inet = nil then
  begin
    UpdErr := NetErr(GetLastError);
    Exit;
  end;
  timeout := 20000;
  InternetSetOptionW(inet, 2, @timeout, SizeOf(timeout));
  InternetSetOptionW(inet, 6, @timeout, SizeOf(timeout));
  headers := '';
  if accept <> '' then
    headers := 'Accept: ' + accept + #13#10;
  req := InternetOpenUrlW(inet, PWideChar(url), PWideChar(headers), Length(headers),
    INTERNET_FLAG_RELOAD or INTERNET_FLAG_NO_CACHE_WRITE or INTERNET_FLAG_NO_UI or INTERNET_FLAG_NO_COOKIES, 0);
  if req = nil then
  begin
    UpdErr := NetErr(GetLastError);
    InternetCloseHandle(inet);
    Exit;
  end;
  try
    code := 0;
    len := SizeOf(code);
    HttpQueryInfoW(req, HTTP_QUERY_STATUS_CODE or HTTP_QUERY_FLAG_NUMBER, @code, len, nil);
    if code <> 200 then
    begin
      UpdErr := 'HTTP ' + UnicodeString(IntToStr(code));
      Exit;
    end;
    total := 0;
    len := SizeOf(code);
    if HttpQueryInfoW(req, HTTP_QUERY_CONTENT_LENGTH or HTTP_QUERY_FLAG_NUMBER, @code, len, nil) then
      total := code;
    done := 0;
    repeat
      if not InternetReadFile(req, @buf[0], SizeOf(buf), got) then
      begin
        UpdErr := NetErr(GetLastError);
        Exit;
      end;
      if got = 0 then
        Break;
      if hash <> nil then
        BCryptHashData(hash, @buf[0], got, 0);
      if fileH <> 0 then
      begin
        if not WriteFile(fileH, buf[0], got, written, nil) or (written <> got) then
        begin
          UpdErr := SysErr(GetLastError);
          Exit;
        end;
      end
      else
      begin
        SetLength(mem, Length(mem) + Integer(got));
        Move(buf[0], mem[Length(mem) - Integer(got) + 1], got);
      end;
      Inc(done, got);
      if (progressMsg <> 0) and (total > 0) then
        PostMessageW(MainWnd, progressMsg, (done * 1000) div total, 0);
    until False;
    Result := True;
  finally
    InternetCloseHandle(req);
    InternetCloseHandle(inet);
  end;
end;

{ latest release from the GitHub API }
function FetchLatest(out rel: TRelease): Boolean;
var
  mem: RawByteString;
  txt, url, name: UnicodeString;
  from, i: Integer;
begin
  Result := False;
  rel.Tag := '';
  rel.ZipUrl := '';
  rel.ShaUrl := '';
  if not HttpGet(UPDATE_API, 'application/vnd.github+json', mem, 0, nil, 0) then
    Exit;
  txt := UTF8Decode(mem);
  from := 1;
  rel.Tag := VdfValue(txt, 'tag_name', from);
  from := 1;
  while from <= Length(txt) do
  begin
    url := VdfValue(txt, 'browser_download_url', from);
    if url = '' then
      Continue;
    i := Length(url);
    while (i > 0) and (url[i] <> '/') do
      Dec(i);
    name := Copy(url, i + 1, MaxInt);
    if Pos('OpenCossacks3-Win64-', name) <> 1 then
      Continue;
    if UpW(Copy(name, Length(name) - 3, 4)) = '.ZIP' then
      rel.ZipUrl := url
    else if UpW(Copy(name, Length(name) - 10, 11)) = '.ZIP.SHA256' then
      rel.ShaUrl := url;
  end;
  Result := (rel.Tag <> '') and (rel.ZipUrl <> '');
  if not Result then
    UpdErr := 'no release package on GitHub';
end;

function HexDigest(const d: array of Byte): UnicodeString;
const
  HEX: UnicodeString = '0123456789abcdef';
var
  i: Integer;
begin
  Result := '';
  for i := 0 to High(d) do
    Result := Result + HEX[d[i] shr 4 + 1] + HEX[d[i] and 15 + 1];
end;

{ Valve's steam_api64.dll (Steamworks SDK 1.65, redistributable_bin\win64)
  as repackaged on NuGet by Facepunch.Steamworks.Dll 1.65.0. The project does
  not ship the dll; the package is downloaded on the player's machine and only
  the dll with exactly this SHA-256 is installed. }
const
  STEAM_API_NUGET_URL = 'https://www.nuget.org/api/v2/package/Facepunch.Steamworks.Dll/1.65.0';
  STEAM_API_NUGET_ENTRY = 'runtimes\win-x64\native\steam_api64.dll';
  STEAM_API_SHA256 = 'e6d9bafb9a41e42fba7b21553db49f8719027af3f0deb23ff86cfc44d60e776d';

function Sha256Hex(const data: RawByteString): UnicodeString;
var
  alg, hash: Pointer;
  digest: array[0..31] of Byte;
begin
  Result := '';
  alg := nil;
  hash := nil;
  if BCryptOpenAlgorithmProvider(alg, 'SHA256', nil, 0) <> 0 then
    Exit;
  try
    if BCryptCreateHash(alg, hash, nil, 0, nil, 0, 0) <> 0 then
      Exit;
    if data <> '' then
      BCryptHashData(hash, @data[1], Length(data), 0);
    FillChar(digest, SizeOf(digest), 0);
    BCryptFinishHash(hash, @digest[0], SizeOf(digest), 0);
    BCryptDestroyHash(hash);
    Result := HexDigest(digest);
  finally
    BCryptCloseAlgorithmProvider(alg, 0);
  end;
end;

function IsKnownSteamApi(const p: UnicodeString): Boolean;
begin
  Result := (PeMachine(p) = $8664) and (Sha256Hex(ReadFileBytes(p, 16 shl 20)) = STEAM_API_SHA256);
end;

function FetchSteamApiFromNuGet(const dst: UnicodeString): Boolean;
var
  base, pkg, dir, dll: UnicodeString;
  mem: RawByteString;
  h: THandle;
  written: DWORD;
  tmp: array[0..MAX_PATH] of WideChar;
begin
  Result := False;
  UpdErr := '';
  GetTempPathW(Length(tmp), @tmp[0]);
  base := NormPath(PWideChar(@tmp[0])) + '\OpenCossacks3-steamapi';
  pkg := base + '\steamworks.nupkg';
  dir := base + '\pkg';
  if DirExistsW(base) then
    DeleteTree(base);
  ForceDirsW(base);
  try
    if not HttpGet(STEAM_API_NUGET_URL, '', mem, 0, nil, 0) then
      Exit;
    h := CreateFileW(PWideChar(pkg), GENERIC_WRITE, 0, nil, CREATE_ALWAYS, FILE_ATTRIBUTE_NORMAL, 0);
    if h = INVALID_HANDLE_VALUE then
      Exit;
    written := 0;
    if mem <> '' then
      WriteFile(h, mem[1], Length(mem), written, nil);
    CloseHandle(h);
    if written <> DWORD(Length(mem)) then
      Exit;
    ForceDirsW(dir);
    if not Unzip(pkg, dir) then
      Exit;
    dll := dir + '\' + STEAM_API_NUGET_ENTRY;
    if not IsKnownSteamApi(dll) then
      Exit;
    Result := CopyOne(dll, dst);
  finally
    DeleteTree(base);
  end;
end;

{ downloads the release ZIP into %TEMP%\OpenCossacks3-update, checks its SHA-256 and unpacks it;
  returns DL_OK with the unpacked directory, DL_BAD_SHA or DL_ERROR (reason in UpdErr) }
const
  DL_OK = 0;
  DL_ERROR = 1;
  DL_BAD_SHA = 2;

function DownloadRelease(const rel: TRelease; progressMsg: UINT; out dir: UnicodeString): Integer;
var
  base, zip, expected, txt: UnicodeString;
  mem: RawByteString;
  alg, hash: Pointer;
  digest: array[0..31] of Byte;
  h: THandle;
  ok: Boolean;
  tmp: array[0..MAX_PATH] of WideChar;
begin
  Result := DL_ERROR;
  UpdErr := '';
  GetTempPathW(Length(tmp), @tmp[0]);
  base := NormPath(PWideChar(@tmp[0])) + '\OpenCossacks3-update';
  ForceDirsW(base);
  zip := base + '\OpenCossacks3-Win64-' + rel.Tag + '.zip';
  dir := base + '\' + rel.Tag;

  expected := '';
  if (rel.ShaUrl <> '') and HttpGet(rel.ShaUrl, '', mem, 0, nil, 0) then
  begin
    txt := UnicodeString(LowerCase(Trim(mem)));
    if Length(txt) >= 64 then
      expected := Copy(txt, 1, 64);
  end;

  alg := nil;
  hash := nil;
  if BCryptOpenAlgorithmProvider(alg, 'SHA256', nil, 0) = 0 then
    BCryptCreateHash(alg, hash, nil, 0, nil, 0, 0);
  h := CreateFileW(PWideChar(zip), GENERIC_WRITE, 0, nil, CREATE_ALWAYS, FILE_ATTRIBUTE_NORMAL, 0);
  if h = INVALID_HANDLE_VALUE then
  begin
    UpdErr := SysErr(GetLastError);
    ok := False;
  end
  else
  begin
    ok := HttpGet(rel.ZipUrl, 'application/octet-stream', mem, h, hash, progressMsg);
    CloseHandle(h);
  end;
  FillChar(digest, SizeOf(digest), 0);
  if hash <> nil then
  begin
    BCryptFinishHash(hash, @digest[0], SizeOf(digest), 0);
    BCryptDestroyHash(hash);
  end;
  if alg <> nil then
    BCryptCloseAlgorithmProvider(alg, 0);

  if ok and (expected <> '') and (HexDigest(digest) <> expected) then
  begin
    DeleteFileW(PWideChar(zip));
    Exit(DL_BAD_SHA);
  end;
  if ok then
  begin
    if DirExistsW(dir) then
      DeleteTree(dir);
    ForceDirsW(dir);
    ok := Unzip(zip, dir);
  end;
  DeleteFileW(PWideChar(zip));
  if ok then
    Result := DL_OK;
end;

function CheckNotRunning(const exe: UnicodeString): Integer;
var
  h: THandle;
  e: DWORD;
begin
  Result := RC_OK;
  if not FileExistsW(exe) then
    Exit;
  h := CreateFileW(PWideChar(exe), GENERIC_WRITE, 0, nil, OPEN_EXISTING, 0, 0);
  if h <> INVALID_HANDLE_VALUE then
  begin
    CloseHandle(h);
    Exit;
  end;
  e := GetLastError;
  if (e = ERROR_SHARING_VIOLATION) or (e = ERROR_LOCK_VIOLATION) then
  begin
    InstallErr := L(sErrRunning);
    Result := RC_RUNNING;
  end
  else
    Result := Fail(L(sCannotWrite) + #13#10 + exe + #13#10#13#10 + SysErr(e), e);
end;

{ keeps a copy of the installer in <game>\win64, the game starts it to update itself }
procedure InstallSelf(const win64: UnicodeString);
var
  src, dst, old: UnicodeString;
  moved: Boolean;
begin
  dst := win64 + '\' + INSTALLER_NAME;
  src := SrcDir + '\' + INSTALLER_NAME;
  if not FileExistsW(src) or (PeMachine(src) <> $8664) then
    src := SelfPath;
  if SamePath(src, dst) then
    Exit;
  moved := False;
  old := dst + '.old';
  if SamePath(SelfPath, dst) then
  begin
    { a running exe cannot be overwritten, but it can be renamed }
    DeleteFileW(PWideChar(old));
    moved := MoveFileExW(PWideChar(dst), PWideChar(old), MOVEFILE_REPLACE_EXISTING);
  end;
  if not CopyOne(src, dst) and moved then
    MoveFileExW(PWideChar(old), PWideChar(dst), MOVEFILE_REPLACE_EXISTING);
end;

{ ============================================ next to the original game }

const
  CSIDL_DESKTOP_DIR = $0010;

function OcSHGetFolderPathW(wnd: HWND; csidl: Integer; token: THandle; flags: DWORD;
  path: PWideChar): HRESULT; stdcall; external 'shell32.dll' name 'SHGetFolderPathW';

function DesktopLnk: UnicodeString;
var
  buf: array[0..MAX_PATH] of WideChar;
begin
  Result := '';
  if ArgShortcutDir <> '' then
  begin
    Result := ArgShortcutDir;
    ForceDirsW(Result);
  end
  else if OcSHGetFolderPathW(0, CSIDL_DESKTOP_DIR, 0, 0, @buf[0]) = S_OK then
    Result := NormPath(PWideChar(@buf[0]));
  if Result <> '' then
    Result := Result + '\OpenCossacks3.lnk';
end;

function MakeShortcut(const lnk, target, dir: UnicodeString): Boolean;
var
  sl: IShellLinkW;
  pf: IPersistFile;
begin
  Result := False;
  if Failed(CoCreateInstance(CLSID_ShellLink, nil, CLSCTX_INPROC_SERVER, IShellLinkW, sl)) then
    Exit;
  sl.SetPath(PWideChar(target));
  sl.SetWorkingDirectory(PWideChar(dir));
  sl.SetIconLocation(PWideChar(target), 0);
  if Supports(sl, IPersistFile, pf) then
    Result := Succeeded(pf.Save(PWideChar(lnk), True));
end;

{ the desktop shortcut to OpenCossacks3.exe: made or removed as the player chose }
procedure ApplyDesktopLnk(want: Boolean);
var
  lnk: UnicodeString;
begin
  lnk := DesktopLnk;
  if lnk = '' then
    Exit;
  if want then
    MakeShortcut(lnk, GameDir + '\' + PORT_EXE, GameDir)
  else
    DeleteFileW(PWideChar(lnk));
end;

{ same size and modification time (CopyFileW keeps the time) }
function SameFileData(const a, b: UnicodeString): Boolean;
var
  fa, fb: TWin32FileAttributeData;
begin
  Result := GetFileAttributesExW(PWideChar(a), GetFileExInfoStandard, @fa) and
    GetFileAttributesExW(PWideChar(b), GetFileExInfoStandard, @fb) and
    (fa.nFileSizeLow = fb.nFileSizeLow) and (fa.nFileSizeHigh = fb.nFileSizeHigh) and
    (CompareFileTime(@fa.ftLastWriteTime, @fb.ftLastWriteTime) = 0);
end;

function PortIsDefault: Boolean;
begin
  Result := PeMachine(GameDir + '\cossacks.exe') = $8664;
end;

{ the original game to start: cossacks.exe while Play starts it, else its copy }
function OriginalToRun: UnicodeString;
begin
  Result := GameDir + '\cossacks.exe';
  if PeMachine(Result) = $014C then
    Exit;
  Result := GameDir + '\' + ORIGINAL_EXE;
  if PeMachine(Result) <> $014C then
    Result := '';
end;

{ what Play in Steam and GOG starts. OpenCossacks3: cossacks.exe becomes a copy
  of OpenCossacks3.exe and the original is kept as cossacks_original.exe (its
  ini seeded from cossacks.ini). The original: it goes back to cossacks.exe.
  v0.5.0 kept the original as cossacks.exe.steam_backup, which goes away once
  the original is safe. }
function ApplyDefault(port: Boolean): Boolean;
var
  exe, orig, bak, ini: UnicodeString;
begin
  Result := False;
  exe := GameDir + '\cossacks.exe';
  orig := GameDir + '\' + ORIGINAL_EXE;
  bak := exe + '.steam_backup';
  if (PeMachine(orig) <> $014C) and (PeMachine(exe) <> $014C) and (PeMachine(bak) = $014C) then
    if not CopyOne(bak, orig) then
      Exit;
  if port then
  begin
    { a 32-bit cossacks.exe is the freshest original, also after a Steam update }
    if (PeMachine(exe) = $014C) and not SameFileData(exe, orig) and not CopyOne(exe, orig) then
      Exit;
    ini := GameDir + '\' + ORIGINAL_INI;
    if not FileExistsW(ini) and FileExistsW(GameDir + '\cossacks.ini') then
      CopyFileW(PWideChar(GameDir + '\cossacks.ini'), PWideChar(ini), True);
    if not CopyOne(GameDir + '\' + PORT_EXE, exe) then
      Exit;
  end
  else
  begin
    if PeMachine(exe) <> $014C then
    begin
      if PeMachine(orig) <> $014C then
      begin
        InstallErr := L(sNoOriginal);
        LastErrCode := 0;
        Exit;
      end;
      if not CopyOne(orig, exe) then
        Exit;
    end;
    DeleteFileW(PWideChar(orig));
    DeleteFileW(PWideChar(GameDir + '\' + ORIGINAL_INI));
  end;
  if (PeMachine(exe) = $014C) or (PeMachine(orig) = $014C) then
    DeleteFileW(PWideChar(bak));
  Result := True;
end;

{ nothing started from the files that change: OpenCossacks3.exe, cossacks.exe
  and cossacks_original.exe }
function CheckGameClosed: Integer;
begin
  Result := CheckNotRunning(GameDir + '\' + PORT_EXE);
  if Result = RC_OK then
    Result := CheckNotRunning(GameDir + '\cossacks.exe');
  if Result = RC_OK then
    Result := CheckNotRunning(GameDir + '\' + ORIGINAL_EXE);
end;

function DoInstall: Integer;
var
  win64, mods, dl: UnicodeString;
  rel: TRelease;
  i: Integer;
begin
  win64 := GameDir + '\win64';
  PctBase := 0;
  PctSpan := 100;
  InstalledVer := cVersion;
  dl := '';

  if WebMode then
  begin
    PctSpan := 50;
    Progress(2, L(sStepFetch));
    if not FetchLatest(rel) then
      Exit(Fail(L(sUpdateFailed) + #13#10#13#10 + UpdErr, 0));
    InstalledVer := Copy(rel.Tag, 2, MaxInt);
    Progress(4, L1(sStepDownload, InstalledVer));
    case DownloadRelease(rel, WM_APP_DL_PROGRESS, dl) of
      DL_OK: ;
      DL_BAD_SHA: Exit(Fail(L(sUpdateBadSha), 0));
    else
      Exit(Fail(L(sUpdateFailed) + #13#10#13#10 + UpdErr, 0));
    end;
    SrcDir := dl;
    CheckPackage;
    if MissingFile <> '' then
      Exit(Fail(L(sBadTitle) + #13#10 + L(sMissing) + ' ' + MissingFile, 0));
    PctBase := 50;
    PctSpan := 50;
  end;

  Progress(6, L(sStepCheck));
  Result := CheckGameClosed;
  if (Result = RC_RUNNING) and ArgUpdate then
  begin
    { the game closes itself right after starting us }
    Progress(6, L(sStepWaitGame));
    for i := 1 to 120 do
    begin
      Sleep(500);
      Result := CheckGameClosed;
      if Result <> RC_RUNNING then
        Break;
    end;
  end;
  if Result <> RC_OK then
    Exit;

  Progress(32, L(sStepAudio));
  if not DirExistsW(win64) and not CreateDirectoryW(PWideChar(win64), nil) then
  begin
    LastErrCode := GetLastError;
    Exit(Fail(L(sCreateFail) + #13#10 + win64 + #13#10#13#10 + SysErr(LastErrCode), LastErrCode));
  end;
  for i := 0 to High(RUNTIME_FILES) do
    if not CopyOne(SrcDir + '\win64\' + RUNTIME_FILES[i], win64 + '\' + RUNTIME_FILES[i]) then
      Exit(Fail(InstallErr, LastErrCode));

  if HasMods then
  begin
    Progress(54, L(sStepMods));
    mods := win64 + '\oc3_mods';
    if not SamePath(SrcDir + '\win64\oc3_mods', mods) then
    begin
      if DirExistsW(mods) then
      begin
        if GetFileAttributesW(PWideChar(mods)) and FILE_ATTRIBUTE_REPARSE_POINT <> 0 then
          Exit(Fail(L(sRefuseLink) + #13#10 + mods, 0));
        DeleteTree(mods);
      end;
      if not CopyTree(SrcDir + '\win64\oc3_mods', mods) then
        Exit(Fail(InstallErr, LastErrCode));
    end;
  end;

  if IsSteamPath(GameDir) or (GameSource = srcSteam) then
  begin
    Progress(74, L(sStepSteamApi));
    StageSteamApi;
  end;

  Progress(90, L(sStepEngine));
  if not CopyOne(SrcDir + '\cossacks64.exe', GameDir + '\' + PORT_EXE) then
    Exit(Fail(InstallErr, LastErrCode));
  if not FileExistsW(GameDir + '\' + PORT_INI) and FileExistsW(GameDir + '\cossacks.ini') then
    CopyFileW(PWideChar(GameDir + '\cossacks.ini'), PWideChar(GameDir + '\' + PORT_INI), True);
  if not ApplyDefault(WantPortDefault) then
    Exit(Fail(InstallErr, LastErrCode));
  ApplyDesktopLnk(WantLnk);
  SetOurReg('InstallDir', GameDir);
  SetOurReg('Version', InstalledVer);

  Progress(96, L(sStepSelf));
  InstallSelf(win64);
  if dl <> '' then
    DeleteTree(dl);

  Progress(100, L(sStepDone));
  Result := RC_OK;
end;

function InstallThread(param: Pointer): PtrInt;
var
  rc: Integer;
begin
  CoInitializeEx(nil, COINIT_APARTMENTTHREADED);
  try
    rc := DoInstall;
  except
    on e: Exception do
    begin
      InstallErr := UnicodeString(e.Message);
      rc := RC_ERROR;
    end;
  end;
  PostMessageW(MainWnd, WM_APP_DONE, rc, 0);
  Result := 0;
end;

procedure Relaunch(const extra: UnicodeString);
var
  self_: array[0..MAX_PATH * 2] of WideChar;
  args: UnicodeString;
begin
  GetModuleFileNameW(0, @self_[0], Length(self_));
  args := '--dir "' + GameDir + '" --lang ' + LangArg[Lang] + ' ' + extra;
  if ArgNoLaunch then
    args := args + ' --no-launch';
  if ArgNoSteamSearch then
    args := args + ' --no-steam-search';
  if ArgShortcutDir <> '' then
    args := args + ' --shortcut-dir "' + ArgShortcutDir + '"';
  if ArgRegKey <> '' then
    args := args + ' --reg-key "' + ArgRegKey + '"';
  if WantLnk then
    args := args + ' --shortcut yes'
  else
    args := args + ' --shortcut no';
  if WantPortDefault then
    args := args + ' --play port'
  else
    args := args + ' --play original';
  if ShellExecuteW(MainWnd, 'runas', @self_[0], PWideChar(args), PWideChar(SrcDir), SW_SHOWNORMAL) > 32 then
    DestroyWindow(MainWnd);
end;

procedure StartInstall;
var
  tid: TThreadID;
begin
  if (Ui <> uiMain) or not GameValid or not (Owned or AlreadyInstalled) or (MissingFile <> '') or (UpdState = usDownloading) then
    Exit;
  InstallErr := '';
  InstallNote := '';
  TargetPct := 0;
  ShownPct := 0;
  StepText := L(sStepStart);
  Ui := uiInstalling;
  InvalidateRect(MainWnd, nil, False);
  BeginThread(@InstallThread, nil, tid);
end;

{ starts OpenCossacks3 or the original: through Steam when Play starts it there
  (the overlay needs that), else its exe }
procedure PlayGame(port: Boolean = True);
var
  target: UnicodeString;
begin
  if port then
    target := GameDir + '\' + PORT_EXE
  else
    target := OriginalToRun;
  if ArgNoLaunch then
  begin
    Ask('(test) Not started: ' + target, MB_ICONINFORMATION);
    Exit;
  end;
  if (port = PortIsDefault) and (IsSteamPath(GameDir) or (GameSource = srcSteam)) then
    ShellExecuteW(MainWnd, 'open', 'steam://rungameid/' + STEAM_APP_ID, nil, nil, SW_SHOWNORMAL)
  else if target <> '' then
    ShellExecuteW(MainWnd, 'open', PWideChar(target), nil, PWideChar(GameDir), SW_SHOWNORMAL)
  else
    Exit;
  DestroyWindow(MainWnd);
end;

procedure InstallFinished(rc: Integer);
begin
  CheckGameDir;
  if rc = RC_OK then
  begin
    if ArgUpdate and not ArgNoLaunch then
    begin
      PlayGame;
      Exit;
    end;
    Ui := uiDone;
    ShownPct := 100;
    InvalidateRect(MainWnd, nil, False);
    Exit;
  end;
  Ui := uiMain;
  InvalidateRect(MainWnd, nil, False);
  if rc = RC_RUNNING then
    Ask(InstallErr, MB_ICONWARNING)
  else if (rc = RC_DENIED) and not IsElevated then
  begin
    if Ask(L(sAskElevate), MB_ICONQUESTION or MB_YESNO) = IDYES then
      if ArgUpdate then
        Relaunch('--update')
      else
        Relaunch('--install');
  end
  else
    Ask(L(sInstallFailed) + #13#10#13#10 + InstallErr + #13#10#13#10 + L(sNothingBroken), MB_ICONERROR);
end;

{ uninstall: the original goes back to cossacks.exe; OpenCossacks3.exe, the
  copy of the original, their ini files and the desktop shortcut go; win64 stays }
procedure DoRestore(confirm: Boolean);
var
  port: UnicodeString;
  e: DWORD;
begin
  if not AlreadyInstalled then
    Exit;
  if confirm and (Ask(L(sAskRestore), MB_ICONQUESTION or MB_YESNO) <> IDYES) then
    Exit;
  if CheckGameClosed = RC_RUNNING then
  begin
    Ask(InstallErr, MB_ICONWARNING);
    Exit;
  end;
  port := GameDir + '\' + PORT_EXE;
  e := 0;
  if not ApplyDefault(False) then
  begin
    e := LastErrCode;
    if e = 0 then
    begin
      Ask(L(sRestoreFailed) + #13#10 + InstallErr, MB_ICONERROR);
      Exit;
    end;
  end
  else if FileExistsW(port) then
  begin
    SetFileAttributesW(PWideChar(port), FILE_ATTRIBUTE_NORMAL);
    if not DeleteFileW(PWideChar(port)) then
      e := GetLastError;
  end;
  if e = 0 then
  begin
    DeleteFileW(PWideChar(GameDir + '\' + PORT_INI));
    ApplyDesktopLnk(False);
    if SamePath(NormPath(OurReg('InstallDir')), GameDir) then
    begin
      SetOurReg('InstallDir', '');
      SetOurReg('Version', '');
    end;
    CheckGameDir;
    InvalidateRect(MainWnd, nil, False);
    Ask(L(sRestored), MB_ICONINFORMATION);
    Exit;
  end;
  if (e = ERROR_ACCESS_DENIED) and not IsElevated then
  begin
    if Ask(L(sAskElevate), MB_ICONQUESTION or MB_YESNO) = IDYES then
      Relaunch('--restore');
  end
  else
    Ask(L(sRestoreFailed) + #13#10 + SysErr(e), MB_ICONERROR);
end;

{ ================================================================ updates }

var
  CheckedRel: TRelease;               { written by the check thread before WM_APP_UPD_FOUND }
  UpdRel: TRelease;                   { newer release offered in the header }
  UpdResultPath: UnicodeString;

function UpdateCheckThread(param: Pointer): PtrInt;
var
  rel: TRelease;
begin
  Result := 0;
  try
    if FetchLatest(rel) then
    begin
      CheckedRel := rel;
      PostMessageW(MainWnd, WM_APP_UPD_FOUND, 0, 0);
    end;
  except
  end;
end;

{ header "Download": fetch the newer release and open its installer; result as WM_APP_UPD_DONE }
function UpdateDownloadThread(param: Pointer): PtrInt;
var
  dir: UnicodeString;
  rc: Integer;
begin
  Result := 0;
  try
    rc := DownloadRelease(UpdRel, WM_APP_UPD_PROGRESS, dir);
    if rc = DL_OK then
    begin
      UpdResultPath := dir + '\' + INSTALLER_NAME;
      if not FileExistsW(UpdResultPath) then
      begin
        UpdResultPath := dir;
        rc := 3;
      end;
    end;
  except
    on e: Exception do
    begin
      UpdErr := UnicodeString(e.Message);
      rc := DL_ERROR;
    end;
  end;
  PostMessageW(MainWnd, WM_APP_UPD_DONE, rc, 0);
end;

procedure StartUpdateCheck;
var
  tid: TThreadID;
begin
  BeginThread(@UpdateCheckThread, nil, tid);
end;

procedure StartUpdate;
var
  tid: TThreadID;
  newVer: UnicodeString;
begin
  if (UpdState <> usAvailable) or (Ui = uiInstalling) then
    Exit;
  newVer := Copy(UpdRel.Tag, 2, MaxInt);
  if Ask(L2(sAskUpdate, newVer, cVersion), MB_ICONQUESTION or MB_YESNO) <> IDYES then
    Exit;
  UpdState := usDownloading;
  UpdPct := 0;
  UpdErr := '';
  InvalidateRect(MainWnd, nil, False);
  BeginThread(@UpdateDownloadThread, nil, tid);
end;

procedure UpdateFinished(rc: Integer);
var
  args: UnicodeString;
begin
  UpdState := usAvailable;
  InvalidateRect(MainWnd, nil, False);
  case rc of
    0:
      begin
        args := '--lang ' + LangArg[Lang];
        if GameDir <> '' then
          args := '--dir "' + GameDir + '" ' + args;
        if ShellExecuteW(MainWnd, 'open', PWideChar(UpdResultPath), PWideChar(args), nil, SW_SHOWNORMAL) > 32 then
          DestroyWindow(MainWnd);
      end;
    2: Ask(L(sUpdateBadSha), MB_ICONERROR);
    3:
      begin
        Ask(L(sUpdateNoInstaller), MB_ICONINFORMATION);
        ShellExecuteW(MainWnd, 'open', PWideChar(UpdResultPath), nil, nil, SW_SHOWNORMAL);
      end;
  else
    Ask(L(sUpdateFailed) + #13#10#13#10 + UpdErr, MB_ICONERROR);
  end;
end;

{ ================================================================ drawing }

function WithAlpha(c: DWORD; a: Byte): DWORD;
begin
  Result := (c and $00FFFFFF) or (DWORD(a) shl 24);
end;

function RectF(x, y, w, h: Single): TGpRectF;
begin
  Result.X := x;
  Result.Y := y;
  Result.Width := w;
  Result.Height := h;
end;

function Hot(id: Integer; x, y, w, h: Single): Boolean;
begin
  if HotCount <= High(Hots) then
  begin
    Hots[HotCount].Id := id;
    Hots[HotCount].R := RectF(x, y, w, h);
    Inc(HotCount);
  end;
  Result := HoverId = id;
end;

function HitTest(px, py: Single): Integer;
var
  i: Integer;
begin
  for i := HotCount - 1 downto 0 do
    with Hots[i].R do
      if (px >= X) and (px < X + Width) and (py >= Y) and (py < Y + Height) then
        Exit(Hots[i].Id);
  Result := ID_NONE;
end;

function SolidBrush(c: DWORD): Pointer;
begin
  GdipCreateSolidFill(c, Result);
end;

function GradBrush(x1, y1, x2, y2: Single; const cols: array of DWORD): Pointer;
var
  p1, p2: TGpPointF;
  pos: array[0..7] of Single;
  i, n: Integer;
begin
  p1.X := x1 - 1;
  p1.Y := y1 - 1;
  p2.X := x2 + 1;
  p2.Y := y2 + 1;
  n := Length(cols);
  GdipCreateLineBrush(@p1, @p2, cols[0], cols[n - 1], 1 { TileFlipX }, Result);
  if n > 2 then
  begin
    for i := 0 to n - 1 do
      pos[i] := i / (n - 1);
    GdipSetLinePresetBlend(Result, @cols[0], @pos[0], n);
  end;
end;

function RoundPath(x, y, w, h, r: Single): Pointer;
begin
  if r * 2 > h then
    r := h / 2;
  if r * 2 > w then
    r := w / 2;
  GdipCreatePath(0, Result);
  GdipAddPathArc(Result, x, y, 2 * r, 2 * r, 180, 90);
  GdipAddPathArc(Result, x + w - 2 * r, y, 2 * r, 2 * r, 270, 90);
  GdipAddPathArc(Result, x + w - 2 * r, y + h - 2 * r, 2 * r, 2 * r, 0, 90);
  GdipAddPathArc(Result, x, y + h - 2 * r, 2 * r, 2 * r, 90, 90);
  GdipClosePathFigure(Result);
end;

procedure FillRoundBrush(x, y, w, h, r: Single; brush: Pointer);
var
  path: Pointer;
begin
  path := RoundPath(x, y, w, h, r);
  GdipFillPath(G, brush, path);
  GdipDeletePath(path);
  GdipDeleteBrush(brush);
end;

procedure FillRect_(x, y, w, h: Single; c: DWORD);
var
  b: Pointer;
begin
  b := SolidBrush(c);
  GdipFillRectangle(G, b, x, y, w, h);
  GdipDeleteBrush(b);
end;

procedure FillRound(x, y, w, h, r: Single; c: DWORD);
begin
  if r < 0.5 then
    FillRect_(x, y, w, h, c)
  else
    FillRoundBrush(x, y, w, h, r, SolidBrush(c));
end;

procedure FillRoundGrad(x, y, w, h, r: Single; const cols: array of DWORD);
begin
  FillRoundBrush(x, y, w, h, r, GradBrush(x, y, x + w, y + h, cols));
end;

procedure StrokeRound(x, y, w, h, r, width: Single; c: DWORD);
var
  path, pen: Pointer;
begin
  path := RoundPath(x, y, w, h, r);
  GdipCreatePen1(c, width, 0, pen);
  GdipDrawPath(G, pen, path);
  GdipDeletePen(pen);
  GdipDeletePath(path);
end;

procedure FillCircle(cx, cy, r: Single; c: DWORD);
var
  b: Pointer;
begin
  b := SolidBrush(c);
  GdipFillEllipse(G, b, cx - r, cy - r, 2 * r, 2 * r);
  GdipDeleteBrush(b);
end;

procedure FillCircleGrad(cx, cy, r: Single; const cols: array of DWORD);
var
  b: Pointer;
begin
  b := GradBrush(cx - r, cy - r, cx + r, cy + r, cols);
  GdipFillEllipse(G, b, cx - r, cy - r, 2 * r, 2 * r);
  GdipDeleteBrush(b);
end;

procedure Polyline(const pts: array of TGpPointF; width: Single; c: DWORD);
var
  pen: Pointer;
begin
  GdipCreatePen1(c, width, 0, pen);
  GdipSetPenStartCap(pen, 2);
  GdipSetPenEndCap(pen, 2);
  GdipSetPenLineJoin(pen, 2);
  GdipDrawLines(G, pen, @pts[0], Length(pts));
  GdipDeletePen(pen);
end;

function Pt(x, y: Single): TGpPointF;
begin
  Result.X := x;
  Result.Y := y;
end;

procedure Polygon(const pts: array of TGpPointF; c: DWORD);
var
  b: Pointer;
begin
  GdipCreateSolidFill(c, b);
  GdipFillPolygon(G, b, @pts[0], Length(pts), 0);
  GdipDeleteBrush(b);
end;

procedure DrawCheck(cx, cy, s: Single; c: DWORD);
begin
  Polyline([Pt(cx - 5 * s, cy + 0.3 * s), Pt(cx - 1.6 * s, cy + 3.8 * s), Pt(cx + 5.4 * s, cy - 4 * s)], 2.3 * s, c);
end;

const
  TXT_NOWRAP = $1000;
  TRIM_NONE = 0;
  TRIM_ELLIPSIS = 3;
  TRIM_PATH = 5;

procedure Txt(const s: UnicodeString; x, y, w, h, size: Single; const face: TFace; c: DWORD;
  align: Integer = 0; valign: Integer = 1; flags: Integer = TXT_NOWRAP; trim: Integer = TRIM_ELLIPSIS);
var
  font, fmt, brush: Pointer;
  r: TGpRectF;
begin
  if s = '' then
    Exit;
  GdipCreateFont(face.Fam, size, face.Style, 2 { UnitPixel }, font);
  GdipCreateStringFormat(0, 0, fmt);
  GdipSetStringFormatAlign(fmt, align);
  GdipSetStringFormatLineAlign(fmt, valign);
  GdipSetStringFormatFlags(fmt, flags);
  GdipSetStringFormatTrimming(fmt, trim);
  brush := SolidBrush(c);
  r := RectF(x, y, w, h);
  GdipDrawString(G, PWideChar(s), Length(s), font, @r, fmt, brush);
  GdipDeleteBrush(brush);
  GdipDeleteStringFormat(fmt);
  GdipDeleteFont(font);
end;

function TxtW(const s: UnicodeString; size: Single; const face: TFace): Single;
var
  font, fmt: Pointer;
  r, box: TGpRectF;
begin
  Result := 0;
  if s = '' then
    Exit;
  GdipCreateFont(face.Fam, size, face.Style, 2, font);
  GdipCreateStringFormat(0, 0, fmt);
  GdipSetStringFormatFlags(fmt, TXT_NOWRAP);
  r := RectF(0, 0, 4000, 400);
  box := RectF(0, 0, 0, 0);
  GdipMeasureString(G, PWideChar(s), Length(s), font, @r, fmt, @box, nil, nil);
  Result := box.Width;
  GdipDeleteStringFormat(fmt);
  GdipDeleteFont(font);
end;

{ largest size <= size at which s fits into maxW on one line }
function FitSize(const s: UnicodeString; maxW, size: Single; const face: TFace): Single;
begin
  Result := size;
  while (Result > 9) and (TxtW(s, Result, face) > maxW) do
    Result := Result - 0.5;
end;

function TxtH(const s: UnicodeString; w, size: Single; const face: TFace): Single;
var
  font, fmt: Pointer;
  r, box: TGpRectF;
begin
  GdipCreateFont(face.Fam, size, face.Style, 2, font);
  GdipCreateStringFormat(0, 0, fmt);
  r := RectF(0, 0, w, 4000);
  box := RectF(0, 0, 0, 0);
  GdipMeasureString(G, PWideChar(s), Length(s), font, @r, fmt, @box, nil, nil);
  Result := box.Height;
  GdipDeleteStringFormat(fmt);
  GdipDeleteFont(font);
end;

{ wrapped text, shrunk until it fits into the box }
procedure TxtWrap(const s: UnicodeString; x, y, w, h, size: Single; const face: TFace; c: DWORD; align: Integer = 0);
begin
  while (size > 9) and (TxtH(s, w, size, face) > h) do
    size := size - 0.5;
  Txt(s, x, y, w, h, size, face, c, align, 0, 0, TRIM_NONE);
end;

{ a text link; returns its width }
function Link(id: Integer; const s: UnicodeString; x, y, size: Single; c: DWORD; alignRight: Boolean = False): Single;
var
  w: Single;
  hover: Boolean;
begin
  w := TxtW(s, size, FaceSemi);
  if alignRight then
    x := x - w;
  hover := Hot(id, x, y, w, size + 8);
  Txt(s, x, y, w + 4, size + 8, size, FaceSemi, c);
  if hover then
    FillRound(x + 3, y + size + 5, w - 6, 1.6, 0.8, c);
  Result := w;
end;

procedure Pill(right, y: Single; const s: UnicodeString; c: DWORD);
var
  w: Single;
begin
  w := TxtW(s, 11.5, FaceSemi) + 26;
  FillRound(right - w, y, w, 22, 11, WithAlpha(c, $24));
  FillCircle(right - w + 12, y + 11, 3.5, c);
  Txt(s, right - w + 18, y, w - 18, 22, 11.5, FaceSemi, c);
end;

procedure Button(id: Integer; x, y, w, h: Single; const s: UnicodeString; const cols: array of DWORD;
  enabled: Boolean; size: Single = 15);
var
  hover: Boolean;
begin
  size := FitSize(s, w - 20, size, FaceSemi);
  if not enabled then
  begin
    FillRound(x, y, w, h, 12, $FF3B3552);
    Txt(s, x, y, w, h, size, FaceSemi, $FF8F86B8, 1);
    Exit;
  end;
  hover := Hot(id, x, y, w, h);
  FillRound(x, y + 3, w, h, 12, WithAlpha(cols[High(cols)], $40));   { soft glow }
  FillRoundGrad(x, y, w, h, 12, cols);
  if hover then
    FillRound(x, y, w, h, 12, $26FFFFFF);
  Txt(s, x, y, w, h, size, FaceSemi, C_WHITE, 1);
end;

procedure CloseGlyph(cx, cy: Single; c: DWORD);
begin
  Polyline([Pt(cx - 6, cy - 6), Pt(cx + 6, cy + 6)], 1.8, c);
  Polyline([Pt(cx + 6, cy - 6), Pt(cx - 6, cy + 6)], 1.8, c);
end;

procedure StrokeEllipse(cx, cy, rx, ry, width: Single; c: DWORD);
var
  pen: Pointer;
begin
  GdipCreatePen1(c, width, 0, pen);
  GdipDrawEllipse(G, pen, cx - rx, cy - ry, 2 * rx, 2 * ry);
  GdipDeletePen(pen);
end;

const
  LANG_X = BW - 166;
  LANG_Y = 12;
  LANG_W = 70;
  LANG_H = 30;
  MENU_W = 184;
  MENU_X = BW - 32 - MENU_W;
  MENU_Y = LANG_Y + LANG_H + 6;
  MENU_ITEM_H = 36;
  MENU_H = 12 + (Ord(High(TLang)) + 1) * MENU_ITEM_H;

procedure PaintLangButton;
var
  hover, enabled: Boolean;
  gx, gy: Single;
  c: DWORD;
begin
  enabled := Ui <> uiInstalling;
  hover := enabled and Hot(ID_LANG, LANG_X, LANG_Y, LANG_W, LANG_H);
  if LangOpen or hover then
    FillRound(LANG_X, LANG_Y, LANG_W, LANG_H, 15, $40FFFFFF)
  else
    FillRound(LANG_X, LANG_Y, LANG_W, LANG_H, 15, $26FFFFFF);
  c := C_WHITE;
  if not enabled then
    c := $99FFFFFF;
  gx := LANG_X + 16;
  gy := LANG_Y + LANG_H / 2;
  StrokeEllipse(gx, gy, 7, 7, 1.4, c);
  StrokeEllipse(gx, gy, 3, 7, 1.2, c);
  Polyline([Pt(gx - 7, gy), Pt(gx + 7, gy)], 1.2, c);
  Txt(LangCode[Lang], LANG_X + 27, LANG_Y, 30, LANG_H, 12, FaceBold, c);
  if LangOpen then
    Polyline([Pt(LANG_X + 55, gy + 2), Pt(LANG_X + 59, gy - 2), Pt(LANG_X + 63, gy + 2)], 1.5, c)
  else
    Polyline([Pt(LANG_X + 55, gy - 2), Pt(LANG_X + 59, gy + 2), Pt(LANG_X + 63, gy - 2)], 1.5, c);
end;

procedure PaintLangMenu;
var
  ln: TLang;
  iy: Single;
  hover: Boolean;
begin
  FillRound(MENU_X - 2, MENU_Y + 2, MENU_W + 4, MENU_H + 6, 16, $14000000);
  FillRound(MENU_X - 1, MENU_Y + 1, MENU_W + 2, MENU_H + 3, 15, $1A000000);
  FillRound(MENU_X, MENU_Y, MENU_W, MENU_H, 14, C_WHITE);
  Hot(ID_LANG_ITEM - 1, MENU_X, MENU_Y, MENU_W, MENU_H);   { swallows clicks between the entries }
  for ln := Low(TLang) to High(TLang) do
  begin
    iy := MENU_Y + 6 + Ord(ln) * MENU_ITEM_H;
    hover := Hot(ID_LANG_ITEM + Ord(ln), MENU_X + 6, iy, MENU_W - 12, MENU_ITEM_H - 2);
    if hover then
      FillRound(MENU_X + 6, iy, MENU_W - 12, MENU_ITEM_H - 2, 9, $FFF0EBFF);
    FillRound(MENU_X + 14, iy + 8, 32, 18, 9, WithAlpha(C_ACCENT, $1F));
    Txt(LangCode[ln], MENU_X + 14, iy + 8, 32, 18, 10.5, FaceBold, C_ACCENT, 1);
    if ln = Lang then
    begin
      Txt(LangName[ln], MENU_X + 54, iy, MENU_W - 90, MENU_ITEM_H - 2, 13.5, FaceSemi, C_INK);
      DrawCheck(MENU_X + MENU_W - 24, iy + 17, 0.8, C_ACCENT);
    end
    else
      Txt(LangName[ln], MENU_X + 54, iy, MENU_W - 90, MENU_ITEM_H - 2, 13.5, FaceReg, C_INK);
  end;
end;

{ version badge; turns yellow and pulses when a newer release exists }
procedure PaintVersionBadge(x, y, t: Single);
var
  s: UnicodeString;
  w, pulse: Single;
  hover: Boolean;
begin
  if WebMode and (LatestVer <> '') then
    s := 'v' + LatestVer
  else
    s := 'v' + cVersion;
  if UpdState = usNone then
  begin
    w := TxtW(s, 11.5, FaceBold) + 18;
    FillRound(x, y, w, 22, 11, $33FFFFFF);
    Txt(s, x, y, w, 22, 11.5, FaceBold, C_WHITE, 1);
    Exit;
  end;
  s := s + '  →  ' + UpdTag;
  w := TxtW(s, 11.5, FaceBold) + 22;
  hover := (UpdState = usAvailable) and Hot(ID_UPDATE, x, y, w, 22);
  pulse := (Sin(t * 4) + 1) / 2;
  FillRound(x - 3 - pulse * 3, y - 3 - pulse * 3, w + 6 + pulse * 6, 28 + pulse * 6, 17,
    WithAlpha($FFFFE066, Round(70 - pulse * 50)));
  FillRoundGrad(x, y, w, 22, 11, [$FFFFE066, $FFFFB020]);
  if hover then
    FillRound(x, y, w, 22, 11, $33FFFFFF);
  Txt(s, x, y, w, 22, 11.5, FaceBold, $FF4A3000, 1);
end;

{ the line under the title: "new version" with a download button, or the download progress }
procedure PaintUpdateLine(t: Single);
var
  s: UnicodeString;
  w, bw_: Single;
  hover: Boolean;
begin
  if UpdState = usAvailable then
  begin
    s := L1(sNewVersion, Copy(UpdTag, 2, MaxInt));
    w := TxtW(s, 14, FaceSemi);
    Txt(s, 33, 82, w + 6, 26, 14, FaceSemi, C_WHITE);
    bw_ := TxtW(L(sDownload), 12, FaceBold) + 24;
    hover := Hot(ID_UPDATE, 33 + w + 12, 83, bw_, 24);
    if hover then
      FillRound(33 + w + 12, 83, bw_, 24, 12, C_WHITE)
    else
      FillRound(33 + w + 12, 83, bw_, 24, 12, $F2FFFFFF);
    Txt(L(sDownload), 33 + w + 12, 83, bw_, 24, 12, FaceBold, $FFB03CE8, 1);
  end
  else if UpdState = usDownloading then
  begin
    s := L1(sDownloading, Copy(UpdTag, 2, MaxInt)) + '  ' + UnicodeString(IntToStr(Round(UpdPct))) + '%';
    Txt(s, 33, 78, 360, 22, 13.5, FaceSemi, C_WHITE);
    FillRound(34, 104, 280, 7, 3.5, $40FFFFFF);
    if UpdPct > 1 then
      FillRound(34, 104, 7 + 273 * UpdPct / 100, 7, 3.5, C_WHITE);
  end;
end;

procedure PaintHeader;
var
  b, path: Pointer;
  t, tw: Single;
  i: Integer;
begin
  b := GradBrush(0, 0, BW, HEADER_H, HeaderGrad);
  GdipFillRectangle(G, b, 0, 0, BW, HEADER_H);
  GdipDeleteBrush(b);

  t := GetTickCount64 / 1000;
  for i := 0 to High(Bubbles) do
    with Bubbles[i] do
      FillCircle(X + Sin(t * Spd + Ph) * Amp, Y + Cos(t * Spd * 0.8 + Ph) * Amp * 0.7, R, Col);

  { wavy edge into the body }
  GdipCreatePath(0, path);
  GdipAddPathBezier(path, 0, 136, BW * 0.3, 166, BW * 0.62, 108, BW, 138);
  GdipAddPathLine(path, BW, 138, BW, HEADER_H + 20);
  GdipAddPathLine(path, BW, HEADER_H + 20, 0, HEADER_H + 20);
  GdipClosePathFigure(path);
  b := SolidBrush(C_BODY);
  GdipFillPath(G, b, path);
  GdipDeleteBrush(b);
  GdipDeletePath(path);

  Txt('OpenCossacks3', 30, 30, 360, 50, 34, FaceBlack, C_WHITE);
  tw := TxtW('OpenCossacks3', 34, FaceBlack);
  PaintVersionBadge(30 + tw + 6, 46, t);
  PaintUpdateLine(t);

  if Hot(ID_MIN, BW - 86, 10, 34, 34) then
    FillCircle(BW - 69, 27, 17, $33FFFFFF);
  Polyline([Pt(BW - 75, 27), Pt(BW - 63, 27)], 1.8, C_WHITE);
  if Hot(ID_CLOSE, BW - 48, 10, 34, 34) then
    FillCircle(BW - 31, 27, 17, $40FFFFFF);
  CloseGlyph(BW - 31, 27, C_WHITE);
  PaintLangButton;
end;

procedure SectionLabel(const s: UnicodeString; y: Single);
begin
  Txt(s, 32, y, 360, 20, 11, FaceBold, C_LABEL);
end;

const
  NOTICE_Y = 430;
  NOTICE_H = 94;

procedure PaintNotice;
var
  y, lw, title: Single;
begin
  y := NOTICE_Y;
  FillRound(32, y, BW - 64, NOTICE_H, 14, $FFFFF6DB);
  StrokeRound(32, y, BW - 64, NOTICE_H, 14, 1.2, $FFFFE08A);
  FillCircleGrad(60, y + 26, 14, [$FFFFC93C, $FFFF9F1C]);
  Txt('!', 46, y + 12, 28, 28, 17, FaceBlack, C_WHITE, 1);
  lw := Link(ID_PROJECT, L(sProjectPage), BW - 48, y + 9, 12, $FFB07800, True);
  title := BW - 48 - lw - 12 - 86;
  Txt(L(sNoticeTitle), 86, y + 10, title, 22, FitSize(L(sNoticeTitle), title, 13.5, FaceSemi), FaceSemi, $FF6B4E00);
  TxtWrap(L(sNoticeBody), 86, y + 32, BW - 64 - 70, NOTICE_H - 36, 11.5, FaceReg, $FF7A6420);
end;

procedure PaintFolderIcon(x, y: Single; open: Boolean = False);
begin
  FillRound(x, y, 9, 6, 2, $FFFFA41B);
  FillRound(x, y + 3, 20, 14, 3, $FFFFA41B);
  if open then
  begin
    { a sheet peeks out and the front flap drops a little }
    FillRound(x + 3, y + 4, 14, 9, 1.5, C_WHITE);
    FillRound(x + 1, y + 8, 20, 9, 3, $FFFFC94D);
  end
  else
    FillRound(x, y + 6, 20, 11, 3, $FFFFC94D);
end;

function CanOpenDir: Boolean;
begin
  Result := (GameDir <> '') and DirExistsW(GameDir);
end;

procedure OpenGameDir;
begin
  if CanOpenDir then
    ShellExecuteW(MainWnd, 'open', PWideChar(GameDir), nil, nil, SW_SHOWNORMAL);
end;

procedure PaintMain;
var
  x, w: Single;
  k: Integer;
  sel, hover: Boolean;
  hint, pillText, s: UnicodeString;
  hintCol, pillCol: DWORD;
  y, hintW: Single;
  busy, showRestore: Boolean;
begin
  busy := Ui = uiInstalling;
  SectionLabel(L(sGameFolder), 166);
  if not GameValid then
  begin
    pillText := L(sPillNotGame);
    pillCol := C_RED;
  end
  else
    case GameSource of
      srcSteam: begin pillText := 'Steam'; pillCol := $FF1A8FFF; end;
      srcGog: begin pillText := 'GOG'; pillCol := $FF9B3FD6; end;
      srcOther: begin pillText := L(sPillInstalled); pillCol := $FF12B886; end;
    else
      pillText := '';   { a directory the user picked: no label }
    end;
  if pillText <> '' then
    Pill(BW - 32, 164, pillText, pillCol);

  FillRound(32, 192, BW - 64, 46, 12, C_WHITE);
  StrokeRound(32, 192, BW - 64, 46, 12, 1.4, C_LINE);
  if CanOpenDir and Hot(ID_OPENDIR, 40, 199, 36, 32) then
  begin
    FillRound(40, 199, 36, 32, 9, $FFF0EBFF);
    PaintFolderIcon(48, 206, True);
  end
  else
    PaintFolderIcon(48, 206);
  Txt(GameDir, 78, 192, BW - 64 - 46 - 116, 46, 13, FaceReg, C_INK, 0, 1, TXT_NOWRAP, TRIM_PATH);
  if not busy then
  begin
    if Hot(ID_CHANGE, BW - 32 - 106, 200, 98, 30) then
      FillRound(BW - 32 - 106, 200, 98, 30, 9, $FFE4DBFF)
    else
      FillRound(BW - 32 - 106, 200, 98, 30, 9, $FFF0EBFF);
    Txt(L(sChange), BW - 32 - 106, 200, 98, 30, FitSize(L(sChange), 86, 12.5, FaceSemi), FaceSemi, C_ACCENT, 1);
  end;

  hintCol := C_MUTED;
  hint := '';
  if not GameValid then
  begin
    hint := L(sHintInvalid);
    hintCol := C_RED;
  end
  else if AlreadyInstalled then
    hint := L(sHintAlready)
  else
    case GameSource of
      srcSteam: if not GameChosen then hint := L(sHintSteam);
      srcGog: if not GameChosen then hint := L(sHintGog);
      srcOther: hint := L(sHintOther);
    end;
  showRestore := AlreadyInstalled and not busy;
  hintW := BW - 64;
  if showRestore then
    hintW := hintW - TxtW(L(sRestore), 12, FaceSemi) - 14;
  if HoverId = ID_OPENDIR then
  begin
    hint := L(sOpenExplorer);
    hintCol := C_ACCENT;
  end;
  Txt(hint, 34, 242, hintW, 20, FitSize(hint, hintW - 4, 12, FaceReg), FaceReg, hintCol);
  if showRestore then
    Link(ID_RESTORE, L(sRestore), BW - 32, 240, 12, $FFE8455F, True);

  { what Play in Steam and GOG starts }
  SectionLabel(L(sDefaultLabel), 272);
  w := (BW - 64 - 6) / 2;
  for k := 0 to 1 do
  begin
    sel := (k = 0) = WantPortDefault;
    x := 32 + k * (w + 6);
    if k = 0 then
      s := L(sDefPort)
    else
      s := L(sDefOrig);
    hover := not busy and Hot(ID_DEFPORT + k, x, 294, w, 38);
    if sel then
      FillRoundGrad(x, 294, w, 38, 11, HeaderGrad)
    else
    begin
      if hover then
        FillRound(x, 294, w, 38, 11, $FFF0EBFF)
      else
        FillRound(x, 294, w, 38, 11, C_WHITE);
      StrokeRound(x, 294, w, 38, 11, 1.4, C_LINE);
    end;
    if sel then
      Txt(s, x, 294, w, 38, FitSize(s, w - 16, 13.5, FaceSemi), FaceSemi, C_WHITE, 1, 1)
    else
      Txt(s, x, 294, w, 38, FitSize(s, w - 16, 13.5, FaceSemi), FaceSemi, C_INK, 1, 1);
  end;

  { the desktop shortcut }
  y := 346;
  if not busy and Hot(ID_LNK, 30, y - 3, TxtW(L(sDesktopLnk), 13.5, FaceSemi) + 46, 28) then
    FillRound(30, y - 3, 30, 28, 8, $FFF0EBFF);
  if WantLnk then
  begin
    FillRoundGrad(34, y, 22, 22, 6, [$FFFF4D6D, $FFB03CE8]);
    DrawCheck(45, y + 11, 0.85, C_WHITE);
  end
  else
    StrokeRound(34, y, 22, 22, 6, 1.8, $FFB9B2D8);
  Txt(L(sDesktopLnk), 66, y - 2, BW - 100, 26, FitSize(L(sDesktopLnk), BW - 104, 13.5, FaceSemi), FaceSemi, C_INK, 0, 1);

  { an installed game (not v0.5.0, which has no OpenCossacks3.exe yet): start either one right away }
  if AlreadyInstalled and not busy and FileExistsW(GameDir + '\' + PORT_EXE) then
  begin
    y := 386;
    s := L(sRunNow);
    w := TxtW(s, 12.5, FaceReg) + 6;
    Txt(s, 34, y, w, 30, 12.5, FaceReg, C_MUTED, 0, 1);
    x := 34 + w + 8;
    s := L(sDefPort) + '  ▶';
    w := TxtW(s, 12.5, FaceSemi) + 28;
    if Hot(ID_RUNPORT, x, y, w, 30) then
      FillRound(x, y, w, 30, 9, $FFE4DBFF)
    else
      FillRound(x, y, w, 30, 9, $FFF0EBFF);
    Txt(s, x, y, w, 30, 12.5, FaceSemi, C_ACCENT, 1, 1);
    x := x + w + 8;
    if OriginalToRun <> '' then
    begin
      s := L(sPlayOrig);
      w := TxtW(s, 12.5, FaceSemi) + 28;
      if Hot(ID_RUNORIG, x, y, w, 30) then
        FillRound(x, y, w, 30, 9, $FFE4DBFF)
      else
        FillRound(x, y, w, 30, 9, $FFF0EBFF);
      Txt(s, x, y, w, 30, 12.5, FaceSemi, C_ACCENT, 1, 1);
    end;
  end;
  PaintNotice;
end;

procedure PaintNotFound;
var
  cx, w1, w2, w3, total: Single;
  s: UnicodeString;
begin
  SectionLabel(L(sGameFolder), 166);
  Pill(BW - 32, 164, L(sPillNotFound), C_RED);
  FillRound(32, 192, BW - 64, 206, 16, C_WHITE);
  StrokeRound(32, 192, BW - 64, 206, 16, 1.4, C_LINE);
  cx := BW / 2;
  FillCircleGrad(cx, 232, 26, [$FFFF4D6D, $FFB03CE8]);
  Txt('?', cx - 26, 206, 52, 52, 30, FaceBlack, C_WHITE, 1);
  s := L(sNotFoundTitle);
  Txt(s, 48, 264, BW - 96, 26, FitSize(s, BW - 100, 17, FaceSemi), FaceSemi, C_INK, 1);
  TxtWrap(L(sNotFoundBody), 70, 290, BW - 140, 40, 12.5, FaceReg, C_MUTED, 1);
  Button(ID_STEAM, cx - 212, 338, 200, 44, L(sGetSteam), [$FF06BFFF, $FF2D73FF], True, 14);
  Button(ID_GOG, cx + 12, 338, 200, 44, L(sGetGog), [$FFD05CE3, $FF6B2FBF], True, 14);

  w1 := TxtW(L(sAlreadyHave), 12.5, FaceReg);
  w2 := TxtW(L(sChooseFolder), 12.5, FaceSemi);
  w3 := TxtW(L(sSearchAgain), 12.5, FaceSemi);
  total := w1 + 8 + w2 + 22 + w3;
  cx := (BW - total) / 2;
  Txt(L(sAlreadyHave), cx, 404, w1 + 4, 20, 12.5, FaceReg, C_MUTED);
  cx := cx + w1 + 8;
  cx := cx + Link(ID_CHOOSE, L(sChooseFolder), cx, 402, 12.5, C_ACCENT) + 22;
  Txt('·', cx - 15, 404, 8, 20, 12.5, FaceReg, C_MUTED);
  Link(ID_RESCAN, L(sSearchAgain), cx, 402, 12.5, C_ACCENT);
  PaintNotice;
end;

procedure PaintBadPackage;
var
  s: UnicodeString;
begin
  SectionLabel(L(sInstallerFiles), 166);
  Pill(BW - 32, 164, L(sPillIncomplete), C_RED);
  FillRound(32, 192, BW - 64, 206, 16, C_WHITE);
  StrokeRound(32, 192, BW - 64, 206, 16, 1.4, C_LINE);
  FillCircleGrad(BW / 2, 236, 26, [$FFFF6B6B, $FFE03131]);
  Txt('!', BW / 2 - 26, 210, 52, 52, 30, FaceBlack, C_WHITE, 1);
  s := L(sBadTitle);
  Txt(s, 48, 270, BW - 96, 26, FitSize(s, BW - 100, 17, FaceSemi), FaceSemi, C_INK, 1);
  TxtWrap(L(sBadBody), 70, 298, BW - 140, 54, 12.5, FaceReg, C_MUTED, 1);
  Txt(L(sMissing) + MissingFile, 48, 358, BW - 96, 20, 12, FaceSemi, C_RED, 1);
  PaintNotice;
end;

procedure PaintDone;
var
  w: Single;
  s: UnicodeString;
begin
  FillRound(32, 166, BW - 64, 346, 18, C_WHITE);
  StrokeRound(32, 166, BW - 64, 346, 18, 1.4, C_LINE);

  FillCircle(BW / 2, 224, 40, $2620C997);
  FillCircleGrad(BW / 2, 224, 32, [$FF38D98A, $FF0CA678]);
  DrawCheck(BW / 2, 224, 2.3, C_WHITE);
  s := L(sDoneTitle);
  Txt(s, 48, 270, BW - 96, 34, FitSize(s, BW - 100, 24, FaceBlack), FaceBlack, C_INK, 1);
  Txt(L1(sDoneInstalledIn, InstalledVer), 48, 306, BW - 96, 20, 12.5, FaceReg, C_MUTED, 1);
  { the path opens the directory in Explorer }
  w := TxtW(GameDir, 13, FaceSemi) + 8;
  if w > BW - 120 then
    w := BW - 120;
  if CanOpenDir and Hot(ID_OPENDIR, (BW - w) / 2, 326, w, 22) then
  begin
    Txt(GameDir, 60, 326, BW - 120, 22, 13, FaceSemi, C_ACCENT, 1, 1, TXT_NOWRAP, TRIM_PATH);
    FillRect_((BW - w) / 2 + 4, 346, w - 8, 1.2, C_ACCENT);
  end
  else
    Txt(GameDir, 60, 326, BW - 120, 22, 13, FaceSemi, C_INK, 1, 1, TXT_NOWRAP, TRIM_PATH);
  if PortIsDefault then
    TxtWrap(L(sDoneBody), 70, 358, BW - 140, 40, 12.5, FaceReg, C_MUTED, 1)
  else
    TxtWrap(L(sDoneBodyOrig), 70, 358, BW - 140, 40, 12.5, FaceReg, C_MUTED, 1);
  if InstallNote <> '' then
    TxtWrap(InstallNote, 64, 412, BW - 128, 60, 11.5, FaceReg, $FFB07800, 1);
end;

{ version of the install in GameDir, when this updater (v0.6 and later) put it there }
function InstalledVersion: UnicodeString;
begin
  Result := '';
  if AlreadyInstalled and SamePath(NormPath(OurReg('InstallDir')), GameDir) then
    Result := OurReg('Version');
end;

{ Install; Update to vX.Y.Z when that is newer than the install; Apply when the
  install already has it: the files are put in place again and the choices on
  the screen take effect }
function InstallLabel: UnicodeString;
var
  target, have: UnicodeString;
begin
  if not AlreadyInstalled then
    Exit(L(sInstall));
  if WebMode then
    target := LatestVer
  else
    target := cVersion;
  have := InstalledVersion;
  if (target <> '') and (have <> '') and not IsNewer(target, have) then
    Result := L(sApply)
  else if target <> '' then
    Result := L1(sUpdateTo, target)
  else
    Result := L(sUpdate);
end;

procedure PaintFooter;
var
  canInstall, hover: Boolean;
  label_, s: UnicodeString;
  w, p: Single;
begin
  FillRound(0, FOOTER_Y, BW, BH - FOOTER_Y, 0, C_FOOTER);
  if Ui = uiDone then
  begin
    Link(ID_DONECLOSE, L(sClose), 34, FOOTER_Y + 24, 14, $FFC9C2E8);
    if OriginalToRun <> '' then
      Button(ID_PLAYORIG, BW - 32 - 230 - 12 - 170, FOOTER_Y + 14, 170, 42, L(sPlayOrig),
        [$FF6B6390, $FF4A4366], True);
    Button(ID_PLAY, BW - 32 - 230, FOOTER_Y + 14, 230, 42, L(sPlay), [$FF38D98A, $FF0CA678], True);
    Exit;
  end;

  if AlreadyInstalled and (Ui in [uiMain, uiInstalling]) then
  begin
    { an installed game needs no license checkbox: the installed version, or the
      step of the running install, instead }
    if Ui = uiInstalling then
    begin
      EnterCriticalSection(StepLock);
      s := StepText;
      UniqueString(s);
      LeaveCriticalSection(StepLock);
      Txt(s, 34, FOOTER_Y + 14, 330, 42, FitSize(s, 326, 12.5, FaceReg), FaceReg, $FFD9D2FF, 0, 1);
    end
    else if InstalledVersion <> '' then
    begin
      s := L1(sInstalledVer, InstalledVersion);
      Txt(s, 34, FOOTER_Y + 14, 330, 42, FitSize(s, 326, 13, FaceSemi), FaceSemi, $FFB9B2D8, 0, 1);
    end;
  end
  else
  if Ui in [uiMain, uiNotFound] then
  begin
    hover := Hot(ID_CHECK, 30, FOOTER_Y + 12, 330, 28);
    if Owned then
    begin
      FillRoundGrad(32, FOOTER_Y + 15, 22, 22, 6, [$FFFF4D6D, $FFB03CE8]);
      DrawCheck(43, FOOTER_Y + 26, 0.85, C_WHITE);
    end
    else
    begin
      if hover then
        FillRound(32, FOOTER_Y + 15, 22, 22, 6, $22FFFFFF);
      StrokeRound(32, FOOTER_Y + 15, 22, 22, 6, 1.8, $FF8F86B8);
    end;
  end
  else
  begin
    if Owned then
      FillRound(32, FOOTER_Y + 15, 22, 22, 6, $FF4A4366)
    else
      StrokeRound(32, FOOTER_Y + 15, 22, 22, 6, 1.8, $FF5A5378);
    if Owned then
      DrawCheck(43, FOOTER_Y + 26, 0.85, $FFB9B2D8);
  end;
  if not (AlreadyInstalled and (Ui in [uiMain, uiInstalling])) then
  begin
  s := L(sOwn);
  Txt(s, 64, FOOTER_Y + 13, 300, 26, FitSize(s, 296, 13.5, FaceSemi), FaceSemi, $F2FFFFFF);
  if Ui = uiInstalling then
  begin
    EnterCriticalSection(StepLock);
    s := StepText;
    UniqueString(s);
    LeaveCriticalSection(StepLock);
    Txt(s, 64, FOOTER_Y + 38, 300, 18, FitSize(s, 296, 10.5, FaceReg), FaceReg, $FFD9D2FF);
  end
  else
  begin
    s := L(sAsIs);
    Txt(s, 64, FOOTER_Y + 38, 300, 18, FitSize(s, 296, 10.5, FaceReg), FaceReg, $FF8F86B8);
  end;
  end;

  if Ui = uiInstalling then
  begin
    w := 210;
    FillRound(BW - 32 - w, FOOTER_Y + 14, w, 42, 12, $FF3B3552);
    p := ShownPct / 100;
    if p > 0.02 then
      FillRoundGrad(BW - 32 - w, FOOTER_Y + 14, 42 + (w - 42) * p, 42, 12, HeaderGrad);
    s := L(sInstalling) + '  ' + IntToStr(Round(ShownPct)) + '%';
    Txt(s, BW - 32 - w, FOOTER_Y + 14, w, 42, FitSize(s, w - 16, 14, FaceSemi), FaceSemi, C_WHITE, 1);
    Exit;
  end;

  canInstall := (Ui = uiMain) and GameValid and (Owned or AlreadyInstalled) and (MissingFile = '') and
    (UpdState <> usDownloading);
  label_ := InstallLabel;
  Button(ID_INSTALL, BW - 32 - 190, FOOTER_Y + 14, 190, 42, label_, HeaderGrad, canInstall);
end;

procedure PaintAll(dc: HDC; bodyToo: Boolean);
var
  saved: Integer;
begin
  GdipCreateFromHDC(dc, G);
  GdipSetSmoothingMode(G, 4 { AntiAlias });
  GdipSetPixelOffsetMode(G, 4 { Half });
  GdipSetTextRenderingHint(G, 5 { ClearTypeGridFit });
  GdipScaleWorldTransform(G, Scale, Scale, 0);
  bodyToo := bodyToo or LangOpen;
  saved := HotCount;
  HotCount := 0;     { the header registers its three buttons first }
  if bodyToo then
    FillRound(0, 0, BW, BH, 0, C_BODY);
  PaintHeader;
  if not bodyToo then
    HotCount := saved;   { body hotspots from the last full paint stay valid }
  if bodyToo then
  begin
    case Ui of
      uiNotFound: PaintNotFound;
      uiBadPackage: PaintBadPackage;
      uiDone: PaintDone;
    else
      PaintMain;
    end;
    PaintFooter;
    if LangOpen then
      PaintLangMenu;
  end;
  GdipDeleteGraphics(G);
  G := nil;
end;

{ ======================================================== window handling }

procedure OnClick(id: Integer);
var
  picked: UnicodeString;
begin
  if LangOpen and (id <> ID_LANG) and ((id < ID_LANG_ITEM - 1) or (id > ID_LANG_ITEM + Ord(High(TLang)))) then
  begin
    LangOpen := False;   { a click outside the language menu only closes it }
    InvalidateRect(MainWnd, nil, False);
    Exit;
  end;
  case id of
    ID_LANG:
      LangOpen := not LangOpen;
    ID_UPDATE:
      StartUpdate;
    ID_OPENDIR:
      OpenGameDir;
    ID_LANG_ITEM + Ord(lnEn) .. ID_LANG_ITEM + Ord(High(TLang)):
      begin
        Lang := TLang(id - ID_LANG_ITEM);
        SetOurReg('Language', LangArg[Lang]);
        LangOpen := False;
      end;
    ID_CLOSE, ID_DONECLOSE:
      if Ui <> uiInstalling then
        DestroyWindow(MainWnd);
    ID_MIN:
      ShowWindow(MainWnd, SW_MINIMIZE);
    ID_CHANGE, ID_CHOOSE:
      if PickFolder(picked) then
        UseChosenDir(picked);
    ID_RESCAN:
      begin
        DetectGame;
        if GameDir <> '' then
          Ui := uiMain
        else
          Ask(L(sStillNotFound), MB_ICONINFORMATION);
      end;
    ID_RESTORE:
      DoRestore(True);
    ID_STEAM:
      OpenUrl(URL_STEAM);
    ID_GOG:
      OpenUrl(URL_GOG);
    ID_PROJECT:
      OpenUrl(URL_PROJECT);
    ID_CHECK:
      Owned := not Owned;
    ID_INSTALL:
      StartInstall;
    ID_LNK:
      if Ui = uiMain then
        WantLnk := not WantLnk;
    ID_DEFPORT, ID_DEFORIG:
      if Ui = uiMain then
        WantPortDefault := id = ID_DEFPORT;
    ID_RUNPORT, ID_PLAY:
      PlayGame(True);
    ID_RUNORIG, ID_PLAYORIG:
      PlayGame(False);
  end;
  if IsWindow(MainWnd) then
    InvalidateRect(MainWnd, nil, False);
end;

procedure UpdateHover(lp: LPARAM);
var
  id: Integer;
  tme: TTrackMouseEvent;
begin
  id := HitTest(SmallInt(LOWORD(lp)) / Scale, SmallInt(HIWORD(lp)) / Scale);
  if id <> HoverId then
  begin
    HoverId := id;
    InvalidateRect(MainWnd, nil, False);
  end;
  if not MouseTracking then
  begin
    tme.cbSize := SizeOf(tme);
    tme.dwFlags := TME_LEAVE;
    tme.hwndTrack := MainWnd;
    tme.dwHoverTime := 0;
    MouseTracking := TrackMouseEvent(tme);
  end;
end;

function WndProc(wnd: HWND; msg: UINT; wp: WPARAM; lp: LPARAM): LRESULT; stdcall;
var
  ps: TPaintStruct;
  dc, mem: HDC;
  bmp, old: HBITMAP;
  rc: TRect;
  pt_: TPoint;
  headerRect: TRect;
begin
  Result := 0;
  case msg of
    WM_PAINT:
      begin
        dc := BeginPaint(wnd, ps);
        GetClientRect(wnd, rc);
        mem := CreateCompatibleDC(dc);
        bmp := CreateCompatibleBitmap(dc, rc.Right, rc.Bottom);
        old := SelectObject(mem, bmp);
        PaintAll(mem, ps.rcPaint.Bottom > Round((HEADER_H - 16) * Scale));
        BitBlt(dc, ps.rcPaint.Left, ps.rcPaint.Top, ps.rcPaint.Right - ps.rcPaint.Left,
          ps.rcPaint.Bottom - ps.rcPaint.Top, mem, ps.rcPaint.Left, ps.rcPaint.Top, SRCCOPY);
        SelectObject(mem, old);
        DeleteObject(bmp);
        DeleteDC(mem);
        EndPaint(wnd, ps);
      end;
    WM_ERASEBKGND:
      Result := 1;
    WM_TIMER:
      begin
        if Ui = uiInstalling then
        begin
          ShownPct := ShownPct + (TargetPct - ShownPct) * 0.25;
          InvalidateRect(wnd, nil, False);
        end
        else
        begin
          headerRect.Left := 0;
          headerRect.Top := 0;
          headerRect.Right := Round(BW * Scale);
          headerRect.Bottom := Round((HEADER_H - 18) * Scale);
          InvalidateRect(wnd, @headerRect, False);
        end;
      end;
    WM_NCHITTEST:
      begin
        pt_.X := SmallInt(LOWORD(lp));
        pt_.Y := SmallInt(HIWORD(lp));
        ScreenToClient(wnd, pt_);
        if not LangOpen and (pt_.Y < HEADER_H * Scale - 20) and (HitTest(pt_.X / Scale, pt_.Y / Scale) = ID_NONE) then
          Result := HTCAPTION
        else
          Result := HTCLIENT;
      end;
    WM_MOUSEMOVE:
      UpdateHover(lp);
    WM_MOUSELEAVE:
      begin
        MouseTracking := False;
        if HoverId <> ID_NONE then
        begin
          HoverId := ID_NONE;
          InvalidateRect(wnd, nil, False);
        end;
      end;
    WM_SETCURSOR:
      if (LOWORD(lp) = HTCLIENT) and (HoverId <> ID_NONE) then
      begin
        SetCursor(LoadCursor(0, IDC_HAND));
        Result := 1;
      end
      else
        Result := DefWindowProcW(wnd, msg, wp, lp);
    WM_LBUTTONDOWN:
      begin
        UpdateHover(lp);
        if LangOpen and (HoverId = ID_NONE) then
          OnClick(ID_NONE);
        PressId := HoverId;
        SetCapture(wnd);
      end;
    WM_LBUTTONUP:
      begin
        ReleaseCapture;
        UpdateHover(lp);
        if (PressId <> ID_NONE) and (PressId = HoverId) then
        begin
          PressId := ID_NONE;
          OnClick(HoverId);
        end;
        PressId := ID_NONE;
      end;
    WM_KEYDOWN:
      case wp of
        VK_ESCAPE:
          if LangOpen then
            OnClick(ID_NONE)
          else
            OnClick(ID_CLOSE);
        VK_SPACE: if Ui in [uiMain, uiNotFound] then OnClick(ID_CHECK);
        VK_RETURN:
          if Ui = uiDone then
            OnClick(ID_PLAY)
          else
            OnClick(ID_INSTALL);
      end;
    WM_APP_PROGRESS:
      begin
        TargetPct := wp;
        InvalidateRect(wnd, nil, False);
      end;
    WM_APP_DONE:
      InstallFinished(wp);
    WM_APP_UPD_FOUND:
      begin
        LatestVer := Copy(CheckedRel.Tag, 2, MaxInt);
        { a web install always takes the newest release, nothing to offer then }
        if not WebMode and not ArgUpdate and (UpdState = usNone) and IsNewer(CheckedRel.Tag, cVersion) then
        begin
          UpdRel := CheckedRel;
          UpdTag := UpdRel.Tag;
          UpdState := usAvailable;
        end;
        InvalidateRect(wnd, nil, False);
      end;
    WM_APP_DL_PROGRESS:
      begin
        TargetPct := 4 + wp * 46 / 1000;
        InvalidateRect(wnd, nil, False);
      end;
    WM_APP_UPD_PROGRESS:
      UpdPct := wp / 10;
    WM_APP_UPD_DONE:
      UpdateFinished(wp);
    WM_APP_AUTOSTART:
      if ArgRestore then
        DoRestore(False)
      else if ArgInstall then
        StartInstall;
    WM_CLOSE:
      if Ui <> uiInstalling then
        DestroyWindow(wnd);
    WM_DESTROY:
      PostQuitMessage(0);
  else
    Result := DefWindowProcW(wnd, msg, wp, lp);
  end;
end;

{ ==================================================================== main }

function MakeFace(const name: UnicodeString; style: Integer; const fallback: TFace): TFace;
begin
  Result.Style := style;
  if GdipCreateFontFamilyFromName(PWideChar(name), nil, Result.Fam) <> 0 then
    Result := fallback;
end;

procedure ParseArgs;
var
  argv: PPWideChar;
  argc, i: Integer;
  a: UnicodeString;
begin
  argc := 0;
  argv := PPWideChar(CommandLineToArgvW(GetCommandLineW, @argc));
  if argv = nil then
    Exit;
  i := 1;
  while i < argc do
  begin
    a := argv[i];
    if (a = '--dir') and (i + 1 < argc) then
    begin
      Inc(i);
      ArgDir := argv[i];
    end
    else if a = '--install' then
      ArgInstall := True
    else if a = '--restore' then
      ArgRestore := True
    else if (a = '--lang') and (i + 1 < argc) then
    begin
      Inc(i);
      ArgLang := argv[i];
    end
    else if a = '--update' then
      ArgUpdate := True
    else if a = '--no-launch' then   { testing: never start the game }
      ArgNoLaunch := True
    else if a = '--no-detect' then   { testing: behave as if the game is not installed }
      ArgNoDetect := True
    else if a = '--no-steam-search' then   { testing: skip other Steam games, use NuGet }
      ArgNoSteamSearch := True
    else if (a = '--reg-key') and (i + 1 < argc) then   { testing: not the real registry key }
    begin
      Inc(i);
      ArgRegKey := argv[i];
    end
    else if (a = '--shortcut') and (i + 1 < argc) then
    begin
      Inc(i);
      ArgLnk := argv[i];
    end
    else if (a = '--play') and (i + 1 < argc) then
    begin
      Inc(i);
      ArgPlay := argv[i];
    end
    else if (a = '--shortcut-dir') and (i + 1 < argc) then   { testing: not the real desktop }
    begin
      Inc(i);
      ArgShortcutDir := NormPath(argv[i]);
    end;
    Inc(i);
  end;
  LocalFree(HLOCAL(argv));
end;

procedure EnableRoundCorners(wnd: HWND);
type
  TDwmSetWindowAttribute = function(wnd: HWND; attr: DWORD; data: Pointer; size: DWORD): HRESULT; stdcall;
var
  lib: HMODULE;
  fn: TDwmSetWindowAttribute;
  pref: DWORD;
begin
  lib := LoadLibraryW('dwmapi.dll');
  if lib = 0 then
    Exit;
  fn := TDwmSetWindowAttribute(GetProcAddress(lib, 'DwmSetWindowAttribute'));
  if Assigned(fn) then
  begin
    pref := 2;   { DWMWCP_ROUND, Windows 11 }
    fn(wnd, 33 { DWMWA_WINDOW_CORNER_PREFERENCE }, @pref, SizeOf(pref));
  end;
end;

var
  wc: TWndClassExW;
  m: TMsg;
  si: TGdiplusStartupInput;
  dc: HDC;
  work: TRect;
  w, h, i: Integer;
  selfBuf: array[0..MAX_PATH * 2] of WideChar;
  regular: TFace;
  ln: TLang;
begin
  SetProcessDPIAware;
  CoInitializeEx(nil, COINIT_APARTMENTTHREADED);
  FillChar(si, SizeOf(si), 0);
  si.GdiplusVersion := 1;
  if GdiplusStartup(GdipToken, @si, nil) <> 0 then
  begin
    MessageBoxW(0, 'GDI+ is not available on this system.', 'OpenCossacks3 Updater', MB_ICONERROR);
    Halt(1);
  end;
  regular.Style := 0;
  GdipCreateFontFamilyFromName('Segoe UI', nil, regular.Fam);
  FaceReg := regular;
  FaceBold := regular;
  FaceBold.Style := 1;
  FaceSemi := MakeFace('Segoe UI Semibold', 0, FaceBold);
  FaceBlack := MakeFace('Segoe UI Black', 0, FaceBold);

  dc := GetDC(0);
  Scale := GetDeviceCaps(dc, LOGPIXELSY) / 96;
  ReleaseDC(0, dc);

  InitCriticalSection(StepLock);
  InstalledVer := cVersion;
  GetModuleFileNameW(0, @selfBuf[0], Length(selfBuf));
  SelfPath := selfBuf;
  DeleteFileW(PWideChar(SelfPath + '.old'));   { left behind by a self-update }
  SrcDir := SelfPath;
  i := Length(SrcDir);
  while (i > 0) and (SrcDir[i] <> '\') do
    Dec(i);
  SrcDir := Copy(SrcDir, 1, i - 1);
  CheckPackage;
  { a lone installer exe (or the copy kept in the game) downloads the release itself }
  WebMode := not FileExistsW(SrcDir + '\cossacks64.exe');
  if WebMode then
  begin
    MissingFile := '';
    HasMods := True;
  end;

  ParseArgs;
  Lang := DetectLang;
  if ArgLang = '' then
    ArgLang := OurReg('Language');
  for ln := Low(TLang) to High(TLang) do
    if UpW(ArgLang) = UpW(LangArg[ln]) then
      Lang := ln;
  if ArgDir <> '' then
  begin
    CollectSteamLibs;
    GameDir := NormPath(ArgDir);
    GameSource := ClassifyDir(GameDir);
    GameChosen := True;
    CheckGameDir;
    Owned := ArgInstall;
  end
  else if (UpW(Copy(SrcDir, Length(SrcDir) - 5, 6)) = '\WIN64') and IsGameDir(Copy(SrcDir, 1, Length(SrcDir) - 6)) then
  begin
    { the copy kept in <game>\win64 }
    CollectSteamLibs;
    GameDir := Copy(SrcDir, 1, Length(SrcDir) - 6);
    GameSource := ClassifyDir(GameDir);
    GameChosen := True;
    CheckGameDir;
  end
  else if not ArgNoDetect and IsGameDir(NormPath(OurReg('InstallDir'))) then
  begin
    { where the last install went }
    CollectSteamLibs;
    GameDir := NormPath(OurReg('InstallDir'));
    GameSource := ClassifyDir(GameDir);
    GameChosen := False;
    CheckGameDir;
  end
  else if not ArgNoDetect then
    DetectGame;
  if ArgUpdate then
  begin
    ArgInstall := True;
    Owned := True;
  end;

  if ArgLnk <> '' then
    WantLnk := ArgLnk = 'yes';
  if ArgPlay <> '' then
    WantPortDefault := ArgPlay = 'port';

  if MissingFile <> '' then
    Ui := uiBadPackage
  else if GameDir = '' then
    Ui := uiNotFound
  else
    Ui := uiMain;

  AppIcon := LoadImageW(HInstance, 'MAINICON', IMAGE_ICON, GetSystemMetrics(SM_CXICON), GetSystemMetrics(SM_CYICON), 0);
  AppIconSm := LoadImageW(HInstance, 'MAINICON', IMAGE_ICON, GetSystemMetrics(SM_CXSMICON), GetSystemMetrics(SM_CYSMICON), 0);

  FillChar(wc, SizeOf(wc), 0);
  wc.cbSize := SizeOf(wc);
  wc.style := CS_DROPSHADOW;
  wc.lpfnWndProc := @WndProc;
  wc.hInstance := HInstance;
  wc.hIcon := AppIcon;
  wc.hIconSm := AppIconSm;
  wc.hCursor := LoadCursor(0, IDC_ARROW);
  wc.lpszClassName := 'OpenCossacks3Updater';
  RegisterClassExW(wc);

  w := Round(BW * Scale);
  h := Round(BH * Scale);
  SystemParametersInfoW(SPI_GETWORKAREA, 0, @work, 0);
  MainWnd := CreateWindowExW(WS_EX_APPWINDOW, wc.lpszClassName, 'OpenCossacks3 Updater',
    WS_POPUP or WS_SYSMENU or WS_MINIMIZEBOX,
    work.Left + (work.Right - work.Left - w) div 2, work.Top + (work.Bottom - work.Top - h) div 2,
    w, h, 0, 0, HInstance, nil);
  EnableRoundCorners(MainWnd);
  ShowWindow(MainWnd, SW_SHOWNORMAL);
  UpdateWindow(MainWnd);
  SetTimer(MainWnd, 1, 33, nil);
  StartUpdateCheck;
  if (ArgInstall or ArgRestore) and (Ui = uiMain) then
    PostMessageW(MainWnd, WM_APP_AUTOSTART, 0, 0);

  while GetMessageW(m, 0, 0, 0) do
  begin
    TranslateMessage(m);
    DispatchMessageW(m);
  end;
  GdiplusShutdown(GdipToken);
end.
