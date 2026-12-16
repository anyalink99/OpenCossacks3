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
    mods.ini, and performs a full safe deferred hot-reload in Main Menu:
      1. Refuses mid-match / LAN / replay / editor switches safely.
      2. Suspends progress and pathfinding worker threads and stops active audio.
      3. Flushes VFS RAM cache (XAssetCache), GPU caches (XGPUInstancer,
         terrain sectors, water/PHDR shaders, textures, materials, LOD actors,
         imposters, buttons, decals, PFX, patterns), and JIT64/handle caches.
      4. Persists mods.ini and reloads VFS (FMods + FDlc + FPaks).
      5. Reloads Project, Resources, Global/Framework scripts, State Machines,
         and recreates the Main Menu GUI live with zero disk cache.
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
  SysUtils;

type
  {$IFNDEF FPC}
    {$IFDEF CONDITIONALEXPRESSIONS}
      {$IF not Declared(UInt64)}
  UInt64 = Int64;
      {$IFEND}
      {$IF not Declared(PtrInt)}
  PtrInt = Integer;
      {$IFEND}
    {$ELSE}
  UInt64 = Int64;
  PtrInt = Integer;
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

procedure LiveModRefreshList;
function LiveModCount: Integer;
function LiveModGetEntry(Index: Integer): TLiveModEntry;
procedure LiveModTogglePending(Index: Integer);
procedure LiveModSetPending(Index: Integer; Enabled: Boolean);
function LiveModHasPendingChanges: Boolean;
procedure LiveModRequestReload;
function LiveModIsReloadRequested: Boolean;
procedure LiveModCancelReloadRequest;
function LiveModLastStatus: AnsiString;
function IsLiveModReloadInProgress: Boolean;
procedure PumpReloadMessages(ProjectObj: TObject; PartIndex: Integer = -1;
  Percent: Integer = -1; Force: Boolean = False; AllowInvalidate: Boolean = True);
function LiveModExecuteDeferredReload(ProjectObj: TObject): Boolean;

implementation

uses
  {$IFNDEF LINUX}Windows,{$ENDIF}
  Classes,
  OSWMod,
  OSWApplicationFileIO,
  OSWContext,
  OSWScene,
  OSWTexture,
  OSWSound,
  XTypes,
  XProject,
  XResource,
  XMap,
  XWorld,
  XHeightField,
  XRenderer,
  XProgressBar,
  XProgressBarCollection,
  XGui,
  XStateMachine,
  XDMScript,
  XRecordManager,
  XLan,
  XSound,
  XPattern,
  XAssetCache,
  XGPUInstancer,
  XScriptJIT64,
  {$IFDEF FPC}{$IFNDEF LINUX}XNativeSettingsInjector,{$ENDIF}{$ENDIF}
  {$IFDEF CPUX86_64}{$IFDEF FPC}XScriptHandleTable,{$ENDIF}{$ENDIF}
  debug;

type
  TLiveModInternal = record
    Entry: TLiveModEntry;
    LibIndex: Integer;
  end;

const
  cDefaultProjectFile = 'data\projects\project.main.prj';
  cReturnToMainMenuMsg = 'Return to Main Menu before switching mods';
  cReloadPumpIntervalMs = 40;

var
  gLiveMods: array of TLiveModInternal;
  gListInitialized: Boolean = False;
  gReloadRequested: Boolean = False;
  gReloadInProgress: Boolean = False;
  gInPumpMessages: Boolean = False;
  gProgressBarRenderSafe: Boolean = False;
  gReloadProject: TXProject = nil;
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

procedure LiveModRefreshList;
var
  ModLibrary: TOSWModLibrary;
  ModLib: TOSWModLib;
  I, OutCount: Integer;
  WID: UInt64;
  IsWs: Boolean;
