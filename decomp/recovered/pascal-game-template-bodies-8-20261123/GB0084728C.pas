unit GB0084728C;
interface
type TSA = array[Byte] of AnsiString; PSA = ^TSA;
var dep_008FC524: PSA;
function sub_0084728C(V: Byte): AnsiString;
implementation
function sub_0084728C(V: Byte): AnsiString;
begin Result := dep_008FC524^[V]; end;
end.
