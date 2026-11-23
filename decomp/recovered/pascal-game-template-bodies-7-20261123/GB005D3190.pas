unit GB005D3190;
interface
type
RPC = packed record Pad: array[0..11] of Byte; F: Pointer; end; PRPC = ^RPC;
procedure sub_005D3190(A: Pointer);
procedure dep_005D0684(A: Pointer);
implementation
procedure dep_005D0684(A: Pointer);
begin end;
procedure sub_005D3190(A: Pointer);
begin dep_005D0684(PRPC(A)^.F); end;
end.
