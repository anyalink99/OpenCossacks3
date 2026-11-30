unit GB00738544_X5;
{ _Unit329: the profile catalog of the game (the player profiles under BasePath) }
interface
uses Classes, SysUtils;
type
  { _Unit329 profile catalog (Create 0x737250, Destroy 0x73732C; class view as in ScriptMapNative81) }
  TMapProfileCatalogView = class(TObject)
  private
    CurrentName: AnsiString;       // 04
    World: TObject;                // 08
    Maps: TStrings;                // 0C
    Replays: TStrings;             // 10
    SecondaryMaps: TStrings;       // 14
    Profiles: TStrings;            // 18
  public
    function dep_00737498: AnsiString;  { BasePath }
    procedure RefreshProfiles;
  end;

implementation

uses GC00738544_X5;

function TMapProfileCatalogView.dep_00737498: AnsiString; begin Result := ''; end;

procedure TMapProfileCatalogView.RefreshProfiles;
var
  SR: TSearchRec;
begin
  Profiles.Clear;
  if dep_004C3198(dep_00737498 + '*', faDirectory, SR) = 0 then
  begin
    repeat
      if ((SR.Attr and faDirectory) = faDirectory) and (SR.Name <> '.') and (SR.Name <> '..') and
        (dep_004C3618(dep_00737498 + SR.Name + '\' + 'profile.cfg') or
         dep_004C3618(dep_00737498 + SR.Name + '\' + 'profile.dat')) then
        Profiles.Add(SR.Name);
    until dep_004C31C4(SR) <> 0;
    dep_004C31CC(SR);
  end;
end;

end.
