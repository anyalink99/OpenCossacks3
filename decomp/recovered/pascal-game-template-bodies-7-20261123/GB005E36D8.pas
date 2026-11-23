unit GB005E36D8;
interface
type
RP54 = packed record Pad: array[0..83] of Byte; F: Pointer; end; PRP54 = ^RP54;
procedure sub_005E36D8(A: Pointer);
procedure dep_005E26E8(A: Pointer);
implementation
procedure dep_005E26E8(A: Pointer);
begin end;
procedure sub_005E36D8(A: Pointer);
begin dep_005E26E8(PRP54(A)^.F); end;
end.
