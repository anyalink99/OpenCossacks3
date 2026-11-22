unit GB005F7440;
interface
type
RA3C = packed record Pad: array[0..59] of Byte; F: AnsiString; end; PRA3C = ^RA3C;
RP1A8 = packed record Pad: array[0..423] of Byte; F: Pointer; end; PRP1A8 = ^RP1A8;
function sub_005F7440(A: Pointer): AnsiString;
implementation
function sub_005F7440(A: Pointer): AnsiString;
begin Result := PRA3C(PRP1A8(A)^.F)^.F; end;
end.
