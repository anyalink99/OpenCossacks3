unit GB0040752C;
interface
type
  TUnloadProc = procedure(HInstance: LongWord);
  PUnloadRec = ^TUnloadRec;
  TUnloadRec = record
    Next: PUnloadRec;
    Proc: TUnloadProc;
  end;
var
  dep_008F2040: PUnloadRec;
procedure NotifyModuleUnload(HInstance: LongWord);
implementation
procedure NotifyModuleUnload(HInstance: LongWord);
var
  P: PUnloadRec;
begin
  P := dep_008F2040;
  while P <> nil do
  begin
    try
      P.Proc(HInstance);
    except
    end;
    P := P.Next;
  end;
end;
end.
