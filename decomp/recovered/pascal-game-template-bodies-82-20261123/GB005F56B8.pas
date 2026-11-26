unit GB005F56B8;
interface
type
TX = class(TObject)
  procedure dep_005F56FC(I: Integer);
  function dep_005F5AE4: Integer;
  procedure sub_005F56B8(I: Integer);
end;
implementation
procedure TX.dep_005F56FC(I: Integer); begin end;
function TX.dep_005F5AE4: Integer; begin Result := 0; end;
procedure TX.sub_005F56B8(I: Integer);
begin
  if I < 0 then
    dep_005F56FC(-1)
  else if I < dep_005F5AE4 then
    dep_005F56FC(I)
  else
    dep_005F56FC(dep_005F5AE4 - 1);
end;
end.
