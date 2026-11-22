unit GB007D0404;
interface
type
RBA5 = packed record Pad: array[0..164] of Byte; F: Byte; end; PRBA5 = ^RBA5;
RP1C = packed record Pad: array[0..27] of Byte; F: Pointer; end; PRP1C = ^RP1C;
RPC8 = packed record Pad: array[0..199] of Byte; F: Pointer; end; PRPC8 = ^RPC8;
procedure sub_007D0404(A: Pointer; V: Byte);
implementation
procedure sub_007D0404(A: Pointer; V: Byte);
begin PRBA5(PRP1C(PRPC8(A)^.F)^.F)^.F := V; end;
end.
