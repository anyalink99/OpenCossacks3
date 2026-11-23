unit GB00851C0C;
interface
type
TV00851C0C = class;
TW00851C0C = class;
TV00851C0C = class(TObject) Pad0: array[0..7] of Byte; FX: TW00851C0C; function sub_00851C0C: AnsiString; end;
TW00851C0C = class(TObject) FS: AnsiString;  end;
implementation
function TV00851C0C.sub_00851C0C: AnsiString;
begin if FX <> nil then Result := FX.FS else Result := ''; end;
end.
