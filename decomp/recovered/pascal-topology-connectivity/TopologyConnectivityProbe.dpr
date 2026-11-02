library TopologyConnectivityProbe;
uses C3TopologyStorage,C3TopologyConnectivity;
type TC=class of TTopology;ZC=class of TZone;
var T:TConnectivityTopology;C:TC;Z:ZC;V:TZone;X,Y:Integer;
begin C:=TTopology;Z:=TZone;V:=Z.Create(nil);V.Free;T:=TConnectivityTopology(C.Create);T.FinishBuild;T.FindNeighbourCell(0,0,0,0,X,Y);T.Free;end.
