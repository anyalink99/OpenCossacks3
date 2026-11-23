unit GB007CE430;
interface
type
RA34 = packed record Pad: array[0..51] of Byte; F: AnsiString; end; PRA34 = ^RA34;
RP1C = packed record Pad: array[0..27] of Byte; F: Pointer; end; PRP1C = ^RP1C;
RPC8 = packed record Pad: array[0..199] of Byte; F: Pointer; end; PRPC8 = ^RPC8;
function sub_007CE430(A: Pointer): AnsiString;
implementation
function sub_007CE430(A: Pointer): AnsiString;
begin Result := PRA34(PRP1C(PRPC8(A)^.F)^.F)^.F; end;
end.
