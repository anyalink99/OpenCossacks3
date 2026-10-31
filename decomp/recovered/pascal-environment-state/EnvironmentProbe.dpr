library EnvironmentProbe;
uses C3EnvironmentState;
procedure Retain(E:TEnvironmentState;C:TEnvironmentClock);
begin E.Load(nil);E.Save(nil);C.Load(nil);C.Save(nil);C.Year;C.Month;C.Day;C.Hour;C.Minute;C.Second;end;
function CloudIdentity:TClass;begin Result:=TCloudItem;end;
exports Retain,CloudIdentity;
begin end.
