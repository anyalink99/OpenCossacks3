unit GB007A6240;
interface
type
TV007A6240 = class;
TW007A6240 = class;
TV007A6240 = class(TObject) Pad0: array[0..227] of Byte; FX: TW007A6240; function sub_007A6240: Integer; end;
TW007A6240 = class(TObject) Pad0: array[0..255] of Byte; FY: Integer;  end;
implementation
function TV007A6240.sub_007A6240: Integer;
begin if FX <> nil then Result := FX.FY else Result := 1; end;
end.
