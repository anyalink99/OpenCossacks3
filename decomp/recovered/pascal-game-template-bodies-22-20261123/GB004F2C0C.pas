unit GB004F2C0C;
interface
type
TV004F2C0C = class;
TV004F2C0C = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: Integer;
  function sub_004F2C0C: Integer;
end;
implementation
function TV004F2C0C.sub_004F2C0C: Integer;
begin
  Result := (F18 + 8);
end;
end.
