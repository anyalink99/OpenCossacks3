library EngineProbe101;
uses GroupState101;
var G:TGroup;A:TActor;P:TPath;V,W:TVector3;F:Single;I:Integer;
procedure Keep;
begin
 F:=G.Radius;G.NotifyIndex(A,I);G.NotifyTrack(A,I);G.RemoveTrack(A);G.ResetTrack(I);
 G.SetDirect(V,W);G.SetVisible(True);G.SetPath(V,P);
end;
exports Keep;
begin end.
