unit XSteamApp;

interface

uses OSWVectorLists{$IFDEF LINUX}, LCLType{$ELSE}, Windows{$ENDIF};

type
  TSteamAppInitProc = function: Integer; {$IFDEF LINUX}cdecl{$ELSE}stdcall{$ENDIF};
  TSteamAchievementProc = function(Count: Integer; Items: Pointer): Integer; {$IFDEF LINUX}cdecl{$ELSE}stdcall{$ENDIF};

var
  STEAM_APP_DLL: AnsiString = 'steamapp.dll'; // @addr $8FA4E4
  SteamIntegerList: TIntegerList; // @addr $90493C
  InitSteam: TSteamAppInitProc; // @addr $904940
  SteamTriggerAchievements: TSteamAchievementProc; // @addr $904944
  SteamClearAchievements: TSteamAchievementProc; // @addr $904948

function GetAddress(Module: HINST; Name: PChar): Pointer; // @addr $6ECC98
function SteamAppLoad(Name: PChar): Boolean; // @addr $6ECCA0
procedure SteamAppUnload; // @addr $6ECE00
function IsSteamAppLoaded: Boolean; // @addr $6ECE58
function SteamAppInit: Integer; // @addr $6ECE64
function SteamAppTriggerAchievements(Names: AnsiString; Separator, Quote: Char): Integer; // @addr $6ECEB8
function SteamAppClearAchievements(Names: AnsiString; Separator, Quote: Char): Integer; // @addr $6ECFF8

implementation

uses XMisc, SysUtils, {$IFDEF LINUX}DynLibs, FileUtil, {$ENDIF}{$IFNDEF LINUX}{$IFDEF CPUX86_64}{$IFDEF FPC}XSteamStub64, {$ENDIF}{$ENDIF}{$ENDIF}OSWUtils;

var
  SteamAppModule: HINST = 0; // @addr $8FA4E8
  {$IFNDEF LINUX}
  SavedControlWord: Word; // @addr $904950
  {$IFDEF CPUX86_64}
  {$IFDEF FPC}
  SteamAppOfflineFallback: Boolean = False;

function OfflineStub_InitSteam: Integer; stdcall;
begin
  Result := 0;
end;

function OfflineStub_TriggerAchievements(Count: Integer; Items: Pointer): Integer; stdcall;
begin
  if (Count = 0) and (Items = nil) then ;
  Result := 0;
end;

function OfflineStub_ClearAchievements(Count: Integer; Items: Pointer): Integer; stdcall;
begin
  if (Count = 0) and (Items = nil) then ;
  Result := 0;
end;
  {$ENDIF}
  {$ENDIF}
  {$ENDIF}

{ @routine $6ECC98 GetAddress }
function GetAddress(Module: HINST; Name: PChar): Pointer;
begin
  {$IFNDEF LINUX}
  {$IFDEF CPUX86_64}
  {$IFDEF FPC}
  if Module = 0 then
  begin
    Result := nil;
    Exit;
  end;
  {$ENDIF}
  {$ENDIF}
  {$ENDIF}
  Result := GetProcAddress(Module, Name);
end;
{ @end $6ECC98 }

{ @routine $6ECCA0 SteamAppLoad }
function SteamAppLoad(Name: PChar): Boolean;
{$IFNDEF LINUX}
{$IFDEF CPUX86_64}
{$IFDEF FPC}
var
  WinErr: DWORD;
  TargetLib: AnsiString;
{$ENDIF}
{$ENDIF}
{$ENDIF}
begin
  try
    Result := False;
    SteamAppUnload;
    if Length(Name) = 0 then Name := PChar(STEAM_APP_DLL);
    {$IFDEF LINUX}
    if FileExistsUTF8(AnsiString(Name)) then SteamAppModule := DynLibs.LoadLibrary(Name);
    {$ELSE}
    {$IFDEF CPUX86_64}
    {$IFDEF FPC}
    TargetLib := AnsiString(Name);
    SteamAppModule := SafeLoadNativeLibrary(TargetLib, WinErr);
    if (SteamAppModule = 0) and
       (LowerCase(ExtractFileName(TargetLib)) <> DEFAULT_STEAM_APP64_DLL) then
    begin
      SteamAppModule := SafeLoadNativeLibrary(DEFAULT_STEAM_APP64_DLL, WinErr);
      if SteamAppModule <> 0 then
        TargetLib := DEFAULT_STEAM_APP64_DLL;
    end;
    if SteamAppModule = 0 then
    begin
      { Clean offline / DRM-free fallback when 32-bit steamapp.dll is skipped or absent }
      STEAM_APP_DLL := TargetLib;
      InitSteam := OfflineStub_InitSteam;
      SteamTriggerAchievements := OfflineStub_TriggerAchievements;
      SteamClearAchievements := OfflineStub_ClearAchievements;
      SteamAppOfflineFallback := True;
      Result := True;
      Exit;
    end;
    STEAM_APP_DLL := TargetLib;
    @InitSteam := GetAddress(SteamAppModule, 'InitSteam');
    @SteamTriggerAchievements := GetAddress(SteamAppModule, 'SteamTriggerAchievements');
    @SteamClearAchievements := GetAddress(SteamAppModule, 'SteamClearAchievements');
    SteamAppOfflineFallback := False;
    Result := True;
    Exit;
    {$ELSE}
    if FileExists(AnsiString(Name)) then SteamAppModule := Windows.LoadLibrary(Name);
    {$ENDIF}
    {$ELSE}
    if FileExists(AnsiString(Name)) then SteamAppModule := Windows.LoadLibrary(Name);
    {$ENDIF}
    {$ENDIF}
    if SteamAppModule = 0 then
    begin
      SteamAppUnload;
      Exit;
    end;
    STEAM_APP_DLL := Name;
    @InitSteam := GetAddress(SteamAppModule, 'InitSteam');
    @SteamTriggerAchievements := GetAddress(SteamAppModule, 'SteamTriggerAchievements');
    @SteamClearAchievements := GetAddress(SteamAppModule, 'SteamClearAchievements');
    Result := True;
  except
    SteamAppUnload;
  end;
