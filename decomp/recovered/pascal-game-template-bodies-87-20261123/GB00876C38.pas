unit GB00876C38;
interface
type
TOSWSprite = class(TObject)
  Pad0: array[0..$B8-5] of Byte;
  FB8: Single;
  function IsStoredAlphaChannel: Boolean;
end;
implementation
function TOSWSprite.IsStoredAlphaChannel: Boolean;
begin
  Result := FB8 <> 1.0;
end;
end.