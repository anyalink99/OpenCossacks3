unit GB0086C8B8;
interface
type
RP210 = packed record Pad: array[0..527] of Byte; F: Pointer; end; PRP210 = ^RP210;
procedure sub_0086C8B8(A: Pointer);
procedure dep_004EF2C0(A: Pointer);
implementation
procedure dep_004EF2C0(A: Pointer);
begin end;
procedure sub_0086C8B8(A: Pointer);
begin dep_004EF2C0(PRP210(A)^.F); end;
end.
