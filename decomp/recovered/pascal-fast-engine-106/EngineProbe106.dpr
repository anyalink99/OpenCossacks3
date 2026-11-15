library EngineProbe106;
uses GroupPaths106;
var G,H:TGroup;V,W,O:TVector3;F:Single;I:Integer;
procedure Keep;
begin G.WalkablePoint(V,W,F,F,O);G.QueryArea(F,F,F,F);end;
exports Keep;
begin end.
