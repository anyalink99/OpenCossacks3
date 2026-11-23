unit GB005DED10;
interface
type
RP4 = packed record Pad: array[0..3] of Byte; F: Pointer; end; PRP4 = ^RP4;
procedure sub_005DED10(A: Pointer);
procedure dep_005DE980(A: Pointer);
implementation
procedure dep_005DE980(A: Pointer);
begin end;
procedure sub_005DED10(A: Pointer);
begin dep_005DE980(PRP4(A)^.F); end;
end.