end;
{ @end $6ECCA0 }

{ @routine $6ECE00 SteamAppUnload }
procedure SteamAppUnload;
begin
  try
    if SteamAppModule <> 0 then FreeLibrary(SteamAppModule);
  finally
    InitSteam := nil;
    SteamTriggerAchievements := nil;
    SteamClearAchievements := nil;
    SteamAppModule := 0;
    {$IFNDEF LINUX}
    {$IFDEF CPUX86_64}
    {$IFDEF FPC}
    SteamAppOfflineFallback := False;
    {$ENDIF}
    {$ENDIF}
    {$ENDIF}
  end;
end;
{ @end $6ECE00 }

{ @routine $6ECE58 IsSteamAppLoaded }
function IsSteamAppLoaded: Boolean;
begin
  {$IFNDEF LINUX}
  {$IFDEF CPUX86_64}
  {$IFDEF FPC}
  Result := (SteamAppModule <> 0) or SteamAppOfflineFallback;
  {$ELSE}
  Result := SteamAppModule <> 0;
  {$ENDIF}
  {$ELSE}
  Result := SteamAppModule <> 0;
  {$ENDIF}
  {$ELSE}
  Result := SteamAppModule <> 0;
  {$ENDIF}
end;
{ @end $6ECE58 }

{ @routine $6ECE64 SteamAppInit }
function SteamAppInit: Integer;
begin
  try
    if IsSteamAppLoaded and Assigned(InitSteam) then Result := InitSteam()
    else Result := -1;
  except
    Result := -1;
  end;
end;
{ @end $6ECE64 }

{ @routine $6ECEB8 SteamAppTriggerAchievements }
function SteamAppTriggerAchievements(Names: AnsiString; Separator, Quote: Char): Integer;
var
  Item: AnsiString;
  I, Count, Achievement: Integer;
  UnreferencedAchievementLocals: array[0..7] of Byte;
begin
  try
    if IsSteamAppLoaded and Assigned(SteamTriggerAchievements) then
    begin
      SteamIntegerList.Clear;
      if IsStrANumber(Names) then
        SteamIntegerList.Add(StrToIntDef(Names, 0))
      else if IsDelimiterCharExists(Names, Separator) then
      begin
        Count := GetDelimiterStringCount(Names, Separator, Quote);
        for I := 0 to Count - 1 do
        begin
          Item := GetDelimiterStringByIndex(Names, Separator, Quote, I);
          Achievement := StrToIntDef(Item, 0);
          SteamIntegerList.Add(Achievement);
        end;
      end;
      if SteamIntegerList.Count > 0 then Result := SteamTriggerAchievements(SteamIntegerList.Count, SteamIntegerList.Data)
      else Result := SteamIntegerList.Count;
    end
    else Result := -1;
  except
    Result := -1;
  end;
end;
{ @end $6ECEB8 }

{ @routine $6ECFF8 SteamAppClearAchievements }
function SteamAppClearAchievements(Names: AnsiString; Separator, Quote: Char): Integer;
var
  Item: AnsiString;
  I, Count, Achievement: Integer;
begin
  try
    if IsSteamAppLoaded and Assigned(SteamClearAchievements) then
    begin
      SteamIntegerList.Clear;
      if IsStrANumber(Names) then
        SteamIntegerList.Add(StrToIntDef(Names, 0))
      else if IsDelimiterCharExists(Names, Separator) then
      begin
        Count := GetDelimiterStringCount(Names, Separator, Quote);
        for I := 0 to Count - 1 do
        begin
          Item := GetDelimiterStringByIndex(Names, Separator, Quote, I);
          Achievement := StrToIntDef(Item, 0);
          SteamIntegerList.Add(Achievement);
        end;
      end;
      if SteamIntegerList.Count > 0 then Result := SteamClearAchievements(SteamIntegerList.Count, SteamIntegerList.Data)
      else Result := SteamIntegerList.Count;
    end
    else Result := -1;
  except
    Result := -1;
  end;
end;
{ @end $6ECFF8 }

// @unit-initialization $6ED18C
// @unit-finalization $6ED138
initialization
  SteamAppModule := 0;
  SteamIntegerList := TIntegerList.Create;
  {$IFNDEF LINUX}
  SavedControlWord := Default8087CW;
  Set8087CW($133F);
  {$ENDIF}
finalization
  SteamAppUnload;
  FreeAndNil(SteamIntegerList);
  {$IFNDEF LINUX}
  Set8087CW(SavedControlWord);
  {$ENDIF}
end.
