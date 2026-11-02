library TopologyComponentsProbe;
uses C3TopologyStorage,C3TopologyComponents;
type TC=class of TTopology;ZC=class of TZone;
var T:TComponentTopology;C:TC;Z:ZC;V:TZone;
begin C:=TTopology;Z:=TZone;V:=Z.Create(nil);V.Free;T:=TComponentTopology(C.Create);T.Classify(0,0,1,1);T.NewZone(0,0);T.Free;end.
