unit GB0079ABE4;
interface
type
RP38 = packed record Pad: array[0..55] of Byte; F: Pointer; end; PRP38 = ^RP38;
RS3C = packed record Pad: array[0..59] of Byte; F: Single; end; PRS3C = ^RS3C;
procedure sub_0079ABE4(A: Pointer; V: Single);
implementation
procedure sub_0079ABE4(A: Pointer; V: Single);
begin PRS3C(PRP38(A)^.F)^.F := V; end;
end.
