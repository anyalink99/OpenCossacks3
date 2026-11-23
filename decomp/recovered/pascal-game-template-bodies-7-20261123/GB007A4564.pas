unit GB007A4564;
interface
type
TV007A4564 = class;
TW007A4564 = class;
TV007A4564 = class(TObject) Pad0: array[0..3] of Byte; FX: TW007A4564; function sub_007A4564: Pointer; end;
TW007A4564 = class(TObject) Pad0: array[0..3] of Byte; FY: Pointer;  end;
implementation
function TV007A4564.sub_007A4564: Pointer;
begin if FX <> nil then Result := FX.FY else Result := nil; end;
end.
