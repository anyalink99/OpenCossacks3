unit C3TopologyConnectivity;
interface
uses SysUtils,C3TopologyStorage;
type
 TQueue=class Gap004:Integer;Count:Integer;
 procedure V00;virtual;abstract;procedure V04;virtual;abstract;procedure V08;virtual;abstract;procedure V0C;virtual;abstract;procedure V10;virtual;abstract;procedure V14;virtual;abstract;procedure V18;virtual;abstract;procedure V1C;virtual;abstract;procedure V20;virtual;abstract;procedure V24;virtual;abstract;procedure V28;virtual;abstract;procedure V2C;virtual;abstract;procedure V30;virtual;abstract;procedure V34;virtual;abstract;procedure V38;virtual;abstract;procedure V3C;virtual;abstract;procedure SetCapacity(Value:Integer);virtual;abstract;
 procedure Clear;procedure Add(Value:Integer);function Get(Index:Integer):Integer;
 end;
 TConnectivityTopology=class(TTopology)
 procedure FinishBuild;
 function FindNeighbourCell(X,Y,ZoneIndex,Distance:Integer;var AX,AY:Integer):Boolean;
 end;
type TQueueAction=(qaClear,qaAdd,qaGet);
 TQueueModel=function(Action:TQueueAction;Queue:TQueue;Value:Integer):Integer;
var QueueModels:Boolean=False;QueueModel:TQueueModel;QueueModelCalls:Integer;
function MinInt(A,B:Integer):Integer;
function MaxIntValue(A,B:Integer):Integer;
implementation
function MinInt(A,B:Integer):Integer;begin if A<B then Result:=A else Result:=B;end;
function MaxIntValue(A,B:Integer):Integer;begin if A>B then Result:=A else Result:=B;end;
function Model(Action:TQueueAction;Queue:TQueue;Value:Integer):Integer;
begin if not QueueModels or not Assigned(QueueModel)then raise Exception.Create('Retained native integer-list service');Inc(QueueModelCalls);Result:=QueueModel(Action,Queue,Value);end;
procedure TQueue.Clear;begin Model(qaClear,Self,0);end;
procedure TQueue.Add(Value:Integer);begin Model(qaAdd,Self,Value);end;
function TQueue.Get(Index:Integer):Integer;begin Result:=Model(qaGet,Self,Index);end;
procedure TConnectivityTopology.FinishBuild;
var I,J,NextStart,GroupIndex,N,K,Z,Target,First,Last:Integer;
begin with Self do begin N:=High(Zones)+1;for I:=0 to N-1 do with Zones[I]do begin Component:=-1;Visited:=False;end;
TQueue(Queue).SetCapacity(N);GroupIndex:=0;
for I:=0 to N-1 do with Zones[I]do if(Count>0)and(Component<0)then begin Component:=GroupIndex;Visited:=True;TQueue(Queue).Clear;TQueue(Queue).Add(I);First:=0;Last:=0;
while First<=Last do begin NextStart:=TQueue(Queue).Count;for J:=First to Last do begin Z:=TQueue(Queue).Get(J);for K:=High(Zones[Z].Neighbours)downto 0 do begin Target:=Zones[Z].Neighbours[K].Target;if not Zones[Target].Visited then begin Zones[Target].Component:=GroupIndex;Zones[Target].Visited:=True;TQueue(Queue).Add(Target);end;end;end;First:=NextStart;Last:=TQueue(Queue).Count-1;end;
Inc(GroupIndex);end;
TQueue(Queue).Clear;TQueue(Queue).SetCapacity(0);end;end;
function TConnectivityTopology.FindNeighbourCell(X,Y,ZoneIndex,Distance:Integer;var AX,AY:Integer):Boolean;
 function FindCell(X,Y,ZoneIndex,Distance:Integer;var AX,AY:Integer):Boolean;
 var MinX,MaxX,MinY,MaxY,I,J:Integer;
 begin MinX:=MaxIntValue(X-1,0);MaxX:=MinInt(X+1,Width-1);MinY:=MaxIntValue(Y-1,0);MaxY:=MinInt(Y+1,Height-1);
 for I:=MinX to MaxX do for J:=MinY to MaxY do
 if((I<>X)or(J<>Y))and(Cells[I,J].ZoneIndex=ZoneIndex)and(Cells[I,J].PathIndex=Distance)then
 begin AX:=I;AY:=J;Result:=True;Exit;end;
 Result:=False;
 end;
begin Result:=FindCell(X,Y,ZoneIndex,Distance,AX,AY);end;
end.
