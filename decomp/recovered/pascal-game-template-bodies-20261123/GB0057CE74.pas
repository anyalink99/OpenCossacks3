unit GB0057CE74;
interface
type
RP34 = packed record Pad: array[0..51] of Byte; F: Pointer; end; PRP34 = ^RP34;
procedure sub_0057CE74(A: Pointer);
procedure dep_0048B2A0(A: Pointer);
implementation
procedure dep_0048B2A0(A: Pointer);
begin end;
procedure sub_0057CE74(A: Pointer);
begin dep_0048B2A0(PRP34(A)^.F); end;
end.
