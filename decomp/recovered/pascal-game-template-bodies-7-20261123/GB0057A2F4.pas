unit GB0057A2F4;
interface
type
RP208 = packed record Pad: array[0..519] of Byte; F: Pointer; end; PRP208 = ^RP208;
procedure sub_0057A2F4(A: Pointer);
procedure dep_004D1870(A: Pointer);
implementation
procedure dep_004D1870(A: Pointer);
begin end;
procedure sub_0057A2F4(A: Pointer);
begin dep_004D1870(PRP208(A)^.F); end;
end.