begin
  gLiveMods := nil;
  gListInitialized := True;

  if (vApplicationFileIO = nil) or (vApplicationFileIO.FMods = nil) then
    Exit;

  ModLibrary := vApplicationFileIO.FMods;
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

    gLiveMods[OutCount].LibIndex := I;
    gLiveMods[OutCount].Entry.Index := OutCount;
    gLiveMods[OutCount].Entry.DirPath := ModLib.FDirectory;
    gLiveMods[OutCount].Entry.WorkshopID := WID;
    gLiveMods[OutCount].Entry.IsWorkshop := IsWs;
    gLiveMods[OutCount].Entry.Title := ResolveModTitle(ModLib, WID);
    gLiveMods[OutCount].Entry.ActiveEnabled := not ModLib.FDisabled;
    gLiveMods[OutCount].Entry.PendingEnabled := not ModLib.FDisabled;
    gLiveMods[OutCount].Entry.FileCount := ModLib.GetCountOfFiles;
    Inc(OutCount);
  end;

  SetLength(gLiveMods, OutCount);
end;

function LiveModCount: Integer;
begin
  if not gListInitialized then
    LiveModRefreshList;
  Result := Length(gLiveMods);
end;

function LiveModGetEntry(Index: Integer): TLiveModEntry;
begin
  if not gListInitialized then
    LiveModRefreshList;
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
    LiveModRefreshList;
  if (Index < 0) or (Index >= Length(gLiveMods)) then
    Exit;
  gLiveMods[Index].Entry.PendingEnabled := not gLiveMods[Index].Entry.PendingEnabled;
end;

procedure LiveModSetPending(Index: Integer; Enabled: Boolean);
begin
  if not gListInitialized then
    LiveModRefreshList;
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

procedure LiveModRequestReload;
begin
  gReloadRequested := True;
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

function IsLiveModReloadInProgress: Boolean;
begin
  Result := gReloadInProgress;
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

  if Proj = nil then
    Exit;

  ProgressChanged := False;
  if (PartIndex >= 0) and (Percent >= 0) and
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
    if AllowInvalidate and gProgressBarRenderSafe and
       (Proj.FViewer <> nil) and (Proj.RenderTree <> nil) and
       (Proj.RenderTree.Scene <> nil) and Assigned(Proj.RenderTree.Scene.CurrentBuffer) and
       (Proj.RenderTree.FProgressBar <> nil) and
       Proj.RenderTree.FProgressBar.FVisible and Proj.RenderTree.FProgressBar.FLayoutLoaded then
    begin
      if Force or ProgressChanged or ElapsedEnough then
        Proj.FViewer.Invalidate;
    end;
    Proj.ProcessMessages;
  finally
    gInPumpMessages := False;
  end;
end;

function ShowReloadLoadingScreen(Proj: TXProject; InitialStage, InitialPercent: Integer): Boolean;
var
  PB: TXProgressBar;
  Col: TXProgressBarCollection;
  BarIdx: Integer;
  BarFile: AnsiString;
begin
  Result := False;
  gProgressBarRenderSafe := False;
  if (Proj = nil) or (Proj.RenderTree = nil) or (Proj.RenderTree.FProgressBar = nil) then
    Exit;

  PB := Proj.RenderTree.FProgressBar;
  PB.FinishProgress;
  PB.ClearParts;
  PB.AddPart(15); { Stage 0: Teardown & cache flush }
  PB.AddPart(25); { Stage 1: VFS + Project & Resources reload }
  PB.AddPart(35); { Stage 2: Global scripts & framework compilation }
  PB.AddPart(25); { Stage 3: Main Menu & map initialization }

  BarFile := '';
  if (Proj.Resources <> nil) and (Proj.Resources.FProgressBarCollection <> nil) then
  begin
    Col := Proj.Resources.FProgressBarCollection;
    BarIdx := -1;
    if (Proj.FMap <> nil) and (Proj.FMap.FLoadProgressBarActiveIndex >= 0) and
       (Proj.FMap.FLoadProgressBarActiveIndex < Col.Count) then
      BarIdx := Proj.FMap.FLoadProgressBarActiveIndex;
    if (BarIdx < 0) and (Proj.Resources.FProgressBarLoadName <> '') then
      BarIdx := Col.IndexByName(Proj.Resources.FProgressBarLoadName);
    if (BarIdx < 0) and (Col.Count > 0) then
      BarIdx := 0;
    if (BarIdx >= 0) and (BarIdx < Col.Count) then
      BarFile := Col.GetFileByIndex(BarIdx);
  end;

  if (BarFile <> '') and FileStreamExists(BarFile) then
  begin
    PB.LoadFromFile(BarFile);
    PB.FFullScreen := True;
  end;

  if PB.FLayoutLoaded then
  begin
    PB.BeginProgress;
    if InitialStage >= 1 then PB.UpdateProgress(0, 100);
    if InitialStage >= 2 then PB.UpdateProgress(1, 100);
    if InitialStage >= 3 then PB.UpdateProgress(2, 100);
    if (InitialStage >= 0) and (InitialStage <= 3) then
      PB.UpdateProgress(InitialStage, InitialPercent);
    gProgressBarRenderSafe := True;
    Result := True;
  end;
