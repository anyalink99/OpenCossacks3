library ScriptProbe98i;
uses FowQueries98,FowGrid98;
var Grid:TFowQueries98;Cell:TLosCell98;Name:AnsiString;
procedure Keep;begin Cell:=Grid.CellAt(0,0);Grid.SetScriptName(Name);end;
exports Keep;
begin end.
