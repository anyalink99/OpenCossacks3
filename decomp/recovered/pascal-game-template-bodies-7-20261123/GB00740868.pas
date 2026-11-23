unit GB00740868;
interface
type
TV00740868 = class;
TW00740868 = class;
TV00740868 = class(TObject) FX: TW00740868; function sub_00740868: Pointer; end;
TW00740868 = class(TObject) Pad0: array[0..91] of Byte; FY: Pointer;  end;
implementation
function TV00740868.sub_00740868: Pointer;
begin if FX <> nil then Result := FX.FY else Result := nil; end;
end.
