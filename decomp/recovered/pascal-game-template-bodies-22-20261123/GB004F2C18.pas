unit GB004F2C18;
interface
type
TV004F2C18 = class;
TV004F2C18 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: Integer;
  function sub_004F2C18: Integer;
end;
implementation
function TV004F2C18.sub_004F2C18: Integer;
begin
  Result := (F18 + 24);
end;
end.
