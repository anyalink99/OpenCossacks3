unit GB00865244;
interface
type
TV00865244 = class;
TW00865244_1 = class;
TV00865244 = class(TObject)
  Pad0: array[0..31] of Byte;
  F24: TW00865244_1;
  function sub_00865244: Integer;
end;
TW00865244_1 = class(TObject)
  Pad0: array[0..87] of Byte;
  F5C: Integer;
end;
implementation
function TV00865244.sub_00865244: Integer;
begin
  if F24 <> nil then begin
Result := F24.F5C;
Exit;
end;
  Result := 0;
end;
end.
