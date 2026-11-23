unit GB0071A6C0;
interface
type
TW0071A6C0_0 = class;
TV0071A6C0 = class;
TW0071A6C0_0 = class(TObject)
  Pad0: array[0..423] of Byte;
  F1AC: Integer;
end;
TV0071A6C0 = class(TObject)
  F4: TW0071A6C0_0;
  function sub_0071A6C0: Integer;
end;
implementation
function TV0071A6C0.sub_0071A6C0: Integer;
begin
  Result := F4.F1AC;
end;
end.
