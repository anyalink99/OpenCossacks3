unit GB00888AD0;
interface
var dep_008FAF94: array[Byte] of AnsiString;
function sub_00888AD0(V: Byte): AnsiString;
implementation
function sub_00888AD0(V: Byte): AnsiString;
begin Result := dep_008FAF94[V]; end;
end.
