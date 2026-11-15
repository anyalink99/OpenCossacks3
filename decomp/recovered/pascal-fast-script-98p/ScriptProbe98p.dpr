library ScriptProbe98p;
uses TerrainRotations98,ScriptMapTypes81;
var R:TTerrainRotations98;A:TMapTerrainCell;B:TPatternCliffCell98;C:TPatternHeights98;
procedure Keep;begin A:=R.RotateTiles(A,0);B:=R.RotateCliffs(B,0);C:=R.RotateHeights(C,0);end;
exports Keep;
begin end.
