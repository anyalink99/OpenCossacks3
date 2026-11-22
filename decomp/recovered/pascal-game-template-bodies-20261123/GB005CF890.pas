unit GB005CF890;
interface
type
RP58 = packed record Pad: array[0..87] of Byte; F: Pointer; end; PRP58 = ^RP58;
procedure sub_005CF890(A: Pointer);
procedure dep_005CF6A4(A, B: Pointer);
implementation
procedure dep_005CF6A4(A, B: Pointer);
begin end;
procedure sub_005CF890(A: Pointer);
begin dep_005CF6A4(A, @PRP58(A)^.F); end;
end.
