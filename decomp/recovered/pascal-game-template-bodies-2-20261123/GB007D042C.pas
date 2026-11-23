unit GB007D042C;
interface
type
RP1C = packed record Pad: array[0..27] of Byte; F: Pointer; end; PRP1C = ^RP1C;
RPC8 = packed record Pad: array[0..199] of Byte; F: Pointer; end; PRPC8 = ^RPC8;
RSA8 = packed record Pad: array[0..167] of Byte; F: Single; end; PRSA8 = ^RSA8;
procedure sub_007D042C(A: Pointer; V: Single);
implementation
procedure sub_007D042C(A: Pointer; V: Single);
begin PRSA8(PRP1C(PRPC8(A)^.F)^.F)^.F := V; end;
end.
