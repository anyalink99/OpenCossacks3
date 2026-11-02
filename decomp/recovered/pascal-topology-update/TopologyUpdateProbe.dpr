library TopologyUpdateProbe;
uses C3TopologyStorage,C3TopologyUpdate;
type TC=class of TTopology;ZC=class of TZone;
var T:TUpdateTopology;C:TC;Z:ZC;V:TZone;
begin C:=TTopology;Z:=TZone;V:=Z.Create(nil);V.Free;T:=TUpdateTopology(C.Create);T.UpdateRegion(0,0,1,1);T.Free;end.
