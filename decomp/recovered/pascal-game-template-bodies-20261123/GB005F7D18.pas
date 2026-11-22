unit GB005F7D18;
interface
type
RP1A4 = packed record Pad: array[0..419] of Byte; F: Pointer; end; PRP1A4 = ^RP1A4;
procedure sub_005F7D18(A: Pointer);
procedure dep_004EF2C0(A: Pointer);
implementation
procedure dep_004EF2C0(A: Pointer);
begin end;
procedure sub_005F7D18(A: Pointer);
begin dep_004EF2C0(PRP1A4(A)^.F); end;
end.
