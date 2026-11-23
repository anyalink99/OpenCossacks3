unit GB00573ADC;
interface
type
TV00573ADC = class;
TW00573ADC = class;
TV00573ADC = class(TObject) Pad0: array[0..11] of Byte; FX: TW00573ADC; function sub_00573ADC: Integer; end;
TW00573ADC = class(TObject) Pad0: array[0..3] of Byte; FY: TW00573ADC; Pad1: array[0..19] of Byte; FP: Integer;  end;
implementation
function TV00573ADC.sub_00573ADC: Integer;
begin if FX.FY <> nil then Result := FX.FY.FP else Result := 0; end;
end.
