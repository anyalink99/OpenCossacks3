program WorkerChecks;
{$APPTYPE CONSOLE}
uses SysUtils,C3PoolCollision,C3PoolWorker;
const ExpectedUrgentHead=True;Capacity=16;NormalRequestFlag=False;UrgentRequestFlag=True;
type PCallback=^TCallback;
var Checks,Calls,Cases,SetCalls:Integer;Priority:TPriority;
 Events:AnsiString;RecordEvents,FailAdd,FailPriority,FailSync:Boolean;FailedRequest:TRequest;
procedure Check(Value:Boolean;const MessageText:AnsiString);
begin Inc(Checks);if not Value then raise Exception.Create(MessageText);end;
procedure Event(const Value:AnsiString);begin if RecordEvents then Events:=Events+Value+';';end;
function RefCount(const S:AnsiString):Integer;
begin if Pointer(S)=nil then Result:=0 else Result:=PInteger(Integer(Pointer(S))-8)^;end;
function Model(Op:TService;Instance:Pointer;A:Integer;Data:Pointer):Integer;
var L:TRequestList;W:TWorker;I:Integer;Callback:TCallback;
begin
 Inc(Calls);Result:=0;L:=TRequestList(Instance);W:=TWorker(Instance);
 case Op of
 wsClear:begin Event('clear');for I:=0 to L.Count-1 do begin L.Items^[I].Free;L.Items^[I]:=nil;end;L.Count:=0;end;
 wsAdd:begin
  Event('add');if FailAdd then begin FailedRequest:=TRequest(Data);raise Exception.Create('owned add failure');end;
  Check(L.Count<Capacity,'fixture queue capacity');Result:=L.Count;L.Items^[L.Count]:=TRequest(Data);Inc(L.Count);
 end;
 wsDelete:begin Event('delete');Check((A>=0)and(A<L.Count),'delete index');for I:=A to L.Count-2 do L.Items^[I]:=L.Items^[I+1];Dec(L.Count);L.Items^[L.Count]:=nil;end;
 wsSuspend:begin Event('suspend');W.Suspended:=True;end;
 wsResume:begin Event('resume');W.Suspended:=False;end;
 wsTerminate:begin Event('terminate');W.Terminated:=True;end;
 wsWait:begin Event('wait');Result:=19;end;
 wsSynchronize:begin Event('sync');if FailSync then raise Exception.Create('owned synchronize failure');Callback:=PCallback(Data)^;Callback;Event('synced');end;
 wsGetPriority:begin Event('get-priority');if FailPriority then raise Exception.Create('owned priority failure');Result:=Ord(Priority);end;
 wsSetPriority:begin Event('set-priority');Inc(SetCalls);Priority:=TPriority(A);end;
 end;
end;
function NewWorker:TWorker;
begin Result:=TWorker.Create;Result.Queue:=TRequestList.Create;GetMem(Result.Queue.Items,Capacity*4);FillChar(Result.Queue.Items^,Capacity*4,0);Result.PriorityDivisor:=1;Result.MinimumPriority:=prIdle;Result.MaximumPriority:=prTimeCritical;Result.ManualPriority:=prNormal;Priority:=prNormal;end;
procedure FreeWorker(W:TWorker);
begin W.Queue.Clear;FreeMem(W.Queue.Items);W.Queue.Free;W.Current.Free;W.Free;end;
function NewActor:TActor;
begin Result:=TActor.Create;Result.State:=TActorState.Create;Result.World:=TActorWorld.Create;end;
procedure FreeActor(A:TActor);begin A.State.Free;A.World.Free;A.Free;end;
function NewData(A:TActor;const Name:AnsiString):TRequest;
begin Result:=TRequest.Create;Result.Actor:=A;Result.Name:=Name;end;
procedure Layout;
var W:TWorker;A:TActor;D:TRequest;
begin
 Inc(Cases);W:=NewWorker;A:=NewActor;D:=TRequest.Create;
 Check(D.InstanceSize=52,'full request size');Check(Integer(@D.Name)-Integer(D)=$20,'managed name offset');Check(Integer(@D.A)-Integer(D)=$28,'payload offset');
 Check(Integer(@W.Queue)-Integer(W)=$40,'queue offset');Check(Integer(@W.Current)-Integer(W)=$44,'current offset');Check(Integer(@W.CancelTarget)-Integer(W)=$50,'cancel target offset');
 Check(Integer(@W.PriorityDivisor)-Integer(W)=$58,'priority divisor');Check(Integer(@W.Disabled)-Integer(W)=$68,'borrowed worker prefix');
 Check(Integer(@A.State)-Integer(A)=$10,'actor state pointer');Check(Integer(@A.State.Status)-Integer(A.State)=$1A4,'actor status');Check(Integer(@A.World.Busy)-Integer(A.World)=$51,'actor busy flag');
 D.Free;FreeActor(A);FreeWorker(W);
