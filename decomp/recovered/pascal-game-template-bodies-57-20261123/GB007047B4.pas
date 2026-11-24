unit GB007047B4;
interface
type
TV007047B4 = class;
TV007047B4 = class(TObject)
  Pad0: array[0..703] of Byte;
  F2C4: Integer;
  F2C8: Integer;
  function sub_007047B4: Boolean;
end;
implementation
function TV007047B4.sub_007047B4: Boolean;
begin
  Result := (F2C8 <> F2C4);
end;
end.
