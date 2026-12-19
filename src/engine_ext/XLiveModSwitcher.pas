unit XLiveModSwitcher;

{===============================================================================
  Cossacks 3 Engine Extension: Live In-Game Mod Switcher & Hot-Reload Engine
  File: src/engine_ext/XLiveModSwitcher.pas

  Compatibility:
    - Free Pascal Compiler 3.2.2 (x86_64-win64, -Mdelphi, -O3)
    - Borland Delphi 7.1 (DCC32.EXE, i386-win32)

  Overview:
    Enumerates installed local and Steam Workshop mods from
    vApplicationFileIO.FMods, resolves real human-readable titles (from
    TOSWModDat, mod.ini/mod.dat/mod.cfg, readme.txt, locale files, or Steam
    Workshop ACF metadata), stages pending enable/disable toggles, persists
    mods.ini, and coordinates an asynchronous clean-slate TXProject hot-reload
    via WM_OC3_RELOAD_MODS on the running TMainForm window:
      1. Refuses mid-match / LAN / replay / editor switches safely.
      2. Posts WM_OC3_RELOAD_MODS outside active GUI callbacks and DoProgress.
      3. Flushes VFS RAM cache (XAssetCache), GPU caches (XGPUInstancer),
         JIT64, 64-bit script handles, and oc3_mods script hooks
         (XScriptModHooks).
      4. Persists mods.ini, reloads VFS (FMods + FDlc + FPaks), and reconciles
         Steam Workshop FFileIDs so Workshop never adds enabled duplicates.
      5. TMainForm cleanly destroys and recreates TXProject + DMScript with
         responsive message pumping and zero disk cache.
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
  SysUtils{$IFNDEF LINUX}, Windows, Messages{$ENDIF};

const
  WM_OC3_RELOAD_MODS = {$IFNDEF LINUX}WM_APP + 101{$ELSE}$8000 + 101{$ENDIF};

type
  {$IFNDEF FPC}
    {$IFDEF CONDITIONALEXPRESSIONS}
      {$IF not Declared(UInt64)}
  UInt64 = Int64;
      {$IFEND}
      {$IF not Declared(PtrInt)}
  PtrInt = Integer;
      {$IFEND}
      {$IF not Declared(PtrUInt)}
  PtrUInt = Cardinal;
      {$IFEND}
    {$ELSE}
  UInt64 = Int64;
  PtrInt = Integer;
  PtrUInt = Cardinal;
    {$ENDIF}
  {$ENDIF}

  TLiveModEntry = record
    Index: Integer;
    Title: AnsiString;
    DirPath: AnsiString;
    WorkshopID: UInt64;
    IsWorkshop: Boolean;
    ActiveEnabled: Boolean;
    PendingEnabled: Boolean;
    FileCount: Integer;
  end;

procedure LiveModRefreshList(ResetPending: Boolean = False);
procedure LiveModResetPending;
function LiveModCount: Integer;
function LiveModGetEntry(Index: Integer): TLiveModEntry;
function LiveModGetConflict(Index: Integer): AnsiString;
procedure LiveModTogglePending(Index: Integer);
procedure LiveModSetPending(Index: Integer; Enabled: Boolean);
function LiveModHasPendingChanges: Boolean;
function LiveModCanReloadNow: Boolean;
procedure LiveModRegisterMainWindow(HostWnd: {$IFNDEF LINUX}HWND{$ELSE}PtrUInt{$ENDIF});
procedure LiveModRequestReload;
function LiveModIsReloadRequested: Boolean;
procedure LiveModCancelReloadRequest;
function LiveModLastStatus: AnsiString;
procedure LiveModSetLastStatus(const Status: AnsiString);
function IsLiveModReloadInProgress: Boolean;
procedure LiveModSetReloadInProgress(InProgress: Boolean);
procedure LiveModApplyPendingAndReloadVFS;
procedure LiveModReconcileAfterProjectLoad;
procedure LiveModFinalizeReloadStatus;
procedure PumpReloadMessages(ProjectObj: TObject; PartIndex: Integer = -1;
  Percent: Integer = -1; Force: Boolean = False; AllowInvalidate: Boolean = True);
function LiveModExecuteDeferredReload(ProjectObj: TObject): Boolean;

implementation

uses
  Classes,
  Forms,
  OSWMod,
  OSWApplicationFileIO,
  OSWScene,
  XTypes,
  XProject,
  XRenderer,
  XProgressBar,
  XDMScript,
  XRecordManager,
  XLan,
  XAssetCache,
  XGPUInstancer,
  XScriptJIT64,
  XScriptModHooks,
  {$IFDEF CPUX86_64}{$IFDEF FPC}XScriptHandleTable, XSteamStub64,{$ENDIF}{$ENDIF}
  debug;

type
  TLiveModInternal = record
    Entry: TLiveModEntry;
    LibIndex: Integer;
  end;

const
  cReturnToMainMenuMsg = 'Return to Main Menu before switching mods';
  cReloadPumpIntervalMs = 35;

var
  gLiveMods: array of TLiveModInternal;
  gListInitialized: Boolean = False;
  gReloadRequested: Boolean = False;
  gReloadInProgress: Boolean = False;
  gInPumpMessages: Boolean = False;
  gProgressBarRenderSafe: Boolean = False;
  gReloadProject: TXProject = nil;
  gMainHostWnd: {$IFNDEF LINUX}HWND{$ELSE}PtrUInt{$ENDIF} = 0;
  gLastReloadPumpMs: {$IFDEF FPC}QWord{$ELSE}DWORD{$ENDIF} = 0;
  gLastStatus: AnsiString = '';

{------------------------------------------------------------------------------
  String & Metadata Parsing Helpers (Pure RAM, Zero Disk Cache)
------------------------------------------------------------------------------}

function IsPureDigits(const S: AnsiString): Boolean;
var
  I, L: Integer;
begin
  L := Length(S);
  if L = 0 then
  begin
    Result := False;
    Exit;
  end;
  for I := 1 to L do
  begin
    if not (S[I] in ['0'..'9']) then
    begin
      Result := False;
      Exit;
    end;
  end;
  Result := True;
end;

function CleanModTitle(const Raw: AnsiString): AnsiString;
var
  S: AnsiString;
  I, L: Integer;
begin
  S := Trim(Raw);
  if S = '' then
  begin
    Result := '';
    Exit;
  end;

  { Replace control characters with spaces }
  for I := 1 to Length(S) do
    if Ord(S[I]) < 32 then
      S[I] := ' ';

  S := Trim(S);

  { Strip surrounding single or double quotes }
  L := Length(S);
  if (L >= 2) and (((S[1] = '"') and (S[L] = '"')) or
                   ((S[1] = '''') and (S[L] = ''''))) then
    S := Trim(Copy(S, 2, L - 2));

  { Strip leading parser comment marker if present }
  while (Length(S) > 0) and (S[1] = ';') do
    S := Trim(Copy(S, 2, Length(S) - 1));

  { Collapse excessive length while keeping readable suffix }
  if Length(S) > 96 then
    S := Trim(Copy(S, 1, 93)) + '...';

  Result := S;
end;

function ParseKeyValueTitleFromFile(const FilePath: AnsiString;
  var FallbackFolderTitle: AnsiString): AnsiString;
var
  Lines: TStringList;
  I, EqPos: Integer;
  Line, Key, Val, Cand: AnsiString;
begin
  Result := '';
  if not FileExists(FilePath) then
    Exit;

  Lines := TStringList.Create;
  try
    try
      Lines.LoadFromFile(FilePath);
      for I := 0 to Lines.Count - 1 do
      begin
        Line := Trim(Lines[I]);
        if (Line = '') or (Line[1] = ';') or (Line[1] = '#') then
          Continue;
        if (Length(Line) >= 2) and (Line[1] = '/') and (Line[2] = '/') then
          Continue;

        EqPos := Pos('=', Line);
        if EqPos <= 1 then
          Continue;

        Key := LowerCase(Trim(Copy(Line, 1, EqPos - 1)));
        Val := CleanModTitle(Copy(Line, EqPos + 1, Length(Line) - EqPos));
        if Val = '' then
          Continue;

        if (Key = 'title') or (Key = 'name') or (Key = 'modname') or (Key = 'mod_name') then
        begin
          if not IsPureDigits(Val) then
          begin
            Result := Val;
            Exit;
          end;
        end
        else if (Key = 'contentfolder') and (FallbackFolderTitle = '') then
        begin
          Cand := CleanModTitle(ExtractLastDir(Val));
          if (Cand <> '') and (not IsPureDigits(Cand)) and (not SameText(Cand, 'mods')) then
            FallbackFolderTitle := Cand;
        end;
      end;
    except
      Result := '';
    end;
  finally
    Lines.Free;
  end;
end;

function IsDecorationLine(const S: AnsiString): Boolean;
var
  I: Integer;
  HasAlphaNum: Boolean;
begin
  HasAlphaNum := False;
  for I := 1 to Length(S) do
  begin
    if S[I] in ['A'..'Z', 'a'..'z', '0'..'9'] then
    begin
      HasAlphaNum := True;
      Break;
    end;
  end;
  Result := not HasAlphaNum;
end;

function ParseTitleFromReadme(const FilePath: AnsiString): AnsiString;
var
  Lines: TStringList;
  I: Integer;
  Cand: AnsiString;
begin
  Result := '';
  if not FileExists(FilePath) then
    Exit;

  Lines := TStringList.Create;
  try
    try
      Lines.LoadFromFile(FilePath);
      for I := 0 to Lines.Count - 1 do
      begin
        if I >= 12 then
          Break;
        Cand := CleanModTitle(Lines[I]);
        if (Length(Cand) >= 2) and (Length(Cand) <= 80) and
           (not IsPureDigits(Cand)) and (not IsDecorationLine(Cand)) then
        begin
          Result := Cand;
          Exit;
        end;
      end;
    except
      Result := '';
    end;
  finally
    Lines.Free;
  end;
end;

function ParseTitleFromLocaleDir(const ModDir: AnsiString): AnsiString;
var
  LocaleDir: AnsiString;
  SR: TSearchRec;
  Lines: TStringList;
  I, EqPos: Integer;
  Line, Key, Val: AnsiString;
begin
  Result := '';
  LocaleDir := ExcludeTrailingPathDelimiter(ModDir) + PathDelim + 'data' +
    PathDelim + 'locale' + PathDelim + 'en';
  if not DirectoryExists(LocaleDir) then
    Exit;

  if FindFirst(LocaleDir + PathDelim + '*.txt', faAnyFile, SR) = 0 then
  begin
    try
      repeat
        if (SR.Attr and faDirectory) <> 0 then
          Continue;
        Lines := TStringList.Create;
        try
          try
            Lines.LoadFromFile(LocaleDir + PathDelim + SR.Name);
            for I := 0 to Lines.Count - 1 do
            begin
              if I >= 120 then
                Break;
              Line := Trim(Lines[I]);
              EqPos := Pos('=', Line);
              if EqPos <= 1 then
                Continue;
              Key := LowerCase(Trim(Copy(Line, 1, EqPos - 1)));
              if (Key = 'mod.title') or (Key = 'mod.name') or (Key = 'core.app.title') then
              begin
                Val := CleanModTitle(Copy(Line, EqPos + 1, Length(Line) - EqPos));
                if (Val <> '') and (not IsPureDigits(Val)) then
                begin
                  Result := Val;
                  Exit;
                end;
              end;
            end;
          except
          end;
        finally
          Lines.Free;
        end;
      until FindNext(SR) <> 0;
    finally
      SysUtils.FindClose(SR);
    end;
  end;
end;

function ExtractWorkshopID(ModLib: TOSWModLib): UInt64;
var
  LastDir: AnsiString;
  Parsed: Int64;
begin
  Result := 0;
  if ModLib = nil then
    Exit;

  if ModLib.FFileID > 0 then
  begin
    Result := ModLib.FFileID;
    Exit;
  end;

  if (ModLib.FData <> nil) and (ModLib.FData.FPublishedFileID > 0) then
  begin
    Result := ModLib.FData.FPublishedFileID;
    Exit;
  end;

  LastDir := Trim(ModLib.GetModLastDir);
  if IsPureDigits(LastDir) and (Length(LastDir) >= 6) then
  begin
    Parsed := StrToInt64Def(LastDir, 0);
    if Parsed > 0 then
      Result := UInt64(Parsed);
  end;
end;

function ParseTitleFromWorkshopAcf(const ModDir: AnsiString; WorkshopID: UInt64): AnsiString;
var
  IdStr, AcfPath, Parent1, Parent2, Parent3: AnsiString;
  Lines: TStringList;
  I, BraceDepth: Integer;
  Line, LowerLine: AnsiString;
  InItemBlock: Boolean;

  function ExtractSecondQuoted(const S: AnsiString): AnsiString;
  var
    P, QCount, StartPos: Integer;
  begin
    Result := '';
    QCount := 0;
    StartPos := 0;
    for P := 1 to Length(S) do
    begin
      if S[P] = '"' then
      begin
        Inc(QCount);
        if QCount = 3 then
          StartPos := P + 1
        else if (QCount = 4) and (StartPos > 0) then
        begin
          Result := Copy(S, StartPos, P - StartPos);
          Exit;
        end;
      end;
    end;
  end;

begin
  Result := '';
  if WorkshopID = 0 then
    Exit;

  IdStr := IntToStr(Int64(WorkshopID));
  AcfPath := '';

  { Walk up from ...\workshop\content\333420\<id> -> ...\workshop\appworkshop_333420.acf }
  Parent1 := ExtractFileDir(ExcludeTrailingPathDelimiter(ModDir));
  Parent2 := ExtractFileDir(Parent1);
  Parent3 := ExtractFileDir(Parent2);
  if (Parent3 <> '') and FileExists(Parent3 + PathDelim + 'appworkshop_333420.acf') then
    AcfPath := Parent3 + PathDelim + 'appworkshop_333420.acf'
  else if FileExists('..\..\workshop\appworkshop_333420.acf') then
    AcfPath := '..\..\workshop\appworkshop_333420.acf';

  if AcfPath = '' then
    Exit;

  Lines := TStringList.Create;
  try
    try
      Lines.LoadFromFile(AcfPath);
      InItemBlock := False;
      BraceDepth := 0;
      for I := 0 to Lines.Count - 1 do
      begin
        Line := Trim(Lines[I]);
        if not InItemBlock then
        begin
          if Line = '"' + IdStr + '"' then
          begin
            InItemBlock := True;
            BraceDepth := 0;
          end;
          Continue;
        end;

        if Line = '{' then
          Inc(BraceDepth)
        else if Line = '}' then
        begin
          Dec(BraceDepth);
          if BraceDepth <= 0 then
            InItemBlock := False;
        end
        else
        begin
          LowerLine := LowerCase(Line);
          if (Pos('"title"', LowerLine) = 1) or (Pos('"name"', LowerLine) = 1) then
          begin
            Result := CleanModTitle(ExtractSecondQuoted(Line));
            if (Result <> '') and (not IsPureDigits(Result)) then
              Exit;
          end;
        end;
      end;
    except
      Result := '';
    end;
  finally
    Lines.Free;
  end;
end;

function ResolveModTitle(ModLib: TOSWModLib; WorkshopID: UInt64): AnsiString;
var
  DirClean, DatFile, Cand, FolderFallback, LastDir, CaptionStr: AnsiString;
begin
  Result := '';
  if ModLib = nil then
    Exit;

  DirClean := ExcludeTrailingPathDelimiter(Trim(ModLib.FDirectory));
  FolderFallback := '';

  { 1. Ensure TOSWModDat is loaded if present on disk }
  if ModLib.FData = nil then
  begin
    DatFile := 'mod.ini';
    if (ModLib.FLibrary <> nil) and (ModLib.FLibrary.FDatFile <> '') then
      DatFile := ModLib.FLibrary.FDatFile;
    if (DirClean <> '') and (FileExists(DirClean + PathDelim + DatFile) or ModLib.ExistDat) then
    begin
      try
        ModLib.LoadDat;
      except
      end;
    end;
  end;

  if ModLib.FData <> nil then
  begin
    Cand := CleanModTitle(ModLib.FData.FTitle);
    if (Cand <> '') and (not IsPureDigits(Cand)) then
    begin
      Result := Cand;
      Exit;
    end;
    if (ModLib.FData.FContentFolder <> '') then
    begin
      Cand := CleanModTitle(ExtractLastDir(ModLib.FData.FContentFolder));
      if (Cand <> '') and (not IsPureDigits(Cand)) and (not SameText(Cand, 'mods')) then
        FolderFallback := Cand;
    end;
  end;

  { 2. Inspect mod.ini, mod.dat, mod.cfg directly in the mod folder }
  if DirClean <> '' then
  begin
    Cand := ParseKeyValueTitleFromFile(DirClean + PathDelim + 'mod.ini', FolderFallback);
    if Cand <> '' then
    begin
      Result := Cand;
      Exit;
    end;

    Cand := ParseKeyValueTitleFromFile(DirClean + PathDelim + 'mod.dat', FolderFallback);
    if Cand <> '' then
    begin
      Result := Cand;
      Exit;
    end;

    Cand := ParseKeyValueTitleFromFile(DirClean + PathDelim + 'mod.cfg', FolderFallback);
    if Cand <> '' then
    begin
      Result := Cand;
      Exit;
    end;

    { 3. Try readme.txt }
    Cand := ParseTitleFromReadme(DirClean + PathDelim + 'readme.txt');
    if Cand <> '' then
    begin
      Result := Cand;
      Exit;
    end;

    { 4. Try data\locale\en\*.txt }
    Cand := ParseTitleFromLocaleDir(DirClean);
    if Cand <> '' then
    begin
      Result := Cand;
      Exit;
    end;

    { 5. Try Steam appworkshop_333420.acf }
    if WorkshopID > 0 then
    begin
      Cand := ParseTitleFromWorkshopAcf(DirClean, WorkshopID);
      if Cand <> '' then
      begin
        Result := Cand;
        Exit;
      end;
    end;
  end;

  { 6. Use contentfolder folder name fallback if readable }
  if FolderFallback <> '' then
  begin
    Result := FolderFallback;
    Exit;
  end;

  { 7. Fallback to last directory name, Caption, or Workshop ID }
  LastDir := CleanModTitle(ModLib.GetModLastDir);
  if (LastDir <> '') and (not IsPureDigits(LastDir)) then
  begin
    Result := LastDir;
    Exit;
  end;

  if WorkshopID > 0 then
  begin
    if (LastDir <> '') and (not SameText(LastDir, IntToStr(Int64(WorkshopID)))) then
      Result := LastDir + ' (#' + IntToStr(Int64(WorkshopID)) + ')'
    else
      Result := 'Workshop #' + IntToStr(Int64(WorkshopID));
    Exit;
  end;

  CaptionStr := CleanModTitle(ModLib.Caption);
  if CaptionStr <> '' then
    Result := CaptionStr
  else
    Result := DirClean;
end;

function IsRootOrEmptyModEntry(ModLib: TOSWModLib; ModLibrary: TOSWModLibrary): Boolean;
var
  DirClean, RootClean, DatFile: AnsiString;
begin
  Result := True;
  if (ModLib = nil) or (ModLibrary = nil) then
    Exit;

  DirClean := ExcludeTrailingPathDelimiter(Trim(ModLib.FDirectory));
  if DirClean = '' then
    Exit;

  RootClean := ExcludeTrailingPathDelimiter(Trim(ModLibrary.FRootDir));
  { Skip if directory points to the bare mods root folder itself or has no subdir }
  if (RootClean <> '') and SameText(DirClean, RootClean) then
    Exit;
  if Trim(ModLib.GetModLastDir) = '' then
    Exit;

  DatFile := ModLibrary.FDatFile;
  if DatFile = '' then
    DatFile := 'mod.ini';

  { Skip empty ghost entries with zero files and no mod manifest }
  if (ModLib.GetCountOfFiles = 0) and (ModLib.FData = nil) and
     (not FileExists(DirClean + PathDelim + DatFile)) then
    Exit;

  Result := False;
end;

{------------------------------------------------------------------------------
  Public Mod List & Staging API
------------------------------------------------------------------------------}

function NormalizeModDirKey(const DirPath: AnsiString): AnsiString;
var
  S: AnsiString;
begin
  S := Trim(DirPath);
  if S = '' then
  begin
    Result := '';
    Exit;
  end;
  try
    S := ExpandFileName(S);
  except
  end;
  Result := LowerCase(ExcludeTrailingPathDelimiter(S));
end;

function HasModInLibrary(ModLibrary: TOSWModLibrary; const DirPath: AnsiString;
  WorkshopID: UInt64): Boolean;
var
  I: Integer;
  Item: TOSWModLib;
  NormTarget, NormItem: AnsiString;
begin
  Result := False;
  if ModLibrary = nil then
    Exit;
  NormTarget := NormalizeModDirKey(DirPath);
  for I := 0 to ModLibrary.GetCount - 1 do
  begin
    Item := ModLibrary.GetMod(I);
    if Item = nil then
      Continue;
    if (WorkshopID > 0) and (ExtractWorkshopID(Item) = WorkshopID) then
    begin
      Result := True;
      Exit;
    end;
    NormItem := NormalizeModDirKey(Item.FDirectory);
    if (NormTarget <> '') and (NormItem <> '') and (NormTarget = NormItem) then
    begin
      Result := True;
      Exit;
    end;
  end;
end;

procedure RegisterDiscoveredWorkshopDir(ModLibrary: TOSWModLibrary;
  const RawDir: AnsiString; WorkshopID: UInt64);
var
  CleanDir, RelDir: AnsiString;
  Added: TOSWModLib;
begin
  if (ModLibrary = nil) or (Trim(RawDir) = '') then
    Exit;
  CleanDir := ExcludeTrailingPathDelimiter(Trim(RawDir));
  if not DirectoryExists(CleanDir) then
    Exit;
  if HasModInLibrary(ModLibrary, CleanDir, WorkshopID) then
    Exit;
  RelDir := ExtractRelativeDir(CleanDir);
  if RelDir = '' then
    RelDir := CleanDir;
  Added := ModLibrary.AddMod(RelDir);
  if Added <> nil then
  begin
    if WorkshopID > 0 then
      Added.FFileID := WorkshopID;
    { Newly discovered Workshop mods default to disabled until the user enables them }
    Added.SetDisabled(True);
    if ModLibrary.FFileCount >= Added.GetCountOfFiles then
      ModLibrary.FFileCount := ModLibrary.FFileCount - Added.GetCountOfFiles
    else
      ModLibrary.FFileCount := 0;
  end;
end;

procedure DiscoverWorkshopMods(ModLibrary: TOSWModLibrary);
var
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  NumSub, GotSub, I, State, TimeStamp: Cardinal;
  IDs: array[0..1023] of UInt64;
  SizeOnDisk: UInt64;
  FolderBuf: array[0..1023] of AnsiChar;
  {$ENDIF}{$ENDIF}
  ExeDir, WorkshopRoot, SubDir: AnsiString;
  SR: TSearchRec;
  WID: Int64;
begin
  if ModLibrary = nil then
    Exit;

  {$IFDEF CPUX86_64}{$IFDEF FPC}
  { 1. Query live Steam UGC subscribed items if ISteamUGC is available }
  if Steam64GetISteamUGC <> nil then
  begin
    NumSub := Stub_SteamUGC_GetNumSubscribedItems;
    if NumSub > 1024 then
      NumSub := 1024;
    if NumSub > 0 then
    begin
      GotSub := Stub_SteamUGC_GetSubscribedItems(@IDs[0], NumSub);
      if GotSub > NumSub then
        GotSub := NumSub;
      for I := 0 to Integer(GotSub) - 1 do
      begin
        State := Stub_SteamUGC_GetItemState(IDs[I]);
        if (State and 4 { k_EItemStateInstalled }) <> 0 then
        begin
          FillChar(FolderBuf, SizeOf(FolderBuf), 0);
          SizeOnDisk := 0;
          TimeStamp := 0;
          if Stub_SteamUGC_GetItemInstallInfo(IDs[I], SizeOnDisk, @FolderBuf[0],
            SizeOf(FolderBuf), TimeStamp) then
          begin
            RegisterDiscoveredWorkshopDir(ModLibrary, StrPas(@FolderBuf[0]), IDs[I]);
          end;
        end;
      end;
    end;
  end;
  {$ENDIF}{$ENDIF}

  { 2. Direct disk scan of Steam Workshop content\333420 relative to the game exe,
       so downloaded Workshop mods also appear offline or before PrepareWorkshop runs }
  ExeDir := ExtractFilePath(ParamStr(0));
  WorkshopRoot := ExpandFileName(ExeDir + '..' + PathDelim + '..' + PathDelim +
    'workshop' + PathDelim + 'content' + PathDelim + '333420');
  if DirectoryExists(WorkshopRoot) then
  begin
    if FindFirst(WorkshopRoot + PathDelim + '*', faDirectory, SR) = 0 then
    begin
      try
        repeat
          if ((SR.Attr and faDirectory) <> 0) and (SR.Name <> '.') and (SR.Name <> '..') and
             IsPureDigits(SR.Name) then
          begin
            WID := StrToInt64Def(SR.Name, 0);
            if WID > 0 then
            begin
              SubDir := WorkshopRoot + PathDelim + SR.Name;
              RegisterDiscoveredWorkshopDir(ModLibrary, SubDir, UInt64(WID));
            end;
          end;
        until FindNext(SR) <> 0;
      finally
        SysUtils.FindClose(SR);
      end;
    end;
  end;
end;

procedure LiveModRefreshList(ResetPending: Boolean = False);
var
  ModLibrary: TOSWModLibrary;
  ModLib: TOSWModLib;
  PrevMods: array of TLiveModInternal;
  I, J, DupIdx, OutCount: Integer;
  WID: UInt64;
  IsWs: Boolean;
  NormDir: AnsiString;
begin
  if not ResetPending then
    PrevMods := gLiveMods
  else
    PrevMods := nil;

  gLiveMods := nil;
  gListInitialized := True;

  if (vApplicationFileIO = nil) or (vApplicationFileIO.FMods = nil) then
    Exit;

  ModLibrary := vApplicationFileIO.FMods;
  DiscoverWorkshopMods(ModLibrary);
  OutCount := 0;
  SetLength(gLiveMods, ModLibrary.GetCount);

  for I := 0 to ModLibrary.GetCount - 1 do
  begin
    ModLib := ModLibrary.GetMod(I);
    if IsRootOrEmptyModEntry(ModLib, ModLibrary) then
      Continue;

    WID := ExtractWorkshopID(ModLib);
    IsWs := (WID > 0) or (Pos('workshop', LowerCase(ModLib.FDirectory)) > 0) or
            (not ModLib.IsRoot);

    { Deduplicate identical Workshop IDs so a mod never appears twice in the UI }
    DupIdx := -1;
    if WID > 0 then
    begin
      for J := 0 to OutCount - 1 do
      begin
        if gLiveMods[J].Entry.WorkshopID = WID then
        begin
          DupIdx := J;
          Break;
        end;
      end;
    end;
    if DupIdx >= 0 then
    begin
      if (not ModLib.FDisabled) and (not gLiveMods[DupIdx].Entry.ActiveEnabled) then
      begin
        gLiveMods[DupIdx].LibIndex := I;
        gLiveMods[DupIdx].Entry.DirPath := ModLib.FDirectory;
        gLiveMods[DupIdx].Entry.ActiveEnabled := True;
        gLiveMods[DupIdx].Entry.FileCount := ModLib.GetCountOfFiles;
        if ResetPending then
          gLiveMods[DupIdx].Entry.PendingEnabled := True;
      end;
      Continue;
    end;

    NormDir := NormalizeModDirKey(ModLib.FDirectory);

    gLiveMods[OutCount].LibIndex := I;
    gLiveMods[OutCount].Entry.Index := OutCount;
    gLiveMods[OutCount].Entry.DirPath := ModLib.FDirectory;
    gLiveMods[OutCount].Entry.WorkshopID := WID;
    gLiveMods[OutCount].Entry.IsWorkshop := IsWs;
    gLiveMods[OutCount].Entry.Title := ResolveModTitle(ModLib, WID);
    gLiveMods[OutCount].Entry.ActiveEnabled := not ModLib.FDisabled;
    gLiveMods[OutCount].Entry.PendingEnabled := not ModLib.FDisabled;
    gLiveMods[OutCount].Entry.FileCount := ModLib.GetCountOfFiles;

    { Preserve staged enable/disable toggles across UI refreshes until reload or explicit reset }
    if (not ResetPending) and (Length(PrevMods) > 0) then
    begin
      for J := 0 to Length(PrevMods) - 1 do
      begin
        if ((WID > 0) and (PrevMods[J].Entry.WorkshopID = WID)) or
           SameText(PrevMods[J].Entry.DirPath, ModLib.FDirectory) or
           ((NormDir <> '') and (NormDir = NormalizeModDirKey(PrevMods[J].Entry.DirPath))) then
        begin
          gLiveMods[OutCount].Entry.PendingEnabled := PrevMods[J].Entry.PendingEnabled;
          Break;
        end;
      end;
    end;

    Inc(OutCount);
  end;

  SetLength(gLiveMods, OutCount);
end;

procedure LiveModResetPending;
var
  I: Integer;
begin
  for I := 0 to Length(gLiveMods) - 1 do
    gLiveMods[I].Entry.PendingEnabled := gLiveMods[I].Entry.ActiveEnabled;
end;

function IsCriticalModScriptFile(const RelPath: AnsiString): Boolean;
var
  Ext: AnsiString;
begin
  Ext := LowerCase(ExtractFileExt(RelPath));
  Result := (Ext = '.aix') or (Ext = '.script') or (Ext = '.inc');
end;

function LiveModGetConflict(Index: Integer): AnsiString;
var
  ModLibrary: TOSWModLibrary;
  ModA, ModB: TOSWModLib;
  J, K: Integer;
  RelPath, BestFile, BestOther: AnsiString;
begin
  Result := '';
  if not gListInitialized then
    LiveModRefreshList;
  if (Index < 0) or (Index >= Length(gLiveMods)) then
    Exit;
  if not gLiveMods[Index].Entry.PendingEnabled then
    Exit;
  if (vApplicationFileIO = nil) or (vApplicationFileIO.FMods = nil) then
    Exit;

  ModLibrary := vApplicationFileIO.FMods;
  if (gLiveMods[Index].LibIndex < 0) or (gLiveMods[Index].LibIndex >= ModLibrary.GetCount) then
    Exit;

  ModA := ModLibrary.GetMod(gLiveMods[Index].LibIndex);
  if (ModA = nil) or (ModA.FFiles = nil) or (ModA.FFiles.Count = 0) then
    Exit;

  BestFile := '';
  BestOther := '';

  for J := 0 to Length(gLiveMods) - 1 do
  begin
    if (J = Index) or (not gLiveMods[J].Entry.PendingEnabled) then
      Continue;
    if (gLiveMods[J].LibIndex < 0) or (gLiveMods[J].LibIndex >= ModLibrary.GetCount) then
      Continue;

    ModB := ModLibrary.GetMod(gLiveMods[J].LibIndex);
    if (ModB = nil) or (ModB.FFiles = nil) or (ModB.FFiles.Count = 0) then
      Continue;

    for K := 0 to ModA.FFiles.Count - 1 do
    begin
      RelPath := ModA.FFiles[K];
      if not IsCriticalModScriptFile(RelPath) then
        Continue;
      if ModB.FileIndex(RelPath) >= 0 then
      begin
        { Prioritize menu.aix / .aix conflicts first as they break missing state transitions }
        if SameText(ExtractFileExt(RelPath), '.aix') then
        begin
          Result := gLiveMods[J].Entry.Title + ' (' + ExtractFileName(RelPath) + ')';
          Exit;
        end;
        if BestFile = '' then
        begin
          BestFile := ExtractFileName(RelPath);
          BestOther := gLiveMods[J].Entry.Title;
        end;
      end;
    end;
  end;

  if BestFile <> '' then
    Result := BestOther + ' (' + BestFile + ')';
end;

function LiveModCount: Integer;
begin
  if not gListInitialized then
    LiveModRefreshList(False);
  Result := Length(gLiveMods);
end;

function LiveModGetEntry(Index: Integer): TLiveModEntry;
begin
  if not gListInitialized then
    LiveModRefreshList(False);
  if (Index < 0) or (Index >= Length(gLiveMods)) then
  begin
    Result.Index := -1;
    Result.Title := '';
    Result.DirPath := '';
    Result.WorkshopID := 0;
    Result.IsWorkshop := False;
    Result.ActiveEnabled := False;
    Result.PendingEnabled := False;
    Result.FileCount := 0;
    Exit;
  end;
  Result := gLiveMods[Index].Entry;
end;

procedure LiveModTogglePending(Index: Integer);
begin
  if not gListInitialized then
    LiveModRefreshList(False);
  if (Index < 0) or (Index >= Length(gLiveMods)) then
    Exit;
  gLiveMods[Index].Entry.PendingEnabled := not gLiveMods[Index].Entry.PendingEnabled;
end;

procedure LiveModSetPending(Index: Integer; Enabled: Boolean);
begin
  if not gListInitialized then
    LiveModRefreshList(False);
  if (Index < 0) or (Index >= Length(gLiveMods)) then
    Exit;
  gLiveMods[Index].Entry.PendingEnabled := Enabled;
end;

function LiveModHasPendingChanges: Boolean;
var
  I: Integer;
begin
  Result := False;
  if not gListInitialized then
    Exit;
  for I := 0 to Length(gLiveMods) - 1 do
  begin
    if gLiveMods[I].Entry.PendingEnabled <> gLiveMods[I].Entry.ActiveEnabled then
    begin
      Result := True;
      Exit;
    end;
  end;
end;

function IsInMainMenuSafeForModSwitch(Proj: TXProject): Boolean;
var
  GameModePtr: Pointer;
  GameModeVal: Integer;
begin
  Result := False;
  if Proj = nil then
    Exit;

  { Refuse while in Map Editor }
  if Proj.FProjectMode = pmEdit then
    Exit;

  { Refuse during any LAN/Multiplayer session or Replay playback }
  if Proj.FRecordManager <> nil then
  begin
    if Proj.FRecordManager.FMode <> lmNone then
      Exit;
    if Proj.FRecordManager.FGameMode = rgmReplay then
      Exit;
    {$IFDEF FPC}{$IFNDEF LINUX}
    if Proj.FRecordManager.IsReplayActive then
      Exit;
    {$ENDIF}{$ENDIF}
  end;

  { Authoritative check: Cossacks 3 script global gInterface.gamemode
    (0 = gc_gamemode_mainmenu; 1 = game, 2 = editor, 3 = spectator,
     4 = replay, 5 = endgamestatistics) }
  if IsDMScriptInitialized then
  begin
    GameModePtr := DMScript.GetPointerGlobalVariable('gInterface', 'gamemode');
    if GameModePtr <> nil then
    begin
      GameModeVal := PInteger(GameModePtr)^;
      Result := (GameModeVal = 0);
      Exit;
    end;
  end;

  { Fallback if gInterface is unavailable (e.g. broken script mod):
    an active match has an assigned local player in GameManager }
  if (Proj.FGameManager <> nil) and (Proj.FGameManager.FPlayer <> nil) then
    Exit;

  Result := True;
end;

function LiveModCanReloadNow: Boolean;
begin
  Result := False;
  if (gProject = nil) or (vApplicationFileIO = nil) or (vApplicationFileIO.FMods = nil) then
    Exit;
  Result := IsInMainMenuSafeForModSwitch(gProject);
end;

procedure LiveModRegisterMainWindow(HostWnd: {$IFNDEF LINUX}HWND{$ELSE}PtrUInt{$ENDIF});
begin
  gMainHostWnd := HostWnd;
end;

procedure LiveModRequestReload;
{$IFNDEF LINUX}
var
  TargetWnd: HWND;
{$ENDIF}
begin
  if gReloadInProgress then
    Exit;

  if not LiveModCanReloadNow then
  begin
    gReloadRequested := False;
    gLastStatus := cReturnToMainMenuMsg;
    Exit;
  end;

  if not LiveModHasPendingChanges then
  begin
    gReloadRequested := False;
    gLastStatus := 'No pending mod changes';
    Exit;
  end;

  gReloadRequested := True;
  {$IFNDEF LINUX}
  TargetWnd := gMainHostWnd;
  if (TargetWnd = 0) and (gProject <> nil) and (gProject.FViewer <> nil) and
     (gProject.FViewer.GetForm <> nil) and gProject.FViewer.GetForm.HandleAllocated then
    TargetWnd := gProject.FViewer.GetForm.Handle;

  if (TargetWnd <> 0) and Windows.IsWindow(TargetWnd) then
    Windows.PostMessage(TargetWnd, WM_OC3_RELOAD_MODS, 0, 0);
  {$ENDIF}
end;

function LiveModIsReloadRequested: Boolean;
begin
  Result := gReloadRequested;
end;

procedure LiveModCancelReloadRequest;
begin
  gReloadRequested := False;
end;

function LiveModLastStatus: AnsiString;
begin
  Result := gLastStatus;
end;

procedure LiveModSetLastStatus(const Status: AnsiString);
begin
  gLastStatus := Status;
end;

function IsLiveModReloadInProgress: Boolean;
begin
  Result := gReloadInProgress;
end;

procedure LiveModSetReloadInProgress(InProgress: Boolean);
begin
  gReloadInProgress := InProgress;
  gLastReloadPumpMs := 0;
  gProgressBarRenderSafe := False;
  if not InProgress then
    gReloadProject := nil;
end;

procedure PumpReloadMessages(ProjectObj: TObject; PartIndex: Integer = -1;
  Percent: Integer = -1; Force: Boolean = False; AllowInvalidate: Boolean = True);
var
  Proj: TXProject;
  NowMs: {$IFDEF FPC}QWord{$ELSE}DWORD{$ENDIF};
  ProgressChanged: Boolean;
  ElapsedEnough: Boolean;
begin
  if (not gReloadInProgress) or gInPumpMessages then
    Exit;

  if (ProjectObj <> nil) and (ProjectObj is TXProject) then
    Proj := TXProject(ProjectObj)
  else
    Proj := gReloadProject;

  ProgressChanged := False;
  if (Proj <> nil) and (PartIndex >= 0) and (Percent >= 0) and
     (Proj.RenderTree <> nil) and (Proj.RenderTree.FProgressBar <> nil) and
     Proj.RenderTree.FProgressBar.FLayoutLoaded then
  begin
    if Percent > 100 then
      Percent := 100;
    ProgressChanged := Proj.RenderTree.FProgressBar.UpdateProgress(PartIndex, Percent);
  end;

  NowMs := {$IFDEF FPC}SysUtils.GetTickCount64{$ELSE}Windows.GetTickCount{$ENDIF};
  if gLastReloadPumpMs = 0 then
    ElapsedEnough := True
  else
    ElapsedEnough :=
      {$IFDEF FPC}
      (NowMs >= gLastReloadPumpMs) and (NowMs - gLastReloadPumpMs >= cReloadPumpIntervalMs)
      {$ELSE}
      DWORD(NowMs - gLastReloadPumpMs) >= cReloadPumpIntervalMs
      {$ENDIF};

  if not (Force or ElapsedEnough) then
    Exit;

  gLastReloadPumpMs := NowMs;
  gInPumpMessages := True;
  try
    if (Proj <> nil) and AllowInvalidate and gProgressBarRenderSafe and
       (Proj.FViewer <> nil) and (Proj.RenderTree <> nil) and
       (Proj.RenderTree.Scene <> nil) and Assigned(Proj.RenderTree.Scene.CurrentBuffer) and
       (Proj.RenderTree.FProgressBar <> nil) and
       Proj.RenderTree.FProgressBar.FVisible and Proj.RenderTree.FProgressBar.FLayoutLoaded then
    begin
      if Force or ProgressChanged or ElapsedEnough then
        Proj.FViewer.Invalidate;
    end;
    if Proj <> nil then
      Proj.ProcessMessages
    else if Forms.Application <> nil then
      Forms.Application.ProcessMessages;
  finally
    gInPumpMessages := False;
  end;
end;

function ReconcileModLibraryWithPending(ModLibrary: TOSWModLibrary): Boolean;
var
  I, J, TotalEnabledFiles: Integer;
  ModLib: TOSWModLib;
  WID: UInt64;
  DesiredEnabled, Found, AlreadyEnabledWID: Boolean;
  SeenEnabledWIDs: array of UInt64;
  SeenCount: Integer;
  NormDir: AnsiString;
begin
  Result := False;
  if ModLibrary = nil then
    Exit;

  ModLibrary.FDisabled := False;
  SeenEnabledWIDs := nil;
  SeenCount := 0;

  for I := 0 to ModLibrary.GetCount - 1 do
  begin
    ModLib := ModLibrary.GetMod(I);
    if ModLib = nil then
      Continue;

    WID := ExtractWorkshopID(ModLib);
    { Restore FFileID after TOSWModLibrary.Reload so SteamPrepareWorkshop's
      FindMod(ID) matches existing entries instead of adding enabled duplicates }
    if (WID > 0) and (ModLib.FFileID = 0) then
      ModLib.FFileID := WID;

    NormDir := NormalizeModDirKey(ModLib.FDirectory);
    Found := False;
    DesiredEnabled := not ModLib.FDisabled;
    for J := 0 to Length(gLiveMods) - 1 do
    begin
      if SameText(ModLib.FDirectory, gLiveMods[J].Entry.DirPath) or
         ((WID > 0) and (gLiveMods[J].Entry.WorkshopID = WID)) or
         ((NormDir <> '') and (NormDir = NormalizeModDirKey(gLiveMods[J].Entry.DirPath))) then
      begin
        DesiredEnabled := gLiveMods[J].Entry.PendingEnabled;
        Found := True;
        Break;
      end;
    end;

    { Deduplicate identical Workshop IDs so a mod is never loaded twice }
    if DesiredEnabled and (WID > 0) then
    begin
      AlreadyEnabledWID := False;
      for J := 0 to SeenCount - 1 do
      begin
        if SeenEnabledWIDs[J] = WID then
        begin
          AlreadyEnabledWID := True;
          Break;
        end;
      end;
      if AlreadyEnabledWID then
        DesiredEnabled := False
      else
      begin
        SetLength(SeenEnabledWIDs, SeenCount + 1);
        SeenEnabledWIDs[SeenCount] := WID;
        Inc(SeenCount);
      end;
    end;

    if Found or (DesiredEnabled <> (not ModLib.FDisabled)) then
    begin
      if ModLib.FDisabled <> (not DesiredEnabled) then
      begin
        ModLib.SetDisabled(not DesiredEnabled);
        Result := True;
      end;
    end;
  end;

  { Recompute FFileCount accurately so PreIO never unhooks VFS mod callbacks }
  TotalEnabledFiles := 0;
  for I := 0 to ModLibrary.GetCount - 1 do
  begin
    ModLib := ModLibrary.GetMod(I);
    if (ModLib <> nil) and (not ModLib.FDisabled) then
      Inc(TotalEnabledFiles, ModLib.GetCountOfFiles);
  end;
  ModLibrary.FFileCount := TotalEnabledFiles;

  ModLibrary.Reset;
  ModLibrary.PreIO;
end;

procedure LiveModApplyPendingAndReloadVFS;
var
  ModLibrary: TOSWModLibrary;
  IniFile: AnsiString;
begin
  if (vApplicationFileIO = nil) or (vApplicationFileIO.FMods = nil) then
    Exit;

  if not gListInitialized then
    LiveModRefreshList(False);

  ModLibrary := vApplicationFileIO.FMods;

  { 1. Apply PendingEnabled states & deduplicate Workshop IDs, then save mods/mods.ini }
  ReconcileModLibraryWithPending(ModLibrary);
  IniFile := ModLibrary.FIniFile;
  if Trim(IniFile) = '' then
  begin
    IniFile := vAFIOModDir + PathDelim + vAFIOModIni;
    ModLibrary.FIniFile := IniFile;
  end;
  ModLibrary.SaveToFile(IniFile);

  { 2. Flush all RAM, GPU, JIT64, script handle, and oc3_mods script hook caches }
  if GlobalAssetCache <> nil then
    GlobalAssetCache.Clear(False);

  GpuInstancerInvalidateAll;

  if GlobalScriptJIT64 <> nil then
    GlobalScriptJIT64.FreeAll;

  {$IFDEF CPUX86_64}{$IFDEF FPC}
  if GlobalScriptHandleTable <> nil then
    GlobalScriptHandleTable.Clear;
  {$ENDIF}{$ENDIF}

  ScriptModHooksInvalidate;

  { 3. Reload VFS (paks, DLCs, mods from mods.ini), then reconcile Workshop
       FFileIDs, FFileCount, and PendingEnabled states so Steam Workshop
       never adds enabled duplicates }
  vApplicationFileIO.Reload;
  if vApplicationFileIO.FDlc <> nil then
    vApplicationFileIO.FDlc.Reset;
  if ReconcileModLibraryWithPending(vApplicationFileIO.FMods) then
    vApplicationFileIO.FMods.SaveToFile(IniFile);

  if GlobalAssetCache <> nil then
    GlobalAssetCache.Clear(False);
end;

procedure LiveModReconcileAfterProjectLoad;
var
  ModLibrary: TOSWModLibrary;
  IniFile: AnsiString;
begin
  if (vApplicationFileIO = nil) or (vApplicationFileIO.FMods = nil) then
    Exit;

  ModLibrary := vApplicationFileIO.FMods;
  if ReconcileModLibraryWithPending(ModLibrary) then
  begin
    IniFile := ModLibrary.FIniFile;
    if Trim(IniFile) = '' then
    begin
      IniFile := vAFIOModDir + PathDelim + vAFIOModIni;
      ModLibrary.FIniFile := IniFile;
    end;
    ModLibrary.SaveToFile(IniFile);
    if GlobalAssetCache <> nil then
      GlobalAssetCache.Clear(False);
  end;
end;

procedure LiveModFinalizeReloadStatus;
var
  I, ActiveCount: Integer;
  ModLib: TOSWModLib;
begin
  ActiveCount := 0;
  if (vApplicationFileIO <> nil) and (vApplicationFileIO.FMods <> nil) then
  begin
    for I := 0 to vApplicationFileIO.FMods.GetCount - 1 do
    begin
      ModLib := vApplicationFileIO.FMods.GetMod(I);
      if (not IsRootOrEmptyModEntry(ModLib, vApplicationFileIO.FMods)) and
         (not ModLib.FDisabled) then
        Inc(ActiveCount);
    end;
  end;

  LiveModRefreshList(True);
  if IsDMScriptInitialized and DMScript.HasErrors then
    gLastStatus := 'Reloaded ' + IntToStr(ActiveCount) + ' active mods (script warnings)'
  else
    gLastStatus := 'Reloaded ' + IntToStr(ActiveCount) + ' active mods';
end;

function LiveModExecuteDeferredReload(ProjectObj: TObject): Boolean;
begin
  Result := False;
  if (ProjectObj = nil) or (not (ProjectObj is TXProject)) then
    Exit;
  if not LiveModCanReloadNow then
  begin
    gLastStatus := cReturnToMainMenuMsg;
    Exit;
  end;
  if not LiveModHasPendingChanges then
  begin
    gLastStatus := 'No pending mod changes';
    Exit;
  end;
  LiveModRequestReload;
  Result := gReloadRequested;
end;

end.
