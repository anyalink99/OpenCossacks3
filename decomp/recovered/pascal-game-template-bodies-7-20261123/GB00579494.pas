unit GB00579494;
interface
type
TV00579494 = class;
TV00579494 = class(TObject) Pad0: array[0..67] of Byte; FX: Pointer; function sub_00579494: Boolean; end;
implementation
function TV00579494.sub_00579494: Boolean;
begin Result := FX <> nil; end;
end.
