unit GB007A4588;
interface
type
TV007A4588 = class;
TW007A4588 = class;
TV007A4588 = class(TObject) Pad0: array[0..3] of Byte; FX: TW007A4588; function sub_007A4588: Pointer; end;
TW007A4588 = class(TObject) Pad0: array[0..7] of Byte; FY: Pointer;  end;
implementation
function TV007A4588.sub_007A4588: Pointer;
begin if FX <> nil then Result := FX.FY else Result := nil; end;
end.
