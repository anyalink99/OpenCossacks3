unit GB005CFFB0;
interface
type
RP94 = packed record Pad: array[0..147] of Byte; F: Pointer; end; PRP94 = ^RP94;
procedure sub_005CFFB0(A: Pointer);
procedure dep_005CF6A4(A, B: Pointer);
implementation
procedure dep_005CF6A4(A, B: Pointer);
begin end;
procedure sub_005CFFB0(A: Pointer);
begin dep_005CF6A4(A, @PRP94(A)^.F); end;
end.
