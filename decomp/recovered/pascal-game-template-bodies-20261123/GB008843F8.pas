unit GB008843F8;
interface
type
RPA0 = packed record Pad: array[0..159] of Byte; F: Pointer; end; PRPA0 = ^RPA0;
procedure sub_008843F8(A: Pointer);
procedure dep_0089DD90(A: Pointer);
implementation
procedure dep_0089DD90(A: Pointer);
begin end;
procedure sub_008843F8(A: Pointer);
begin dep_0089DD90(PRPA0(A)^.F); end;
end.
