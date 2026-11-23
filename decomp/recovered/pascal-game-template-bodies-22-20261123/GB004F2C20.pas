unit GB004F2C20;
interface
type
TV004F2C20 = class;
TV004F2C20 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: Integer;
  function sub_004F2C20: Integer;
end;
implementation
function TV004F2C20.sub_004F2C20: Integer;
begin
  Result := (F18 + 36);
end;
end.