end;
procedure Priorities;
var W:TWorker;N,D,Lo,Hi,Old,Want:Integer;Raised:Boolean;
begin
 W:=NewWorker;RecordEvents:=False;
 for N:=0 to 20 do for D:=1 to 5 do for Lo:=0 to 6 do for Hi:=Lo to 6 do for Old:=0 to 6 do begin
  Inc(Cases);W.Queue.Count:=N;W.PriorityDivisor:=D;W.MinimumPriority:=TPriority(Lo);W.MaximumPriority:=TPriority(Hi);W.AutomaticPriority:=True;Priority:=TPriority(Old);SetCalls:=0;
  Want:=N div D;if Want<Lo then Want:=Lo;if Want>Hi then Want:=Hi;
  W.UpdatePriority;Check(Ord(Priority)=Want,'automatic priority matrix');Check(SetCalls=Ord(Old<>Want),'skip unchanged priority');
 end;
 W.Queue.Count:=0;W.AutomaticPriority:=False;
 for N:=0 to 6 do for Old:=0 to 6 do begin Inc(Cases);W.ManualPriority:=TPriority(N);Priority:=TPriority(Old);SetCalls:=0;W.UpdatePriority;Check(Ord(Priority)=N,'manual priority');Check(SetCalls=Ord(Old<>N),'manual unchanged');end;
 W.AutomaticPriority:=True;W.PriorityDivisor:=0;Raised:=False;Inc(Cases);
 try W.UpdatePriority;except on E:EDivByZero do Raised:=True;end;
 Check(Raised,'native zero divisor error preserved');W.Queue.Count:=0;FreeWorker(W);
