library ScriptProbe98m;
uses TerrainPlacement98;
var Grid:TTerrainSizing98;Placement:TTerrainPlacement98;Owner:TSceneOwner98;
procedure Keep;begin Grid.ResizeNeighbors;Placement.SetScene(Owner);end;
exports Keep;
begin end.
