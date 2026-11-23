unit GB0057A300;
interface
type
RP208 = packed record Pad: array[0..519] of Byte; F: Pointer; end; PRP208 = ^RP208;
procedure sub_0057A300(A: Pointer);
procedure dep_004D1898(A: Pointer);
implementation
procedure dep_004D1898(A: Pointer);
begin end;
procedure sub_0057A300(A: Pointer);
begin dep_004D1898(PRP208(A)^.F); end;
end.