end;
procedure Requests;
var W:TWorker;A,B,C,D:TActor;V,O:TVector;S,Old:AnsiString;R,First,Second,Third:TRequest;I,Before:Integer;Raised:Boolean;
begin
 W:=NewWorker;A:=NewActor;B:=NewActor;C:=NewActor;D:=NewActor;RecordEvents:=True;
 V.X:=1.25;V.Y:=-2.5;V.Z:=3.75;O.X:=-9;O.Y:=8;O.Z:=-7;S:=StringOfChar('n',37);
 for I:=0 to 1 do begin
  Inc(Cases);W.Terminated:=I=0;W.Disabled:=I=1;Before:=Calls;W.Submit(A,V,O,True,11,22,33,S,UrgentRequestFlag);
  Check(W.Queue.Count=0,'blocked submission no allocation');Check(Calls=Before,'blocked submission no service');Check(A.State.Status=0,'blocked actor unchanged');Check(RefCount(S)=1,'blocked managed name balanced');
 end;
 W.Terminated:=False;W.Disabled:=False;Inc(Cases);
 W.Submit(A,V,O,True,-11,$12345678,-33,S,NormalRequestFlag);Check(W.Queue.Count=1,'new request');R:=W.Queue.Items^[0];
 Check(R.Actor=A,'stored actor');Check(CompareMem(@R.Target,@V,12)and CompareMem(@R.Origin,@O,12),'both const vectors');Check(R.Name=S,'stored name');Check(R.RequestFlag,'stored request flag');Check((R.A=-11)and(R.B=$12345678)and(R.C=-33),'stored integers');Check(A.State.Status=100,'queued actor state');Check(RefCount(S)=2,'queue owns string');
 First:=R;W.Submit(A,O,V,False,1,2,3,'replacement',NormalRequestFlag);Check(W.Queue.Count=1,'queued actor reused');Check(W.Queue.Items^[0]=First,'reused same request');Check(RefCount(S)=1,'old name reference released');Check(not First.RequestFlag,'flag updated');
 W.Submit(B,V,O,False,0,0,0,'b',NormalRequestFlag);W.Submit(C,V,O,False,0,0,0,'c',NormalRequestFlag);W.Submit(D,V,O,False,0,0,0,'d',NormalRequestFlag);
 First:=W.Queue.Items^[0];Second:=W.Queue.Items^[1];Third:=W.Queue.Items^[2];Inc(Cases);
 W.Submit(C,V,O,False,0,0,0,'urgent',UrgentRequestFlag);
 if ExpectedUrgentHead then begin Check(W.Queue.Items^[0]=Third,'urgent replaces head');Check(W.Queue.Items^[1]=Second,'urgent is swap not shift');Check(W.Queue.Items^[2]=First,'old head occupies old slot');end
 else begin Check(W.Queue.Items^[0]=First,'edited urgent leaves head');Check(W.Queue.Items^[1]=Second,'edited urgent leaves middle');Check(W.Queue.Items^[2]=Third,'edited urgent leaves selected slot');end;
 Check(W.Queue.Items^[3].Actor=D,'unrelated tail unchanged');Check(W.Queue.Count=4,'urgent no duplicate');
 A.State.Status:=99;W.Submit(A,V,O,False,0,0,0,'duplicate',NormalRequestFlag);Inc(Cases);Check(W.Queue.Count=5,'nonqueued status permits duplicate');Check(W.FindActor(A)=4,'lookup scans from tail');Check(W.FindActor(nil)=-1,'lookup missing');
 R:=W.Queue.Items^[4];W.Submit(A,V,O,False,0,0,0,'last duplicate',NormalRequestFlag);Check(W.Queue.Count=5,'duplicate tail reused');Check(W.Queue.Items^[4]=R,'last matching request selected');
 B.State.Status:=100;W.CancelTarget:=B;W.CancelQueued;Check(W.FindActor(B)=-1,'direct cancel removes B');
 B.State.Status:=100;W.Submit(B,V,O,False,0,0,0,'stale marker',NormalRequestFlag);Inc(Cases);Check(W.FindActor(B)>=0,'stale queued marker creates request');
 Old:=StringOfChar('z',31);FailAdd:=True;Raised:=False;D.State.Status:=0;Before:=W.Queue.Count;Inc(Cases);
 try W.Submit(D,V,O,False,5,6,7,Old,NormalRequestFlag);except on E:Exception do Raised:=E.Message='owned add failure';end;
 FailAdd:=False;Check(Raised,'add exception forwarded');Check(W.Queue.Count=Before,'failed add queue unchanged');Check(D.State.Status=0,'failed add status not written');Check(FailedRequest<>nil,'failed add exposes model-owned cleanup');Check(RefCount(Old)=2,'original add failure keeps allocated request');FailedRequest.Free;FailedRequest:=nil;Check(RefCount(Old)=1,'fixture releases failed-add orphan explicitly');
 FailPriority:=True;Raised:=False;Inc(Cases);
 try W.Submit(A,V,O,False,71,72,73,S,NormalRequestFlag);except on E:Exception do Raised:=E.Message='owned priority failure';end;
 FailPriority:=False;Check(Raised,'priority exception forwarded');Check(W.Queue.Items^[W.FindActor(A)].A=71,'payload persists after priority failure');Check(A.State.Status=100,'status persists after priority failure');
 Check(W.QueueCount=W.Queue.Count,'queue count API');FreeWorker(W);Check(RefCount(S)=1,'queue cleanup releases managed names');FreeActor(A);FreeActor(B);FreeActor(C);FreeActor(D);
