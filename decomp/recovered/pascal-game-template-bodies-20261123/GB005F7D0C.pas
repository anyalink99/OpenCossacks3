unit GB005F7D0C;
interface
type
RP198 = packed record Pad: array[0..407] of Byte; F: Pointer; end; PRP198 = ^RP198;
procedure sub_005F7D0C(A: Pointer);
procedure dep_004EF2C0(A: Pointer);
implementation
procedure dep_004EF2C0(A: Pointer);
begin end;
procedure sub_005F7D0C(A: Pointer);
begin dep_004EF2C0(PRP198(A)^.F); end;
end.
