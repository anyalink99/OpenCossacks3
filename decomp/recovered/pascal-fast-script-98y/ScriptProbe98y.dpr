library ScriptProbe98y;
uses TerrainSlope98;
var P:TTerrainSlope98;O:TSlopeOptions98;F:Single;B:Boolean;
procedure Keep;begin F:=P.Minimum(0,0,0,0);B:=P.RejectSlope(0,0,O);end;
exports Keep;
begin end.
