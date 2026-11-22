unit GB007C4E98;
interface
type
RPA4 = packed record Pad: array[0..163] of Byte; F: Pointer; end; PRPA4 = ^RPA4;
procedure sub_007C4E98(A: Pointer);
procedure dep_00568FF8(A: Pointer);
implementation
procedure dep_00568FF8(A: Pointer);
begin end;
procedure sub_007C4E98(A: Pointer);
begin dep_00568FF8(PRPA4(A)^.F); end;
end.
