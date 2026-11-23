unit GB0053CF70;
interface
type
RP3C = packed record Pad: array[0..59] of Byte; F: Pointer; end; PRP3C = ^RP3C;
procedure sub_0053CF70(A: Pointer);
procedure dep_00424BA4(A: Pointer);
implementation
procedure dep_00424BA4(A: Pointer);
begin end;
procedure sub_0053CF70(A: Pointer);
begin dep_00424BA4(PRP3C(A)^.F); end;
end.
