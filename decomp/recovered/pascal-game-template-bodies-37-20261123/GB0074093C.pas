unit GB0074093C;
interface
type
TV0074093C = class;
TW0074093C_1 = class;
TV0074093C = class(TObject)
  Pad0: array[0..259] of Byte;
  F108: TW0074093C_1;
  function sub_0074093C: Integer;
end;
TW0074093C_1 = class(TObject)
  Pad0: array[0..43] of Byte;
  F30: Integer;
end;
implementation
function TV0074093C.sub_0074093C: Integer;
begin
  if F108 <> nil then begin
Result := F108.F30;
Exit;
end;
  Result := 0;
end;
end.
