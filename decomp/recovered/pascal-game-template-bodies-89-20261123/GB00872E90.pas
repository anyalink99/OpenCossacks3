unit GB00872E90;
interface
type
TX = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: Single;
  function GetSpeedFactor: Single;
end;
implementation
function TX.GetSpeedFactor: Single;
begin
  if F14 <> 0 then Result := F14 else Result := 200;
end;
end.
