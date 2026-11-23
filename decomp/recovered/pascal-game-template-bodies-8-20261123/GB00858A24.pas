unit GB00858A24;
interface
var dep_008FAC80: array[Byte] of AnsiString;
function sub_00858A24(V: Byte): AnsiString;
implementation
function sub_00858A24(V: Byte): AnsiString;
begin Result := dep_008FAC80[V]; end;
end.
