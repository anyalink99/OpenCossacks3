unit GB006F89D4;
interface
procedure sub_006F89D4(A: Pointer; B, C: Byte); stdcall;
procedure dep_006ECEB8(A: Pointer; B, C: Byte);
implementation
procedure dep_006ECEB8(A: Pointer; B, C: Byte);
begin end;
procedure sub_006F89D4(A: Pointer; B, C: Byte); stdcall;
begin dep_006ECEB8(A, B, C); end;
end.
