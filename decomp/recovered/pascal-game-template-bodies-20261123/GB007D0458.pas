unit GB007D0458;
interface
type
RBAD = packed record Pad: array[0..172] of Byte; F: Byte; end; PRBAD = ^RBAD;
RP1C = packed record Pad: array[0..27] of Byte; F: Pointer; end; PRP1C = ^RP1C;
RPC8 = packed record Pad: array[0..199] of Byte; F: Pointer; end; PRPC8 = ^RPC8;
procedure sub_007D0458(A: Pointer; V: Byte);
implementation
procedure sub_007D0458(A: Pointer; V: Byte);
begin PRBAD(PRP1C(PRPC8(A)^.F)^.F)^.F := V; end;
end.
