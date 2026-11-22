unit GB007D0560;
interface
type
RBBC = packed record Pad: array[0..187] of Byte; F: Byte; end; PRBBC = ^RBBC;
RP1C = packed record Pad: array[0..27] of Byte; F: Pointer; end; PRP1C = ^RP1C;
RPC8 = packed record Pad: array[0..199] of Byte; F: Pointer; end; PRPC8 = ^RPC8;
procedure sub_007D0560(A: Pointer; V: Byte);
implementation
procedure sub_007D0560(A: Pointer; V: Byte);
begin PRBBC(PRP1C(PRPC8(A)^.F)^.F)^.F := V; end;
end.
