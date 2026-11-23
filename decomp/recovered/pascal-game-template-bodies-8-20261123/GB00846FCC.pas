unit GB00846FCC;
interface
type TSA = array[Byte] of AnsiString; PSA = ^TSA;
var dep_008FCD10: PSA;
function sub_00846FCC(V: Byte): AnsiString;
implementation
function sub_00846FCC(V: Byte): AnsiString;
begin Result := dep_008FCD10^[V]; end;
end.
