library SmoothingProbe;
uses C3TopologyStorage,C3RouteSmoothing;
type TC=class of TTopology;ZC=class of TZone;
var P:TPlanner;C:TC;Z:ZC;V:TZone;A:TTrackPoints;
begin C:=TTopology;Z:=TZone;V:=Z.Create(nil);V.Free;P:=TPlanner(C.Create);P.Smooth(A,0);P.Free;end.
