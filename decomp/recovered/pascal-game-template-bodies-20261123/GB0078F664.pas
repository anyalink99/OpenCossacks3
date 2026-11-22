unit GB0078F664;
interface
type
RP24 = packed record Pad: array[0..35] of Byte; F: Pointer; end; PRP24 = ^RP24;
procedure sub_0078F664(A: Pointer);
procedure dep_00863A38(A: Pointer);
implementation
procedure dep_00863A38(A: Pointer);
begin end;
procedure sub_0078F664(A: Pointer);
begin dep_00863A38(PRP24(A)^.F); end;
end.
