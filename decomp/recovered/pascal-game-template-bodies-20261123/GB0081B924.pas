unit GB0081B924;
interface
type
RP174 = packed record Pad: array[0..371] of Byte; F: Pointer; end; PRP174 = ^RP174;
procedure sub_0081B924(A: Pointer);
procedure dep_0082ABC8(A: Pointer);
implementation
procedure dep_0082ABC8(A: Pointer);
begin end;
procedure sub_0081B924(A: Pointer);
begin dep_0082ABC8(PRP174(A)^.F); end;
end.
