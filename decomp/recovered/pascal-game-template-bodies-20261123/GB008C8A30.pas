unit GB008C8A30;
interface
procedure sub_008C8A30(A: Pointer);
procedure dep_008C8A5C(A, B: Pointer);
implementation
procedure dep_008C8A5C(A, B: Pointer);
begin end;
procedure sub_008C8A30(A: Pointer);
begin dep_008C8A5C(A, A); end;
end.
