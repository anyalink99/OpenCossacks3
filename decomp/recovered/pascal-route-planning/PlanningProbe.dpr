library PlanningProbe;
uses C3TopologyStorage,C3RoutePlanning;
type TC=class of TTopology;ZC=class of TZone;
var P:TPlanner;C:TC;Z:ZC;V:TZone;
begin C:=TTopology;Z:=TZone;V:=Z.Create(nil);V.Free;P:=TPlanner(C.Create);P.Plan(0,0,0);P.Free;end.
