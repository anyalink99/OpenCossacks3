unit GB005CFAE8;
interface
type
RP6C = packed record Pad: array[0..107] of Byte; F: Pointer; end; PRP6C = ^RP6C;
procedure sub_005CFAE8(A: Pointer);
procedure dep_005CF6A4(A, B: Pointer);
implementation
procedure dep_005CF6A4(A, B: Pointer);
begin end;
procedure sub_005CFAE8(A: Pointer);
begin dep_005CF6A4(A, @PRP6C(A)^.F); end;
end.
