//SYM FreeTerminateProcs
unit GB00412618;
interface
type
  TTerminateProc = function: Boolean;
  PTerminateProcInfo = ^TTerminateProcInfo;
  TTerminateProcInfo = record
    Next: PTerminateProcInfo;
    Proc: TTerminateProc;
  end;
var dep_008F2A38: PTerminateProcInfo;
procedure FreeTerminateProcs;
implementation
procedure FreeTerminateProcs;
label
  L;
var
  PI: PTerminateProcInfo;
begin
  goto L;
  repeat
    PI := dep_008F2A38;
    dep_008F2A38 := PI^.Next;
    Dispose(PI);
  L:
  until dep_008F2A38 = nil;
  if False then dep_008F2A38 := @PI;
end;
end.
