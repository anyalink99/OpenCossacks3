unit GB007C73A8;
interface
type
TV007C73A8 = class;
TW007C73A8 = class;
TV007C73A8 = class(TObject) Pad0: array[0..167] of Byte; FX: TW007C73A8; function sub_007C73A8: AnsiString; end;
TW007C73A8 = class(TObject) Pad0: array[0..7] of Byte; FS: AnsiString;  end;
implementation
function TV007C73A8.sub_007C73A8: AnsiString;
begin if FX <> nil then Result := FX.FS else Result := ''; end;
end.
