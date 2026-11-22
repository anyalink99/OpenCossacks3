unit GB005CFEB8;
interface
type
RP8C = packed record Pad: array[0..139] of Byte; F: Pointer; end; PRP8C = ^RP8C;
procedure sub_005CFEB8(A: Pointer);
procedure dep_005CF6A4(A, B: Pointer);
implementation
procedure dep_005CF6A4(A, B: Pointer);
begin end;
procedure sub_005CFEB8(A: Pointer);
begin dep_005CF6A4(A, @PRP8C(A)^.F); end;
end.
