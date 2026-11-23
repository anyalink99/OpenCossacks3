unit GB0086C830;
interface
type
RP210 = packed record Pad: array[0..527] of Byte; F: Pointer; end; PRP210 = ^RP210;
procedure sub_0086C830(A: Pointer);
procedure dep_004EF2AC(A: Pointer);
implementation
procedure dep_004EF2AC(A: Pointer);
begin end;
procedure sub_0086C830(A: Pointer);
begin dep_004EF2AC(PRP210(A)^.F); end;
end.
