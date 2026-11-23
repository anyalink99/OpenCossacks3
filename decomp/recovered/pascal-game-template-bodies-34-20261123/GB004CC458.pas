unit GB004CC458;
interface
type
TV004CC458 = class;
TW004CC458_1 = class;
TV004CC458 = class(TObject)
  Pad0: array[0..143] of Byte;
  F94: TW004CC458_1;
  function sub_004CC458: Boolean;
end;
TW004CC458_1 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
end;
implementation
function TV004CC458.sub_004CC458: Boolean;
begin
  if (F94 = nil) or (F94.FC <= 0) then begin
Result := False;
Exit;
end;
  Result := True;
end;
end.
