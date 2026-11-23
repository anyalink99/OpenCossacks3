unit GB0057D968;
interface
var dep_008F7080: array[Byte] of AnsiString;
function sub_0057D968(V: Byte): AnsiString;
implementation
function sub_0057D968(V: Byte): AnsiString;
begin Result := dep_008F7080[V]; end;
end.
