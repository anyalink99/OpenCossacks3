library ScriptProbe98s;
uses TerrainPatternTags98;
var P:TTerrainPatternTags98;V:Integer;
procedure Keep;begin V:=P.Tag(0,0);P.SetEnabled(0,0,False);end;
exports Keep;
begin end.
