unit GC006AEAC0_P10;
interface
type
  { GLScene GLScreen.TVideoMode }
  TVideoMode = packed record
    Width: Word;
    Height: Word;
    ColorDepth: Byte;
    MaxFrequency: Byte;
    Description: string;
  end;
  { Forms.TScreen: Width and Height getters }
  TScreen = class(TObject)
  public
    function dep_0047A1D0: Integer;
    function dep_0047A1C4: Integer;
  end;

var
  dep_00903874: array of TVideoMode;     // vVideoModes
  dep_008F701C: Integer;                 // vNumberVideoModes
  dep_00900038: TScreen;                 // Forms.Screen

implementation

function TScreen.dep_0047A1D0: Integer; begin Result := 0; end;
function TScreen.dep_0047A1C4: Integer; begin Result := 0; end;

end.