end;

function ReconcileModLibraryWithPending(ModLibrary: TOSWModLibrary): Boolean;
var
  I, J: Integer;
  ModLib: TOSWModLib;
  WID: UInt64;
  DesiredEnabled, Found, AlreadyEnabledWID: Boolean;
  SeenEnabledWIDs: array of UInt64;
  SeenCount: Integer;
begin
  Result := False;
  if ModLibrary = nil then
    Exit;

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

    Found := False;
    DesiredEnabled := not ModLib.FDisabled;
    for J := 0 to Length(gLiveMods) - 1 do
    begin
      if SameText(ModLib.FDirectory, gLiveMods[J].Entry.DirPath) or
         ((WID > 0) and (gLiveMods[J].Entry.WorkshopID = WID)) then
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

  ModLibrary.Reset;
  ModLibrary.PreIO;
end;

{------------------------------------------------------------------------------
  Main Menu Safety Check & Full Live Hot-Reload Pipeline
------------------------------------------------------------------------------}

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

procedure FlushProjectGpuAndResourceCaches(Proj: TXProject);
var
  I: Integer;
  LibTex: TOSWLibTexture;
begin
  { 1. GPU Instancer static mesh VBOs, IBOs, instance buffers & shader programs }
  GpuInstancerInvalidateAll;

  if Proj = nil then
    Exit;

  { 2. Terrain sectors & water shader handles }
  if Proj.GetTerrain <> nil then
  begin
    if Proj.GetTerrain.FHeightField <> nil then
      Proj.GetTerrain.FHeightField.DoReleaseSectors;
    if (Proj.GetTerrain.WaterManager <> nil) and (Proj.GetTerrain.WaterManager.Shader <> nil) then
      Proj.GetTerrain.WaterManager.Shader.DoDestroyHandles;
  end;

  { 3. Post-processing HDR FBOs & shader library }
  if (Proj.RenderTree <> nil) and (Proj.RenderTree.PHDR <> nil) then
  begin
    Proj.RenderTree.PHDR.DestroyHandles;
    Proj.RenderTree.PHDR.DestroyShaderLib;
  end;

  { 4. Textures, materials, LOD actors/imposters, buttons, decals, PFX, patterns }
  if Proj.Resources <> nil then
  begin
    { Context is already active when called from LiveModExecuteDeferredReload }
    Proj.Resources.UnloadTextures(False);

    if Proj.Resources.FGUITextureLibrary <> nil then
    begin
      for I := 0 to Proj.Resources.FGUITextureLibrary.Count - 1 do
      begin
        LibTex := Proj.Resources.FGUITextureLibrary.GetLibTextureByIndex(I);
        if (LibTex <> nil) and (LibTex.Texture <> nil) then
          LibTex.Texture.DestroyHandles;
      end;
    end;

    if Proj.Resources.FPFXMaterialLibrary <> nil then
      Proj.Resources.FPFXMaterialLibrary.UnloadTex;

    if Proj.Resources.FParticleFX <> nil then
      Proj.Resources.FParticleFX.Clean;

    if Proj.Resources.FPatternCollection <> nil then
      Proj.Resources.FPatternCollection.UnloadPatterns(True, True);
  end;
end;

procedure ReloadAuxiliaryStateMachines(Proj: TXProject);
var
  I: Integer;
  Machine, GuiSM, MapSM, UserSM: TXStateMachine;
  SavedScript: AnsiString;
  SavedTag: PtrInt;
