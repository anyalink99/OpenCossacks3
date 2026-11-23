unit GB00766C8C;
interface
var dep_008FA554: array[Byte] of AnsiString;
function sub_00766C8C(V: Byte): AnsiString;
implementation
function sub_00766C8C(V: Byte): AnsiString;
begin Result := dep_008FA554[V]; end;
end.
