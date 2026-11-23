unit GB00888B70;
interface
var dep_008FAFA4: array[Byte] of AnsiString;
function sub_00888B70(V: Byte): AnsiString;
implementation
function sub_00888B70(V: Byte): AnsiString;
begin Result := dep_008FAFA4[V]; end;
end.