begin
  if (Proj = nil) or (Proj.FMachineLibrary = nil) then
    Exit;

  GuiSM := nil;
  if Proj.GetGuiBaseControl <> nil then
    GuiSM := Proj.GetGuiBaseControl.FStateMachine;
  MapSM := nil;
  if Proj.FMap <> nil then
    MapSM := Proj.FMap.StateMachine;
  UserSM := nil;
  if Proj.FUserProfile <> nil then
    UserSM := Proj.FUserProfile.FStateMachine;

  for I := 0 to Proj.FMachineLibrary.Count - 1 do
  begin
    Machine := Proj.FMachineLibrary.Get(I);
    if (Machine = nil) or (Machine = GuiSM) or (Machine = MapSM) or (Machine = UserSM) then
      Continue;
    SavedScript := Trim(Machine.FFileScript);
    if (SavedScript <> '') and FileStreamExists(SavedScript) then
    begin
      SavedTag := Machine.FTagObjectByStateMachine;
      Machine.LoadFromTextFile(SavedScript);
      Machine.FTagObjectByStateMachine := SavedTag;
    end;
  end;
end;

function LiveModExecuteDeferredReload(ProjectObj: TObject): Boolean;
var
  Proj: TXProject;
  ModLibrary: TOSWModLibrary;
  ModLib: TOSWModLib;
  GuiCtrl: TXBaseControl;
  NewContext: TOSWContext;
  SndMgr: TOSWSoundManager;
  GameModePtr: Pointer;
  SavedFileName, IniFile: AnsiString;
  SavedMode: TXProjectMode;
  SavedWidth, SavedHeight, I, ActiveCount: Integer;
  PathSuspended, HaveSavedVolumes, SavedCadencerEnabled, HasStartMap: Boolean;
  SavedMaster, SavedMusic, SavedAmbient, SavedSFX, SavedVoice, SavedInterface: Single;
