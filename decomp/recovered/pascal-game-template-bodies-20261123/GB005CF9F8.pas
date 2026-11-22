unit GB005CF9F8;
interface
type
RP64 = packed record Pad: array[0..99] of Byte; F: Pointer; end; PRP64 = ^RP64;
procedure sub_005CF9F8(A: Pointer);
procedure dep_005CF6A4(A, B: Pointer);
implementation
procedure dep_005CF6A4(A, B: Pointer);
begin end;
procedure sub_005CF9F8(A: Pointer);
begin dep_005CF6A4(A, @PRP64(A)^.F); end;
end.
