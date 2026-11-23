unit GB00851348;
interface
type
TV00851348 = class;
TW00851348 = class;
TV00851348 = class(TObject) Pad0: array[0..155] of Byte; FX: TW00851348; function sub_00851348: Pointer; end;
TW00851348 = class(TObject) Pad0: array[0..219] of Byte; FY: Pointer;  end;
implementation
function TV00851348.sub_00851348: Pointer;
begin if FX <> nil then Result := FX.FY else Result := nil; end;
end.
