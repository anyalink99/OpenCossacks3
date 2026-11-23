unit GB00579FA0;
interface
type
RP208 = packed record Pad: array[0..519] of Byte; F: Pointer; end; PRP208 = ^RP208;
procedure sub_00579FA0(A: Pointer);
procedure dep_004D2768(A: Pointer);
implementation
procedure dep_004D2768(A: Pointer);
begin end;
procedure sub_00579FA0(A: Pointer);
begin dep_004D2768(PRP208(A)^.F); end;
end.
