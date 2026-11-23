unit GB004CB604;
interface
type
TV004CB604 = class;
TW004CB604 = class;
TV004CB604 = class(TObject) Pad0: array[0..107] of Byte; FX: TW004CB604; function sub_004CB604: Single; end;
TW004CB604 = class(TObject) Pad0: array[0..31] of Byte; FV: Single;  end;
implementation
function TV004CB604.sub_004CB604: Single;
begin Result := FX.FV; end;
end.
