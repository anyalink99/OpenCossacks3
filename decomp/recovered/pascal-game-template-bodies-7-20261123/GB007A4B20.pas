unit GB007A4B20;
interface
type
TV007A4B20 = class;
TW007A4B20 = class;
TV007A4B20 = class(TObject) Pad0: array[0..3] of Byte; FX: TW007A4B20; function sub_007A4B20: Pointer; end;
TW007A4B20 = class(TObject) Pad0: array[0..47] of Byte; FY: Pointer;  end;
implementation
function TV007A4B20.sub_007A4B20: Pointer;
begin if FX <> nil then Result := FX.FY else Result := nil; end;
end.
