unit GB005E3A54;
interface
type
RP64 = packed record Pad: array[0..99] of Byte; F: Pointer; end; PRP64 = ^RP64;
procedure sub_005E3A54(A: Pointer);
procedure dep_005E26F0(A: Pointer);
implementation
procedure dep_005E26F0(A: Pointer);
begin end;
procedure sub_005E3A54(A: Pointer);
begin dep_005E26F0(PRP64(A)^.F); end;
end.
