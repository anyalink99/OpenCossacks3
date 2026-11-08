"""Actual producer source with explicitly modeled native service boundaries."""
import copy,json,subprocess
from pathlib import Path
EXP=Path(__file__).resolve().parent;UNIT='pascal-group-producer-74'
HEADER='''program ProducerChecks;
{$APPTYPE CONSOLE}{$Q-}
uses SysUtils,GroupProducer74;
type TLanes=array[0..63]of Cardinal;PLanes=^TLanes;
 TProducer=procedure(G:TGroupView;Limit:Single);
var Owner:array[-16..447]of Byte;BeforeOwner:array[-16..447]of Byte;Targets:array[0..5,0..447]of Byte;Players:array[0..1,0..63]of Byte;
 ListMarkers:array[0..1]of Integer;BufferBytes:array[0..1,-16..31]of Byte;Rows:array[0..1]of TLanes;ExpectedLanes,BeforeLanes:TLanes;
 G:TGroupView;Buffer:TBufferView;Buffers:array[0..1]of TBufferView;PlayerViews:array[0..1]of TPlayerView;
 Clock:TClockView;ClockPointer:PClockView;ProducerFns:array[0..1]of TProducer;
 Counts:array[0..1]of Integer;Units:array[0..5]of Integer;Distances:array[0..5]of Single;
 Context:String;Mode,Visit,Visits:Integer;Checks,Calls,Clears,PlayerCount,Pattern,I,J,K,N,S,T,ExpectedSize,ExpectedMin,BeforeCalls,L:Integer;
 Limit,Best:Single;Bits:TDistanceLane;Edited:Boolean;Tick:Integer;
procedure Check(B:Boolean);begin Inc(Checks);if not B then raise Exception.Create('producer check '+IntToStr(Checks)+' '+Context);end;
function TargetIndex(Value:TGroupView):Integer;
var A:Integer;begin Result:=-1;for A:=0 to 5 do if Value=TGroupView(@Targets[A,0])then Result:=A;Check(Result>=0);end;
function PlayerIndex(Value:TPlayerView):Integer;
begin if Value=PlayerViews[0]then Result:=0 else begin Check(Value=PlayerViews[1]);Result:=1;end;end;
procedure OnClear(Value:TBufferView);
begin Inc(Calls);Inc(Clears);Check(Value=Buffer);FillChar(Rows[Mode],SizeOf(Rows[Mode]),$CD);Value.LaneCount:=0;end;
procedure OnAdd(Value:TBufferView;Lane:Pointer);
begin Inc(Calls);Check(Value=Buffer);Check(Value.LaneCount<64);Rows[Mode][Value.LaneCount]:=Cardinal(Lane);Inc(Value.LaneCount);end;
function OnListCount(Value:TGroupListView):Integer;
begin Inc(Calls);if Value=TGroupListView(@ListMarkers[0])then Result:=Counts[0]else begin Check(Value=TGroupListView(@ListMarkers[1]));Result:=Counts[1];end;end;
function OnListItem(Value:TGroupListView;Index:Integer):TGroupView;
var A:Integer;
begin Inc(Calls);if Value=TGroupListView(@ListMarkers[0])then A:=0 else begin Check(Value=TGroupListView(@ListMarkers[1]));A:=1;end;Check((Index>=0)and(Index<Counts[A]));if(Mode=1)and(A=0)and(Index=0)and((Pattern and 1)<>0)then Result:=G else Result:=TGroupView(@Targets[A*3+Index,0]);end;
function OnEnemyCount(Value:TPlayerView):Integer;
begin Inc(Calls);Check(Value=PlayerViews[0]);Result:=PlayerCount;end;
function OnEnemyPlayer(Value:TPlayerView;Index:Integer):TPlayerView;
begin Inc(Calls);Check(Value=PlayerViews[0]);Check((Index>=0)and(Index<PlayerCount));Result:=PlayerViews[Index];end;
function OnPlayer(Value:TGroupView):TPlayerView;
begin Inc(Calls);Check(Value=G);Result:=PlayerViews[0];end;
function OnUnitCount(Value:TGroupView):Integer;
begin Inc(Calls);if Value=G then Result:=1 else Result:=Units[TargetIndex(Value)];end;
function OnDistance(Value,Other:TGroupView):Single;
begin Inc(Calls);Check(Value=G);Result:=Distances[TargetIndex(Other)];end;
function OnQuarter(Value,Other:TGroupView;Scale:Single):Byte;
begin Inc(Calls);Check(Scale=G.QuarterParameter);if Value=G then Result:=(TargetIndex(Other)+Pattern)mod 4 else begin Check(Other=G);Result:=3-((TargetIndex(Value)+Pattern)mod 4);end;end;
procedure Configure;
begin
 BoundaryServices.Clear:=OnClear;BoundaryServices.Add:=OnAdd;BoundaryServices.ListCount:=OnListCount;BoundaryServices.ListItem:=OnListItem;
 BoundaryServices.FriendPlayerCount:=OnEnemyCount;BoundaryServices.FriendPlayer:=OnEnemyPlayer;
 BoundaryServices.EnemyPlayerCount:=OnEnemyCount;BoundaryServices.EnemyPlayer:=OnEnemyPlayer;BoundaryServices.Player:=OnPlayer;
 BoundaryServices.UnitCount:=OnUnitCount;BoundaryServices.Distance:=OnDistance;BoundaryServices.Quarter:=OnQuarter;
end;
'''
BODY='''
 Check(SizeOf(TDistanceLane)=4);Check(TGroupView.InstanceSize=324);Check(TBufferView.InstanceSize=16);Check(TPlayerView.InstanceSize=52);
 FillChar(Owner,SizeOf(Owner),$A5);G:=TGroupView(@Owner[0]);G.Active:=True;FillChar(BufferBytes,SizeOf(BufferBytes),$A5);
 for S:=0 to 1 do begin Buffers[S]:=TBufferView(@BufferBytes[S,0]);PPointer(Buffers[S])^:=Pointer(TBufferView);Buffers[S].Data:=@Rows[S];end;
 G.Enemies:=Buffers[0];G.Friends:=Buffers[1];
 for S:=0 to 1 do begin PlayerViews[S]:=TPlayerView(@Players[S,0]);PlayerViews[S].Groups:=TGroupListView(@ListMarkers[S]);end;
 ClockPointer:=@Clock;ClockCell:=@ClockPointer;Configure;Tick:=0;
 for Mode:=0 to 1 do for N:=0 to 3 do for Pattern:=0 to 5 do for K:=0 to 4 do begin
 Context:='mode='+IntToStr(Mode)+' N='+IntToStr(N)+' pattern='+IntToStr(Pattern)+' K='+IntToStr(K);
 Buffer:=Buffers[Mode];FillChar(Rows[1-Mode],SizeOf(Rows[1-Mode]),$AB);Buffers[1-Mode].LaneCount:=7;
 Inc(Tick);Clock.Time:=Tick;G.EnemyStamp:=-1;G.FriendStamp:=-1;G.QuarterParameter:=2.25;G.MinEnemyIndex:=77;G.MinFriendIndex:=88;
 PlayerCount:=N mod 3;Counts[0]:=(N+Pattern)mod 4;Counts[1]:=(N+Pattern+1)mod 4;
 for I:=0 to 5 do begin TGroupView(@Targets[I,0]).Active:=((I+Pattern)mod 3)<>0;Units[I]:=((I+Pattern)mod 3)-1;Distances[I]:=(I+2*Pattern)mod 5;end;
 Limit:=K;ExpectedSize:=0;if Mode=0 then ExpectedMin:=77 else ExpectedMin:=88;Best:=3.4e38;FillChar(ExpectedLanes,SizeOf(ExpectedLanes),$CD);
 Visits:=PlayerCount;if Mode=1 then Inc(Visits);
 for Visit:=0 to Visits-1 do begin if Mode=0 then S:=Visit else if Visit=0 then S:=0 else S:=Visit-1;
 for I:=0 to Counts[S]-1 do begin T:=S*3+I;
 if not((Mode=1)and(S=0)and(I=0)and((Pattern and 1)<>0))then
 if(Units[T]>0)and TGroupView(@Targets[T,0]).Active then
 if(((Mode=1)or not Edited)and(Distances[T]<=Limit))or((Mode=0)and Edited and(Distances[T]<Limit))then begin
 ExpectedLanes[ExpectedSize]:=Cardinal(@Targets[T,0]);Bits.Value:=Distances[T];ExpectedLanes[ExpectedSize+1]:=Cardinal(Bits.Bits);
 ExpectedLanes[ExpectedSize+2]:=(T+Pattern)mod 4;ExpectedLanes[ExpectedSize+3]:=3-((T+Pattern)mod 4);
 if Distances[T]<Best then begin ExpectedMin:=ExpectedSize div 4;Best:=Distances[T];end;Inc(ExpectedSize,4);end;end;end;
 Move(Owner,BeforeOwner,SizeOf(Owner));ProducerFns[Mode](G,Limit);
 Context:='stamp';if Mode=0 then begin Check(G.EnemyStamp=Clock.Time);Check(G.MinEnemyIndex=ExpectedMin);Check(G.FriendStamp=-1);Check(G.MinFriendIndex=88);end
 else begin Check(G.FriendStamp=Clock.Time);Check(G.MinFriendIndex=ExpectedMin);Check(G.EnemyStamp=-1);Check(G.MinEnemyIndex=77);end;
 Context:='size actual='+IntToStr(Buffer.LaneCount)+' expected='+IntToStr(ExpectedSize);Check(Buffer.LaneCount=ExpectedSize);
 for I:=0 to 63 do begin Context:='lane '+IntToStr(I);Check(Rows[Mode][I]=ExpectedLanes[I]);Check(Rows[1-Mode][I]=$ABABABAB);end;
 Check(Buffer.Data=@Rows[Mode]);Check(Buffers[1-Mode].LaneCount=7);
 BeforeCalls:=Calls;Move(Rows[Mode],BeforeLanes,SizeOf(BeforeLanes));ProducerFns[Mode](G,Limit+100);Check(Calls=BeforeCalls);Check(Buffer.LaneCount=ExpectedSize);
 for I:=0 to 63 do Check(Rows[Mode][I]=BeforeLanes[I]);
 for L:=-16 to 447 do if not(((L>=288+Mode*4)and(L<292+Mode*4))or((L>=296+Mode*8)and(L<304+Mode*8)))then Check(Owner[L]=BeforeOwner[L]);
 for S:=0 to 1 do begin Check(Buffers[S].Data=@Rows[S]);Check(Buffers[S].Reserved004=Integer($A5A5A5A5));for L:=-16 to -1 do Check(BufferBytes[S,L]=$A5);for L:=16 to 31 do Check(BufferBytes[S,L]=$A5);end;
 end;
 Context:='clear calls '+IntToStr(Clears);Check(Clears=240);
 WriteLn('{"checks":',Checks,',"scenarios":240,"new_functions":3,"native_service_models":12}');
end.
'''

def program():return HEADER+'\nbegin\n Edited:=False;ProducerFns[0]:=TProducer(@TGroupView.RebuildEnemies);ProducerFns[1]:=TProducer(@TGroupView.RebuildFriends);\n'+BODY
def run(project,cfg,compiler):
    folder=project/UNIT;(folder/'ProducerChecks.dpr').write_bytes(program().encode());settings=copy.deepcopy(cfg);settings.update(entry_point='ProducerChecks.dpr',output_image='ProducerChecks.exe');compiler(project,settings)
    r=subprocess.run([str(folder/'build/ProducerChecks.exe')],cwd=folder,capture_output=True,text=True,timeout=30);assert r.returncode==0,(r.stdout,r.stderr)
    return dict(json.loads(r.stdout),scope='Actual enemy/friend producers and nested body on owned buffers with twelve explicit service models. Empty/filtered/full lists, inclusive limits, lane values, stable ordering, cached minima and timestamp cache skip. Native geometry/player discovery/collection allocation and game not executed.')
