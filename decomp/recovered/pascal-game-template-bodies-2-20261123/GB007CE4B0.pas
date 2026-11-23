unit GB007CE4B0;
interface
type
RA38 = packed record Pad: array[0..55] of Byte; F: AnsiString; end; PRA38 = ^RA38;
RP1C = packed record Pad: array[0..27] of Byte; F: Pointer; end; PRP1C = ^RP1C;
RPC8 = packed record Pad: array[0..199] of Byte; F: Pointer; end; PRPC8 = ^RPC8;
function sub_007CE4B0(A: Pointer): AnsiString;
implementation
function sub_007CE4B0(A: Pointer): AnsiString;
begin Result := PRA38(PRP1C(PRPC8(A)^.F)^.F)^.F; end;
end.
