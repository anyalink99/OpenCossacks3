unit GB00703CA8;
interface
type
TV00703CA8 = class;
TW00703CA8 = class;
TV00703CA8 = class(TObject) Pad0: array[0..639] of Byte; FX: TW00703CA8; function sub_00703CA8: AnsiString; end;
TW00703CA8 = class(TObject) FS: AnsiString;  end;
implementation
function TV00703CA8.sub_00703CA8: AnsiString;
begin if FX <> nil then Result := FX.FS else Result := ''; end;
end.
