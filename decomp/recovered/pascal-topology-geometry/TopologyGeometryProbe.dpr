library TopologyGeometryProbe;
uses C3TopologyStorage,C3TopologyGeometry;
type TC=class of TTopology;ZC=class of TZone;
var T:TGeometryTopology;C:TC;Z:ZC;V:TZone;A,B,D,E:Single;
begin C:=TTopology;Z:=TZone;V:=Z.Create(nil);V.Free;T:=TGeometryTopology(C.Create);T.CanConnect(0,0,0,1,1);T.Clip(0,0,0,1,1,A,B,D,E);T.RouteDistance(False,0,0,1,1);T.GraphDistance(0,0,0);T.ClearRoutes;T.SaveToFile('');T.LoadFromFile('');T.Save(nil);T.Load(nil);T.ClearPosition(0,0);T.AdjustToComponent(0,1,0,0,A,B);T.Free;end.
