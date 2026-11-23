unit GB0086C8D0;
interface
type
RP210 = packed record Pad: array[0..527] of Byte; F: Pointer; end; PRP210 = ^RP210;
procedure sub_0086C8D0(A: Pointer);
procedure dep_004EF32C(A: Pointer);
implementation
procedure dep_004EF32C(A: Pointer);
begin end;
procedure sub_0086C8D0(A: Pointer);
begin dep_004EF32C(PRP210(A)^.F); end;
end.
