unit GB00891314;
interface
procedure dep_00408AEC(A: Integer); stdcall;
procedure sub_00891314(A: Integer);
implementation
procedure dep_00408AEC(A: Integer); stdcall; begin end;
procedure sub_00891314(A: Integer);
begin
  if A < 0 then dep_00408AEC(A and $FF);
end;
end.
