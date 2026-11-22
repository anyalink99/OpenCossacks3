unit GB005CFBD8;
interface
type
RP74 = packed record Pad: array[0..115] of Byte; F: Pointer; end; PRP74 = ^RP74;
procedure sub_005CFBD8(A: Pointer);
procedure dep_005CF6A4(A, B: Pointer);
implementation
procedure dep_005CF6A4(A, B: Pointer);
begin end;
procedure sub_005CFBD8(A: Pointer);
begin dep_005CF6A4(A, @PRP74(A)^.F); end;
end.
