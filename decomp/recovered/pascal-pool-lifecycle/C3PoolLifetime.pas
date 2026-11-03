unit C3PoolLifetime;
interface
uses SysUtils,C3PoolCollision;
type
 TWorker=class
 Gap004:array[0..8]of Byte;Terminated,Suspended:Boolean;Gap00F:array[0..72]of Byte;
 Option58:Integer;Option5C:Boolean;Option5D,Option5E,Option5F:Byte;Option60,Option64:Integer;Option68:Boolean;
 procedure Suspend;procedure Resume;procedure StopAndWait;procedure SynchronizeRequests;
 function QueueCount:Integer;procedure CancelActor(Actor:Pointer);
 procedure Submit(Actor:Pointer;const Target:TVector;const Origin:TVector;Flag1:Boolean;A,B,C:Integer;Name:AnsiString;Flag2:Boolean);
 end;
 TPool=class
 Width,Height:Integer;Cells:TCells;Paths:TPaths;Scale:Word;Gap016:Word;Limit,TileSize:Integer;Blocks:TBlocks;
 V24,V28,V2C,V30,V34,V38,V3C:TVectorList;Singles:TSingleList;Integers:TIntegerList;V48,V4C:TVectorList;
 Enabled,Mode:Boolean;Gap052:Word;Context:TCollision;Thread:TWorker;Nodes:TNodeSet;Topology:TTopology;NeedsUpdate,UpdateProfiles:Boolean;Gap066:Word;Profiles:TProfiles;
 destructor Destroy;override;
 procedure DisposeWorker;procedure SuspendWorker;procedure ResumeWorker;
 procedure Submit(Actor:Pointer;const Target:TVector;const Origin:TVector;Flag1:Boolean;A,B,C:Integer;Name:AnsiString;Flag2:Boolean);
 procedure StopAndWait;function IsSuspended:Boolean;procedure SynchronizeRequests;
 procedure SetOption58(Value:Integer);procedure SetOption5C(Value:Boolean);procedure SetOption5D(Value:Byte);procedure SetOption5E(Value:Byte);procedure SetOption5F(Value:Byte);procedure SetOption60(Value:Integer);procedure SetOption64(Value:Integer);
 function QueueCount:Integer;procedure CancelActor(Actor:Pointer);
 end;
 TBoundary=(lbSuspend,lbResume,lbStop,lbSync,lbCount,lbCancel,lbSubmit,lbFreeNodes);
 TSubmission=record Actor:Pointer;Target,Origin:TVector;Flag1:Boolean;A,B,C:Integer;Name:AnsiString;Flag2:Boolean;end;PSubmission=^TSubmission;
 TBoundaryHook=function(Op:TBoundary;Instance:Pointer;Data:Pointer):Integer;
var LifetimeModels:Boolean=False;LifetimeHook:TBoundaryHook;
procedure FreeNodes(Value:TNodeSet);
implementation
function Boundary(Op:TBoundary;Instance:Pointer;Data:Pointer):Integer;
begin if not LifetimeModels or not Assigned(LifetimeHook)then raise Exception.Create('Retained pool lifetime boundary');Result:=LifetimeHook(Op,Instance,Data);end;
procedure TWorker.Suspend;begin Boundary(lbSuspend,Self,nil);end;
procedure TWorker.Resume;begin Boundary(lbResume,Self,nil);end;
procedure TWorker.StopAndWait;begin Boundary(lbStop,Self,nil);end;
procedure TWorker.SynchronizeRequests;begin Boundary(lbSync,Self,nil);end;
function TWorker.QueueCount:Integer;begin Result:=Boundary(lbCount,Self,nil);end;
procedure TWorker.CancelActor(Actor:Pointer);begin Boundary(lbCancel,Self,Actor);end;
procedure TWorker.Submit(Actor:Pointer;const Target:TVector;const Origin:TVector;Flag1:Boolean;A,B,C:Integer;Name:AnsiString;Flag2:Boolean);
var Request:TSubmission;
begin Request.Actor:=Actor;Request.Target:=Target;Request.Origin:=Origin;Request.Flag1:=Flag1;Request.A:=A;Request.B:=B;Request.C:=C;Request.Name:=Name;Request.Flag2:=Flag2;Boundary(lbSubmit,Self,@Request);end;
procedure FreeNodes(Value:TNodeSet);begin Boundary(lbFreeNodes,Value,nil);end;
destructor TPool.Destroy;
var I,J:Integer;Mask:TMask;
begin
 DisposeWorker;
 for I:=0 to Height-1 do for J:=0 to Width-1 do Cells[I,J].Destroy;
 Cells:=nil;Paths:=nil;Blocks:=nil;
 V24.Free;V28.Free;V2C.Free;V30.Free;V34.Free;V38.Free;V3C.Free;Singles.Free;V48.Free;V4C.Free;Integers.Free;
 Mask:=Context.Mask;Context.Free;Mask.Free;
 FreeNodes(Nodes);Topology.Free;inherited Destroy;
end;
procedure TPool.DisposeWorker;
begin if Thread<>nil then begin Thread.StopAndWait;Thread.Free;Thread:=nil;end;end;
procedure TPool.SuspendWorker;begin if(Thread<>nil)and not Thread.Suspended then Thread.Suspend;end;
procedure TPool.ResumeWorker;begin if(Thread<>nil)and Thread.Suspended then Thread.Resume;end;
procedure TPool.Submit(Actor:Pointer;const Target:TVector;const Origin:TVector;Flag1:Boolean;A,B,C:Integer;Name:AnsiString;Flag2:Boolean);
begin if Thread<>nil then Thread.Submit(Actor,Target,Origin,Flag1,A,B,C,Name,Flag2);end;
procedure TPool.StopAndWait;begin if Thread<>nil then Thread.StopAndWait;end;
function TPool.IsSuspended:Boolean;begin if Thread<>nil then Result:=Thread.Suspended else Result:=True;end;
procedure TPool.SynchronizeRequests;begin if Thread<>nil then Thread.SynchronizeRequests;end;
procedure TPool.SetOption58(Value:Integer);begin if Thread<>nil then Thread.Option58:=Value;end;
procedure TPool.SetOption5C(Value:Boolean);begin if Thread<>nil then Thread.Option5C:=Value;end;
procedure TPool.SetOption5D(Value:Byte);begin if Thread<>nil then Thread.Option5D:=Value;end;
procedure TPool.SetOption5E(Value:Byte);begin if Thread<>nil then Thread.Option5E:=Value;end;
procedure TPool.SetOption5F(Value:Byte);begin if Thread<>nil then Thread.Option5F:=Value;end;
procedure TPool.SetOption60(Value:Integer);begin if Thread<>nil then Thread.Option60:=Value;end;
procedure TPool.SetOption64(Value:Integer);begin if Thread<>nil then Thread.Option64:=Value;end;
function TPool.QueueCount:Integer;begin if Thread<>nil then Result:=Thread.QueueCount else Result:=0;end;
procedure TPool.CancelActor(Actor:Pointer);begin if Thread<>nil then Thread.CancelActor(Actor);end;
end.
