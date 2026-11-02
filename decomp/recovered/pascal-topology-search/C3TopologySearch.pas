unit C3TopologySearch;
interface
uses SysUtils,Math,C3TopologyStorage,C3TopologyPaths;
type
 { Borrowed scalar prefix only: never allocate/finalize a native zone through it. }
 TZoneCostView=class
 Gap004:array[0..47]of Byte;Multiplier:Single;
 end;
 TSearchTopology=class(TPathTopology)
 procedure ToCenter(X,Y,ZoneIndex:Integer;var Points:TTrackPoints);
 function WeightedSearch(Start:Integer;FirstTarget:Boolean):Integer;
 function FindTarget(Start,Target:Integer):Boolean;
 function HopSearch(Start:Integer;ExpandPortals:Boolean):Boolean;
 end;
var SearchModels:Boolean=False;SearchModelCalls:Integer;
function Within(Value,Low,High:Integer):Boolean;
function DistanceInteger(Value:Single):Integer;
implementation
procedure Gate;begin if not SearchModels then raise Exception.Create('Retained native search scalar service');Inc(SearchModelCalls);end;
function Within(Value,Low,High:Integer):Boolean;begin Gate;Result:=(Value>=Low)and(Value<=High);end;
function DistanceInteger(Value:Single):Integer;begin Gate;Result:=Round(Value);end;
procedure TSearchTopology.ToCenter(X,Y,ZoneIndex:Integer;var Points:TTrackPoints);
var Distance,CX,CY,Original:Integer;Found:Boolean;
 function CenterStep(NX,NY,UnusedDistance:Integer):Boolean;
 begin if(GetZone(NX,NY)=ZoneIndex)and(GetPath(NX,NY)=Distance-1)then begin CX:=NX;CY:=NY;Result:=True;end else Result:=False;end;
