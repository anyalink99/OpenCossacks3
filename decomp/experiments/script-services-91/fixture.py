"""Owned full-image CPU pilot; no PE entry, game, assets or installed state."""
import copy,json,subprocess
import build
loader=build.load('_services91_owned_loader62',build.D/'experiments/scene-profiles-62/mapped_fixture.py')
HEADER=r'''program Services91MappedChecks;
{$APPTYPE CONSOLE}{$IMAGEBASE $10000000}{$R-}{$Q-}{$C-}{$B-}
uses Windows,SysUtils,Classes,ScriptNative80,ScriptGuiNative80,ScriptServices91,GridAlgorithms91;
type PCard=^Cardinal;
 TExtPoint=procedure(Handle:Integer;var X,Y,Z:Single);stdcall;
 TDeferred=procedure(Handle:Integer;var Current,First,Last:Integer);stdcall;
 TActorBool=function(Obj:TGameObjectView):Boolean;
 TActorMachine=function(Obj:TGameObjectView):TStateMachineView;
 TGroupCount=function(Handle:Integer):Integer;stdcall;
 TGridItem=function(Owner:TGridAlgorithms91;Row,Col:Integer):TGameObjectView;
 TGridNearest=function(Owner:TGridAlgorithms91;Row,Col:Integer;RowNearest,ColNearest:Boolean):TGameObjectView;
 TGridInLine=function(Owner:TGridAlgorithms91;Obj:TGameObjectView;Index:Integer):Boolean;
 TGridCell=function(Owner:TGridAlgorithms91;Obj:TGameObjectView):TSmallCell;
 TFogSetter=procedure(Owner:Pointer;Value:Single);
 TStoredPairGetter=function(Owner:Pointer):TMethod;
 TBuffer=record Pre:array[0..15]of Byte;Data:array[0..511]of Byte;Post:array[0..15]of Byte;end;
var Raw:TMemoryStream;Image:Pointer;ImageSize:Cardinal;
 Checks,Calls,BoundaryCalls,I,J,K,N,A,B,C,Expected,Count:Integer;
 BeforeSP,AfterSP,BeforeFS,AfterFS,SeenBX,SeenSI,SeenDI,SeenBP:Cardinal;
 Edited,ResolvePresent,GroupPresent:Boolean;
 ObjBuffer,CtxBuffer,PropsBuffer,StateBuffer,TrackBuffer,LogicBuffer,MachineBuffer,GroupBuffer:TBuffer;
 Obj:TGameObjectView;Ctx:TContextView;Props:TPropertiesView;State:TStateInstanceView;
 Track:TTrackView;Logic:TLogicState91;Machine:TStateMachineView;Group:TGroupView;
 X,Y,Z:Single;Current,First,Last:Integer;
 Modes:array[0..2]of Byte;Ends:array[0..2]of Boolean;CurrentItem:Integer;
 ExtAddress:Pointer;Deferred:TDeferred;HasState:TActorBool;StateMachine:TActorMachine;Endpoints:TGroupCount;
 GridBuffer:TBuffer;GridObjects:array[0..9]of TBuffer;GridCells:array[0..3,0..3]of TGameObjectView;GridRows:array[0..3]of Pointer;
 Grid:TGridAlgorithms91;GridItem:TGridItem;GridNearest:TGridNearest;GridRow,GridCol:TGridInLine;GridCell:TGridCell;
 Saved:array[0..4095]of Byte;SavedAddresses:array[0..4095]of Pointer;SavedCount:Integer;
procedure Check(Value:Boolean);begin Inc(Checks);if not Value then begin WriteLn('Services91 CPU failure ',Checks,' I=',I);Halt(71);end;end;
function OnContext:TContextView;begin Inc(BoundaryCalls);Result:=Ctx;end;
function OnResolve(Owner:TContextView;Handle:Integer):TGameObjectView;
begin Inc(BoundaryCalls);Check(Owner=Ctx);Check(Handle=117);if ResolvePresent then Result:=Obj else Result:=nil;end;
function OnGroup(Owner:TContextView;Handle:Integer):TGroupView;
begin Inc(BoundaryCalls);Check(Owner=Ctx);Check(Handle=117);if GroupPresent then Result:=Group else Result:=nil;end;
function OnCount(Owner:TGroupView):Integer;begin Inc(BoundaryCalls);Check(Owner=Group);Result:=Count;end;
function OnItem(Owner:TGroupView;Index:Integer):TGameObjectView;
begin Inc(BoundaryCalls);Check(Owner=Group);Check((Index>=0)and(Index<Count));CurrentItem:=Index;Result:=Obj;end;
function OnMovement(Owner:TTrackView):Byte;begin Inc(BoundaryCalls);Check(Owner=Track);Result:=Modes[CurrentItem];end;
function OnEnd(Owner:TTrackView):Boolean;begin Inc(BoundaryCalls);Check(Owner=Track);Result:=Ends[CurrentItem];end;
procedure InvokeExt;assembler;
asm
 push ebx
 push esi
 push edi
 push ebp
 mov ebx,$11223344
 mov esi,$22334455
 mov edi,$33445566
 mov ebp,$44556677
 mov BeforeSP,esp
 mov eax,fs:[0]
 mov BeforeFS,eax
 push offset Z
 push offset Y
 push offset X
 push 117
 call dword ptr [ExtAddress]
 mov AfterSP,esp
 mov eax,fs:[0]
 mov AfterFS,eax
 mov SeenBX,ebx
 mov SeenSI,esi
 mov SeenDI,edi
 mov SeenBP,ebp
 pop ebp
 pop edi
 pop esi
 pop ebx
end;
procedure SaveBody(RVA,Size:Cardinal);var Q:Cardinal;begin for Q:=0 to Size-1 do begin Check(SavedCount<Length(Saved));SavedAddresses[SavedCount]:=Pointer(Cardinal(Image)+RVA+Q);Saved[SavedCount]:=PByte(SavedAddresses[SavedCount])^;Inc(SavedCount);end;end;
procedure Guards(var Value:TBuffer);var Q:Integer;begin for Q:=0 to 15 do begin Check(Value.Pre[Q]=$A5);Check(Value.Post[Q]=$A5);end;end;
procedure GuardAll;
begin Guards(ObjBuffer);Guards(CtxBuffer);Guards(PropsBuffer);Guards(StateBuffer);Guards(TrackBuffer);Guards(LogicBuffer);Guards(MachineBuffer);Guards(GroupBuffer);end;
procedure TestGrid;
var R,C,Q,RR,CC,Distance,BestDistance,BestCol:Integer;Value:TGameObjectView;Cached:TSmallCell;
 procedure ClearCache(Obj:TGameObjectView);begin TGridObjectCache91(Obj).CachedCell.Col:=-1;TGridObjectCache91(Obj).CachedCell.Row:=-1;end;
 procedure CheckGuards;var Z:Integer;begin Guards(GridBuffer);for Z:=0 to 9 do Guards(GridObjects[Z]);end;
begin
 FillChar(GridBuffer,SizeOf(GridBuffer),$A5);for Q:=0 to 9 do FillChar(GridObjects[Q],SizeOf(TBuffer),$A5);
 Grid:=TGridAlgorithms91(@GridBuffer.Data[0]);Grid.Cells:=PGridRows(@GridRows[0]);Grid.Rows:=3;Grid.Reserved14:=3;
 for R:=0 to 3 do begin GridRows[R]:=@GridCells[R,0];for C:=0 to 3 do GridCells[R,C]:=nil;end;
 for R:=0 to 2 do for C:=0 to 2 do begin
  Value:=TGameObjectView(@GridObjects[R*3+C].Data[0]);GridCells[R,C]:=Value;TGridObjectCache91(Value).CachedCell.Col:=C;TGridObjectCache91(Value).CachedCell.Row:=R;
 end;
 for R:=0 to 2 do for C:=0 to 2 do begin
  Value:=GridCells[R,C];Check(GridItem(Grid,R,C)=Value);Inc(Calls);
  Cached:=GridCell(Grid,Value);Inc(Calls);Check(Cached.Col=C);Check(Cached.Row=R);
  ClearCache(Value);Cached:=GridCell(Grid,Value);Inc(Calls);Check(Cached.Col=C);Check(Cached.Row=R);Check(TGridObjectCache91(Value).CachedCell.Col=C);Check(TGridObjectCache91(Value).CachedCell.Row=R);
  for Q:=-1 to 3 do begin
   Check(GridRow(Grid,Value,Q)=(Q=R));Inc(Calls);Check(GridCol(Grid,Value,Q)=(Q=C));Inc(Calls);
  end;
  ClearCache(Value);Check(GridRow(Grid,Value,R));Inc(Calls);Check(TGridObjectCache91(Value).CachedCell.Col=C);Check(TGridObjectCache91(Value).CachedCell.Row=R);
  ClearCache(Value);Check(GridCol(Grid,Value,C));Inc(Calls);Check(TGridObjectCache91(Value).CachedCell.Col=C);Check(TGridObjectCache91(Value).CachedCell.Row=R);
  for RR:=0 to 1 do for CC:=0 to 1 do begin Check(GridNearest(Grid,R,C,RR<>0,CC<>0)=Value);Inc(Calls);end;CheckGuards;
 end;
 for R:=-1 to 3 do for C:=-1 to 3 do begin
  Value:=GridItem(Grid,R,C);Inc(Calls);if(R<0)or(R>2)or(C<0)or(C>2)then Check(Value=nil)else Check(Value=GridCells[R,C]);
  RR:=R;if RR<0 then RR:=0 else if RR>2 then RR:=2;CC:=C;if CC<0 then CC:=0 else if CC>2 then CC:=2;
  Check(GridNearest(Grid,R,C,True,True)=GridCells[RR,CC]);Inc(Calls);
  if(R<0)or(R>2)then begin Check(GridNearest(Grid,R,C,False,True)=nil);Inc(Calls);end;
  if(C<0)or(C>2)then begin Check(GridNearest(Grid,R,C,True,False)=nil);Inc(Calls);end;
 end;
 Value:=TGameObjectView(@GridObjects[9].Data[0]);ClearCache(Value);Cached:=GridCell(Grid,Value);Inc(Calls);Check(Cached.Col=-1);Check(Cached.Row=-1);
 for Q:=-1 to 3 do begin Check(not GridRow(Grid,Value,Q));Inc(Calls);Check(not GridCol(Grid,Value,Q));Inc(Calls);end;
 {Every sparse row and column has a target. Undefined native missing-axis candidate reads are deliberately outside this fixture contract.}
 for R:=0 to 2 do for C:=0 to 2 do if((R<>1)and(C<>1))or((R=1)and(C=1))then GridCells[R,C]:=nil;
 for R:=0 to 2 do for C:=0 to 2 do begin
  Value:=GridCells[R,C];
  if Value=nil then begin
   BestCol:=-1;BestDistance:=MaxInt;
   for Q:=0 to 2 do if GridCells[R,Q]<>nil then begin Distance:=Abs(Q-C);if Distance<BestDistance then begin BestDistance:=Distance;BestCol:=Q;end;end;
   Check(BestCol>=0);Value:=GridCells[R,BestCol];
  end;
  Check(GridNearest(Grid,R,C,True,True)=Value);Inc(Calls);CheckGuards;
 end;
 CheckGuards;
end;
procedure TestPropertyStorage;
const Bits:array[0..5]of Cardinal=($00000000,$80000000,$3F800000,$BF800000,$42F70000,$C3E42000);
var Buffer:TBuffer;A,B,Q:Integer;OldValue,NewValue:Single;ExpectedBits,ExpectedCode,ExpectedData:Cardinal;
 Setter:TFogSetter;Getter:TStoredPairGetter;Pair:TMethod;
begin
 {Independent native offsets, owned raw bytes only; no class allocation or VMT use.}
 Setter:=TFogSetter(Cardinal(Image)+$D0BC8);Getter:=TStoredPairGetter(Cardinal(Image)+$17CCB8);
 for A:=0 to 5 do for B:=0 to 5 do begin
  FillChar(Buffer,SizeOf(Buffer),$A5);PCard(Cardinal(@Buffer.Data[0])+$20)^:=Bits[A];
  Move(Bits[A],OldValue,4);Move(Bits[B],NewValue,4);ExpectedBits:=Bits[A];
  if NewValue<>OldValue then ExpectedBits:=Bits[B];
  Setter(@Buffer.Data[0],NewValue);Inc(Calls);
  Check(PCard(Cardinal(@Buffer.Data[0])+$20)^=ExpectedBits);
  for Q:=0 to 511 do if(Q<$20)or(Q>$23)then Check(Buffer.Data[Q]=$A5);
  Guards(Buffer);
 end;
 for A:=0 to 7 do for B:=0 to 7 do begin
  FillChar(Buffer,SizeOf(Buffer),$A5);ExpectedCode:=Cardinal(A)*$01020304;ExpectedData:=Cardinal(B)*$10203040;
  PCard(Cardinal(@Buffer.Data[0])+$60)^:=ExpectedCode;PCard(Cardinal(@Buffer.Data[0])+$64)^:=ExpectedData;
  Pair.Code:=Pointer($DEADBEEF);Pair.Data:=Pointer($BAADF00D);Pair:=Getter(@Buffer.Data[0]);Inc(Calls);
  Check(Cardinal(Pair.Code)=ExpectedCode);Check(Cardinal(Pair.Data)=ExpectedData);
  Check(PCard(Cardinal(@Buffer.Data[0])+$60)^=ExpectedCode);Check(PCard(Cardinal(@Buffer.Data[0])+$64)^=ExpectedData);
  for Q:=0 to 511 do if(Q<$60)or(Q>$67)then Check(Buffer.Data[Q]=$A5);
  Guards(Buffer);
 end;
end;
procedure Test;
begin
 FillChar(ObjBuffer,SizeOf(ObjBuffer),$A5);FillChar(CtxBuffer,SizeOf(CtxBuffer),$A5);
 FillChar(PropsBuffer,SizeOf(PropsBuffer),$A5);FillChar(StateBuffer,SizeOf(StateBuffer),$A5);
 FillChar(TrackBuffer,SizeOf(TrackBuffer),$A5);FillChar(LogicBuffer,SizeOf(LogicBuffer),$A5);
 FillChar(MachineBuffer,SizeOf(MachineBuffer),$A5);FillChar(GroupBuffer,SizeOf(GroupBuffer),$A5);
 Obj:=TGameObjectView(@ObjBuffer.Data[0]);Ctx:=TContextView(@CtxBuffer.Data[0]);Props:=TPropertiesView(@PropsBuffer.Data[0]);
 State:=TStateInstanceView(@StateBuffer.Data[0]);Track:=TTrackView(@TrackBuffer.Data[0]);Logic:=TLogicState91(@LogicBuffer.Data[0]);
 Machine:=TStateMachineView(@MachineBuffer.Data[0]);Group:=TGroupView(@GroupBuffer.Data[0]);
 Obj.Properties:=Props;Obj.Track:=Track;Obj.State:=State;Logic.Machine:=Machine;
 for I:=-128 to 128 do begin
  Track.ExtPoint.X:=I/4;Track.ExtPoint.Y:=(17-I)/8;Track.ExtPoint.Z:=I/16;
  State.DeferredCurrent:=I;State.DeferredStart:=I-3;State.DeferredEnd:=I+5;
  for J:=0 to 1 do begin
   ResolvePresent:=J<>0;X:=-10001;Y:=-10002;Z:=-10003;InvokeExt;Inc(Calls);
   Check(BeforeSP=AfterSP);Check(BeforeFS=AfterFS);Check(SeenBX=$11223344);Check(SeenSI=$22334455);Check(SeenDI=$33445566);Check(SeenBP=$44556677);
   if ResolvePresent then begin if Edited then begin Check(X=Track.ExtPoint.Y);Check(Y=Track.ExtPoint.X);end else begin Check(X=Track.ExtPoint.X);Check(Y=Track.ExtPoint.Y);end;Check(Z=Track.ExtPoint.Z);end
   else begin Check(X=-10001);Check(Y=-10002);Check(Z=-10003);end;
   Current:=-101;First:=-102;Last:=-103;Deferred(117,Current,First,Last);Inc(Calls);
   if ResolvePresent then begin Check(Current=I);Check(First=I-3);Check(Last=I+5);end else begin Check(Current=-1);Check(First=-1);Check(Last=-1);end;
  end;
  for J:=0 to 1 do for K:=0 to 1 do begin
   if J=0 then Props.Logic:=nil else Props.Logic:=TLogicPropertyView(Logic);Logic.Enabled:=K<>0;
   Check(HasState(Obj)=((J<>0)and(K<>0)));Inc(Calls);
   if(J<>0)and(K<>0)then Check(StateMachine(Obj)=Machine)else Check(StateMachine(Obj)=nil);Inc(Calls);
  end;
  GuardAll;
 end;
 for N:=0 to 1 do begin GroupPresent:=N<>0;
  for Count:=0 to 3 do for A:=0 to 2 do for B:=0 to 2 do for C:=0 to 2 do begin
   Modes[0]:=Byte(A);Modes[1]:=Byte(B);Modes[2]:=Byte(C);Ends[0]:=True;Ends[1]:=False;Ends[2]:=True;
   Expected:=0;if GroupPresent then for K:=0 to Count-1 do if(Modes[K]=0)and Ends[K]then Inc(Expected);
   Check(Endpoints(117)=Expected);Inc(Calls);GuardAll;
  end;
 end;
 TestGrid;TestPropertyStorage;
 for N:=0 to SavedCount-1 do Check(PByte(SavedAddresses[N])^=Saved[N]);
end;
begin
 Edited:=ParamStr(2)='1';LoadOwnedImage;
 ExtAddress:=Pointer(Cardinal(Image)+$2506A8);Deferred:=TDeferred(Cardinal(Image)+$25655C);
 HasState:=TActorBool(Cardinal(Image)+$3C330C);StateMachine:=TActorMachine(Cardinal(Image)+$3C32EC);Endpoints:=TGroupCount(Cardinal(Image)+$265620);
 PatchEntry($305944,@OnContext);PatchEntry($306090,@OnResolve);PatchEntry($3060D8,@OnGroup);
 PatchEntry($3B1F4C,@OnCount);PatchEntry($3B1D58,@OnItem);PatchEntry($3D1CF8,@OnMovement);PatchEntry($3D1824,@OnEnd);
 GridItem:=TGridItem(Cardinal(Image)+$3C126C);GridNearest:=TGridNearest(Cardinal(Image)+$3C1290);GridRow:=TGridInLine(Cardinal(Image)+$3C2050);GridCol:=TGridInLine(Cardinal(Image)+$3C20F0);GridCell:=TGridCell(Cardinal(Image)+$3C2190);
 Check(FlushInstructionCache(GetCurrentProcess,Image,ImageSize));
__SAVE_BODIES__
 Test;Check(VirtualFree(Image,0,MEM_RELEASE));Raw.Free;
 WriteLn('{"checks":',Checks,',"installed_calls":',Calls,',"modeled_calls":',BoundaryCalls,',"entry_executed":false,"game_executed":false}');
end.
'''
def program():
 p=loader.PROGRAM;helpers=p[p.index('function U16'):p.index('function OnReadInteger')]
 relocation=p[p.index('procedure RelocateImage'):p.index('procedure LoadOwnedImage')]
 image=p[p.index('procedure LoadOwnedImage'):p.index(' ReaderAddress:=')]+'\nend;\n'
 rows=[q for q in build.read('api.json')if q['va']in {0x6506a8,0x65655c,0x7c330c,0x7c32ec,0x665620,0x7c126c,0x7c1290,0x7c2050,0x7c20f0,0x7c2190,0x4d0bc8,0x57ccb8}];assert len(rows)==12
 proof=build.read('proof.json')if(build.EXP/'proof.json').exists()else json.loads((build.ROOT/'.local/batch91/draft-proof.json').read_bytes())
 sizes={q['va']:q['size']for q in proof['functions']}
 save='\n'.join('SaveBody($%X,%d);'%(q['va']-0x400000,sizes[q['va']])for q in rows)
 return HEADER.replace('function OnContext',helpers+relocation+image+'function OnContext',1).replace('__SAVE_BODIES__',save)
