unit GB004EB2C4;
interface
type
RP30 = packed record Pad: array[0..47] of Byte; F: Pointer; end; PRP30 = ^RP30;
procedure sub_004EB2C4(A: Pointer);
procedure dep_004354FC(A: Pointer);
implementation
procedure dep_004354FC(A: Pointer);
begin end;
procedure sub_004EB2C4(A: Pointer);
begin dep_004354FC(PRP30(A)^.F); end;
end.
