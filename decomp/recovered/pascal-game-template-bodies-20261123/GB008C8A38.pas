unit GB008C8A38;
interface
procedure sub_008C8A38(A: Pointer);
procedure dep_008C8A5C(A, B: Pointer);
implementation
procedure dep_008C8A5C(A, B: Pointer);
begin end;
procedure sub_008C8A38(A: Pointer);
begin dep_008C8A5C(A, A); end;
end.
