unit GB00753B84;
interface
type
RP150 = packed record Pad: array[0..335] of Byte; F: Pointer; end; PRP150 = ^RP150;
procedure sub_00753B84(A: Pointer);
procedure dep_0087119C(A: Pointer);
implementation
procedure dep_0087119C(A: Pointer);
begin end;
procedure sub_00753B84(A: Pointer);
begin dep_0087119C(PRP150(A)^.F); end;
end.
