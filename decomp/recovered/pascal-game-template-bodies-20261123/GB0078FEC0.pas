unit GB0078FEC0;
interface
type
RP30 = packed record Pad: array[0..47] of Byte; F: Pointer; end; PRP30 = ^RP30;
procedure sub_0078FEC0(A: Pointer);
procedure dep_0089DF38(A: Pointer);
implementation
procedure dep_0089DF38(A: Pointer);
begin end;
procedure sub_0078FEC0(A: Pointer);
begin dep_0089DF38(PRP30(A)^.F); end;
end.
