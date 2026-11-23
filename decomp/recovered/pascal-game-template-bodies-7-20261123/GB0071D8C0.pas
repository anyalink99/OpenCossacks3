unit GB0071D8C0;
interface
type
TV0071D8C0 = class;
TW0071D8C0 = class;
TV0071D8C0 = class(TObject) Pad0: array[0..11] of Byte; FX: TW0071D8C0; function sub_0071D8C0: Pointer; end;
TW0071D8C0 = class(TObject) Pad0: array[0..423] of Byte; FY: Pointer;  end;
implementation
function TV0071D8C0.sub_0071D8C0: Pointer;
begin if FX <> nil then Result := FX.FY else Result := nil; end;
end.
