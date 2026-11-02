library TopologyContoursProbe;
uses C3TopologyStorage,C3TopologyPaths,C3TopologyContours,C3ContourFixtures;
type TC=class of TTopology;ZC=class of TZone;
var T:TContourTopology;C:TC;Z:ZC;V:TZone;P:TTrackPoints;F:TContourFixture;Args:TContourArgs;
begin C:=TTopology;Z:=TZone;V:=Z.Create(nil);V.Free;T:=TContourTopology(C.Create);T.BuildContourRoute(P,0,0,1,1);T.Free;F:=TContourFixture(C.Create);F.Exercise(P,0,Args);F.Free;end.
