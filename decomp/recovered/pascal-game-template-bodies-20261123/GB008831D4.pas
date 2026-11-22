unit GB008831D4;
interface
type
RP44 = packed record Pad: array[0..67] of Byte; F: Pointer; end; PRP44 = ^RP44;
procedure sub_008831D4(A: Pointer);
procedure dep_0089E558(A: Pointer);
implementation
procedure dep_0089E558(A: Pointer);
begin end;
procedure sub_008831D4(A: Pointer);
begin dep_0089E558(PRP44(A)^.F); end;
end.
