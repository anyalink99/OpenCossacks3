unit GB00865234;
interface
type
TV00865234 = class;
TW00865234_1 = class;
TV00865234 = class(TObject)
  Pad0: array[0..31] of Byte;
  F24: TW00865234_1;
  function sub_00865234: Integer;
end;
TW00865234_1 = class(TObject)
  Pad0: array[0..71] of Byte;
  F4C: Integer;
end;
implementation
function TV00865234.sub_00865234: Integer;
begin
  if F24 <> nil then begin
Result := F24.F4C;
Exit;
end;
  Result := 0;
end;
end.
