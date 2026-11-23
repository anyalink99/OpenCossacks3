unit GB005E16A4;
interface
type
TV005E16A4 = class;
TW005E16A4 = class;
TV005E16A4 = class(TObject) FX: TW005E16A4; function sub_005E16A4: Pointer; end;
TW005E16A4 = class(TObject) Pad0: array[0..3] of Byte; FY: Pointer;  end;
implementation
function TV005E16A4.sub_005E16A4: Pointer;
begin if FX <> nil then Result := FX.FY else Result := nil; end;
end.
