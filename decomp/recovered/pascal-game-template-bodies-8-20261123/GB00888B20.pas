unit GB00888B20;
interface
var dep_008FAF9C: array[Byte] of AnsiString;
function sub_00888B20(V: Byte): AnsiString;
implementation
function sub_00888B20(V: Byte): AnsiString;
begin Result := dep_008FAF9C[V]; end;
end.
