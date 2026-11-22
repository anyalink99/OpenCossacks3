unit GB007D02FC;
interface
type
RB94 = packed record Pad: array[0..147] of Byte; F: Byte; end; PRB94 = ^RB94;
RP1C = packed record Pad: array[0..27] of Byte; F: Pointer; end; PRP1C = ^RP1C;
RPC8 = packed record Pad: array[0..199] of Byte; F: Pointer; end; PRPC8 = ^RPC8;
procedure sub_007D02FC(A: Pointer; V: Byte);
implementation
procedure sub_007D02FC(A: Pointer; V: Byte);
begin PRB94(PRP1C(PRPC8(A)^.F)^.F)^.F := V; end;
end.
