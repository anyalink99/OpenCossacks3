unit GB0081B940;
interface
type
RP174 = packed record Pad: array[0..371] of Byte; F: Pointer; end; PRP174 = ^RP174;
procedure sub_0081B940(A: Pointer);
procedure dep_0082ABD4(A: Pointer);
implementation
procedure dep_0082ABD4(A: Pointer);
begin end;
procedure sub_0081B940(A: Pointer);
begin dep_0082ABD4(PRP174(A)^.F); end;
end.
