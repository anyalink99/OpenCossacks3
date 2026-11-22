unit GB00861E94;
interface
type
RA34 = packed record Pad: array[0..51] of Byte; F: AnsiString; end; PRA34 = ^RA34;
RPC = packed record Pad: array[0..11] of Byte; F: Pointer; end; PRPC = ^RPC;
function sub_00861E94(A: Pointer): AnsiString;
implementation
function sub_00861E94(A: Pointer): AnsiString;
begin Result := PRA34(PRPC(A)^.F)^.F; end;
end.
