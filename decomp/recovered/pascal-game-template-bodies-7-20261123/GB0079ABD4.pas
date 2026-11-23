unit GB0079ABD4;
interface
type
TV0079ABD4 = class;
TW0079ABD4 = class;
TV0079ABD4 = class(TObject) Pad0: array[0..51] of Byte; FX: TW0079ABD4; function sub_0079ABD4: Single; end;
TW0079ABD4 = class(TObject) Pad0: array[0..55] of Byte; FV: Single;  end;
implementation
function TV0079ABD4.sub_0079ABD4: Single;
begin Result := FX.FV; end;
end.
