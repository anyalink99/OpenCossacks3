unit GB0078E458;
interface
type
RCC = packed record Pad: array[0..11] of Byte; F: Cardinal; end; PRCC = ^RCC;
RP18 = packed record Pad: array[0..23] of Byte; F: Pointer; end; PRP18 = ^RP18;
procedure sub_0078E458(A: Pointer; V: Cardinal);
implementation
procedure sub_0078E458(A: Pointer; V: Cardinal);
begin PRCC(PRP18(A)^.F)^.F := V; end;
end.
