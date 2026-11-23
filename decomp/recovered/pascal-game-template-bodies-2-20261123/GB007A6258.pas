unit GB007A6258;
interface
type
TV007A6258 = class;
TW007A6258 = class;
TV007A6258 = class(TObject) Pad0: array[0..227] of Byte; FX: TW007A6258; function sub_007A6258: Integer; end;
TW007A6258 = class(TObject) Pad0: array[0..259] of Byte; FY: Integer;  end;
implementation
function TV007A6258.sub_007A6258: Integer;
begin if FX <> nil then Result := FX.FY else Result := 1; end;
end.
