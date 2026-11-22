unit GB005CFDC0;
interface
type
RP84 = packed record Pad: array[0..131] of Byte; F: Pointer; end; PRP84 = ^RP84;
procedure sub_005CFDC0(A: Pointer);
procedure dep_005CF6A4(A, B: Pointer);
implementation
procedure dep_005CF6A4(A, B: Pointer);
begin end;
procedure sub_005CFDC0(A: Pointer);
begin dep_005CF6A4(A, @PRP84(A)^.F); end;
end.
