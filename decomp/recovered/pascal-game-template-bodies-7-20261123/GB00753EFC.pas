unit GB00753EFC;
interface
type
RP160 = packed record Pad: array[0..351] of Byte; F: Pointer; end; PRP160 = ^RP160;
procedure sub_00753EFC(A: Pointer);
procedure dep_0087119C(A: Pointer);
implementation
procedure dep_0087119C(A: Pointer);
begin end;
procedure sub_00753EFC(A: Pointer);
begin dep_0087119C(PRP160(A)^.F); end;
end.
