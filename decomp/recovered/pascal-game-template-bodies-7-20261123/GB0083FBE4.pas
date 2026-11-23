unit GB0083FBE4;
interface
type
RP10 = packed record Pad: array[0..15] of Byte; F: Pointer; end; PRP10 = ^RP10;
procedure sub_0083FBE4(A: Pointer);
procedure dep_00863EB8(A: Pointer);
implementation
procedure dep_00863EB8(A: Pointer);
begin end;
procedure sub_0083FBE4(A: Pointer);
begin dep_00863EB8(PRP10(A)^.F); end;
end.
