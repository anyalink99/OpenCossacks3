unit GB004F00C0;
interface
type
RP18 = packed record Pad: array[0..23] of Byte; F: Pointer; end; PRP18 = ^RP18;
procedure sub_004F00C0(A: Pointer);
procedure dep_004EF554(A: Pointer);
implementation
procedure dep_004EF554(A: Pointer);
begin end;
procedure sub_004F00C0(A: Pointer);
begin dep_004EF554(PRP18(A)^.F); end;
end.
