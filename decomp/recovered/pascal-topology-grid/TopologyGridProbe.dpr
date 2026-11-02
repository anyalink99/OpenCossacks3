library TopologyGridProbe;
uses C3TopologyGrid;
type TWorldClass=class of TWorld;
var W:TWorld;V:TVector;G:TGridPoint;C:TWorldClass;
begin C:=TWorld;W:=C.Create;W.WorldToGrid(V,G);W.CellToWorld(0,0,V);W.GridToWorld(G,V);W.GridWidth;W.ResetDirty;W.ResetRect(0,0,0,0);W.HeightDelta(0,0,0);W.ObjectDelta(0,0,nil,False);W.Accumulate(0,0,0,0);W.Rebuild(0);W.RebuildAll;W.Free;end.
