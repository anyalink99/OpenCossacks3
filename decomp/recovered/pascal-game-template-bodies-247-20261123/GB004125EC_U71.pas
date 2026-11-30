{$H+}
unit GB004125EC_U71;
interface
type
  TTerminateProc = function: Boolean;
  PTerminateProcInfo = ^TTerminateProcInfo;
  TTerminateProcInfo = record
    Next: PTerminateProcInfo;
    Proc: TTerminateProc;
  end;
var
  dep_008F2A38: PTerminateProcInfo = nil;
function CallTerminateProcs: Boolean;
implementation
function CallTerminateProcs: Boolean;
var
  PI: PTerminateProcInfo;
begin
  Result := True;
  PI := dep_008F2A38;
  while Result and (PI <> nil) do
  begin
    Result := PI^.Proc;
    PI := PI^.Next;
  end;
end;
end.
