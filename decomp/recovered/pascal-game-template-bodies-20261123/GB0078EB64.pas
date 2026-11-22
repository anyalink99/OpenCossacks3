unit GB0078EB64;
interface
type
RP10 = packed record Pad: array[0..15] of Byte; F: Pointer; end; PRP10 = ^RP10;
procedure sub_0078EB64(A: Pointer);
procedure dep_0089E038(A: Pointer);
implementation
procedure dep_0089E038(A: Pointer);
begin end;
procedure sub_0078EB64(A: Pointer);
begin dep_0089E038(PRP10(A)^.F); end;
end.
