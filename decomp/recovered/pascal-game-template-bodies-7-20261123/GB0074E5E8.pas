unit GB0074E5E8;
interface
type
RB56 = packed record Pad: array[0..85] of Byte; F: Byte; end; PRB56 = ^RB56;
RP14 = packed record Pad: array[0..19] of Byte; F: Pointer; end; PRP14 = ^RP14;
RP5C = packed record Pad: array[0..91] of Byte; F: Pointer; end; PRP5C = ^RP5C;
procedure sub_0074E5E8(A: Pointer; V: Byte);
implementation
procedure sub_0074E5E8(A: Pointer; V: Byte);
begin PRB56(PRP5C(PRP14(A)^.F)^.F)^.F := V; end;
end.
