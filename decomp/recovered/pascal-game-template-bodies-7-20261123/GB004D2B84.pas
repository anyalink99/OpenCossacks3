unit GB004D2B84;
interface
type
RP30 = packed record Pad: array[0..47] of Byte; F: Pointer; end; PRP30 = ^RP30;
procedure sub_004D2B84(A: Pointer);
procedure dep_004D2768(A: Pointer);
implementation
procedure dep_004D2768(A: Pointer);
begin end;
procedure sub_004D2B84(A: Pointer);
begin dep_004D2768(PRP30(A)^.F); end;
end.
