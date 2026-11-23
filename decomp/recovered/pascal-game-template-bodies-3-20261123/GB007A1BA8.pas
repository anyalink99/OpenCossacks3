unit GB007A1BA8;
interface
procedure sub_007A1BA8(A, B: Pointer);
procedure dep_007A1BB0(A, B: Pointer; C: Boolean);
implementation
procedure dep_007A1BB0(A, B: Pointer; C: Boolean);
begin end;
procedure sub_007A1BA8(A, B: Pointer);
begin dep_007A1BB0(A, B, True); end;
end.
