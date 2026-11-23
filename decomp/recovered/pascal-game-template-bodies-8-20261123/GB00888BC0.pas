unit GB00888BC0;
interface
var dep_008FAFB0: array[Byte] of AnsiString;
function sub_00888BC0(V: Byte): AnsiString;
implementation
function sub_00888BC0(V: Byte): AnsiString;
begin Result := dep_008FAFB0[V]; end;
end.
