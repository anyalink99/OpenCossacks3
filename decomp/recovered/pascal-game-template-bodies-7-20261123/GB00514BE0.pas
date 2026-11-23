unit GB00514BE0;
interface
type
TV00514BE0 = class;
TV00514BE0 = class(TObject) Pad0: array[0..15] of Byte; FX: Pointer; function sub_00514BE0: Boolean; end;
implementation
function TV00514BE0.sub_00514BE0: Boolean;
begin Result := FX <> nil; end;
end.
