program LifetimeChecks;
{$APPTYPE CONSOLE}
uses SysUtils,C3PoolCollision,C3PoolLifetime;
const ExpectedAbsentSuspended=True;
type
 TTestWorker=class(TWorker) destructor Destroy;override;end;
 TTestTopology=class(TTopology) destructor Destroy;override;end;
var Checks,Calls,Live,WorkerFrees,TopologyFrees:Integer;
 Events:AnsiString;FailStop,FailSubmit:Boolean;Expected:TSubmission;
procedure Check(Value:Boolean;const MessageText:AnsiString);
begin Inc(Checks);if not Value then raise Exception.Create(MessageText);end;
procedure Event(const Value:AnsiString);begin Events:=Events+Value+';';end;
destructor TTestWorker.Destroy;begin Inc(WorkerFrees);Event('worker-free');inherited Destroy;end;
destructor TTestTopology.Destroy;begin Inc(TopologyFrees);Event('topology-free');inherited Destroy;end;
function RefCount(const S:AnsiString):Integer;
begin if Pointer(S)=nil then Result:=0 else Result:=PInteger(Integer(Pointer(S))-8)^;end;
function Hook(Op:TBoundary;Instance:Pointer;Data:Pointer):Integer;
var R:PSubmission;W:TWorker;
begin
 Inc(Calls);Result:=0;W:=TWorker(Instance);
 case Op of
 lbSuspend:begin Check(not W.Suspended,'suspend input');W.Suspended:=True;Event('suspend');end;
 lbResume:begin Check(W.Suspended,'resume input');W.Suspended:=False;Event('resume');end;
 lbStop:begin Event('stop');if FailStop then raise Exception.Create('owned stop failure');end;
 lbSync:Event('sync');
 lbCount:begin Event('count');Result:=37;end;
 lbCancel:begin Check(Data=Expected.Actor,'cancel actor actor');Event('cancel actor');end;
 lbSubmit:begin
  R:=Data;Check(R^.Actor=Expected.Actor,'request actor');
  Check(CompareMem(@R^.Target,@Expected.Target,SizeOf(TVector)),'target const vector');
  Check(CompareMem(@R^.Origin,@Expected.Origin,SizeOf(TVector)),'origin const vector');
  Check(R^.Flag1=Expected.Flag1,'flag1');Check(R^.Flag2=Expected.Flag2,'flag2');
  Check((R^.A=Expected.A)and(R^.B=Expected.B)and(R^.C=Expected.C),'integer arguments');
  Check(R^.Name=Expected.Name,'managed name');Event('submit');
  if FailSubmit then raise Exception.Create('owned submit failure');
 end;
 lbFreeNodes:begin Event('nodes-free');TNodeSet(Instance).Free;end;
 end;
end;
function Collections(Op:TService;Instance:Pointer;A,B:Integer;Data:Pointer):Integer;
begin
 Result:=0;
 case Op of
 psListCreate,psNewVector,psNewSingle,psNewInteger,psNewMask,psNewCollision,psNewNodes:Inc(Live);
 psFreeList:begin Dec(Live);Event('list-free');end;
 psFreeVector:begin Dec(Live);Event('vector-free');end;
 psFreeMask:begin Dec(Live);Event('mask-free');end;
 psFreeCollision:begin Dec(Live);Event('context-free');end;
 else raise Exception.Create('Unexpected collection model');
 end;
end;
procedure NilWorker;
var P:TPool;V:TVector;Before:Integer;S:AnsiString;
begin
 P:=TPool.Create;FillChar(V,SizeOf(V),0);Before:=Calls;
 P.DisposeWorker;P.SuspendWorker;P.ResumeWorker;P.StopAndWait;P.SynchronizeRequests;
 Check(P.IsSuspended=ExpectedAbsentSuspended,'absent worker suspended policy');Check(P.QueueCount=0,'absent queue');
 P.SetOption58(9);P.SetOption5C(True);P.SetOption5D(6);P.SetOption5E(6);P.SetOption5F(6);P.SetOption60(9);P.SetOption64(9);P.CancelActor(P);
 S:=StringOfChar('x',23);Check(RefCount(S)=1,'unique string before nil submit');
 P.Submit(P,V,V,True,1,2,3,S,True);Check(RefCount(S)=1,'nil submit name released');
 Check(Calls=Before,'nil worker no service calls');P.FreeInstance;
