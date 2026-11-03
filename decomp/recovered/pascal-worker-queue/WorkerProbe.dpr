library WorkerProbe;
uses C3PoolCollision,C3PoolWorker;
var W:TWorker;V:TVector;N:Integer;
begin W:=TWorker.Create;W.ClearRequests;W.CancelQueued;W.UpdatePriority;N:=W.FindActor(nil);W.CancelActor(nil);N:=W.QueueCount;W.Submit(nil,V,V,False,0,0,0,'',False);W.StopAndWait;W.SynchronizeRequests;end.
