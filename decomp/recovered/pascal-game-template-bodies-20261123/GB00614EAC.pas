unit GB00614EAC;
interface
type
RP10 = packed record Pad: array[0..15] of Byte; F: Pointer; end; PRP10 = ^RP10;
procedure sub_00614EAC(A: Pointer);
procedure dep_0089DE54(A: Pointer);
implementation
procedure dep_0089DE54(A: Pointer);
begin end;
procedure sub_00614EAC(A: Pointer);
begin dep_0089DE54(PRP10(A)^.F); end;
end.
