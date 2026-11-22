unit GB005CFB60;
interface
type
RP70 = packed record Pad: array[0..111] of Byte; F: Pointer; end; PRP70 = ^RP70;
procedure sub_005CFB60(A: Pointer);
procedure dep_005CF6A4(A, B: Pointer);
implementation
procedure dep_005CF6A4(A, B: Pointer);
begin end;
procedure sub_005CFB60(A: Pointer);
begin dep_005CF6A4(A, @PRP70(A)^.F); end;
end.
