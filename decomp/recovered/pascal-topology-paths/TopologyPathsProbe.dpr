library TopologyPathsProbe;
uses C3TopologyStorage,C3TopologyPaths;
type TTopologyClass=class of TTopology;TZoneClass=class of TZone;
var T:TPathTopology;P:TTrackPoints;TC:TTopologyClass;ZC:TZoneClass;Z:TZone;
begin TC:=TTopology;ZC:=TZone;Z:=ZC.Create(nil);Z.Free;T:=TPathTopology(TC.Create);T.Simplify(P);T.FilterVisible(P,0,False);T.BuildTrack(0,0,P);T.Free;end.
