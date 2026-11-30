{$H+,I-,R-,O+,W-}
unit GB004074A4_U71;
interface
type
  TModuleUnloadProcLW = procedure (HInstance: LongWord);
  PModuleUnloadRec = ^TModuleUnloadRec;
  TModuleUnloadRec = record
    Next: PModuleUnloadRec;
    Proc: TModuleUnloadProcLW;
  end;
var
  dep_008F2040: PModuleUnloadRec = nil;
procedure RemoveModuleUnloadProc(Proc: TModuleUnloadProcLW); overload;
implementation
procedure RemoveModuleUnloadProc(Proc: TModuleUnloadProcLW);
var
  P, C: PModuleUnloadRec;
begin
  P := dep_008F2040;
  if (P <> nil) and (@P.Proc = @Proc) then
  begin
    dep_008F2040 := dep_008F2040.Next;
    Dispose(P);
  end else
  begin
    C := P;
    while C <> nil do
    begin
      if (C.Next <> nil) and (@C.Next.Proc = @Proc) then
      begin
        P := C.Next;
        C.Next := C.Next.Next;
        Dispose(P);
        Break;
      end;
      C := C.Next;
    end;
  end;
end;
end.
