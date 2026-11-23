unit GB005BB11C;
interface
type
TV005BB11C = class;
TW005BB11C = class;
TV005BB11C = class(TObject) Pad0: array[0..3] of Byte; FX: TW005BB11C; function sub_005BB11C: AnsiString; end;
TW005BB11C = class(TObject) Pad0: array[0..55] of Byte; FS: AnsiString;  end;
implementation
function TV005BB11C.sub_005BB11C: AnsiString;
begin if FX <> nil then Result := FX.FS else Result := ''; end;
end.
