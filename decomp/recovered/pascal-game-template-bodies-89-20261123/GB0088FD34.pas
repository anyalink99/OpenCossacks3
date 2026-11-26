unit GB0088FD34;
interface
var dep_008FB224: array[19..22] of Integer;
type
TX = class(TObject)
  function sub_0088FD34(V: Integer): Byte;
end;
implementation
function TX.sub_0088FD34(V: Integer): Byte;
var I: Byte;
begin
  Result := 20;
  for I := 19 to 22 do
    if V = dep_008FB224[I] then begin Result := I; Break; end;
end;
end.
