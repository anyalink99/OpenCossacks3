library EngineProbe105;
uses GroupCenters105;
var G,H:TGroup;V,W:TVector3;B:Boolean;F:Single;
procedure Keep;
begin G.UpdatePosition;G.SetCentral(V,W);B:=G.HasDirectPath(H);V:=G.TurnPosition(W,F,F);G.TurnTo(H);end;
exports Keep;
begin end.
