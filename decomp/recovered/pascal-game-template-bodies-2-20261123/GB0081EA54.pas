unit GB0081EA54;
interface
type
TV0081EA54 = class;
TW0081EA54 = class;
TV0081EA54 = class(TObject) Pad0: array[0..159] of Byte; FX: TW0081EA54; function sub_0081EA54: Pointer; end;
TW0081EA54 = class(TObject) Pad0: array[0..3] of Byte; FY: Pointer;  end;
implementation
function TV0081EA54.sub_0081EA54: Pointer;
begin if FX <> nil then Result := FX.FY else Result := nil; end;
end.
