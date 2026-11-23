unit GB0056554C;
interface
type
TV0056554C = class;
TW0056554C = class;
TV0056554C = class(TObject) Pad0: array[0..339] of Byte; FX: TW0056554C; function sub_0056554C: Pointer; end;
TW0056554C = class(TObject) Pad0: array[0..7] of Byte; FY: Pointer;  end;
implementation
function TV0056554C.sub_0056554C: Pointer;
begin if FX <> nil then Result := FX.FY else Result := nil; end;
end.
