unit GB0078E2E0;
interface
type
RP4 = packed record Pad: array[0..3] of Byte; F: Pointer; end; PRP4 = ^RP4;
procedure sub_0078E2E0(A: Pointer);
procedure dep_0078F8BC(A: Pointer);
implementation
procedure dep_0078F8BC(A: Pointer);
begin end;
procedure sub_0078E2E0(A: Pointer);
begin dep_0078F8BC(PRP4(A)^.F); end;
end.
