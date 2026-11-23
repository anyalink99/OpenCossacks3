unit GB0051AA34;
interface
type
RP34 = packed record Pad: array[0..51] of Byte; F: Pointer; end; PRP34 = ^RP34;
procedure sub_0051AA34(A: Pointer);
procedure dep_0089E038(A: Pointer);
implementation
procedure dep_0089E038(A: Pointer);
begin end;
procedure sub_0051AA34(A: Pointer);
begin dep_0089E038(PRP34(A)^.F); end;
end.
