unit GB0075F84C;
interface
type
RP4 = packed record Pad: array[0..3] of Byte; F: Pointer; end; PRP4 = ^RP4;
procedure sub_0075F84C(A: Pointer);
procedure dep_007604F8(A: Pointer);
implementation
procedure dep_007604F8(A: Pointer);
begin end;
procedure sub_0075F84C(A: Pointer);
begin dep_007604F8(PRP4(A)^.F); end;
end.
