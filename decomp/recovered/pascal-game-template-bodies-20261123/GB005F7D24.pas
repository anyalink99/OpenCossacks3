unit GB005F7D24;
interface
type
RP18C = packed record Pad: array[0..395] of Byte; F: Pointer; end; PRP18C = ^RP18C;
procedure sub_005F7D24(A: Pointer);
procedure dep_004EF2C0(A: Pointer);
implementation
procedure dep_004EF2C0(A: Pointer);
begin end;
procedure sub_005F7D24(A: Pointer);
begin dep_004EF2C0(PRP18C(A)^.F); end;
end.
