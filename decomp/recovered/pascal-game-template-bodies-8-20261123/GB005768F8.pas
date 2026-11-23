unit GB005768F8;
interface
var dep_008F6F8C: array[Byte] of AnsiString;
function sub_005768F8(V: Byte): AnsiString;
implementation
function sub_005768F8(V: Byte): AnsiString;
begin Result := dep_008F6F8C[V]; end;
end.
