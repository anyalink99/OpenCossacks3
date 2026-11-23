unit GB00573DB0;
interface
type
TV00573DB0 = class;
TW00573DB0 = class;
TV00573DB0 = class(TObject) Pad0: array[0..19] of Byte; FX: TW00573DB0; function sub_00573DB0: AnsiString; end;
TW00573DB0 = class(TObject) Pad0: array[0..11] of Byte; FS: AnsiString;  end;
implementation
function TV00573DB0.sub_00573DB0: AnsiString;
begin if FX <> nil then Result := FX.FS else Result := ''; end;
end.
