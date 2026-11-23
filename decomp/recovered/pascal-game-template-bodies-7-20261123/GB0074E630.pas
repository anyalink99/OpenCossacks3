unit GB0074E630;
interface
type
RB8C = packed record Pad: array[0..139] of Byte; F: Byte; end; PRB8C = ^RB8C;
RP14 = packed record Pad: array[0..19] of Byte; F: Pointer; end; PRP14 = ^RP14;
RP5C = packed record Pad: array[0..91] of Byte; F: Pointer; end; PRP5C = ^RP5C;
procedure sub_0074E630(A: Pointer; V: Byte);
implementation
procedure sub_0074E630(A: Pointer; V: Byte);
begin PRB8C(PRP5C(PRP14(A)^.F)^.F)^.F := V; end;
end.
