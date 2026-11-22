unit GB007D04EC;
interface
type
RBB4 = packed record Pad: array[0..179] of Byte; F: Byte; end; PRBB4 = ^RBB4;
RP1C = packed record Pad: array[0..27] of Byte; F: Pointer; end; PRP1C = ^RP1C;
RPC8 = packed record Pad: array[0..199] of Byte; F: Pointer; end; PRPC8 = ^RPC8;
procedure sub_007D04EC(A: Pointer; V: Byte);
implementation
procedure sub_007D04EC(A: Pointer; V: Byte);
begin PRBB4(PRP1C(PRPC8(A)^.F)^.F)^.F := V; end;
end.
