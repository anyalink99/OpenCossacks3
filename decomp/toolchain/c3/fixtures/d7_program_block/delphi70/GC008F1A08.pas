unit GC008F1A08;
{ Boundaries of the cossacks.dpr main block (dep_<VA>: installed or unrecovered code and data of the game). }
interface
uses
  Forms, AppEvnts;
type
  TApp = class(TObject)
    function dep_0047CF44: string;
    procedure dep_0047C7EC;
    procedure dep_0047C804(InstanceClass: TClass; var Reference);
    procedure dep_0047C884;
    property ExeName: string read dep_0047CF44;
  end;
  { OSWApplicationFileIO.TOSWApplicationFileIO, named by its class reference slot 0x4C2EC0 (TC<slot>) }
  TC004C2EC0 = class(TObject)
    constructor dep_004C37DC(AOwner: TObject);
    procedure dep_004C3C90(const Path: string; B: Boolean);
  end;
  { WinMain.TMainForm, named by its class reference slot 0x8EE094 (TC<slot>) }
  TC008EE094 = class(TForm)
    ApplicationEvents: TApplicationEvents;
  private
    FGame: TObject;
  public
    property Game: TObject read FGame;
  end;
var
  dep_00900034: TApp;
  dep_008FA2E8: Boolean;
  dep_0090513C: THandle;
  dep_008FFC50: Integer;
  dep_00905140: string;
  dep_00906068: TC008EE094;
  dep_008FA50C: Boolean;
  dep_008FA510: string;
function dep_004182AC: Boolean;
function dep_006075D4(FileName: string): Boolean;
function dep_00607758(FileName: string): Boolean;
procedure dep_008F0AD4(App: TApp; S: string);
implementation
function TApp.dep_0047CF44: string; begin Result := ''; end;
procedure TApp.dep_0047C7EC; begin end;
procedure TApp.dep_0047C804(InstanceClass: TClass; var Reference); begin end;
procedure TApp.dep_0047C884; begin end;
constructor TC004C2EC0.dep_004C37DC(AOwner: TObject); begin end;
procedure TC004C2EC0.dep_004C3C90(const Path: string; B: Boolean); begin end;
function dep_004182AC: Boolean; begin Result := False; end;
function dep_006075D4(FileName: string): Boolean; begin Result := False; end;
function dep_00607758(FileName: string): Boolean; begin Result := False; end;
procedure dep_008F0AD4(App: TApp; S: string); begin end;
end.
