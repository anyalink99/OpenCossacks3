unit GB005F7D30;
interface
type
RP19C = packed record Pad: array[0..411] of Byte; F: Pointer; end; PRP19C = ^RP19C;
procedure sub_005F7D30(A: Pointer);
procedure dep_004EF2C0(A: Pointer);
implementation
procedure dep_004EF2C0(A: Pointer);
begin end;
procedure sub_005F7D30(A: Pointer);
begin dep_004EF2C0(PRP19C(A)^.F); end;
end.