end;
procedure WorkerMethods;
var P:TPool;W:TTestWorker;I,Before:Integer;S:AnsiString;Raised:Boolean;
begin
 P:=TPool.Create;W:=TTestWorker.Create;P.Thread:=W;
 Check(Integer(@P.Thread)-Integer(P)=$58,'pool thread offset');Check(P.InstanceSize=108,'full pool size');
 Check(Integer(@W.Suspended)-Integer(W)=$0E,'suspended offset');
 Check(Integer(@W.Option58)-Integer(W)=$58,'option58 offset');Check(Integer(@W.Option68)-Integer(W)=$68,'borrowed prefix end');
 Events:='';P.ResumeWorker;Check(Events='','already running');
 P.SuspendWorker;P.SuspendWorker;Check(W.Suspended,'suspended');P.ResumeWorker;P.ResumeWorker;
 Check(Events='suspend;resume;','guarded suspend resume');
 for I:=0 to 1 do begin
  P.SetOption58(-123+I);P.SetOption5C(I<>0);P.SetOption5D(I*3);P.SetOption5E(I*6);P.SetOption5F(6-I);P.SetOption60($123456+I);P.SetOption64(-789+I);
  Check(W.Option58=-123+I,'option58 value');Check(W.Option5C=(I<>0),'option5C');Check(W.Option5D=I*3,'option5D');Check(W.Option5E=I*6,'option5E');Check(W.Option5F=6-I,'option5F');Check(W.Option60=$123456+I,'option60');Check(W.Option64=-789+I,'option64');
 end;
 Expected.Actor:=Pointer($1234);P.CancelActor(Expected.Actor);Check(P.QueueCount=37,'queue count result');P.SynchronizeRequests;
 Expected.Target.X:=1.25;Expected.Target.Y:=-2.5;Expected.Target.Z:=3.75;
 Expected.Origin.X:=-9;Expected.Origin.Y:=8;Expected.Origin.Z:=-7;
 Expected.A:=-1;Expected.B:=$12345678;Expected.C:=-98765;Expected.Flag1:=True;Expected.Flag2:=False;
 Expected.Name:='';S:=StringOfChar('q',41);Expected.Name:=S;
 Before:=RefCount(S);P.Submit(Expected.Actor,Expected.Target,Expected.Origin,Expected.Flag1,Expected.A,Expected.B,Expected.C,S,Expected.Flag2);
 Check(RefCount(S)=Before,'submit string reference balanced');
 FailSubmit:=True;Raised:=False;
 try P.Submit(Expected.Actor,Expected.Target,Expected.Origin,Expected.Flag1,Expected.A,Expected.B,Expected.C,S,Expected.Flag2);except on E:Exception do Raised:=E.Message='owned submit failure';end;
 FailSubmit:=False;Check(Raised,'submit exception forwarded');Check(RefCount(S)=Before,'exception string reference balanced');Expected.Name:='';
 Events:='';FailStop:=True;Raised:=False;Before:=WorkerFrees;
 try P.DisposeWorker;except on E:Exception do Raised:=E.Message='owned stop failure';end;
 Check(Raised,'stop exception forwarded');Check(P.Thread=W,'failed stop retains worker');Check(WorkerFrees=Before,'failed stop no free');
 FailStop:=False;Events:='';P.DisposeWorker;Check(P.Thread=nil,'dispose clears pointer');Check(Events='stop;worker-free;','stop before release');
 Before:=Calls;P.DisposeWorker;Check(Calls=Before,'repeat dispose harmless');P.FreeInstance;
end;
procedure Destruction(H,W:Integer;WorkerPresent:Boolean);
var P:TPool;I,J,Before,OldTopology:Integer;Mask:TMask;Held:TLevels;
begin
 P:=TPool.Create;P.Width:=W;P.Height:=H;SetLength(P.Cells,H,W);SetLength(P.Paths,H+1,W+1);SetLength(P.Blocks,H,W);
 for I:=0 to H-1 do for J:=0 to W-1 do P.Cells[I,J]:=TCell.Create;
 P.V24:=TVectorList.Create;P.V28:=TVectorList.Create;P.V2C:=TVectorList.Create;P.V30:=TVectorList.Create;P.V34:=TVectorList.Create;P.V38:=TVectorList.Create;P.V3C:=TVectorList.Create;
 P.Singles:=TSingleList.Create;P.Integers:=TIntegerList.Create;P.V48:=TVectorList.Create;P.V4C:=TVectorList.Create;
 P.Context:=TCollision.Create;Mask:=TMask.Create(1,1);P.Context.Mask:=Mask;P.Nodes:=TNodeSet.Create;P.Topology:=TTestTopology.Create;
 SetLength(P.Profiles,2);SetLength(P.Profiles[0].Levels,1,2,3);P.Profiles[0].Levels[0,1,2]:=912;Held:=P.Profiles[0].Levels;
 if WorkerPresent then P.Thread:=TTestWorker.Create;
 Before:=WorkerFrees;OldTopology:=TopologyFrees;Events:='';P.Free;
 Check(Live=0,'all owned collection models released');Check(TopologyFrees=OldTopology+1,'topology released');
 Check(WorkerFrees=Before+Ord(WorkerPresent),'worker released iff present');
 if WorkerPresent then Check(Pos('stop;worker-free;',Events)=1,'worker stops before cells');
 Check(Pos('context-free;mask-free;nodes-free;list-free;topology-free;',Events)>0,'context mask nodes topology order');
 Check(Held[0,1,2]=912,'shared managed profile remains valid');Check(PInteger(Integer(Pointer(Held))-8)^=1,'pool profile reference finalized');Held:=nil;
end;
begin
 LifetimeModels:=True;LifetimeHook:=Hook;PoolModels:=True;PoolHook:=Collections;
 NilWorker;WorkerMethods;
 Destruction(0,0,False);Destruction(0,3,True);Destruction(2,0,False);Destruction(2,3,True);
 Check(Live=0,'final model allocation balance');
 Writeln('checks ',Checks,' model_calls ',Calls,' live ',Live);
end.
