unit GB005F7D00;
interface
type
RP188 = packed record Pad: array[0..391] of Byte; F: Pointer; end; PRP188 = ^RP188;
procedure sub_005F7D00(A: Pointer);
procedure dep_004EF2C0(A: Pointer);
implementation
procedure dep_004EF2C0(A: Pointer);
begin end;
procedure sub_005F7D00(A: Pointer);
begin dep_004EF2C0(PRP188(A)^.F); end;
end.
