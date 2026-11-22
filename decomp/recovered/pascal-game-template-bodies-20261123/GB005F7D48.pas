unit GB005F7D48;
interface
type
RP190 = packed record Pad: array[0..399] of Byte; F: Pointer; end; PRP190 = ^RP190;
procedure sub_005F7D48(A: Pointer);
procedure dep_004EF2C0(A: Pointer);
implementation
procedure dep_004EF2C0(A: Pointer);
begin end;
procedure sub_005F7D48(A: Pointer);
begin dep_004EF2C0(PRP190(A)^.F); end;
end.
