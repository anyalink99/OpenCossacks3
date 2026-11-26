unit GB00745AF4;
//SYM TX.sub_00745AF4
interface
type
TV = record X, Y, Z: Integer; end;
TX = class(TObject)
  function sub_00745AF4(const A: TV): TV;
end;
implementation
function TX.sub_00745AF4(const A: TV): TV;
begin
  Result := A;
  Result.Y := 0;
end;
end.
