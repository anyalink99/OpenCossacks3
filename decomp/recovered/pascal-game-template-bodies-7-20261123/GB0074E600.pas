unit GB0074E600;
interface
type
RB54 = packed record Pad: array[0..83] of Byte; F: Byte; end; PRB54 = ^RB54;
RP14 = packed record Pad: array[0..19] of Byte; F: Pointer; end; PRP14 = ^RP14;
RP5C = packed record Pad: array[0..91] of Byte; F: Pointer; end; PRP5C = ^RP5C;
procedure sub_0074E600(A: Pointer; V: Byte);
implementation
procedure sub_0074E600(A: Pointer; V: Byte);
begin PRB54(PRP5C(PRP14(A)^.F)^.F)^.F := V; end;
end.
