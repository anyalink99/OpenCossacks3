library ScriptProbe98k;
uses PatternGeometry98;
var Grid:TPatternGeometry98;V:TVector98;P:TPoint98;
procedure Keep;begin Grid.VectorToGrid(V,P);Grid.WorldToGrid(0,0,P);Grid.GridToVector(0,0,V);end;
exports Keep;
begin end.
