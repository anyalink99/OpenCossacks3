unit GB0078EE24;
interface
type
TX = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: Integer;
  function sub_0078EE24: Single;
end;
implementation
function TX.sub_0078EE24: Single;
begin
  F4C := (Int64(F4C) * 9301 + 49297) mod 233280;
  Result := F4C / 233280;
end;
end.
