unit GB005F7CE8;
interface
type
RP194 = packed record Pad: array[0..403] of Byte; F: Pointer; end; PRP194 = ^RP194;
procedure sub_005F7CE8(A: Pointer);
procedure dep_004EF2C0(A: Pointer);
implementation
procedure dep_004EF2C0(A: Pointer);
begin end;
procedure sub_005F7CE8(A: Pointer);
begin dep_004EF2C0(PRP194(A)^.F); end;
end.
