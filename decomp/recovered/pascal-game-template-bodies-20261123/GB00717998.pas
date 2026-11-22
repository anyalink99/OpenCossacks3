unit GB00717998;
interface
type
RP54 = packed record Pad: array[0..83] of Byte; F: Pointer; end; PRP54 = ^RP54;
procedure sub_00717998(A: Pointer);
procedure dep_0057D3A8(A: Pointer);
implementation
procedure dep_0057D3A8(A: Pointer);
begin end;
procedure sub_00717998(A: Pointer);
begin dep_0057D3A8(PRP54(A)^.F); end;
end.
