unit GB0087A770;
interface
type
TX = class(TObject)
  Pad0: array[0..$28-5] of Byte;
  F28: Single;
  F2C: Integer;
  F30: Integer;
  function sub_0087A770: Boolean;
end;
implementation
function TX.sub_0087A770: Boolean;
begin
  if (F30 <= 0) or (F28 > 0) then Result := False else Result := True;
end;
end.
