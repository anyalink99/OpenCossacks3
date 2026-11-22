unit GB008CA108;
interface
procedure sub_008CA108(A: Pointer);
procedure dep_008C996C(A, B: Pointer);
implementation
procedure dep_008C996C(A, B: Pointer);
begin end;
procedure sub_008CA108(A: Pointer);
begin dep_008C996C(A, A); end;
end.
