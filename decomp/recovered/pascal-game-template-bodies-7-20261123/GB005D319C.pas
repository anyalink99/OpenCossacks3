unit GB005D319C;
interface
type
RPC = packed record Pad: array[0..11] of Byte; F: Pointer; end; PRPC = ^RPC;
procedure sub_005D319C(A: Pointer);
procedure dep_005D06A4(A: Pointer);
implementation
procedure dep_005D06A4(A: Pointer);
begin end;
procedure sub_005D319C(A: Pointer);
begin dep_005D06A4(PRPC(A)^.F); end;
end.
