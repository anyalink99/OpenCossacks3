unit GB007D0370;
interface
type
RB9C = packed record Pad: array[0..155] of Byte; F: Byte; end; PRB9C = ^RB9C;
RP1C = packed record Pad: array[0..27] of Byte; F: Pointer; end; PRP1C = ^RP1C;
RPC8 = packed record Pad: array[0..199] of Byte; F: Pointer; end; PRPC8 = ^RPC8;
procedure sub_007D0370(A: Pointer; V: Byte);
implementation
procedure sub_007D0370(A: Pointer; V: Byte);
begin PRB9C(PRP1C(PRPC8(A)^.F)^.F)^.F := V; end;
end.
