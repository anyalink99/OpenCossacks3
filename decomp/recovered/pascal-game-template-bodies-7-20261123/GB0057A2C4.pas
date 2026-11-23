unit GB0057A2C4;
interface
type
TV0057A2C4 = class;
TW0057A2C4 = class;
TV0057A2C4 = class(TObject) Pad0: array[0..515] of Byte; FX: TW0057A2C4; function sub_0057A2C4: Single; end;
TW0057A2C4 = class(TObject) Pad0: array[0..331] of Byte; FV: Single;  end;
implementation
function TV0057A2C4.sub_0057A2C4: Single;
begin Result := FX.FV; end;
end.
