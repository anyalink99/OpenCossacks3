unit GB007D0478;
interface
type
RBAC = packed record Pad: array[0..171] of Byte; F: Byte; end; PRBAC = ^RBAC;
RP1C = packed record Pad: array[0..27] of Byte; F: Pointer; end; PRP1C = ^RP1C;
RPC8 = packed record Pad: array[0..199] of Byte; F: Pointer; end; PRPC8 = ^RPC8;
procedure sub_007D0478(A: Pointer; V: Byte);
implementation
procedure sub_007D0478(A: Pointer; V: Byte);
begin PRBAC(PRP1C(PRPC8(A)^.F)^.F)^.F := V; end;
end.
