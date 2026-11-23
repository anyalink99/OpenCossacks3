unit GB0078F8D4;
interface
type
TV0078F8D4 = class;
TV0078F8D4 = class(TObject) Pad0: array[0..47] of Byte; FX: Pointer; Pad1: array[0..7] of Byte; FB: Boolean; function sub_0078F8D4: Boolean; end;
implementation
function TV0078F8D4.sub_0078F8D4: Boolean;
begin if FX <> nil then Result := FB else Result := False; end;
end.
