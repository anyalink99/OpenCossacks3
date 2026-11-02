library TopologySearchProbe;
uses C3TopologyStorage,C3TopologyPaths,C3TopologySearch;
type TTopologyClass=class of TTopology;TZoneClass=class of TZone;
var T:TSearchTopology;TC:TTopologyClass;ZC:TZoneClass;Z:TZone;P:TTrackPoints;
begin TC:=TTopology;ZC:=TZone;Z:=ZC.Create(nil);Z.Free;T:=TSearchTopology(TC.Create);T.ToCenter(0,0,0,P);T.WeightedSearch(0,False);T.FindTarget(0,1);T.HopSearch(0,False);T.Free;end.
