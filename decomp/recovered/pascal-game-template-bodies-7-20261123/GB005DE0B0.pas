unit GB005DE0B0;
interface
type
RP4 = packed record Pad: array[0..3] of Byte; F: Pointer; end; PRP4 = ^RP4;
procedure sub_005DE0B0(A: Pointer);
procedure dep_0089E128(A: Pointer);
implementation
procedure dep_0089E128(A: Pointer);
begin end;
procedure sub_005DE0B0(A: Pointer);
begin dep_0089E128(PRP4(A)^.F); end;
end.
