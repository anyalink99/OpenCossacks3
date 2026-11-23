unit GB008471DC;
interface
type TSA = array[Byte] of AnsiString; PSA = ^TSA;
var dep_008FBA98: PSA;
function sub_008471DC(V: Byte): AnsiString;
implementation
function sub_008471DC(V: Byte): AnsiString;
begin Result := dep_008FBA98^[V]; end;
end.
