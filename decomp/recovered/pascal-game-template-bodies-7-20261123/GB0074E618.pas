unit GB0074E618;
interface
type
RB55 = packed record Pad: array[0..84] of Byte; F: Byte; end; PRB55 = ^RB55;
RP14 = packed record Pad: array[0..19] of Byte; F: Pointer; end; PRP14 = ^RP14;
RP5C = packed record Pad: array[0..91] of Byte; F: Pointer; end; PRP5C = ^RP5C;
procedure sub_0074E618(A: Pointer; V: Byte);
implementation
procedure sub_0074E618(A: Pointer; V: Byte);
begin PRB55(PRP5C(PRP14(A)^.F)^.F)^.F := V; end;
end.
