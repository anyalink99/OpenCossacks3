unit GB005F73B4;
interface
type
RA3C = packed record Pad: array[0..59] of Byte; F: AnsiString; end; PRA3C = ^RA3C;
RP188 = packed record Pad: array[0..391] of Byte; F: Pointer; end; PRP188 = ^RP188;
function sub_005F73B4(A: Pointer): AnsiString;
implementation
function sub_005F73B4(A: Pointer): AnsiString;
begin Result := PRA3C(PRP188(A)^.F)^.F; end;
end.
