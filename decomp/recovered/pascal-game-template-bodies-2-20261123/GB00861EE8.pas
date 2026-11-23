unit GB00861EE8;
interface
type
RA38 = packed record Pad: array[0..55] of Byte; F: AnsiString; end; PRA38 = ^RA38;
RPC = packed record Pad: array[0..11] of Byte; F: Pointer; end; PRPC = ^RPC;
procedure sub_00861EE8(A: Pointer; const S: AnsiString);
implementation
procedure sub_00861EE8(A: Pointer; const S: AnsiString);
begin PRA38(PRPC(A)^.F)^.F := S; end;
end.
