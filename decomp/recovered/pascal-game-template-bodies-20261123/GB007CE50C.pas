unit GB007CE50C;
interface
type
RBBD = packed record Pad: array[0..188] of Byte; F: Byte; end; PRBBD = ^RBBD;
RP1C = packed record Pad: array[0..27] of Byte; F: Pointer; end; PRP1C = ^RP1C;
RPC8 = packed record Pad: array[0..199] of Byte; F: Pointer; end; PRPC8 = ^RPC8;
procedure sub_007CE50C(A: Pointer; V: Byte);
implementation
procedure sub_007CE50C(A: Pointer; V: Byte);
begin PRBBD(PRP1C(PRPC8(A)^.F)^.F)^.F := V; end;
end.
