unit GB0057C65C;
interface
type
RP30 = packed record Pad: array[0..47] of Byte; F: Pointer; end; PRP30 = ^RP30;
procedure sub_0057C65C(A: Pointer);
procedure dep_0057B8D8(A: Pointer);
implementation
procedure dep_0057B8D8(A: Pointer);
begin end;
procedure sub_0057C65C(A: Pointer);
begin dep_0057B8D8(PRP30(A)^.F); end;
end.
