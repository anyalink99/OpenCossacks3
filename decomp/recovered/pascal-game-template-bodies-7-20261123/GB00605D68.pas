unit GB00605D68;
interface
type
RPC = packed record Pad: array[0..11] of Byte; F: Pointer; end; PRPC = ^RPC;
procedure sub_00605D68(A: Pointer);
procedure dep_00425DDC(A: Pointer);
implementation
procedure dep_00425DDC(A: Pointer);
begin end;
procedure sub_00605D68(A: Pointer);
begin dep_00425DDC(PRPC(A)^.F); end;
end.
