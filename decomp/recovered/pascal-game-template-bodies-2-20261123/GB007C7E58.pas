unit GB007C7E58;
interface
type
TV007C7E58 = class;
TW007C7E58 = class;
TV007C7E58 = class(TObject) Pad0: array[0..163] of Byte; FX: TW007C7E58; function sub_007C7E58: AnsiString; end;
TW007C7E58 = class(TObject) Pad0: array[0..7] of Byte; FS: AnsiString;  end;
implementation
function TV007C7E58.sub_007C7E58: AnsiString;
begin if FX <> nil then Result := FX.FS else Result := ''; end;
end.
