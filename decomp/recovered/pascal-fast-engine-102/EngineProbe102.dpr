library EngineProbe102;
uses GroupGeometry102;
var G:TGroup;V:TVector3;
procedure Keep;
begin
 V:=G.FrontRight;
 V:=G.FrontLeft;
 V:=G.BackRight;
 V:=G.BackLeft;
end;
exports Keep;
begin end.
