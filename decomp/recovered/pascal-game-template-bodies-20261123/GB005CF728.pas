unit GB005CF728;
interface
type
RP4C = packed record Pad: array[0..75] of Byte; F: Pointer; end; PRP4C = ^RP4C;
procedure sub_005CF728(A: Pointer);
procedure dep_005CF6A4(A, B: Pointer);
implementation
procedure dep_005CF6A4(A, B: Pointer);
begin end;
procedure sub_005CF728(A: Pointer);
begin dep_005CF6A4(A, @PRP4C(A)^.F); end;
end.
