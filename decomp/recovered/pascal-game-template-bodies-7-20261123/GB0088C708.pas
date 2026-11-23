unit GB0088C708;
interface
type
RP8C = packed record Pad: array[0..139] of Byte; F: Pointer; end; PRP8C = ^RP8C;
procedure sub_0088C708(A: Pointer);
procedure dep_00404574(A: Pointer);
implementation
procedure dep_00404574(A: Pointer);
begin end;
procedure sub_0088C708(A: Pointer);
begin dep_00404574(PRP8C(A)^.F); end;
end.
