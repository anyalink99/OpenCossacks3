unit GB005F737C;
interface
type
RA3C = packed record Pad: array[0..59] of Byte; F: AnsiString; end; PRA3C = ^RA3C;
RP194 = packed record Pad: array[0..403] of Byte; F: Pointer; end; PRP194 = ^RP194;
function sub_005F737C(A: Pointer): AnsiString;
implementation
function sub_005F737C(A: Pointer): AnsiString;
begin Result := PRA3C(PRP194(A)^.F)^.F; end;
end.
