unit GB00738260_I4;
{ _Unit329: the profile catalog of the game (the replays of the current profile) }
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
    procedure RefreshReplays;
  end;

implementation

uses GC00738260_I4;

function TMapProfileCatalogView.dep_00737498: AnsiString; begin Result := ''; end;

procedure TMapProfileCatalogView.RefreshReplays;
var
  SR: TSearchRec;
begin
  Replays.Clear;
  if dep_004C3198(dep_00737498 + CurrentName + '\replays\' + '*.rep', faAnyFile, SR) = 0 then
  begin
    repeat
      if (SR.Attr and faDirectory) <> faDirectory then
        Replays.Add(SR.Name);
    until dep_004C31C4(SR) <> 0;
    dep_004C31CC(SR);
  end;
end;

end.