begin
  Result := False;
  gReloadRequested := False;

  if gReloadInProgress then
    Exit;

  if (ProjectObj = nil) or (not (ProjectObj is TXProject)) then
  begin
    gLastStatus := 'Invalid project instance';
    Exit;
  end;

  Proj := TXProject(ProjectObj);

  if (vApplicationFileIO = nil) or (vApplicationFileIO.FMods = nil) then
  begin
    gLastStatus := 'Mod library is not initialized';
    Exit;
  end;

  if not IsInMainMenuSafeForModSwitch(Proj) then
  begin
    gLastStatus := cReturnToMainMenuMsg;
    Exit;
  end;

  if not gListInitialized then
    LiveModRefreshList;

  gReloadInProgress := True;
  gReloadProject := Proj;
  gLastReloadPumpMs := 0;
  gProgressBarRenderSafe := False;
  PathSuspended := False;
  HaveSavedVolumes := False;
  SavedCadencerEnabled := False;
  SavedMaster := 1.0;
  SavedMusic := 1.0;
  SavedAmbient := 1.0;
  SavedSFX := 1.0;
  SavedVoice := 1.0;
  SavedInterface := 1.0;

  try
    try
      ModLibrary := vApplicationFileIO.FMods;

      { Save project identity, map dimensions, mode, cadencer state, and audio mixer levels }
      SavedFileName := Trim(Proj.FProjectFileName);
      if SavedFileName = '' then
        SavedFileName := cDefaultProjectFile;
      SavedMode := Proj.FProjectMode;
      if SavedMode = pmNone then
        SavedMode := pmRun;

      if Proj.FCadencer <> nil then
      begin
        SavedCadencerEnabled := Proj.FCadencer.Enabled;
        Proj.FCadencer.SetEnabled(False);
      end;

      SavedWidth := 128;
      SavedHeight := 128;
      if Proj.FMap <> nil then
      begin
        if Proj.FMap.FWidth > 0 then
          SavedWidth := Proj.FMap.FWidth;
        if Proj.FMap.FHeight > 0 then
          SavedHeight := Proj.FMap.FHeight;
      end;

      if (Proj.FSoundManager <> nil) and (Proj.FSoundManager.GetActiveManager <> nil) then
      begin
        SndMgr := Proj.FSoundManager.GetActiveManager;
        SavedMaster := SndMgr.FMasterVolume;
        SavedMusic := SndMgr.GetMusicVolume;
        SavedAmbient := SndMgr.GetAmbientVolume;
        SavedSFX := SndMgr.GetSFXVolume;
        SavedVoice := SndMgr.GetVoiceVolume;
        SavedInterface := SndMgr.GetInterfaceVolume;
        HaveSavedVolumes := True;
      end;

      { Cleanly close Settings / reset XNativeSettingsInjector so no stale GUI pointers survive }
      {$IFDEF FPC}{$IFNDEF LINUX}
      SetNativeSettingsManualOpen(False);
      UpdateNativeSettingsInjector(nil);
      {$ENDIF}{$ENDIF}

      { Apply pending enable/disable toggles & deduplicate Workshop IDs, then persist mods.ini }
      ReconcileModLibraryWithPending(ModLibrary);
      IniFile := ModLibrary.FIniFile;
      if Trim(IniFile) = '' then
      begin
        IniFile := vAFIOModDir + PathDelim + vAFIOModIni;
        ModLibrary.FIniFile := IniFile;
      end;
      ModLibrary.SaveToFile(IniFile);

      { Stage 0: Show native fullscreen loading screen IMMEDIATELY before teardown }
      ShowReloadLoadingScreen(Proj, 0, 5);
      PumpReloadMessages(Proj, 0, 5, True, True);

      { Suspend background progress and pathfinding worker threads }
      Proj.DisableProgressThreads;
      if (Proj.FMap <> nil) and (Proj.FMap.FWorld <> nil) then
      begin
        Proj.FMap.FWorld.PathDataThreadSuspend;
        PathSuspended := True;
      end;

      { Stop all active OpenAL/FMOD sound sources before unloading sound banks }
      if (Proj.FSoundManager <> nil) and (Proj.FSoundManager.GetActiveManager <> nil) then
        Proj.FSoundManager.GetActiveManager.StopAllSources;

      { Tear down active GUI/game state without restarting worker threads }
      Proj.FReloadProjectNeeded := False;
      Proj.SetProjectMode(pmNone, False);

      GuiCtrl := Proj.GetGuiBaseControl;
      if GuiCtrl <> nil then
      begin
        GuiCtrl.FRestartPending := False;
        GuiCtrl.UnregisterAllShortcuts;
        GuiCtrl.ClearDelayStates;
        GuiCtrl.ClearDelayTimeExec(False);
        GuiCtrl.ClearEvents;
        GuiCtrl.ClearElements;
      end;

      { Force TXResource.SetUserStateMachineFileName to reload user.aix from new VFS }
      if (Proj.FUserProfile <> nil) and (Proj.FUserProfile.FStateMachine <> nil) then
        Proj.FUserProfile.FStateMachine.FFileScript := '';

      PumpReloadMessages(Proj, 0, 50, True, True);

      { Disable loading-screen repaints while GPU/resource tables are mid-teardown & reload
        (Windows messages are still pumped so the window never goes Not Responding) }
      gProgressBarRenderSafe := False;

      { Flush GPU caches strictly under the active OpenGL context, then deactivate BEFORE
        calling ProcessMessages or LoadFromFileProject (matching fresh WinMain boot) }
      NewContext := nil;
      if (CurrentOSWContext = nil) and (Proj.GetScene <> nil) and
         (Proj.GetScene.CurrentBuffer <> nil) then
        NewContext := Proj.GetScene.CurrentBuffer.RenderingContext;
      if Assigned(NewContext) then
        NewContext.Activate;
      try
        FlushProjectGpuAndResourceCaches(Proj);
      finally
        if Assigned(NewContext) then
          NewContext.Deactivate;
      end;

      if GlobalAssetCache <> nil then
        GlobalAssetCache.Clear(False);

      if GlobalScriptJIT64 <> nil then
        GlobalScriptJIT64.FreeAll;

      PumpReloadMessages(Proj, 0, 100, True, False);

      { Stage 1: Reload VFS (packages, DLCs, and mods from updated mods.ini) and restore
        Workshop FFileIDs + exact pending enable/disable states before resource.script runs }
      vApplicationFileIO.Reload;
      ReconcileModLibraryWithPending(vApplicationFileIO.FMods);

      if GlobalAssetCache <> nil then
        GlobalAssetCache.Clear(False);

      PumpReloadMessages(Proj, 1, 25, True, False);

      { Reload project.main.prj and all Resources (locales, races, patterns, buttons,
        GUI state machine, fonts, models, sounds, decals, PFX, progress bars) }
      Proj.FStartMapFile := '';
      Proj.LoadFromFileProject(SavedFileName);
      Proj.FProjectFileName := SavedFileName;

      { Re-verify mod states in case resource.script invoked SteamPrepareWorkshop }
      if ReconcileModLibraryWithPending(vApplicationFileIO.FMods) then
      begin
        vApplicationFileIO.FMods.SaveToFile(IniFile);
        if GlobalAssetCache <> nil then
          GlobalAssetCache.Clear(False);
      end;

      if (Proj.RenderTree <> nil) and (Proj.RenderTree.PHDR <> nil) then
        Proj.RenderTree.PHDR.ReallocationNeeded;

      { Stage 2: Re-display native fullscreen loading screen using freshly loaded bar.lib
        so script compilation (e.g. Steam Workshop Renaissance) animates smoothly! }
      ShowReloadLoadingScreen(Proj, 2, 5);
      PumpReloadMessages(Proj, 2, 5, True, True);

      { Flush JIT64, script parsers, and 64-bit script handles before full framework rebuild }
      if GlobalScriptJIT64 <> nil then
        GlobalScriptJIT64.FreeAll;
      if IsDMScriptInitialized and (DMScript.FParserRoot <> nil) then
      begin
        DMScript.FParserRoot.Clear;
        DMScript.FActiveParser := DMScript.FParserRoot;
      end;
      {$IFDEF CPUX86_64}{$IFDEF FPC}
      if GlobalScriptHandleTable <> nil then
        GlobalScriptHandleTable.Clear;
      {$ENDIF}{$ENDIF}

      { Clear pending map flags so we observe exactly what the new init.script requests }
      Proj.FResetMapNeeded := False;
      Proj.FRegenerateMapNeeded := False;
      Proj.FLoadMapNeeded := False;
      Proj.FPendingMapFile := '';

      { Reload global definitions, mod script extensions, compile framework, and execute init.script }
      DMScript.ReloadGlobal(Proj.Resources.FDMScriptGlobalFileName);
      PumpReloadMessages(Proj, 2, 100, True, True);

      { Stage 3: Reload auxiliary state machines & restore user mixer volumes }
      ReloadAuxiliaryStateMachines(Proj);

      if HaveSavedVolumes and (Proj.FSoundManager <> nil) and
         (Proj.FSoundManager.GetActiveManager <> nil) then
      begin
        SndMgr := Proj.FSoundManager.GetActiveManager;
        SndMgr.SetMusicVolume(SavedMusic);
        SndMgr.SetAmbientVolume(SavedAmbient);
        SndMgr.SetSFXVolume(SavedSFX);
        SndMgr.SetVoiceVolume(SavedVoice);
        SndMgr.SetInterfaceVolume(SavedInterface);
        SndMgr.SetMasterVolume(SavedMaster);
      end;

      PumpReloadMessages(Proj, 3, 15, True, True);

      { Mirror WinMain.pas:FormPaint startup sequence exactly:
        1. Apply any startup NewMap() queued by init.script while still in pmNone
           (ONLY when there is no StartMapFile and no RegenerateMapNeeded) so
           SetProjectMode(pmRun) runs DoCreate + InitMap once instead of twice. }
      HasStartMap := (Proj.FStartMapFile <> '') and FileStreamExists(Proj.FStartMapFile);
      if (not HasStartMap) and (not Proj.FRegenerateMapNeeded) then
      begin
        if Proj.FResetMapNeeded then
        begin
          gProgressBarRenderSafe := False;
          Proj.NewGameMap(Proj.FResetMapWidth, Proj.FResetMapHeight,
            Byte(Proj.FResetMapSurface), 0);
          Proj.DisableProgressThreads;
          ShowReloadLoadingScreen(Proj, 3, 45);
          PumpReloadMessages(Proj, 3, 45, True, True);
        end
        else if (Proj.FMap = nil) or (Proj.FMap.FWidth <= 0) or (Proj.FMap.FHeight <= 0) then
        begin
          gProgressBarRenderSafe := False;
          Proj.NewGameMap(SavedWidth, SavedHeight, 0, 0);
          Proj.DisableProgressThreads;
          ShowReloadLoadingScreen(Proj, 3, 45);
          PumpReloadMessages(Proj, 3, 45, True, True);
        end;
      end;

      { Ensure gInterface.gamemode = 0 (gc_gamemode_mainmenu) before DoCreateGUI }
      if IsDMScriptInitialized then
      begin
        GameModePtr := DMScript.GetPointerGlobalVariable('gInterface', 'gamemode');
        if GameModePtr <> nil then
          PInteger(GameModePtr)^ := 0;
      end;

      { 2. Enter pmRun -> runs FMap.DoInitState + FGameManager.GetGuiBaseControl.DoCreateGUI
           (which runs InitMap, DoInitialize, OnResize with firstonresize=True, and ShowMainMenu) }
      Proj.SetProjectMode(SavedMode, False);
      PumpReloadMessages(Proj, 3, 75, True, True);

      { 3. Mirror WinMain.pas: load StartMapFile or GenerateGameMap if requested }
      if SavedMode = pmRun then
      begin
        if HasStartMap then
        begin
          gProgressBarRenderSafe := False;
          Proj.LoadFromFileGameMap(Proj.FStartMapFile, '', False);
          Proj.DisableProgressThreads;
        end
        else if Proj.FRegenerateMapNeeded then
        begin
          gProgressBarRenderSafe := False;
          Proj.GenerateGameMap(False);
          Proj.DisableProgressThreads;
        end;

        { Finalize GUI without calling DoResizeGUI (DoCreate already ran OnResize with
          gbool_gui_firstonresize=True; calling DoResizeGUI again triggers NeedRestartGUI!) }
        GuiCtrl := Proj.GetGuiBaseControl;
        if GuiCtrl <> nil then
        begin
          GuiCtrl.FRestartPending := False;
          GuiCtrl.DoUpdateGUI;
        end;
      end;

      { Count active enabled mods after reload }
      ActiveCount := 0;
      for I := 0 to vApplicationFileIO.FMods.GetCount - 1 do
      begin
        ModLib := vApplicationFileIO.FMods.GetMod(I);
        if (not IsRootOrEmptyModEntry(ModLib, vApplicationFileIO.FMods)) and
           (not ModLib.FDisabled) then
          Inc(ActiveCount);
      end;

      if DMScript.HasErrors then
        gLastStatus := 'Reloaded ' + IntToStr(ActiveCount) + ' active mods (script warnings)'
      else
        gLastStatus := 'Reloaded ' + IntToStr(ActiveCount) + ' active mods';

      PumpReloadMessages(Proj, 3, 100, True, True);
      Result := True;
    except
      on E: Exception do
      begin
        gLastStatus := E.ClassName + ': ' + E.Message;
        {$IFNDEF UTILITY}
        eLog('LiveModExecuteDeferredReload exception: %s: %s', [E.ClassName, E.Message]);
        {$ENDIF}
        try
          Proj.UnlockUpdating;
        except
        end;
        Result := False;
      end;
    end;
  finally
    gProgressBarRenderSafe := False;
    if (Proj.RenderTree <> nil) and (Proj.RenderTree.FProgressBar <> nil) then
    begin
      try
        Proj.RenderTree.FProgressBar.FinishProgress;
      except
      end;
    end;
    if PathSuspended and (Proj.FMap <> nil) and (Proj.FMap.FWorld <> nil) then
    begin
      try
        Proj.FMap.FWorld.PathDataThreadResume;
      except
      end;
    end;
    try
      Proj.UpdateProgressThreads;
    except
    end;
    if (Proj.FCadencer <> nil) and SavedCadencerEnabled then
    begin
      try
        Proj.FCadencer.SetEnabled(True);
      except
      end;
    end;
    try
      LiveModRefreshList;
    except
    end;
    if Proj.FViewer <> nil then
    begin
      try
        Proj.FViewer.Invalidate;
      except
      end;
    end;
    gReloadProject := nil;
    gReloadInProgress := False;
  end;
end;

end.
