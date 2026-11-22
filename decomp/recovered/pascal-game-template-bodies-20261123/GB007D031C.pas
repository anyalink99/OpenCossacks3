unit GB007D031C;
interface
type
RB95 = packed record Pad: array[0..148] of Byte; F: Byte; end; PRB95 = ^RB95;
RP1C = packed record Pad: array[0..27] of Byte; F: Pointer; end; PRP1C = ^RP1C;
RPC8 = packed record Pad: array[0..199] of Byte; F: Pointer; end; PRPC8 = ^RPC8;
procedure sub_007D031C(A: Pointer; V: Byte);
implementation
procedure sub_007D031C(A: Pointer; V: Byte);
begin PRB95(PRP1C(PRPC8(A)^.F)^.F)^.F := V; end;
end.
