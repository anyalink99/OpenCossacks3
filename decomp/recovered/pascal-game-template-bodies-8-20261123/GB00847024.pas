unit GB00847024;
interface
type TSA = array[Byte] of AnsiString; PSA = ^TSA;
var dep_008FBCF4: PSA;
function sub_00847024(V: Byte): AnsiString;
implementation
function sub_00847024(V: Byte): AnsiString;
begin Result := dep_008FBCF4^[V]; end;
end.
