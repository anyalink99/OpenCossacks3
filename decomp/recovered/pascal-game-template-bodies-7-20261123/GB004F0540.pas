unit GB004F0540;
interface
type
RPC = packed record Pad: array[0..11] of Byte; F: Pointer; end; PRPC = ^RPC;
procedure sub_004F0540(A: Pointer);
procedure dep_00424EEC(A: Pointer);
implementation
procedure dep_00424EEC(A: Pointer);
begin end;
procedure sub_004F0540(A: Pointer);
begin dep_00424EEC(PRPC(A)^.F); end;
end.
