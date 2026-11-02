program TopologyChecks;
{$APPTYPE CONSOLE}
uses SysUtils,Math,C3TopologyRestore;
var Checks,Created,BarrierX:Integer;T:TTopology;
procedure Check(V:Boolean);begin Inc(Checks);if not V then raise Exception.Create('Topology check '+IntToStr(Checks));end;
function IsBlocked(Topology:TTopology;X,Y:Integer):Boolean;
begin Result:=(X<0)or(Y<0)or(X>=Topology.Width)or(Y>=Topology.Height)or(X=BarrierX);end;
function CreateZone(Topology:TTopology;X,Y:Single):TZone;
var N:Integer;
begin Inc(Created);Result:=TZone.Create;Result.SeedX:=X;Result.SeedY:=Y;Result.Component:=-1;Result.MinX:=MaxInt;Result.MaxX:=-MaxInt;Result.MinY:=MaxInt;Result.MaxY:=-MaxInt;N:=Length(Topology.Zones);SetLength(Topology.Zones,N+1);Topology.Zones[N]:=Result;end;
procedure Clear(Width,Height:Integer);
var X,Y,I:Integer;
begin if T<>nil then begin for I:=0 to High(T.Zones)do T.Zones[I].Free;T.Free;end;T:=TTopology.Create;T.Width:=Width;T.Height:=Height;T.ZoneSize:=4;T.MaxRadius:=Width+Height;SetLength(T.ZoneMap,Width,Height);SetLength(T.PathMap,Width,Height);for X:=0 to Width-1 do for Y:=0 to Height-1 do begin T.SetZone(X,Y,-1);T.SetPath(X,Y,-1);end;end;
procedure Grid(Width,Height,Barrier:Integer);
var X,Y,Z,I,Expected,Before:Integer;Zone:TZone;SX,SY:Single;
begin BarrierX:=Barrier;Clear(Width,Height);Before:=Created;T.BuildGraph(0,0,Width-1,Height-1);if Barrier<0 then Expected:=1 else Expected:=2;Check(Created=Before+Expected);Check(Length(T.Zones)=Expected);
for X:=0 to Width-1 do for Y:=0 to Height-1 do begin Z:=T.GetZone(X,Y);if X=Barrier then begin Check(Z=-1);Check(T.GetPath(X,Y)=-1);end else begin Check((Z>=0)and(Z<Expected));if Barrier>=0 then Check(Z=Ord(X>Barrier));Check(T.GetPath(X,Y)>=0);end;end;
T.SetZone(-1,0,33);T.SetZone(Width,0,33);T.SetPath(0,-1,33);T.SetPath(0,Height,33);Check(T.GetZone(-1,0)=-1);Check(T.GetPath(Width,0)=-1);
T.ComputeConnections(-Width/4,-Height/4,Width/4,Height/4);for I:=0 to High(T.Zones)do begin Zone:=T.Zones[I];Check(Zone.Visited);Check(Zone.Count>0);Check(Zone.Count<=Width*Height);X:=Floor(2*Zone.CenterX+Width/2);Y:=Floor(2*Zone.CenterY+Height/2);Check(not IsBlocked(T,X,Y));Check(T.GetZone(X,Y)=I);Check(T.GetPath(X,Y)=0);end;
for X:=0 to Width-1 do for Y:=0 to Height-1 do if X<>Barrier then Check(T.GetPath(X,Y)>=0);
T.ComputeBypass(0,0,Width-1,Height-1);for I:=0 to High(T.Zones)do begin Zone:=T.Zones[I];Check(Zone.MinY=0);Check(Zone.MaxY=Height-1);if Barrier<0 then begin Check(Zone.MinX=0);Check(Zone.MaxX=Width-1);end else if I=0then begin Check(Zone.MinX=0);Check(Zone.MaxX=Barrier-1);end else begin Check(Zone.MinX=Barrier+1);Check(Zone.MaxX=Width-1);end;end;
{ Reuse only an explicitly unused nonregular zone; no second native allocation. }
Clear(Width,Height);BarrierX:=-1;Zone:=CreateZone(T,0,0);Zone.Visited:=True;Zone.Regular:=False;Before:=Created;T.BuildGraph(0,0,Width-1,Height-1);Check(Created=Before);Check(Length(T.Zones)=1);for X:=0 to Width-1 do for Y:=0 to Height-1 do Check(T.GetZone(X,Y)=0);
end;
var W,H,I:Integer;
begin try TopologyModels:=True;BlockedModel:=IsBlocked;NewZoneModel:=CreateZone;for W:=3 to 10 do for H:=3 to 10 do begin Grid(W,H,-1);Grid(W,H,W div 2);end;Check(TopologyModelCalls>1000);Check(TZone.InstanceSize=88);Check(SizeOf(TNeighbour)=28);Check(Integer(@T.ZoneMap)-Integer(T)=$44);Check(Integer(@T.PathMap)-Integer(T)=$48);Check(Integer(@T.Zones)-Integer(T)=$4C);
TopologyModels:=False;I:=0;try T.Inside(0,0);except on E:Exception do I:=1;end;Check(I=1);WriteLn('checks ',Checks,' model_calls ',TopologyModelCalls);for I:=0 to High(T.Zones)do T.Zones[I].Free;T.Free;
except on E:Exception do begin WriteLn(E.ClassName,': ',E.Message);Halt(1);end;end;end.
