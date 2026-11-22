unit GB00573BD8;
interface
type
RP4 = packed record Pad: array[0..3] of Byte; F: Pointer; end; PRP4 = ^RP4;
procedure sub_00573BD8(A: Pointer);
procedure dep_00573DD8(A: Pointer);
implementation
procedure dep_00573DD8(A: Pointer);
begin end;
procedure sub_00573BD8(A: Pointer);
begin dep_00573DD8(PRP4(A)^.F); end;
end.
