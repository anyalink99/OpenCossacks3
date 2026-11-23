unit GB0076B7CC;
interface
type
TV0076B7CC = class;
TW0076B7CC = class;
TV0076B7CC = class(TObject) Pad0: array[0..699] of Byte; FX: TW0076B7CC; function sub_0076B7CC: AnsiString; end;
TW0076B7CC = class(TObject) Pad0: array[0..27] of Byte; FS: AnsiString;  end;
implementation
function TV0076B7CC.sub_0076B7CC: AnsiString;
begin if FX <> nil then Result := FX.FS else Result := ''; end;
end.
