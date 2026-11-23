unit GB00847234;
interface
type TSA = array[Byte] of AnsiString; PSA = ^TSA;
var dep_008FC654: PSA;
function sub_00847234(V: Byte): AnsiString;
implementation
function sub_00847234(V: Byte): AnsiString;
begin Result := dep_008FC654^[V]; end;
end.
