unit GB0075382C;
interface
type
RP14 = packed record Pad: array[0..19] of Byte; F: Pointer; end; PRP14 = ^RP14;
procedure sub_0075382C(A: Pointer);
procedure dep_007101F8(A: Pointer);
implementation
procedure dep_007101F8(A: Pointer);
begin end;
procedure sub_0075382C(A: Pointer);
begin dep_007101F8(PRP14(A)^.F); end;
end.
