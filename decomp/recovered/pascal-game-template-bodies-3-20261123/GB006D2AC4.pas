unit GB006D2AC4;
interface
procedure sub_006D2AC4(A, B, C: Pointer);
procedure dep_006D26B0(A, B: Pointer);
implementation
procedure dep_006D26B0(A, B: Pointer);
begin end;
procedure sub_006D2AC4(A, B, C: Pointer);
begin dep_006D26B0(A, C); end;
end.
