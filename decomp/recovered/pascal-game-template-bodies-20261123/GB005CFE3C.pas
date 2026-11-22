unit GB005CFE3C;
interface
type
RP88 = packed record Pad: array[0..135] of Byte; F: Pointer; end; PRP88 = ^RP88;
procedure sub_005CFE3C(A: Pointer);
procedure dep_005CF6A4(A, B: Pointer);
implementation
procedure dep_005CF6A4(A, B: Pointer);
begin end;
procedure sub_005CFE3C(A: Pointer);
begin dep_005CF6A4(A, @PRP88(A)^.F); end;
end.
