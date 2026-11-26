unit GB007ED80C;
interface
type
TX = class(TObject)
  Pad0: array[0..$20-5] of Byte;
  F20: Integer;
  function sub_007ED80C: Single;
end;
implementation
function TX.sub_007ED80C: Single;
begin
  if F20 > 0 then Result := 1000 / F20
  else Result := 0;
end;
end.
