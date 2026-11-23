unit GB007D0344;
interface
type
RP1C = packed record Pad: array[0..27] of Byte; F: Pointer; end; PRP1C = ^RP1C;
RPC8 = packed record Pad: array[0..199] of Byte; F: Pointer; end; PRPC8 = ^RPC8;
RS98 = packed record Pad: array[0..151] of Byte; F: Single; end; PRS98 = ^RS98;
procedure sub_007D0344(A: Pointer; V: Single);
implementation
procedure sub_007D0344(A: Pointer; V: Single);
begin PRS98(PRP1C(PRPC8(A)^.F)^.F)^.F := V; end;
end.
