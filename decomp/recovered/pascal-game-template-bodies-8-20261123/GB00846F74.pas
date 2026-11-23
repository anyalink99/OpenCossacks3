unit GB00846F74;
interface
type TSA = array[Byte] of AnsiString; PSA = ^TSA;
var dep_008FBCF8: PSA;
function sub_00846F74(V: Byte): AnsiString;
implementation
function sub_00846F74(V: Byte): AnsiString;
begin Result := dep_008FBCF8^[V]; end;
end.
