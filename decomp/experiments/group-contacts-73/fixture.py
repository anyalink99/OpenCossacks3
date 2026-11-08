"""Independent finite oracle over owned stable contact buffers."""
import copy,json,subprocess
from pathlib import Path
EXP=Path(__file__).resolve().parent;UNIT='pascal-group-contacts-73'
BINDINGS=[]
for side,s in [('Enemy',0),('Friend',1)]:
    for a,m,k in [('Counts','Count','TCount'),('Handles','Handle','THandle'),('Distances','Distance','TDistance'),('Quarters','Quarter','TQuarter'),('OtherQuarters','OtherQuarter','TQuarter'),('MinDistances','Distance','TMinDistance'),('MinHandles','Handle','TMinHandle')]:
        BINDINGS.append((a,s,'GroupContacts73.TGroupView.'+(('Min'+side+m)if a.startswith('Min')else side+m),k))
    for a,m,k in [('CountByQuarterFns','Count'+('Enemies'if s==0 else'Friends')+'InQuarter','TQuery'),('NearestByQuarterFns','Nearest'+side+'InQuarter','TQuery'),('NearestFns','Nearest'+side,'TNearest'),('ExistsFns','Exists'+side,'TExists'),('ExistsByQuarterFns','Exists'+side+'InQuarter','TExistsQuarter')]:
        BINDINGS.append((a,s,'GroupContacts73.'+m,k))
def program(bindings=None):
    if bindings is None:bindings='\n'.join(f'{a}[{s}]:={k}(@{v.split(".",1)[1]});'for a,s,v,k in BINDINGS)
    return HEADER+'\nbegin\n Edited:=False;\n'+bindings+BODY
