unit GB007D0390;
interface
type
RB9D = packed record Pad: array[0..156] of Byte; F: Byte; end; PRB9D = ^RB9D;
RP1C = packed record Pad: array[0..27] of Byte; F: Pointer; end; PRP1C = ^RP1C;
RPC8 = packed record Pad: array[0..199] of Byte; F: Pointer; end; PRPC8 = ^RPC8;
procedure sub_007D0390(A: Pointer; V: Byte);
implementation
procedure sub_007D0390(A: Pointer; V: Byte);
begin PRB9D(PRP1C(PRPC8(A)^.F)^.F)^.F := V; end;
end.
