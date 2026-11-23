unit GB004EB2D0;
interface
type
RP30 = packed record Pad: array[0..47] of Byte; F: Pointer; end; PRP30 = ^RP30;
procedure sub_004EB2D0(A: Pointer);
procedure dep_00435514(A: Pointer);
implementation
procedure dep_00435514(A: Pointer);
begin end;
procedure sub_004EB2D0(A: Pointer);
begin dep_00435514(PRP30(A)^.F); end;
end.
