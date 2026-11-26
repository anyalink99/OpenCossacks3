unit GB00872E1C;
interface
type
TX = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: Single;
  function GetNormalSpeedFactor: Single;
end;
implementation
function TX.GetNormalSpeedFactor: Single;
begin
  if F18 <> 0 then Result := F18 else Result := 200;
end;
end.
