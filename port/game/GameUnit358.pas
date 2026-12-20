unit GameUnit358;
{$I oc3.inc}

{ steamapp.dll loader (script SteamAPPLoad); the module and export slots live in XSteamApp. }

interface

uses Windows, SysUtils, XSteamApp;

function Sub_006ECC98(Module: HMODULE; Name: PAnsiChar): Pointer;     { GetProcAddress }
function Sub_006ECCA0(LibName: PAnsiChar): Boolean;                  { load steamapp.dll }

implementation

{ 0x6ECC98 }
function Sub_006ECC98(Module: HMODULE; Name: PAnsiChar): Pointer;
begin
  Result := GetProcAddress(Module, Name);
end;

{ 0x6ECCA0 }
function Sub_006ECCA0(LibName: PAnsiChar): Boolean;
begin
  Result := False;
  try
    Sub_006ECE00;
    if Length(AnsiString(LibName)) = 0 then
      LibName := PAnsiChar(SteamAppPath);
    if FileExists(AnsiString(LibName)) then
      SteamAppModule := LoadLibraryA(LibName);
    if SteamAppModule = 0 then
    begin
      Sub_006ECE00;
      Exit;
    end;
    SteamAppPath := LibName;
    @EntryInitSteam := Sub_006ECC98(SteamAppModule, 'InitSteam');
    @EntrySteamTriggerAchievements := Sub_006ECC98(SteamAppModule, 'SteamTriggerAchievements');
    @EntrySteamClearAchievements := Sub_006ECC98(SteamAppModule, 'SteamClearAchievements');
    Result := True;
  except
    Sub_006ECE00;
  end;
end;

end.
