library ScriptProbe98j;
uses FowPattern98;
var Fow:TFowRenderer98;Grid:TPatternGrid98;B:Byte;
procedure Keep;begin Fow.Resize(0,0);Grid.Clear;B:=Grid.GetValue(0,0);Grid.SetValue(0,0,B);Grid.Flood(0,0,0,0,0,0);end;
exports Keep;
begin end.
