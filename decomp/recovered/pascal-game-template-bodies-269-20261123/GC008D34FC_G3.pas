unit GC008D34FC_G3;
{ Forms.Screen, read by the hello screen through its imported-data cell }
interface
type
  { Forms.TScreen: the two size getters used here }
  TScreen = class(TObject)
  public
    function dep_0047A1C4: Integer;   // GetHeight
    function dep_0047A1D0: Integer;   // GetWidth
    property Height: Integer read dep_0047A1C4;
    property Width: Integer read dep_0047A1D0;
  end;
var
  dep_00900038: TScreen;   // Screen
implementation
function TScreen.dep_0047A1C4: Integer; begin Result := 0; end;
function TScreen.dep_0047A1D0: Integer; begin Result := 0; end;
end.
