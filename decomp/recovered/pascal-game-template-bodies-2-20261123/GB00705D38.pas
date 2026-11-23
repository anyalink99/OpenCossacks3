unit GB00705D38;
interface
type
TV00705D38 = class;
TW00705D38 = class;
TV00705D38 = class(TObject) Pad0: array[0..75] of Byte; FX: TW00705D38; function sub_00705D38: Pointer; end;
TW00705D38 = class(TObject) Pad0: array[0..11] of Byte; FY: Pointer;  end;
implementation
function TV00705D38.sub_00705D38: Pointer;
begin if FX <> nil then Result := FX.FY else Result := nil; end;
end.
