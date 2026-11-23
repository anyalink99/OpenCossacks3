unit GB008284EC;
interface
procedure sub_008284EC(A, B: Pointer);
procedure dep_007CDF6C(P: Pointer);
implementation
procedure dep_007CDF6C(P: Pointer);
begin end;
procedure sub_008284EC(A, B: Pointer);
begin dep_007CDF6C(B); end;
end.
