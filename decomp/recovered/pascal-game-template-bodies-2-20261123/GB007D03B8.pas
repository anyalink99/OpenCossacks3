unit GB007D03B8;
interface
type
RP1C = packed record Pad: array[0..27] of Byte; F: Pointer; end; PRP1C = ^RP1C;
RPC8 = packed record Pad: array[0..199] of Byte; F: Pointer; end; PRPC8 = ^RPC8;
RSA0 = packed record Pad: array[0..159] of Byte; F: Single; end; PRSA0 = ^RSA0;
procedure sub_007D03B8(A: Pointer; V: Single);
implementation
procedure sub_007D03B8(A: Pointer; V: Single);
begin PRSA0(PRP1C(PRPC8(A)^.F)^.F)^.F := V; end;
end.
