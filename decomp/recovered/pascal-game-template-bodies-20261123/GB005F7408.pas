unit GB005F7408;
interface
type
RA3C = packed record Pad: array[0..59] of Byte; F: AnsiString; end; PRA3C = ^RA3C;
RP18C = packed record Pad: array[0..395] of Byte; F: Pointer; end; PRP18C = ^RP18C;
function sub_005F7408(A: Pointer): AnsiString;
implementation
function sub_005F7408(A: Pointer): AnsiString;
begin Result := PRA3C(PRP18C(A)^.F)^.F; end;
end.
