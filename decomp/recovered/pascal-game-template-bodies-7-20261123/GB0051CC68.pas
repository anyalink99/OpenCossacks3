unit GB0051CC68;
interface
type
RP60 = packed record Pad: array[0..95] of Byte; F: Pointer; end; PRP60 = ^RP60;
procedure sub_0051CC68(A: Pointer);
procedure dep_0089DD90(A: Pointer);
implementation
procedure dep_0089DD90(A: Pointer);
begin end;
procedure sub_0051CC68(A: Pointer);
begin dep_0089DD90(PRP60(A)^.F); end;
end.
