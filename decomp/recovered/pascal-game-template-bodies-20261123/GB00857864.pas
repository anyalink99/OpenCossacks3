unit GB00857864;
interface
type
RP16C = packed record Pad: array[0..363] of Byte; F: Pointer; end; PRP16C = ^RP16C;
procedure sub_00857864(A: Pointer);
procedure dep_0089DD90(A: Pointer);
implementation
procedure dep_0089DD90(A: Pointer);
begin end;
procedure sub_00857864(A: Pointer);
begin dep_0089DD90(PRP16C(A)^.F); end;
end.
