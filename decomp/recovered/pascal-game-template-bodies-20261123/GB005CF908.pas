unit GB005CF908;
interface
type
RP5C = packed record Pad: array[0..91] of Byte; F: Pointer; end; PRP5C = ^RP5C;
procedure sub_005CF908(A: Pointer);
procedure dep_005CF6A4(A, B: Pointer);
implementation
procedure dep_005CF6A4(A, B: Pointer);
begin end;
procedure sub_005CF908(A: Pointer);
begin dep_005CF6A4(A, @PRP5C(A)^.F); end;
end.
