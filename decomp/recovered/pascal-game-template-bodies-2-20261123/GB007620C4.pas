unit GB007620C4;
interface
type
TV007620C4 = class;
TW007620C4 = class;
TV007620C4 = class(TObject) Pad0: array[0..67] of Byte; FX: TW007620C4; function sub_007620C4: AnsiString; end;
TW007620C4 = class(TObject) FS: AnsiString;  end;
implementation
function TV007620C4.sub_007620C4: AnsiString;
begin if FX <> nil then Result := FX.FS else Result := ''; end;
end.
