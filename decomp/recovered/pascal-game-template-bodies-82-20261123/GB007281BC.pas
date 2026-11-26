unit GB007281BC;
interface
type
TX = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: Int64;
  function sub_007281BC: Single;
end;
implementation
function TX.sub_007281BC: Single;
begin
  F18 := ($FC0D * F18 + $3C6EF35F) mod $100000000;
  Result := F18 / 4294967296.0;
end;
end.
