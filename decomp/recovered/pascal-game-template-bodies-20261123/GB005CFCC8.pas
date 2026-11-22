unit GB005CFCC8;
interface
type
RP7C = packed record Pad: array[0..123] of Byte; F: Pointer; end; PRP7C = ^RP7C;
procedure sub_005CFCC8(A: Pointer);
procedure dep_005CF6A4(A, B: Pointer);
implementation
procedure dep_005CF6A4(A, B: Pointer);
begin end;
procedure sub_005CFCC8(A: Pointer);
begin dep_005CF6A4(A, @PRP7C(A)^.F); end;
end.
