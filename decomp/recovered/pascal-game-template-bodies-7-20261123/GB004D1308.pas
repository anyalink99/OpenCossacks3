unit GB004D1308;
interface
type
TV004D1308 = class;
TV004D1308 = class(TObject) Pad0: array[0..27] of Byte; FX: Pointer; function sub_004D1308: Boolean; end;
implementation
function TV004D1308.sub_004D1308: Boolean;
begin Result := FX <> nil; end;
end.