begin SetLength(Points,0);if GetZone(X,Y)=ZoneIndex then begin
Distance:=GetPath(X,Y);Original:=Distance;CX:=X;CY:=Y;SetLength(Points,Distance+2);
while Distance>=0 do begin
Points[Original-Distance].X:=((CX-Width/2)+0.5)/2;Points[Original-Distance].Y:=((CY-Height/2)+0.5)/2;
Found:=False;Found:=Found or CenterStep(CX-1,CY,Distance-1);Found:=Found or CenterStep(CX+1,CY,Distance-1);
Found:=Found or CenterStep(CX,CY-1,Distance-1);Found:=Found or CenterStep(CX,CY+1,Distance-1);
Found:=Found or CenterStep(CX-1,CY-1,Distance-1);Found:=Found or CenterStep(CX-1,CY+1,Distance-1);
Found:=Found or CenterStep(CX+1,CY-1,Distance-1);Found:=Found or CenterStep(CX+1,CY+1,Distance-1);Dec(Distance);end;
Points[Original+1].X:=Zones[ZoneIndex].CenterX;Points[Original+1].Y:=Zones[ZoneIndex].CenterY;end;end;
function TSearchTopology.WeightedSearch(Start:Integer;FirstTarget:Boolean):Integer;
var I,Current,Goal,Pending,N,Other:Integer;Candidate:Single;
begin Result:=-1;if Within(Start,0,High(Zones))then begin Pending:=0;
for I:=0 to High(Zones)do with Zones[I]do begin Field024:=MaxInt;Field028:=-1;Flag02E:=False;
if Flag02D then begin SetLength(Route,0);Inc(Pending);end;end;
if Zones[Start].Flag02D then with Zones[Start]do begin SetLength(Route,1);Route[0].X:=CenterX;Route[0].Y:=CenterY;Flag02D:=False;Dec(Pending);Result:=Start;if FirstTarget then Exit;end;
Zones[Start].Field024:=0;Zones[Start].Flag02E:=True;Current:=Start;
while Pending>0 do begin
with Zones[Current]do for I:=0 to High(Neighbours)do begin Other:=Neighbours[I].Target;
if not Zones[Other].Flag02E then begin Candidate:=Sqrt(Sqr(CenterX-Zones[Other].CenterX)+Sqr(CenterY-Zones[Other].CenterY))*TZoneCostView(Zones[Other]).Multiplier+Field024;
if Candidate<Zones[Other].Field024 then begin Zones[Other].Field024:=Candidate;Zones[Other].Field028:=Current;end;end;end;
Candidate:=MaxInt;Current:=-1;for I:=0 to High(Zones)do if(not Zones[I].Flag02E)and(Zones[I].Field024<Candidate)then begin Current:=I;Candidate:=Zones[I].Field024;end;
if Current<0 then Break;Zones[Current].Flag02E:=True;if Zones[Current].Flag02D then begin Dec(Pending);if Result<0 then Result:=Current;if FirstTarget then Break;end;end;
for Goal:=0 to High(Zones)do if Zones[Goal].Flag02D and Zones[Goal].Flag02E then begin
N:=1;Other:=Goal;repeat Other:=Zones[Other].Field028;Inc(N);until Other=Start;
with Zones[Goal]do begin SetLength(Route,N);Route[N-1].X:=CenterX;Route[N-1].Y:=CenterY;Other:=Goal;
for I:=N-2 downto 0 do begin Other:=Zones[Other].Field028;Route[I].X:=Zones[Other].CenterX;Route[I].Y:=Zones[Other].CenterY;end;end;end;
end;end;
function TSearchTopology.FindTarget(Start,Target:Integer):Boolean;
var I:Integer;begin for I:=0 to High(Zones)do Zones[I].Flag02D:=I=Target;Result:=WeightedSearch(Start,True)>=0;end;
function TSearchTopology.HopSearch(Start:Integer;ExpandPortals:Boolean):Boolean;
var I,J,Current,B,Pending,M,N,D:Integer;OtherCost,Level,Candidate:Single;More:Boolean;
begin Result:=False;for I:=0 to High(Zones)do with Zones[I]do begin Field024:=-1;Field028:=-1;Visited:=False;SetLength(Route,0);end;
Zones[Start].Field024:=0;More:=True;Level:=0;Pending:=0;
for I:=0 to High(Zones)do if Zones[I].Flag02D then Inc(Pending);
while More do begin More:=False;for I:=0 to High(Zones)do with Zones[I]do
if(Field024=Level)and not Visited then begin
for J:=0 to High(Neighbours)do begin
if Zones[Neighbours[J].Target].Field024<0 then begin Zones[Neighbours[J].Target].Field024:=Field024+1;Zones[Neighbours[J].Target].Field028:=I;if Zones[Neighbours[J].Target].Flag02D then Dec(Pending);end
else if Field024+1=Zones[Neighbours[J].Target].Field024 then begin
Current:=Zones[Neighbours[J].Target].Field028;
Candidate:=Sqr(CenterX-Zones[Neighbours[J].Target].CenterX)+Sqr(CenterY-Zones[Neighbours[J].Target].CenterY);
OtherCost:=Sqr(Zones[Current].CenterX-Zones[Neighbours[J].Target].CenterX)+Sqr(Zones[Current].CenterY-Zones[Neighbours[J].Target].CenterY);if Candidate<OtherCost then Zones[Neighbours[J].Target].Field028:=I;end;end;
Visited:=True;if Pending>0 then More:=True;end;Level:=Level+1;end;
for J:=0 to High(Zones)do if Zones[J].Flag02D and(Zones[J].Field024>=0)then begin
D:=DistanceInteger(Zones[J].Field024);SetLength(Zones[J].Route,D+1);Current:=J;
for I:=D downto 0 do if Current>=0 then begin
with Zones[Current]do begin Zones[J].Route[D-I].X:=CenterX;Zones[J].Route[D-I].Y:=CenterY;
TTrackViews(Zones[J].Route)[D-I].Marker:=Current;Zones[J].Route[D-I].Enabled:=True;Current:=Field028;end;if Current<0 then Break;end;
if ExpandPortals then with Zones[J]do begin Current:=0;while Current<High(Route)do begin I:=TTrackViews(Route)[Current].Marker;B:=TTrackViews(Route)[Current+1].Marker;
if(I>=0)and(B>=0)and not Zones[I].NeighbourReady(B)then begin BuildTrack(I,B,Alternative);N:=High(Route)+1;M:=High(Alternative)+1;Inc(N,M);SetLength(Route,N);
for I:=N-1 downto Current+M+1 do Route[I]:=Route[I-M];for I:=Current+1 to Current+M do Route[I]:=Alternative[I-Current-1];Current:=Current+M+1;
end else Inc(Current);end;end;Result:=True;end else Result:=False;
end;
end.
