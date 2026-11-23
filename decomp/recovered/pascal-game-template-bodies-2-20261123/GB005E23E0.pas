unit GB005E23E0;
interface
type
TV005E23E0 = class;
TW005E23E0 = class;
TV005E23E0 = class(TObject) FX: TW005E23E0; function sub_005E23E0: Pointer; end;
TW005E23E0 = class(TObject) Pad0: array[0..3] of Byte; FY: Pointer;  end;
implementation
function TV005E23E0.sub_005E23E0: Pointer;
begin if FX <> nil then Result := FX.FY else Result := nil; end;
end.
