unit C3TopologyUpdate;
interface
uses SysUtils,C3TopologyStorage;
type
 TActiveContext=class Gap004:array[0..15]of Byte;Current:Pointer;end;
 TUpdateParent=class Gap004:array[0..79]of Byte;Context:TActiveContext;Gap058:array[0..11]of Byte;NeedsUpdate:Boolean;
 procedure RebuildAll;
 end;
 TUpdateTopology=class(TTopology)
 procedure UpdateRegion(X0,Y0,X1,Y1:Integer);
 procedure SetZone(X,Y,Value:Integer);procedure SetPath(X,Y,Value:Integer);
 procedure Classify(X0,Y0,X1,Y1:Integer);procedure BuildGraph(X0,Y0,X1,Y1:Integer);
 procedure ComputeConnections(X0,Y0,X1,Y1:Single);procedure ComputeLinks(X0,Y0,X1,Y1:Integer);
 procedure FinalizeZones(Flag:Boolean);procedure ComputeBypass(X0,Y0,X1,Y1:Integer);procedure FinishBuild;
 end;
 TUpdatePhase=(upRebuild,upClassify,upGraph,upConnections,upLinks,upFinalize,upBounds,upFinish);
 TUpdateHook=procedure(Phase:TUpdatePhase;Instance:Pointer;A,B,C,D:Integer);
var UpdateModels:Boolean=False;UpdateHook:TUpdateHook;UpdateModelCalls:Integer;
function ClampIndex(Value,Low,High:Integer):Integer;
function MinInt(A,B:Integer):Integer;function MaxIntValue(A,B:Integer):Integer;
implementation
procedure Model(Phase:TUpdatePhase;Instance:Pointer;A,B,C,D:Integer);
begin if not UpdateModels or not Assigned(UpdateHook)then raise Exception.Create('Retained topology update dependency');Inc(UpdateModelCalls);UpdateHook(Phase,Instance,A,B,C,D);end;
function ClampIndex(Value,Low,High:Integer):Integer;begin if Value<Low then Result:=Low else if Value>High then Result:=High else Result:=Value;end;
function MinInt(A,B:Integer):Integer;begin if A<B then Result:=A else Result:=B;end;
function MaxIntValue(A,B:Integer):Integer;begin if A>B then Result:=A else Result:=B;end;
procedure TUpdateParent.RebuildAll;begin Model(upRebuild,Self,0,0,0,0);NeedsUpdate:=False;end;
procedure TUpdateTopology.SetZone(X,Y,Value:Integer);begin if not UpdateModels then raise Exception.Create('Native SetZone model disabled');ZoneMap[X,Y]:=Value;end;
procedure TUpdateTopology.SetPath(X,Y,Value:Integer);begin if not UpdateModels then raise Exception.Create('Native SetPath model disabled');PathMap[X,Y]:=Value;end;
procedure TUpdateTopology.Classify(X0,Y0,X1,Y1:Integer);begin Model(upClassify,Self,X0,Y0,X1,Y1);end;
procedure TUpdateTopology.BuildGraph(X0,Y0,X1,Y1:Integer);begin Model(upGraph,Self,X0,Y0,X1,Y1);end;
procedure TUpdateTopology.ComputeConnections(X0,Y0,X1,Y1:Single);begin Model(upConnections,Self,PInteger(@X0)^,PInteger(@Y0)^,PInteger(@X1)^,PInteger(@Y1)^);end;
procedure TUpdateTopology.ComputeLinks(X0,Y0,X1,Y1:Integer);begin Model(upLinks,Self,X0,Y0,X1,Y1);end;
procedure TUpdateTopology.FinalizeZones(Flag:Boolean);begin Model(upFinalize,Self,Ord(Flag),0,0,0);end;
procedure TUpdateTopology.ComputeBypass(X0,Y0,X1,Y1:Integer);begin Model(upBounds,Self,X0,Y0,X1,Y1);end;
procedure TUpdateTopology.FinishBuild;begin Model(upFinish,Self,0,0,0,0);end;
procedure TUpdateTopology.UpdateRegion(X0,Y0,X1,Y1:Integer);
var I,J,K,CellX,CellY,NX,NY,MinX,MinY,MaxX,MaxY,BoundMinX,BoundMinY,BoundMaxX,BoundMaxY,
 ScanMinX,ScanMaxX,ScanMinY,ScanMaxY,ZoneIndex:Integer;Saved:Pointer;
 ZoneLabel,ChainDistance,Distance,Direction,FirstZone,LastZone,OriginalDistance:Integer;
 WorldMinX,WorldMinY,WorldMaxX,WorldMaxY:Single;UnusedFlag,ClearHops:Boolean;Z:TZone;
 function FindCell(X,Y,ZoneIndex,Distance:Integer;var AX,AY:Integer):Boolean;
 var MinX,MaxX,MinY,MaxY,I,J:Integer;
 begin MinX:=MaxIntValue(X-1,0);MaxX:=MinInt(X+1,Width-1);MinY:=MaxIntValue(Y-1,0);MaxY:=MinInt(Y+1,Height-1);
 for I:=MinX to MaxX do for J:=MinY to MaxY do if((I<>X)or(J<>Y))and(Cells[I,J].ZoneIndex=ZoneIndex)and(Cells[I,J].PathIndex=Distance)then
 begin AX:=I;AY:=J;Result:=True;Exit;end;Result:=False;end;
