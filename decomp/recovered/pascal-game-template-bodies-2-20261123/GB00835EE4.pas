unit GB00835EE4;
interface
type
TV00835EE4 = class;
TW00835EE4 = class;
TV00835EE4 = class(TObject) Pad0: array[0..35] of Byte; FX: TW00835EE4; function sub_00835EE4: AnsiString; end;
TW00835EE4 = class(TObject) Pad0: array[0..11] of Byte; FS: AnsiString;  end;
implementation
function TV00835EE4.sub_00835EE4: AnsiString;
begin if FX <> nil then Result := FX.FS else Result := ''; end;
end.
