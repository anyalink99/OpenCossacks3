unit GB0078FAC8;
interface
type
TV0078FAC8 = class;
TV0078FAC8 = class(TObject) Pad0: array[0..163] of Byte; FX: Pointer; function sub_0078FAC8: Boolean; end;
implementation
function TV0078FAC8.sub_0078FAC8: Boolean;
begin Result := FX <> nil; end;
end.
