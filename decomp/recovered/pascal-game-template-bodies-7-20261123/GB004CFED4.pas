unit GB004CFED4;
interface
type
TV004CFED4 = class;
TV004CFED4 = class(TObject) Pad0: array[0..43] of Byte; FX: Pointer; function sub_004CFED4: Boolean; end;
implementation
function TV004CFED4.sub_004CFED4: Boolean;
begin Result := FX <> nil; end;
end.
