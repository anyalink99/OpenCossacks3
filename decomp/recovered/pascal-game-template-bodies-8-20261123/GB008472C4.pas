unit GB008472C4;
interface
type TSA = array[Byte] of AnsiString; PSA = ^TSA;
var dep_008FBE08: PSA;
function sub_008472C4(V: Byte): AnsiString;
implementation
function sub_008472C4(V: Byte): AnsiString;
begin Result := dep_008FBE08^[V]; end;
end.
