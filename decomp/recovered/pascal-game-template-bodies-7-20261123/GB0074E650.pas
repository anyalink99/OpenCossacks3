unit GB0074E650;
interface
type
RB8D = packed record Pad: array[0..140] of Byte; F: Byte; end; PRB8D = ^RB8D;
RP14 = packed record Pad: array[0..19] of Byte; F: Pointer; end; PRP14 = ^RP14;
RP5C = packed record Pad: array[0..91] of Byte; F: Pointer; end; PRP5C = ^RP5C;
procedure sub_0074E650(A: Pointer; V: Byte);
implementation
procedure sub_0074E650(A: Pointer; V: Byte);
begin PRB8D(PRP5C(PRP14(A)^.F)^.F)^.F := V; end;
end.
