unit GB005F745C;
interface
type
RA3C = packed record Pad: array[0..59] of Byte; F: AnsiString; end; PRA3C = ^RA3C;
RP190 = packed record Pad: array[0..399] of Byte; F: Pointer; end; PRP190 = ^RP190;
function sub_005F745C(A: Pointer): AnsiString;
implementation
function sub_005F745C(A: Pointer): AnsiString;
begin Result := PRA3C(PRP190(A)^.F)^.F; end;
end.
