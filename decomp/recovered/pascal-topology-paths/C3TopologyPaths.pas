unit C3TopologyPaths;
interface
uses SysUtils,C3TopologyStorage;
{ TPathTopology is an API view of the existing 84-byte topology object.
  Native VMT/lifetime remain engine-owned. TTrackViews is a borrowed bit view;
  allocate/resize only TTrackPoints with its existing accepted descriptor. }
type
 TTrackBits=record X,Y:Single;Marker:Integer;Enabled:Boolean;Padding:array[0..2]of Byte;end;
 TTrackViews=array of TTrackBits;
 TPathTopology=class(TTopology)
 procedure Simplify(var Points:TTrackPoints);
 procedure FilterVisible(var Points:TTrackPoints;AMode:Integer;Compact:Boolean);
 procedure BuildTrack(FromZone,ToZone:Integer;var Points:TTrackPoints);
 end;
implementation
procedure TPathTopology.Simplify(var Points:TTrackPoints);
var N,I,J,Count:Integer;
begin Count:=High(Points)+1;N:=Count;if Count>2 then for I:=Count-2 downto 1 do
if(Points[I-1].X-Points[I].X=Points[I].X-Points[I+1].X)and(Points[I-1].Y-Points[I].Y=Points[I].Y-Points[I+1].Y)then begin
for J:=I to N-2 do Points[J]:=Points[J+1];Dec(N);end;SetLength(Points,N);end;
procedure TPathTopology.FilterVisible(var Points:TTrackPoints;AMode:Integer;Compact:Boolean);
var Current,Best,Next,N,J:Integer;
 function NextEnabled(Index:Integer):Integer;
 var K:Integer;
 begin Result:=-1;for K:=Index+1 to High(Points)do if Points[K].Enabled then begin Result:=K;Exit;end;end;
begin if High(Points)>1 then begin Current:=NextEnabled(-1);
while(Current>=0)and(Current<High(Points)-1)do begin N:=High(Points)+1;Best:=Current;
for Next:=Current+1 to N-1do if Points[Next].Enabled then begin
if not CanConnect(AMode,Points[Current].X,Points[Current].Y,Points[Next].X,Points[Next].Y)then Break;Best:=Next;end;Next:=Best;
if Compact then begin if Next>Current+1 then begin
for J:=Current+1 to N-(Next-Current-1)-1 do Points[J]:=Points[J+Next-Current-1];SetLength(Points,N-(Next-Current-1));end;Current:=NextEnabled(Current);
end else begin for J:=Current+1 to Next-1 do Points[J].Enabled:=False;if Next>Current then Current:=Next else Current:=NextEnabled(Current);end;
end;end;end;
procedure TPathTopology.BuildTrack(FromZone,ToZone:Integer;var Points:TTrackPoints);
var X,Y,AX,AY,BX,BY,DistanceA,DistanceB,N,I,Neighbour:Integer;Found:Boolean;
 function Step(NX,NY,Distance,ZoneIndex:Integer):Boolean;
 begin if Inside(NX,NY)and(GetPath(NX,NY)=Distance)and(GetZone(NX,NY)=ZoneIndex)then
 begin X:=NX;Y:=NY;Result:=True;end else Result:=False;end;
begin Neighbour:=Zones[FromZone].NeighbourIndex(ToZone);
if Neighbour>=0 then begin N:=High(Zones[FromZone].Neighbours[Neighbour].Path)+1;
if N>0 then begin SetLength(Points,N);for I:=0 to High(Zones[FromZone].Neighbours[Neighbour].Path)do Points[I]:=Zones[FromZone].Neighbours[Neighbour].Path[I];end
else begin
AX:=Zones[FromZone].Neighbours[Neighbour].X0;AY:=Zones[FromZone].Neighbours[Neighbour].Y0;
BX:=Zones[FromZone].Neighbours[Neighbour].X1;BY:=Zones[FromZone].Neighbours[Neighbour].Y1;
DistanceA:=GetPath(AX,AY);DistanceB:=GetPath(BX,BY);Neighbour:=DistanceA+DistanceB+1;Inc(Neighbour);SetLength(Points,Neighbour);
X:=AX;Y:=AY;for I:=DistanceA downto 0 do begin
Points[I].X:=((X-Width/2)+0.5)/2;Points[I].Y:=((Y-Height/2)+0.5)/2;TTrackViews(Points)[I].Marker:=-1;Points[I].Enabled:=True;
if I>0 then begin Found:=False;
Found:=Found or Step(X-1,Y,I-1,FromZone);Found:=Found or Step(X+1,Y,I-1,FromZone);
Found:=Found or Step(X,Y-1,I-1,FromZone);Found:=Found or Step(X,Y+1,I-1,FromZone);
Found:=Found or Step(X-1,Y-1,I-1,FromZone);Found:=Found or Step(X-1,Y+1,I-1,FromZone);
Found:=Found or Step(X+1,Y-1,I-1,FromZone);Found:=Found or Step(X+1,Y+1,I-1,FromZone);end;end;
X:=BX;Y:=BY;for I:=DistanceB downto 0 do begin
Points[DistanceA+DistanceB+1-I].X:=((X-Width/2)+0.5)/2;
Points[DistanceA+DistanceB+1-I].Y:=((Y-Height/2)+0.5)/2;
TTrackViews(Points)[DistanceA+DistanceB+1-I].Marker:=-1;Points[DistanceA+DistanceB+1-I].Enabled:=True;
if I>0 then begin Found:=False;
Found:=Found or Step(X-1,Y,I-1,ToZone);Found:=Found or Step(X+1,Y,I-1,ToZone);
Found:=Found or Step(X,Y-1,I-1,ToZone);Found:=Found or Step(X,Y+1,I-1,ToZone);
Found:=Found or Step(X-1,Y-1,I-1,ToZone);Found:=Found or Step(X-1,Y+1,I-1,ToZone);
Found:=Found or Step(X+1,Y-1,I-1,ToZone);Found:=Found or Step(X+1,Y+1,I-1,ToZone);end;end;
end;end else SetLength(Points,0);end;
end.