begin X0:=ClampIndex(X0,0,Width-1);Y0:=ClampIndex(Y0,0,Height-1);X1:=ClampIndex(X1,0,Width-1);Y1:=ClampIndex(Y1,0,Height-1);
if(X0<=X1)and(Y0<=Y1)then begin
with TUpdateParent(Parent).Context do begin Saved:=Current;Current:=Owner;end;
with TUpdateParent(Parent)do if NeedsUpdate then RebuildAll;
for I:=0 to High(Zones)do with Zones[I]do begin Flag031:=False;Visited:=Count=0;end;
FirstZone:=High(Zones)+1;LastZone:=-1;
for I:=X0 to X1 do for J:=Y0 to Y1 do begin ZoneIndex:=GetZone(I,J);if ZoneIndex>=0then begin with Zones[ZoneIndex]do begin Flag031:=True;Visited:=True;end;if ZoneIndex<FirstZone then FirstZone:=ZoneIndex;if ZoneIndex>LastZone then LastZone:=ZoneIndex;end;end;
MinX:=Width-1;MaxX:=0;MinY:=Height-1;MaxY:=0;
for I:=0 to Width-1 do for J:=0 to Height-1 do begin ZoneIndex:=GetZone(I,J);if(ZoneIndex>High(Zones))or((ZoneIndex>=0)and Zones[ZoneIndex].Flag031)then begin
SetZone(I,J,-1);SetPath(I,J,-1);if I<MinX then MinX:=I;if I>MaxX then MaxX:=I;if J<MinY then MinY:=J;if J>MaxY then MaxY:=J;end;end;
WorldMinX:=(MinX-Width/2)/2;WorldMaxX:=(MaxX-Width/2)/2;WorldMinY:=(MinY-Height/2)/2;WorldMaxY:=(MaxY-Height/2)/2;
BoundMinX:=Width-1;BoundMaxX:=0;BoundMinY:=Height-1;BoundMaxY:=0;
for I:=FirstZone to LastZone do begin Z:=Zones[I];if Z.Flag031 then begin Z.MergeBounds(BoundMinX,BoundMinY,BoundMaxX,BoundMaxY);
for J:=High(Zones[I].Neighbours)downto 0 do Zones[Z.Neighbours[J].Target].MergeBounds(BoundMinX,BoundMinY,BoundMaxX,BoundMaxY);end;end;
Classify(MinX,MinY,MaxX,MaxY);BuildGraph(MinX,MinY,MaxX,MaxY);ComputeConnections(WorldMinX,WorldMinY,WorldMaxX,WorldMaxY);
for I:=0 to High(Zones)do with Zones[I]do begin Flag02C:=False;ClearHops:=False;
if Flag031 then begin Flag02C:=True;ClearHops:=True;end else begin
for J:=0 to High(Neighbours)do if Zones[Neighbours[J].Target].Flag031 then begin Flag02C:=True;Break;end;
for J:=0 to High(Hops)do if Zones[Hops[J].Target].Flag031 then begin ClearHops:=True;Break;end;end;
if Flag02C then SetLength(Neighbours,0);if ClearHops then SetLength(Hops,0);end;
for I:=0 to High(Zones)do with Zones[I]do for J:=High(Neighbours)downto 0 do if Zones[Neighbours[J].Target].Flag02C then begin
Count:=High(Neighbours)+1;for K:=J to Count-2 do Neighbours[K]:=Neighbours[K+1];SetLength(Neighbours,Count-1);end;
MinX:=Width-1;MaxX:=0;MinY:=Height-1;MaxY:=0;
for I:=0 to Width-1 do for J:=0 to Height-1 do begin ZoneIndex:=GetZone(I,J);if(ZoneIndex>=0)and Zones[ZoneIndex].Flag02C then begin
if I<MinX then MinX:=I;if I>MaxX then MaxX:=I;if J<MinY then MinY:=J;if J>MaxY then MaxY:=J;end;end;
ComputeLinks(MinX,MinY,MaxX,MaxY);
FinalizeZones(False);TActiveContext(Context).Current:=Pointer(OtherValue);
ScanMinX:=MaxIntValue(X0-1,0);ScanMaxX:=MinInt(X1+1,Width-1);ScanMinY:=MaxIntValue(Y0-1,0);ScanMaxY:=MinInt(Y1+1,Height-1);
for I:=ScanMinX to ScanMaxX do for J:=ScanMinY to ScanMaxY do begin if Cells[I,J].PathIndex>=0then begin
ZoneLabel:=Cells[I,J].ZoneIndex;ChainDistance:=Cells[I,J].PathIndex;Cells[I,J].ZoneIndex:=-1;Cells[I,J].PathIndex:=-1;CellX:=I;CellY:=J;OriginalDistance:=ChainDistance;Distance:=ChainDistance+1;Direction:=1;
while Distance<>ChainDistance do begin NX:=-1;NY:=-1;
if not FindCell(CellX,CellY,ZoneLabel,Distance,NX,NY)then begin
if ChainDistance=0then Break;
if FindCell(CellX,CellY,ZoneLabel,0,NX,NY)then Distance:=0
else begin if(OriginalDistance<=0)or not FindCell(I,J,ZoneLabel,OriginalDistance-1,NX,NY)then Break;Distance:=OriginalDistance-1;Direction:=-Direction;end;end;
if(NX>=0)and(NY>=0)then begin Cells[NX,NY].ZoneIndex:=-1;Cells[NX,NY].PathIndex:=-1;CellX:=NX;CellY:=NY;Distance:=Distance+Direction;end;end;
end;end;
ComputeBypass(BoundMinX,BoundMinY,BoundMaxX,BoundMaxY);FinishBuild;TUpdateParent(Parent).Context.Current:=Saved;
end;end;
end.
