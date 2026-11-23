unit GB005D31A8;
interface
type
RPC = packed record Pad: array[0..11] of Byte; F: Pointer; end; PRPC = ^RPC;
procedure sub_005D31A8(A: Pointer);
procedure dep_005D06C0(A: Pointer);
implementation
procedure dep_005D06C0(A: Pointer);
begin end;
procedure sub_005D31A8(A: Pointer);
begin dep_005D06C0(PRPC(A)^.F); end;
end.
