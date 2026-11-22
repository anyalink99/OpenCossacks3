unit GB005F73EC;
interface
type
RA3C = packed record Pad: array[0..59] of Byte; F: AnsiString; end; PRA3C = ^RA3C;
RP19C = packed record Pad: array[0..411] of Byte; F: Pointer; end; PRP19C = ^RP19C;
function sub_005F73EC(A: Pointer): AnsiString;
implementation
function sub_005F73EC(A: Pointer): AnsiString;
begin Result := PRA3C(PRP19C(A)^.F)^.F; end;
end.
