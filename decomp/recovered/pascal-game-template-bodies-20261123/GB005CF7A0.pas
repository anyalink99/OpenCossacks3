unit GB005CF7A0;
interface
type
RP50 = packed record Pad: array[0..79] of Byte; F: Pointer; end; PRP50 = ^RP50;
procedure sub_005CF7A0(A: Pointer);
procedure dep_005CF6A4(A, B: Pointer);
implementation
procedure dep_005CF6A4(A, B: Pointer);
begin end;
procedure sub_005CF7A0(A: Pointer);
begin dep_005CF6A4(A, @PRP50(A)^.F); end;
end.
