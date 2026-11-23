unit GB008284E4;
interface
procedure sub_008284E4(A, B: Pointer);
procedure dep_007CDB2C(P: Pointer);
implementation
procedure dep_007CDB2C(P: Pointer);
begin end;
procedure sub_008284E4(A, B: Pointer);
begin dep_007CDB2C(B); end;
end.
