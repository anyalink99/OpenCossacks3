unit GB007D03E4;
interface
type
RBA4 = packed record Pad: array[0..163] of Byte; F: Byte; end; PRBA4 = ^RBA4;
RP1C = packed record Pad: array[0..27] of Byte; F: Pointer; end; PRP1C = ^RP1C;
RPC8 = packed record Pad: array[0..199] of Byte; F: Pointer; end; PRPC8 = ^RPC8;
procedure sub_007D03E4(A: Pointer; V: Byte);
implementation
procedure sub_007D03E4(A: Pointer; V: Byte);
begin PRBA4(PRP1C(PRPC8(A)^.F)^.F)^.F := V; end;
end.
