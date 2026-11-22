unit GB005CFC50;
interface
type
RP78 = packed record Pad: array[0..119] of Byte; F: Pointer; end; PRP78 = ^RP78;
procedure sub_005CFC50(A: Pointer);
procedure dep_005CF6A4(A, B: Pointer);
implementation
procedure dep_005CF6A4(A, B: Pointer);
begin end;
procedure sub_005CFC50(A: Pointer);
begin dep_005CF6A4(A, @PRP78(A)^.F); end;
end.
