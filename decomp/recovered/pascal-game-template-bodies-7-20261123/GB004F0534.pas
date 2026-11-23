unit GB004F0534;
interface
type
RPC = packed record Pad: array[0..11] of Byte; F: Pointer; end; PRPC = ^RPC;
procedure sub_004F0534(A: Pointer);
procedure dep_00424BA4(A: Pointer);
implementation
procedure dep_00424BA4(A: Pointer);
begin end;
procedure sub_004F0534(A: Pointer);
begin dep_00424BA4(PRPC(A)^.F); end;
end.
