unit GB00863A5C;
interface
procedure sub_00863A5C(A: Pointer);
procedure dep_00863A54(A: Pointer; B: Boolean);
implementation
procedure dep_00863A54(A: Pointer; B: Boolean);
begin end;
procedure sub_00863A5C(A: Pointer);
begin dep_00863A54(A, False); end;
end.