HEADER='''program ContactChecks;
{$APPTYPE CONSOLE}{$Q-}
uses SysUtils,GroupContacts73;
type TContact=packed record Handle:Pointer;Distance:Single;MyQuarter,OtherQuarter:Cardinal;end;
 TCount=function(G:TGroupView):Integer;THandle=function(G:TGroupView;Index:Integer):Pointer;
 TDistance=function(G:TGroupView;Index:Integer):Single;TQuarter=function(G:TGroupView;Index:Integer):Byte;
 TMinDistance=function(G:TGroupView):Single;TMinHandle=function(G:TGroupView):Pointer;
 TQuery=function(G:TGroupView;Quarter:Byte;MaxDistance:Single):Integer;
 TNearest=function(G:TGroupView;MaxDistance:Single):Integer;
 TExists=function(G:TGroupView;MaxDistance:Single):Boolean;
 TExistsQuarter=function(G:TGroupView;Quarter:Byte;MaxDistance:Single):Boolean;
var G:TGroupView;Owner:array[-16..447]of Byte;Buffers:array[0..1]of TContactBufferView;
 Contacts,Before:array[0..1,0..7]of TContact;
 Counts:array[0..1]of TCount;Handles:array[0..1]of THandle;Distances:array[0..1]of TDistance;
 Quarters,OtherQuarters:array[0..1]of TQuarter;MinDistances:array[0..1]of TMinDistance;MinHandles:array[0..1]of TMinHandle;
 CountByQuarterFns,NearestByQuarterFns:array[0..1]of TQuery;NearestFns:array[0..1]of TNearest;
 ExistsFns:array[0..1]of TExists;ExistsByQuarterFns:array[0..1]of TExistsQuarter;
 Checks,I,J,K,L,N,Q,S,C,NC,ExpectedCount,ExpectedIndex,ExpectedAnyIndex:Integer;
 Best,BestAny,MaxDistance,Expected:Single;ExpectedHandle:Pointer;Edited,Any:Boolean;
procedure Check(B:Boolean);begin Inc(Checks);if not B then raise Exception.Create('contact check '+IntToStr(Checks));end;
'''
BODY='''
 Check(SizeOf(Pointer)=4);Check(SizeOf(TContactLane)=4);Check(SizeOf(TContact)=16);Check(SizeOf(Buffers[0])=16);Check(TGroupView.InstanceSize=296);
 Check(Cardinal(@Buffers[0].Data)-Cardinal(@Buffers[0])=8);Check(Cardinal(@Buffers[0].LaneCount)-Cardinal(@Buffers[0])=12);
 FillChar(Owner,SizeOf(Owner),$A5);G:=TGroupView(@Owner[0]);FillChar(Buffers,SizeOf(Buffers),0);G.Enemies:=@Buffers[0];G.Friends:=@Buffers[1];
 for S:=0 to 1 do begin Buffers[S].Data:=PContactLanes(@Contacts[S,0]);Buffers[S].Reserved004:=$41424344;end;
 for N:=0 to 8 do for Q:=0 to 7 do for J:=0 to 5 do begin
 for S:=0 to 1 do begin NC:=(N+S*3)mod 9;Buffers[S].LaneCount:=NC*4;
 for I:=0 to 7 do begin Contacts[S,I].Handle:=Pointer(S*100+I+1);Contacts[S,I].Distance:=((I*3+J+S*2)mod 9)-2;Contacts[S,I].MyQuarter:=Cardinal((I+J+S)mod 4)or $A5A50000;Contacts[S,I].OtherQuarter:=Cardinal((I+2*J+S+1)mod 4)or $5A5A0000;end;end;
 Move(Contacts,Before,SizeOf(Contacts));
 for S:=0 to 1 do begin NC:=(N+S*3)mod 9;Check(Counts[S](G)=NC);
 for I:=0 to 9 do begin
 if I<NC then begin Expected:=Contacts[S,I].Distance;ExpectedHandle:=Contacts[S,I].Handle;Check(Quarters[S](G,I)=Byte(Contacts[S,I].MyQuarter));Check(OtherQuarters[S](G,I)=Byte(Contacts[S,I].OtherQuarter));end
 else begin Expected:=3.4e38;if Edited and(S=1)then Expected:=3.3e38;ExpectedHandle:=nil;Check(Quarters[S](G,I)=0);Check(OtherQuarters[S](G,I)=0);end;
 Check(Distances[S](G,I)=Expected);Check(Handles[S](G,I)=ExpectedHandle);end;
 for C:=0 to 9 do begin G.MinEnemyIndex:=C;G.MinFriendIndex:=C;
 if C<NC then begin Expected:=Contacts[S,C].Distance;ExpectedHandle:=Contacts[S,C].Handle;end else begin Expected:=3.4e38;ExpectedHandle:=nil;end;
 Check(MinDistances[S](G)=Expected);Check(MinHandles[S](G)=ExpectedHandle);end;
 for K:=0 to 5 do begin MaxDistance:=K-2;ExpectedCount:=0;ExpectedIndex:=-1;ExpectedAnyIndex:=-1;Best:=3.4e38;BestAny:=3.4e38;Any:=False;
 for I:=0 to NC-1 do if Contacts[S,I].Distance<=MaxDistance then begin Any:=True;
 if Contacts[S,I].Distance<BestAny then begin ExpectedAnyIndex:=I;BestAny:=Contacts[S,I].Distance;end;
 if Byte(Contacts[S,I].MyQuarter)=Q then begin Inc(ExpectedCount);if Contacts[S,I].Distance<Best then begin ExpectedIndex:=I;Best:=Contacts[S,I].Distance;end;end;end;
 Check(CountByQuarterFns[S](G,Q,MaxDistance)=ExpectedCount);Check(NearestByQuarterFns[S](G,Q,MaxDistance)=ExpectedIndex);
 Check(NearestFns[S](G,MaxDistance)=ExpectedAnyIndex);Check(ExistsFns[S](G,MaxDistance)=Any);Check(ExistsByQuarterFns[S](G,Q,MaxDistance)=(ExpectedCount>0));end;end;
 for S:=0 to 1 do begin
 Check(Buffers[S].NativeVMT=nil);Check(Buffers[S].Reserved004=$41424344);Check(Buffers[S].Data=PContactLanes(@Contacts[S,0]));Check(Buffers[S].LaneCount=((N+S*3)mod 9)*4);
 for I:=0 to 7 do begin Check(Contacts[S,I].Handle=Before[S,I].Handle);Check(Contacts[S,I].Distance=Before[S,I].Distance);Check(Contacts[S,I].MyQuarter=Before[S,I].MyQuarter);Check(Contacts[S,I].OtherQuarter=Before[S,I].OtherQuarter);end;end;
 for L:=-16 to 447 do if(L<280)or(L>295)then Check(Owner[L]=$A5);
 end;
 WriteLn('{"checks":',Checks,',"source_functions":23,"reused_functions":1}');
end.
'''
def run(project,cfg,compiler):
    folder=project/UNIT;(folder/'ContactChecks.dpr').write_bytes(program().encode());settings=copy.deepcopy(cfg);settings.update(entry_point='ContactChecks.dpr',output_image='ContactChecks.exe');compiler(project,settings)
    value=subprocess.run([str(folder/'build/ContactChecks.exe')],cwd=folder,capture_output=True,text=True,timeout=30);assert value.returncode==0,(value.stdout,value.stderr)
    return dict(json.loads(value.stdout),scope='Owned stable buffers, both sides, 23 new functions and one zero-credit alias; finite distances, upper bounds, cached indices, ties, thresholds, byte quarters and no buffer writes. Invalid pointers, negative indices, producers, lifetime and nonfinite inputs excluded.')