def run(project,cfg,images):
 directory=project/build.UNIT;(directory/'Services91MappedChecks.dpr').write_bytes(program().encode())
 settings=copy.deepcopy(cfg);settings.update(entry_point='Services91MappedChecks.dpr',output_image='Services91MappedChecks.exe')
 build.base.carrier_compile.compile_carrier(project,settings);results=[]
 for path,flag in images:
  result=subprocess.run([str(directory/'build/Services91MappedChecks.exe'),str(path),flag],cwd=directory,capture_output=True,text=True,timeout=30)
  assert result.returncode==0,(result.stdout,result.stderr);results.append(json.loads(result.stdout))
 return dict(images=results,installed_bodies_exercised=12,installed_entry_patches=0,modeled_native_entries=[0x705944,0x706090,0x7060d8,0x7b1f4c,0x7b1d58,0x7d1cf8,0x7d1824],
  scope='Twelve actual bodies from each full EXE. Ten state/vector/group-reader/grid bodies cover nil/valid handles, nil/disabled/enabled logic, signed coordinate/frame values, empty/mixed group lists, guards, ExtPoint stdcall stack/FS/nonvolatile registers and unchanged selected code. Seven explicit context/list/movement models. Grid checks execute original mapped native packed-cell construction and fallback search without patching either service; dense/sparse tables, cache validation/repair, absent object, bounds and native nearest-axis tie behavior. Missing-axis uninitialized native candidate behavior is excluded. Two additional actual bodies use no models: FogStart Single setter tests36 finite/signed-zero pairs and preserves all nonfield bytes; viewer method-pair getter tests64 Code/Data pairs including null components, preserving storage/guards and never invoking callbacks. Offsets20/60/64 are independent native constants, not recovered-class field expressions. Raw fixture buffers model fields, not engine allocations. No PE entry, VM, game, real engine ownership, GUI, constructor execution, natural frames or exception unwinding.')
