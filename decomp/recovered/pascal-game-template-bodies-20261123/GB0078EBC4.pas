unit GB0078EBC4;
interface
type
RP14 = packed record Pad: array[0..19] of Byte; F: Pointer; end; PRP14 = ^RP14;
procedure sub_0078EBC4(A: Pointer);
procedure dep_0089E038(A: Pointer);
implementation
procedure dep_0089E038(A: Pointer);
begin end;
procedure sub_0078EBC4(A: Pointer);
begin dep_0089E038(PRP14(A)^.F); end;
end.
