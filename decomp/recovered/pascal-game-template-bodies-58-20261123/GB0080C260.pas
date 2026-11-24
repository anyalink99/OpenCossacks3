unit GB0080C260;
interface
type
TV0080C260 = class;
TW0080C260_1 = class;
TW0080C260_2 = class;
TV0080C260 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TW0080C260_1;
  function sub_0080C260: Byte;
end;
TW0080C260_1 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TW0080C260_2;
end;
TW0080C260_2 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: Byte;
end;
implementation
function TV0080C260.sub_0080C260: Byte;
begin
  if F10 <> nil then begin
Result := F10.F18.F18;
Exit;
end;
  Result := 0;
end;
end.
