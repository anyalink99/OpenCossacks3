unit GB006057E8;
interface
type
RP14 = packed record Pad: array[0..19] of Byte; F: Pointer; end; PRP14 = ^RP14;
procedure sub_006057E8(A: Pointer);
procedure dep_00425DDC(A: Pointer);
implementation
procedure dep_00425DDC(A: Pointer);
begin end;
procedure sub_006057E8(A: Pointer);
begin dep_00425DDC(PRP14(A)^.F); end;
end.
