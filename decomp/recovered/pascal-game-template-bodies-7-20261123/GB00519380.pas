unit GB00519380;
interface
type
RP34 = packed record Pad: array[0..51] of Byte; F: Pointer; end; PRP34 = ^RP34;
procedure sub_00519380(A: Pointer);
procedure dep_0089DD90(A: Pointer);
implementation
procedure dep_0089DD90(A: Pointer);
begin end;
procedure sub_00519380(A: Pointer);
begin dep_0089DD90(PRP34(A)^.F); end;
end.
