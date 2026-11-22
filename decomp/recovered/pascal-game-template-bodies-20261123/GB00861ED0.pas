unit GB00861ED0;
interface
type
RA38 = packed record Pad: array[0..55] of Byte; F: AnsiString; end; PRA38 = ^RA38;
RPC = packed record Pad: array[0..11] of Byte; F: Pointer; end; PRPC = ^RPC;
function sub_00861ED0(A: Pointer): AnsiString;
implementation
function sub_00861ED0(A: Pointer): AnsiString;
begin Result := PRA38(PRPC(A)^.F)^.F; end;
end.
