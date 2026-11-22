unit GB008CA110;
interface
procedure sub_008CA110(A: Pointer);
procedure dep_008C9988(A, B: Pointer);
implementation
procedure dep_008C9988(A, B: Pointer);
begin end;
procedure sub_008CA110(A: Pointer);
begin dep_008C9988(A, A); end;
end.
