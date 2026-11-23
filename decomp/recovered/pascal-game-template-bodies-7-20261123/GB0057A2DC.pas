unit GB0057A2DC;
interface
type
TV0057A2DC = class;
TW0057A2DC = class;
TV0057A2DC = class(TObject) Pad0: array[0..515] of Byte; FX: TW0057A2DC; function sub_0057A2DC: Single; end;
TW0057A2DC = class(TObject) Pad0: array[0..319] of Byte; FV: Single;  end;
implementation
function TV0057A2DC.sub_0057A2DC: Single;
begin Result := FX.FV; end;
end.
