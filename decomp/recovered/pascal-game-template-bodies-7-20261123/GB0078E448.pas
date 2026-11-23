unit GB0078E448;
interface
type
RB8 = packed record Pad: array[0..7] of Byte; F: Byte; end; PRB8 = ^RB8;
RP18 = packed record Pad: array[0..23] of Byte; F: Pointer; end; PRP18 = ^RP18;
procedure sub_0078E448(A: Pointer; V: Byte);
implementation
procedure sub_0078E448(A: Pointer; V: Byte);
begin PRB8(PRP18(A)^.F)^.F := V; end;
end.
