unit GB0078EDF8;
interface
type
RP18 = packed record Pad: array[0..23] of Byte; F: Pointer; end; PRP18 = ^RP18;
procedure sub_0078EDF8(A: Pointer);
procedure dep_0078E108(A: Pointer);
implementation
procedure dep_0078E108(A: Pointer);
begin end;
procedure sub_0078EDF8(A: Pointer);
begin dep_0078E108(PRP18(A)^.F); end;
end.
