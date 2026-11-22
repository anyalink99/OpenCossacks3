unit GB00567B8C;
interface
type
RA174 = packed record Pad: array[0..371] of Byte; F: AnsiString; end; PRA174 = ^RA174;
RPC = packed record Pad: array[0..11] of Byte; F: Pointer; end; PRPC = ^RPC;
function sub_00567B8C(A: Pointer): AnsiString;
implementation
function sub_00567B8C(A: Pointer): AnsiString;
begin Result := PRA174(PRPC(A)^.F)^.F; end;
end.
