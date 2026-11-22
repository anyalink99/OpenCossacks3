unit GB005CF980;
interface
type
RP60 = packed record Pad: array[0..95] of Byte; F: Pointer; end; PRP60 = ^RP60;
procedure sub_005CF980(A: Pointer);
procedure dep_005CF6A4(A, B: Pointer);
implementation
procedure dep_005CF6A4(A, B: Pointer);
begin end;
procedure sub_005CF980(A: Pointer);
begin dep_005CF6A4(A, @PRP60(A)^.F); end;
end.
