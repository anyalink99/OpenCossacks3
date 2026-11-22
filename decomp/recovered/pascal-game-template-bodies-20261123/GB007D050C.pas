unit GB007D050C;
interface
type
RBB5 = packed record Pad: array[0..180] of Byte; F: Byte; end; PRBB5 = ^RBB5;
RP1C = packed record Pad: array[0..27] of Byte; F: Pointer; end; PRP1C = ^RP1C;
RPC8 = packed record Pad: array[0..199] of Byte; F: Pointer; end; PRPC8 = ^RPC8;
procedure sub_007D050C(A: Pointer; V: Byte);
implementation
procedure sub_007D050C(A: Pointer; V: Byte);
begin PRBB5(PRP1C(PRPC8(A)^.F)^.F)^.F := V; end;
end.
