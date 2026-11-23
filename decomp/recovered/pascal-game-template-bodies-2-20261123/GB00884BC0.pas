unit GB00884BC0;
interface
type
TV00884BC0 = class;
TW00884BC0 = class;
TV00884BC0 = class(TObject) Pad0: array[0..11] of Byte; FX: TW00884BC0; function sub_00884BC0: Pointer; end;
TW00884BC0 = class(TObject) FY: Pointer;  end;
implementation
function TV00884BC0.sub_00884BC0: Pointer;
begin if FX <> nil then Result := FX.FY else Result := nil; end;
end.
