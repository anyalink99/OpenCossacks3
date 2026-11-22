unit GB005F7D3C;
interface
type
RP1A8 = packed record Pad: array[0..423] of Byte; F: Pointer; end; PRP1A8 = ^RP1A8;
procedure sub_005F7D3C(A: Pointer);
procedure dep_004EF2C0(A: Pointer);
implementation
procedure dep_004EF2C0(A: Pointer);
begin end;
procedure sub_005F7D3C(A: Pointer);
begin dep_004EF2C0(PRP1A8(A)^.F); end;
end.
