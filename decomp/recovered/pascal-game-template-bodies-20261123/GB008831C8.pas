unit GB008831C8;
interface
type
RP68 = packed record Pad: array[0..103] of Byte; F: Pointer; end; PRP68 = ^RP68;
procedure sub_008831C8(A: Pointer);
procedure dep_004EF2AC(A: Pointer);
implementation
procedure dep_004EF2AC(A: Pointer);
begin end;
procedure sub_008831C8(A: Pointer);
begin dep_004EF2AC(PRP68(A)^.F); end;
end.
