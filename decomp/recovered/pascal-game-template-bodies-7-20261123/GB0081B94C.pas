unit GB0081B94C;
interface
type
TV0081B94C = class;
TW0081B94C = class;
TV0081B94C = class(TObject) Pad0: array[0..367] of Byte; FX: TW0081B94C; function sub_0081B94C: Single; end;
TW0081B94C = class(TObject) Pad0: array[0..295] of Byte; FV: Single;  end;
implementation
function TV0081B94C.sub_0081B94C: Single;
begin Result := FX.FV; end;
end.
