unit GB007D0498;
interface
type
RBAE = packed record Pad: array[0..173] of Byte; F: Byte; end; PRBAE = ^RBAE;
RP1C = packed record Pad: array[0..27] of Byte; F: Pointer; end; PRP1C = ^RP1C;
RPC8 = packed record Pad: array[0..199] of Byte; F: Pointer; end; PRPC8 = ^RPC8;
procedure sub_007D0498(A: Pointer; V: Byte);
implementation
procedure sub_007D0498(A: Pointer; V: Byte);
begin PRBAE(PRP1C(PRPC8(A)^.F)^.F)^.F := V; end;
end.
