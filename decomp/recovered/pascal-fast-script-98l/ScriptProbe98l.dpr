library ScriptProbe98l;
uses TerrainNeighbors98;
var Terrain:TTerrainNeighbors98;
procedure Keep;begin Terrain.RaiseHeight(0,0,False,0,0);Terrain.LowerHeight(0,0,False,0,0);Terrain.Plateau(0,0,False,0,False);Terrain.Smooth(0,0,False,0);Terrain.RandomHeight(0,0,False,0,0);end;
exports Keep;
begin end.
