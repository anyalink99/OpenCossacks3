unit GB005E3A60;
interface
type
RP64 = packed record Pad: array[0..99] of Byte; F: Pointer; end; PRP64 = ^RP64;
procedure sub_005E3A60(A: Pointer);
procedure dep_005E26E8(A: Pointer);
implementation
procedure dep_005E26E8(A: Pointer);
begin end;
procedure sub_005E3A60(A: Pointer);
begin dep_005E26E8(PRP64(A)^.F); end;
end.
