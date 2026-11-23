unit GB004EB050;
interface
type
RP30 = packed record Pad: array[0..47] of Byte; F: Pointer; end; PRP30 = ^RP30;
procedure sub_004EB050(A: Pointer);
procedure dep_0088E770(A: Pointer);
implementation
procedure dep_0088E770(A: Pointer);
begin end;
procedure sub_004EB050(A: Pointer);
begin dep_0088E770(PRP30(A)^.F); end;
end.
