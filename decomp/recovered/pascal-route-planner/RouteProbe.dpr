library RouteProbe;
uses C3TopologyStorage,C3RoutePlanner;
type TC=class of TTopology;ZC=class of TZone;
var P:TPlanner;C:TC;Z:ZC;V:TZone;A:TTrackPoints;I:Integer;Point:TVector;
begin C:=TTopology;Z:=TZone;V:=Z.Create(nil);V.Free;P:=TPlanner(C.Create);P.PlanDefault;P.RelocateObjects(0);P.HelperHost(A,0,I,Point);P.Free;end.
