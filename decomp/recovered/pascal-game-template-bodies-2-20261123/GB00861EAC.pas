unit GB00861EAC;
interface
type
RA34 = packed record Pad: array[0..51] of Byte; F: AnsiString; end; PRA34 = ^RA34;
RPC = packed record Pad: array[0..11] of Byte; F: Pointer; end; PRPC = ^RPC;
procedure sub_00861EAC(A: Pointer; const S: AnsiString);
implementation
procedure sub_00861EAC(A: Pointer; const S: AnsiString);
begin PRA34(PRPC(A)^.F)^.F := S; end;
end.
