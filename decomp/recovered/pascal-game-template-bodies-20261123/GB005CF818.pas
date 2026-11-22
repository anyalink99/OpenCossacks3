unit GB005CF818;
interface
type
RP54 = packed record Pad: array[0..83] of Byte; F: Pointer; end; PRP54 = ^RP54;
procedure sub_005CF818(A: Pointer);
procedure dep_005CF6A4(A, B: Pointer);
implementation
procedure dep_005CF6A4(A, B: Pointer);
begin end;
procedure sub_005CF818(A: Pointer);
begin dep_005CF6A4(A, @PRP54(A)^.F); end;
end.
