unit GB00614EA0;
interface
type
RP10 = packed record Pad: array[0..15] of Byte; F: Pointer; end; PRP10 = ^RP10;
procedure sub_00614EA0(A: Pointer);
procedure dep_0089DD90(A: Pointer);
implementation
procedure dep_0089DD90(A: Pointer);
begin end;
procedure sub_00614EA0(A: Pointer);
begin dep_0089DD90(PRP10(A)^.F); end;
end.
