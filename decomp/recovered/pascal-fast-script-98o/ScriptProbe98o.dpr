library ScriptProbe98o;
uses TerrainBorders98;
var Grid:TTerrainBorders98;
procedure Keep;begin Grid.SetEnabled(False);Grid.SetStep(0);Grid.SetBorder(0,0);Grid.FillNeighbors(0);Grid.RebuildNeighbors;end;
exports Keep;
begin end.
