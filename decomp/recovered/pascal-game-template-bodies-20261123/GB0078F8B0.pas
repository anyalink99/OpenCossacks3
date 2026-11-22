unit GB0078F8B0;
interface
type
RP34 = packed record Pad: array[0..51] of Byte; F: Pointer; end; PRP34 = ^RP34;
procedure sub_0078F8B0(A: Pointer);
procedure dep_00710218(A: Pointer);
implementation
procedure dep_00710218(A: Pointer);
begin end;
procedure sub_0078F8B0(A: Pointer);
begin dep_00710218(PRP34(A)^.F); end;
end.
