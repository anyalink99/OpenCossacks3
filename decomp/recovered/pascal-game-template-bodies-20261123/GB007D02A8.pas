unit GB007D02A8;
interface
type
RB8C = packed record Pad: array[0..139] of Byte; F: Byte; end; PRB8C = ^RB8C;
RP1C = packed record Pad: array[0..27] of Byte; F: Pointer; end; PRP1C = ^RP1C;
RPC8 = packed record Pad: array[0..199] of Byte; F: Pointer; end; PRPC8 = ^RPC8;
procedure sub_007D02A8(A: Pointer; V: Byte);
implementation
procedure sub_007D02A8(A: Pointer; V: Byte);
begin PRB8C(PRP1C(PRPC8(A)^.F)^.F)^.F := V; end;
end.
