unit GB00572B60;
interface
type
RP34 = packed record Pad: array[0..51] of Byte; F: Pointer; end; PRP34 = ^RP34;
procedure sub_00572B60(A: Pointer);
procedure dep_00425DDC(A: Pointer);
implementation
procedure dep_00425DDC(A: Pointer);
begin end;
procedure sub_00572B60(A: Pointer);
begin dep_00425DDC(PRP34(A)^.F); end;
end.
