unit GB0078D868;
interface
type
TV0078D868 = class;
TW0078D868 = class;
TV0078D868 = class(TObject) Pad0: array[0..35] of Byte; FX: TW0078D868; function sub_0078D868: AnsiString; end;
TW0078D868 = class(TObject) FS: AnsiString;  end;
implementation
function TV0078D868.sub_0078D868: AnsiString;
begin if FX <> nil then Result := FX.FS else Result := ''; end;
end.
