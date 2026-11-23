unit GB005B72C0;
interface
type
TV005B72C0 = class;
TV005B72C0 = class(TObject) Pad0: array[0..119] of Byte; FX: Pointer; function sub_005B72C0: Boolean; end;
implementation
function TV005B72C0.sub_005B72C0: Boolean;
begin Result := FX <> nil; end;
end.
