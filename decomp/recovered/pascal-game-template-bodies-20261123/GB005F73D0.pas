unit GB005F73D0;
interface
type
RA3C = packed record Pad: array[0..59] of Byte; F: AnsiString; end; PRA3C = ^RA3C;
RP198 = packed record Pad: array[0..407] of Byte; F: Pointer; end; PRP198 = ^RP198;
function sub_005F73D0(A: Pointer): AnsiString;
implementation
function sub_005F73D0(A: Pointer): AnsiString;
begin Result := PRA3C(PRP198(A)^.F)^.F; end;
end.
