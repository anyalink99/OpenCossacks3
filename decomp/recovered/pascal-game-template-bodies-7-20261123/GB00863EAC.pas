unit GB00863EAC;
interface
type
RP14 = packed record Pad: array[0..19] of Byte; F: Pointer; end; PRP14 = ^RP14;
procedure sub_00863EAC(A: Pointer);
procedure dep_0089DEC0(A: Pointer);
implementation
procedure dep_0089DEC0(A: Pointer);
begin end;
procedure sub_00863EAC(A: Pointer);
begin dep_0089DEC0(PRP14(A)^.F); end;
end.