end;
procedure Cancellation;
var W:TWorker;A,B:TActor;S:AnsiString;T,U,Before:Integer;Raised:Boolean;
begin
 A:=NewActor;B:=NewActor;S:=StringOfChar('k',29);RecordEvents:=True;
 for T:=0 to 1 do for U:=0 to 1 do begin
  Inc(Cases);W:=NewWorker;W.Terminated:=T<>0;W.Suspended:=U<>0;W.CancelTarget:=A;
  W.Queue.Add(NewData(A,S));W.Queue.Add(NewData(B,''));W.Queue.Add(NewData(A,S));W.Queue.Add(NewData(B,''));
  Check(RefCount(S)=3,'duplicate requests own names');Events:='';W.CancelQueued;
  Check(W.Queue.Count=2,'remove every matching request');Check((W.Queue.Items^[0].Actor=B)and(W.Queue.Items^[1].Actor=B),'remaining order');Check(RefCount(S)=1,'cancel finalizes both names');
  if T=0 then begin Check(not W.Suspended,'cancel resumes initially suspended worker too');if U=0 then Check(Events='suspend;delete;delete;resume;','running cancellation order')else Check(Events='delete;delete;resume;','already suspended cancellation order');end
  else Check(Events='delete;delete;','terminated cancellation skips thread controls');FreeWorker(W);
 end;
 W:=NewWorker;Inc(Cases);Before:=Calls;W.CancelActor(nil);Check(Calls=Before,'empty cancel avoids nil actor dereference');W.Queue.Add(NewData(A,''));A.State.Status:=99;Before:=Calls;W.CancelActor(A);Check(Calls=Before,'nonqueued marker skips cancellation');
 A.State.Status:=100;FailSync:=True;Raised:=False;Inc(Cases);
 try W.CancelActor(A);except on E:Exception do Raised:=E.Message='owned synchronize failure';end;
 FailSync:=False;Check(Raised,'synchronize exception forwarded');Check(W.CancelTarget=A,'cancel target persists after synchronize failure');Check(W.Queue.Count=1,'failed synchronize leaves request');
 Events:='';W.CancelActor(A);Check(W.Queue.Count=0,'synchronized cancellation');Check(A.State.Status=100,'native cancel preserves status marker');Check(Pos('sync;suspend;delete;resume;synced;',Events)=1,'callback object binding');FreeWorker(W);FreeActor(A);FreeActor(B);
end;
procedure ClearingAndStop;
var W:TWorker;A:TActor;S:AnsiString;T,U:Integer;
begin
 W:=NewWorker;A:=NewActor;S:=StringOfChar('c',27);W.Current:=NewData(A,'');A.World.Busy:=True;W.Queue.Add(NewData(A,S));Inc(Cases);Events:='';
 W.SynchronizeRequests;Check(W.Queue.Count=0,'clear callback empties queue');Check(not A.World.Busy,'clear resets current actor busy flag');Check(RefCount(S)=1,'clear releases queued name');Check(Events='sync;clear;synced;','clear callback order');
 W.Current.Free;W.Current:=nil;Inc(Cases);W.ClearRequests;Check(W.Queue.Count=0,'clear permits absent current');FreeWorker(W);FreeActor(A);
 for T:=0 to 1 do for U:=0 to 1 do begin
  Inc(Cases);W:=NewWorker;W.Terminated:=T<>0;W.Suspended:=U<>0;Events:='';W.StopAndWait;
  if T=0 then begin Check(W.Terminated,'stop marks termination');if U=0 then Check(Events='terminate;wait;','running stop')else Check(Events='terminate;resume;wait;','suspended stop');end
  else Check(Events='','already terminated stop does not wait');FreeWorker(W);
 end;
end;
begin
 WorkerModels:=True;WorkerHook:=Model;
 Layout;Priorities;Requests;Cancellation;ClearingAndStop;
 Writeln('checks ',Checks,' model_calls ',Calls,' cases ',Cases);
end.
