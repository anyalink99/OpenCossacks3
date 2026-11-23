unit GB00573A30;
interface
type
TV00573A30 = class;
TW00573A30 = class;
TV00573A30 = class(TObject) Pad0: array[0..11] of Byte; FX: TW00573A30; function sub_00573A30: AnsiString; end;
TW00573A30 = class(TObject) Pad0: array[0..7] of Byte; FS: AnsiString; Pad1: array[0..15] of Byte; FY: TW00573A30;  end;
implementation
function TV00573A30.sub_00573A30: AnsiString;
begin if FX.FY <> nil then Result := FX.FY.FS else Result := ''; end;
end.
