unit GB0079F8A0;
interface
type
RP48 = packed record Pad: array[0..71] of Byte; F: Pointer; end; PRP48 = ^RP48;
procedure sub_0079F8A0(A: Pointer);
procedure dep_0079AF38(A: Pointer);
implementation
procedure dep_0079AF38(A: Pointer);
begin end;
procedure sub_0079F8A0(A: Pointer);
begin dep_0079AF38(PRP48(A)^.F); end;
end.
