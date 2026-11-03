library LifetimeProbe;
uses C3PoolCollision,C3PoolLifetime;
var P:TPool;V:TVector;B:Boolean;N:Integer;
begin
 P:=TPool.Create;P.DisposeWorker;P.SuspendWorker;P.ResumeWorker;P.Submit(nil,V,V,False,0,0,0,'',False);P.StopAndWait;B:=P.IsSuspended;P.SynchronizeRequests;
 P.SetOption58(0);P.SetOption5C(False);P.SetOption5D(0);P.SetOption5E(0);P.SetOption5F(0);P.SetOption60(0);P.SetOption64(0);N:=P.QueueCount;P.CancelActor(nil);P.Destroy;
end.
