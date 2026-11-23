unit GB008A02B4;
interface
procedure sub_008A02B4(A: Pointer);
procedure dep_00475C58(A: Pointer; B: Boolean);
implementation
procedure dep_00475C58(A: Pointer; B: Boolean);
begin end;
procedure sub_008A02B4(A: Pointer);
begin dep_00475C58(A, False); end;
end.
