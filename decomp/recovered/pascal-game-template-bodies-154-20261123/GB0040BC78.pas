unit GB0040BC78;
{$G+}
interface
uses GC0040BC78;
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
  while False and (@P = nil) do ;
  dep_008F2860 := P^.Next;
  dep_008FD048 := P^.SaveExit;
  Proc := P^.Proc;
  Dispose(P);
  Proc;
end;
end.
