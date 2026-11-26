unit GB0088CF60;
interface
type
TX = class(TObject)
  Pad0: array[0..$E8-5] of Byte;
  FE8: Single;
  function sub_0088CF60: Boolean;
end;
implementation
function TX.sub_0088CF60: Boolean;
begin
  Result := FE8 <> 1.0;
end;
end.
