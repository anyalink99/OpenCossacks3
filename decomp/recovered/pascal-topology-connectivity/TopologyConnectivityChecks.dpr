program TopologyConnectivityChecks;
{$APPTYPE CONSOLE}
uses SysUtils,C3TopologyStorage,C3TopologyConnectivity;
const ExpectedEmptyRoots=False;
type TFixtureQueue=class(TQueue)
 Data:array of Integer;Capacity,CapacityCalls,ClearCalls,GetCalls,AddCalls:Integer;FreeOnClear:Boolean;
 procedure SetCapacity(Value:Integer);override;
 end;
 TCapacityMethod=procedure(Value:Integer)of object;
 TBoolRow=array of Boolean;TBoolMatrix=array of TBoolRow;
var T:TConnectivityTopology;Q:TFixtureQueue;Checks:Integer;
procedure Check(OK:Boolean;const Name:string);
begin Inc(Checks);if not OK then raise Exception.Create(Name);end;
procedure TFixtureQueue.SetCapacity(Value:Integer);
begin Check(Value>=0,'nonnegative capacity');Inc(CapacityCalls);SetLength(Data,Value);Capacity:=Value;end;
function QueueOperation(Action:TQueueAction;Queue:TQueue;Value:Integer):Integer;
var F:TFixtureQueue;
begin Check(Queue=Q,'borrowed queue identity');F:=TFixtureQueue(Queue);Result:=0;
case Action of
qaClear:begin Inc(F.ClearCalls);F.Count:=0;if F.FreeOnClear then F.SetCapacity(0);end;
qaAdd:begin Inc(F.AddCalls);if F.Count=F.Capacity then F.SetCapacity(F.Capacity+4);Result:=F.Count;F.Data[F.Count]:=Value;Inc(F.Count);end;
qaGet:begin Inc(F.GetCalls);Check((Value>=0)and(Value<F.Count),'queue read bounds');Result:=F.Data[Value];end;
end;end;
procedure ClearZones;
var I:Integer;begin for I:=0 to High(T.Zones)do T.Zones[I].Free;SetLength(T.Zones,0);end;
procedure Edge(A,B:Integer);
var N:Integer;begin N:=Length(T.Zones[A].Neighbours);SetLength(T.Zones[A].Neighbours,N+1);T.Zones[A].Neighbours[N].Target:=B;T.Zones[A].Neighbours[N].Ready:=False;end;
procedure Graph(N,Variant:Integer;FreeOnClear:Boolean);
var I,J,K,Group,Used,Roots:Integer;Reach:TBoolMatrix;Expected:array of Integer;
begin ClearZones;SetLength(T.Zones,N);SetLength(Reach,N,N);SetLength(Expected,N);
Q.FreeOnClear:=FreeOnClear;Q.CapacityCalls:=0;Q.ClearCalls:=0;Q.GetCalls:=0;Q.AddCalls:=0;
for I:=0 to N-1 do begin T.Zones[I]:=TZone.Create(T);T.Zones[I].Count:=(I+Variant)mod 4-1;T.Zones[I].Component:=42;T.Zones[I].Visited:=True;Expected[I]:=-1;Reach[I,I]:=True;end;
for I:=0 to N-1 do for J:=0 to N-1 do if((I*11+J*7+Variant)mod 9<2)or((Variant=1)and(J=I+1))then begin Edge(I,J);Reach[I,J]:=True;if(I+J)mod 3=0then Edge(I,J);end;
{ Independent transitive closure, followed by the native eligible-root policy. }
for K:=0 to N-1 do for I:=0 to N-1 do for J:=0 to N-1 do Reach[I,J]:=Reach[I,J]or(Reach[I,K]and Reach[K,J]);
Group:=0;Roots:=0;for I:=0 to N-1 do if(Expected[I]<0)and((T.Zones[I].Count>0)or(ExpectedEmptyRoots and(T.Zones[I].Count=0)))then begin
Inc(Roots);for J:=0 to N-1 do if Reach[I,J]and(Expected[J]<0)then Expected[J]:=Group;Inc(Group);end;
T.FinishBuild;Used:=0;for I:=0 to N-1 do begin Check(T.Zones[I].Component=Expected[I],'directed reachability component');Check(T.Zones[I].Visited=(Expected[I]>=0),'visited includes zero-count targets');if Expected[I]>=0then Inc(Used);end;
Check(Q.AddCalls=Used,'each reached vertex queued once despite duplicate edges');Check(Q.GetCalls=Used,'each queued vertex expanded once');Check(Q.ClearCalls=Roots+1,'each component and final queue clear');
Check((Q.Count=0)and(Q.Capacity=0)and(Length(Q.Data)=0),'queue released after pass');Check(Q.CapacityCalls>=2,'initial and final capacity calls');
end;
procedure Cells;
var W,H,X,Y,I,J,Target,Distance,AX,AY,EX,EY,V:Integer;Found,Expected:Boolean;
begin for W:=1 to 5 do for H:=1 to 4 do begin T.Resize(W,H);
for V:=0 to 2 do begin for I:=0 to W-1 do for J:=0 to H-1 do begin T.Cells[I,J].ZoneIndex:=(I*3+J+V)mod 3-1;T.Cells[I,J].PathIndex:=(I+J*2+V)mod 4-1;end;
for X:=-1 to W do for Y:=-1 to H do for Target:=-1 to 1 do for Distance:=-1 to 2 do begin
EX:=-33;EY:=-44;Expected:=False;
{ Lexicographic oracle scans the whole owned grid, then filters the clipped neighborhood. }
for I:=0 to W-1 do for J:=0 to H-1 do if not Expected and((I<>X)or(J<>Y))and(Abs(I-X)<=1)and(Abs(J-Y)<=1)
and(T.Cells[I,J].ZoneIndex=Target)and(T.Cells[I,J].PathIndex=Distance)then begin Expected:=True;EX:=I;EY:=J;end;
AX:=-33;AY:=-44;Found:=T.FindNeighbourCell(X,Y,Target,Distance,AX,AY);Check(Found=Expected,'clipped neighbor search result');Check((AX=EX)and(AY=EY),'first XY neighbor or unchanged outputs');
end;end;end;end;
var N,V,F:Integer;M:TCapacityMethod;Denied:Boolean;
begin T:=TConnectivityTopology.Create;Q:=TFixtureQueue.Create;T.Queue:=Q;QueueModels:=True;QueueModel:=QueueOperation;
try Check(Integer(@Q.Count)-Integer(Q)=8,'borrowed native count offset');Check(TQueue.InstanceSize=12,'queue view is a prefix, not native ownership');
M:=Q.SetCapacity;Check(PPointer(Integer(PPointer(Q)^)+$40)^=TMethod(M).Code,'fixture override occupies native capacity slot40');
for N:=0 to 18 do for V:=0 to 4 do for F:=0 to 1 do Graph(N,V,F<>0);Cells;
QueueModels:=False;Denied:=False;try Q.Clear;except on E:Exception do Denied:=True;end;Check(Denied,'native queue CPU facade requires opt-in');QueueModels:=True;
WriteLn('checks ',Checks,' models ',QueueModelCalls);
finally ClearZones;T.Queue:=nil;Q.Free;T.Free;end;end.
