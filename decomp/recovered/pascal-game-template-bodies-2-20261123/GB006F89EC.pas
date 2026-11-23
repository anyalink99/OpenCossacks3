unit GB006F89EC;
interface
procedure sub_006F89EC(A: Pointer; B, C: Byte); stdcall;
procedure dep_006ECFF8(A: Pointer; B, C: Byte);
implementation
procedure dep_006ECFF8(A: Pointer; B, C: Byte);
begin end;
procedure sub_006F89EC(A: Pointer; B, C: Byte); stdcall;
begin dep_006ECFF8(A, B, C); end;
end.
