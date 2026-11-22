unit GB005D002C;
interface
type
RP98 = packed record Pad: array[0..151] of Byte; F: Pointer; end; PRP98 = ^RP98;
procedure sub_005D002C(A: Pointer);
procedure dep_005CF6A4(A, B: Pointer);
implementation
procedure dep_005CF6A4(A, B: Pointer);
begin end;
procedure sub_005D002C(A: Pointer);
begin dep_005CF6A4(A, @PRP98(A)^.F); end;
end.
