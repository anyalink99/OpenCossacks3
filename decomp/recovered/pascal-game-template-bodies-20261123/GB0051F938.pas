unit GB0051F938;
interface
type
RP50 = packed record Pad: array[0..79] of Byte; F: Pointer; end; PRP50 = ^RP50;
procedure sub_0051F938(A: Pointer);
procedure dep_0089E038(A: Pointer);
implementation
procedure dep_0089E038(A: Pointer);
begin end;
procedure sub_0051F938(A: Pointer);
begin dep_0089E038(PRP50(A)^.F); end;
end.
