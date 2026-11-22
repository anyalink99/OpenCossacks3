unit GB0078EC30;
interface
type
RP18 = packed record Pad: array[0..23] of Byte; F: Pointer; end; PRP18 = ^RP18;
procedure sub_0078EC30(A: Pointer);
procedure dep_0078E0A8(A: Pointer);
implementation
procedure dep_0078E0A8(A: Pointer);
begin end;
procedure sub_0078EC30(A: Pointer);
begin dep_0078E0A8(PRP18(A)^.F); end;
end.
