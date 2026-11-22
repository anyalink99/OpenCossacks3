unit GB008831B4;
interface
type
RP68 = packed record Pad: array[0..103] of Byte; F: Pointer; end; PRP68 = ^RP68;
procedure sub_008831B4(A: Pointer);
procedure dep_004EF2C0(A: Pointer);
implementation
procedure dep_004EF2C0(A: Pointer);
begin end;
procedure sub_008831B4(A: Pointer);
begin dep_004EF2C0(PRP68(A)^.F); end;
end.
