unit GB00567BA8;
interface
type
RA174 = packed record Pad: array[0..371] of Byte; F: AnsiString; end; PRA174 = ^RA174;
RPC = packed record Pad: array[0..11] of Byte; F: Pointer; end; PRPC = ^RPC;
procedure sub_00567BA8(A: Pointer; const S: AnsiString);
implementation
procedure sub_00567BA8(A: Pointer; const S: AnsiString);
begin PRA174(PRPC(A)^.F)^.F := S; end;
end.
