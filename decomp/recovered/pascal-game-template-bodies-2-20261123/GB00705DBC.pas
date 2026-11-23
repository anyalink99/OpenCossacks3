unit GB00705DBC;
interface
type
TV00705DBC = class;
TW00705DBC = class;
TV00705DBC = class(TObject) Pad0: array[0..71] of Byte; FX: TW00705DBC; function sub_00705DBC: Pointer; end;
TW00705DBC = class(TObject) Pad0: array[0..91] of Byte; FY: Pointer;  end;
implementation
function TV00705DBC.sub_00705DBC: Pointer;
begin if FX <> nil then Result := FX.FY else Result := nil; end;
end.
