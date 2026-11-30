{$H+}
unit GB0040BC78_VRV2;
interface
uses GC0040BC78_VRV2;
type
  TProcedure = procedure;
  PExitProcInfo = ^TExitProcInfo;
  TExitProcInfo = record
    Next: PExitProcInfo;
    SaveExit: Pointer;
    Proc: TProcedure;
  end;
var
  dep_008F2860: PExitProcInfo;
procedure DoExitProc;
implementation
procedure DoExitProc;
var
  P: PExitProcInfo;
  Proc: TProcedure;
begin
  P := dep_008F2860;
  dep_008F2860 := P^.Next;
  dep_008FD048 := P^.SaveExit;
  Proc := P^.Proc;
  Dispose(P);
  Proc;
end;
end.
