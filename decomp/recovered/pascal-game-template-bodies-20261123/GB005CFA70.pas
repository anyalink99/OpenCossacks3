unit GB005CFA70;
interface
type
RP68 = packed record Pad: array[0..103] of Byte; F: Pointer; end; PRP68 = ^RP68;
procedure sub_005CFA70(A: Pointer);
procedure dep_005CF6A4(A, B: Pointer);
implementation
procedure dep_005CF6A4(A, B: Pointer);
begin end;
procedure sub_005CFA70(A: Pointer);
begin dep_005CF6A4(A, @PRP68(A)^.F); end;
end.
