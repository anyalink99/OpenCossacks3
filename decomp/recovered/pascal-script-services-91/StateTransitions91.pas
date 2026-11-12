unit StateTransitions91;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
uses SysUtils,ScriptNative80;
type
 TActorState91=class;
 TGroupState91=class;
 TStatePlayer91=class(TObject)
  procedure CancelActor(Actor:TActorState91);
  procedure ScheduleActor(Actor:TActorState91;Index:Integer;Delay:Single);
  procedure CancelGroup(Group:TGroupState91);
  procedure ScheduleGroup(Group:TGroupState91;Index:Integer;Delay:Single);
 end;
 TStateEntry91=class(TObject)Reserved:Integer;Name:AnsiString;end;
 TStateEntries91=class(TObject)Reserved:Integer;Items:Pointer;Count:Integer;end;
 TStateMachine91=class(TObject)
  Gap004:array[0..11]of Byte;Owner:TActorState91;Entries:TStateEntries91;
  function IndexOf(const Name:AnsiString):Integer;
  procedure SetIndex(Index:Integer);
  procedure Start;
  function Item(Index:Integer):TStateEntry91;
  function StateName(Index:Integer):AnsiString;
 end;
 TStateLogic91=class(TObject)Gap004:array[0..11]of Byte;Machine:TStateMachine91;end;
 TStateProperties91=class(TObject)Gap004:array[0..35]of Byte;Logic:TStateLogic91;end;
 TSyncFlag91=(sf0,sfPosition,sfHeight,sf3,sfChangeBit4,sf5,sf6,sf7);
 TSyncFlags91=set of TSyncFlag91;
 TActorState91=class(TObject)
  Gap004:array[0..163]of Byte;Player:TStatePlayer91;Gap0AC:array[0..11]of Byte;
  StateTarget:TVector3;SyncHeight:Single;Properties:TStateProperties91;
  Gap0CC:array[0..171]of Byte;DelayTime:Single;DelayIndex:Integer;
  Gap180:array[0..15]of Byte;SyncFlags:TSyncFlags91;
  procedure ExecuteIndex(Index:Integer);
  procedure DelayState(const Name:AnsiString;Delay:Single);
  procedure SetStateTarget(const Value:TVector3);
  procedure SetSyncPosition(X,Z:Single);
  procedure SetSyncHeight(Value:Single);
 end;
 TGroupState91=class(TObject)
  Gap004:array[0..19]of Byte;Machine:TStateMachine91;
  Gap01C:array[0..391]of Byte;DelayTime:Single;DelayIndex:Integer;
  function Player:TStatePlayer91;
  procedure ExecuteIndex(Index:Integer);
  procedure DelayState(const Name:AnsiString;Delay:Single);
 end;
function EqualStateVector91(const A,B:TVector3):Boolean;
implementation
procedure TStatePlayer91.CancelActor(Actor:TActorState91);begin raise Exception.Create('Native actor delay cancellation');end;
procedure TStatePlayer91.ScheduleActor(Actor:TActorState91;Index:Integer;Delay:Single);begin raise Exception.Create('Native actor delay schedule');end;
procedure TStatePlayer91.CancelGroup(Group:TGroupState91);begin raise Exception.Create('Native group delay cancellation');end;
procedure TStatePlayer91.ScheduleGroup(Group:TGroupState91;Index:Integer;Delay:Single);begin raise Exception.Create('Native group delay schedule');end;
function TStateMachine91.IndexOf(const Name:AnsiString):Integer;begin raise Exception.Create('Native state lookup');end;
procedure TStateMachine91.SetIndex(Index:Integer);begin raise Exception.Create('Native state index update');end;
procedure TStateMachine91.Start;begin raise Exception.Create('Native state execution');end;
function TStateMachine91.Item(Index:Integer):TStateEntry91;begin raise Exception.Create('Native state entry');end;
procedure TActorState91.ExecuteIndex(Index:Integer);begin raise Exception.Create('Native actor state execution');end;
function TGroupState91.Player:TStatePlayer91;begin raise Exception.Create('Native group player');end;
procedure TGroupState91.ExecuteIndex(Index:Integer);begin raise Exception.Create('Native group state execution');end;
function EqualStateVector91(const A,B:TVector3):Boolean;begin raise Exception.Create('Native vector equality');end;
function TStateMachine91.StateName(Index:Integer):AnsiString;
begin
 if(Index>=0)and(Index<Entries.Count)then Result:=Item(Index).Name else Result:='';
end;
procedure TActorState91.DelayState(const Name:AnsiString;Delay:Single);
var Index:Integer;
begin
 if DelayTime>0 then begin
  Index:=DelayIndex;Player.CancelActor(Self);
  Properties.Logic.Machine.SetIndex(Index-1);
  Properties.Logic.Machine.Owner:=Self;
  Properties.Logic.Machine.Start;
 end;
 Index:=Properties.Logic.Machine.IndexOf(Name);
 if Index>=0 then
  if Delay<=0 then ExecuteIndex(Index)else Player.ScheduleActor(Self,Index,Delay);
end;
procedure TGroupState91.DelayState(const Name:AnsiString;Delay:Single);
var Index:Integer;
begin
 if DelayTime>0 then begin Index:=DelayIndex;Player.CancelGroup(Self);ExecuteIndex(Index);end;
 Index:=Machine.IndexOf(Name);
 if Index>=0 then
  if Delay<=0 then ExecuteIndex(Index)else Player.ScheduleGroup(Self,Index,Delay);
end;
procedure TActorState91.SetStateTarget(const Value:TVector3);
begin
 if not EqualStateVector91(StateTarget,Value)then begin SyncFlags:=SyncFlags+[sfPosition,sfChangeBit4];StateTarget:=Value;end;
end;
procedure TActorState91.SetSyncPosition(X,Z:Single);
begin
 if(StateTarget.X<>X)or(StateTarget.Z<>Z)then begin SyncFlags:=SyncFlags+[sfPosition,sfChangeBit4];StateTarget.X:=X;StateTarget.Z:=Z;end;
end;
procedure TActorState91.SetSyncHeight(Value:Single);
begin
 if SyncHeight<>Value then begin SyncFlags:=SyncFlags+[sfHeight,sfChangeBit4];SyncHeight:=Value;end;
end;
end.
